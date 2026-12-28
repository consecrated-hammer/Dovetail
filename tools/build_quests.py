#!/usr/bin/env python3
"""Build QuestData_Camelot.lua, the list of WoW Forever quests that search uses.

    python3 tools/build_quests.py            # fetch the sources and rebuild
    python3 tools/build_quests.py --check    # say what would change, write nothing

Sources: DonData (AllTheThings' quests plus its own additions) and the game's
own quest IDs from wago.tools. The Lua sources are read as text, never run.
"""
import argparse
import csv
import io
import json
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "QuestData_Camelot.lua"
REPO = "WoW-Forever-Addons/dondata"
IDS = "https://wago.tools/db2/QuestV2/csv?product=wowf"
LEAST = 4000  # fewer than this means a source changed shape
LEAST_ITEMS = 2000
LEAST_REPEATS = 200
# Where each fact sits in a DonData row, counted from 0.
MAP, X, Y, FACTION, LEVEL, PREREQS, FLAGS, CLASSES, RACES, NEED, NAME, DUNGEON = 0, 1, 2, 3, 4, 5, 7, 8, 9, 10, 12, 14
KINDS = {81: "Dungeon", 62: "Raid"}  # the game's quest types


def fetch(url):
    request = urllib.request.Request(url, headers={"User-Agent": "quest-list-builder"})
    with urllib.request.urlopen(request, timeout=60) as reply:
        return reply.read().decode("utf-8")


def value(text, at):
    """One Lua literal starting at `at`: (value, where it ends)."""
    if text[at] == "{":
        out, at = [], at + 1
        while text[at] != "}":
            item, at = value(text, at)
            out.append(item)
            if text[at] == ",":
                at += 1
        return out, at + 1
    if text[at] == '"':
        match = re.compile(r'"((?:[^"\\]|\\.)*)"').match(text, at)
        return re.sub(r"\\(.)", r"\1", match[1]), match.end()
    match = re.compile(r"nil|true|false|-?[\d.]+").match(text, at)
    if not match:
        raise ValueError(f"can't read {text[at:at + 40]!r}")
    word = match[0]
    words = {"nil": None, "true": True, "false": False}
    return words[word] if word in words else float(word) if "." in word else int(word), match.end()


def table(source, name):
    """The rows of `ns.NAME = { [id]=..., }`, whether on one line or many."""
    start = re.search(rf"^ns\.{name}\s*=\s*\{{", source, re.M)
    if not start:
        raise ValueError(f"no {name} table")
    rows, at, key = {}, start.end(), re.compile(r"\s*\[(\d+)\]\s*=\s*")
    while match := key.match(source, at):
        rows[int(match[1])], at = value(source, match.end())
        if source[at] == ",":
            at += 1
    if not re.compile(r"\s*\}").match(source, at):
        raise ValueError(f"{name}: can't read {source[at:at + 60]!r}")
    return rows


def title(name):
    """The name the game uses, without the notes AllTheThings adds to some."""
    if not name or re.search(r"\((removed|never implemented|unused)\b|\b(deprecated|unused|nyi)\b|^zz|[<>|\n]", name, re.I):
        return None
    # "Tiger Hunting [CATA+] / Tiger Mastery": Forever has the original.
    names = name.split(" / ")
    name = next((one for one in names if not re.search(r"[\[(](TBC|WRATH|CATA|MOP)\b", one, re.I)), names[0])
    name = re.sub(r"\s+(--|- completed with)\s.*", "", name)
    if "(SoD copy)" in name or name.startswith("Completed by spell"):
        return None
    # Notes go on the end, and can be nested or left open: "(1/2) [Thunder Bluff]".
    name = re.sub(r"\s*(\[.*|\s\(.*|\s\d+/\d+)$", "", name)
    return name.strip() or None


def chain(quests):
    """What has to be done first, as DonData works it out: an optional lead-in
    doesn't count, and one of several starts in different zones is enough."""
    after = {}
    for quest, row in quests.items():
        for first in row[PREREQS] or []:
            after.setdefault(first, set()).add(quest)
    firsts = {}
    for quest, row in quests.items():
        asked = row[PREREQS] or []
        rows = [quests.get(first) for first in asked]
        starts = [one[MAP] for one in rows if one and one[MAP] and not one[PREREQS]]
        apart = len(asked) > 1 and len(set(starts)) == len(asked) and all(after[first] == after[asked[0]] for first in asked)
        kept = [first for first, one in zip(asked, rows) if apart or not (one and "b" in (one[FLAGS] or ""))]
        firsts[quest] = kept, row[NEED] or (1 if apart else None)
    return firsts


def wanted(att, extra):
    """The quests each item is for: what they ask for, use, or hand over."""
    out = {}
    for item, quests in table(att, "ATT_QUESTITEMS").items():
        out.setdefault(item, set()).update(quests)
    for source, name in ((att, "ATT_OBJECTIVES"), (extra, "EXTRA_OBJECTIVES")):
        for quest, goals in objectives(source, name):
            for item in goals:
                out.setdefault(item, set()).add(quest)
    return out


def needed(uses, kept):
    lines = []
    for item, quests in sorted(uses.items()):
        quests = sorted(quests & kept)
        if quests:
            lines.append(f"{item}|{' '.join(map(str, quests))}")
    return lines


def flagged(att, extra, letter):
    """Quests with a flag, r for repeatable or e for event. Any quest, not just
    the ones listed: Zygor's guides know some this list leaves out."""
    rows = [*table(att, "ATT_QUESTS").items(), *table(extra, "EXTRA_QUESTS").items()]
    return sorted({quest for quest, row in rows if len(row) > FLAGS and letter in (row[FLAGS] or "")})


def objectives(source, name):
    """(quest, item IDs) from rows like [6]={[1]={{creatures},{items},{places}}}."""
    start = re.search(rf"^ns\.{name}\s*=\s*\{{", source, re.M)
    if not start:
        raise ValueError(f"no {name} table")
    body = source[start.end():]
    body = body[:re.search(r"^\}", body, re.M).start()]
    for row in re.finditer(r"^\[(\d+)\]=\{(\[\d+\]=.*)$", body, re.M):
        lists = re.findall(r"\[\d+\]=\{\{[^{}]*\},\{([^{}]*)\}", row[2])
        yield int(row[1]), [int(item) for one in lists for item in re.findall(r"(?<![\w\"])\d+(?![\w\"])", one)]


def build(att, extra, ids, handins=frozenset()):
    game = {int(row["ID"]) for row in csv.DictReader(io.StringIO(ids))}
    quests = table(att, "ATT_QUESTS")
    more = table(extra, "EXTRA_QUESTS")
    for row in [*quests.values(), *more.values()]:
        row.extend([None] * (DUNGEON + 1 - len(row)))
    for quest, row in more.items():
        if quest in quests:
            row = [mine if mine is not None else other for mine, other in zip(quests[quest], row)]
        quests[quest] = row
    for name, column in (("PREREQS", PREREQS), ("LEVELS", LEVEL), ("RACES", RACES), ("CLASSES", CLASSES), ("FACTION", FACTION), ("NEED", NEED)):
        for quest, fact in table(extra, "EXTRA_" + name).items():
            if quest in quests:
                quests[quest][column] = fact or None
    for quest, place in table(extra, "EXTRA_STARTS").items():
        if quest in quests:
            quests[quest][MAP:Y + 1] = place
    for quest, add in table(extra, "EXTRA_SERIES_PREREQS").items():
        row = quests.get(quest)
        if row and row[NEED] is None:
            asked = row[PREREQS] or []
            row[PREREQS] = asked + [first for first in add if first not in asked and first != quest]
    dungeons = table(extra, "EXTRA_DUNGEONS") | table(att, "ATT_DUNGEONS")
    kinds = table(extra, "DUNGEON_QUESTS")
    # q: the quest itself came from someone's page collection, so it stays out.
    gone = set(table(extra, "EXTRA_NOT_HERE"))
    gone |= {quest for quest, what in table(extra, "COLLECTION_FILLED").items() if "q" in what}
    firsts = chain(quests)
    lines = []
    for quest, row in sorted(quests.items()):
        name = title(row[NAME])
        # The game's table only has quests it can mark as completed, so most
        # repeatable ones aren't in it. Those stay if an item is for them.
        real = quest in game or quest in handins and "r" in (row[FLAGS] or "")
        if not real or quest in gone or not name:
            continue
        place = [f"{row[MAP]}", f"{row[X]:g}", f"{row[Y]:g}"] if row[MAP] and row[X] and row[Y] else ["", "", ""]
        first, need = firsts[quest]
        listed = [" ".join(map(str, ids or [])) for ids in (row[CLASSES], row[RACES], first)]
        # Its name, or just the kind when nothing says which one.
        dungeon = dungeons[row[DUNGEON]][0] if row[DUNGEON] in dungeons else KINDS.get(kinds.get(quest), "")
        lines.append("|".join([str(quest), *place, row[FACTION] or "", *listed, str(need or "") if first else "",
                               str(row[LEVEL] or ""), dungeon, name]))
    return lines


HEADER = """-- Built by tools/build_quests.py: don't edit it by hand.
-- WoW Forever quests, one a line, only read when a search opens:
-- id|map|x|y|faction|classes|races|needs first|how many of those|from level|dungeon or raid|title
--
-- From DonData (https://github.com/{repo}), commit {commit},
-- which draws on:
--   AllTheThings (https://github.com/ATTWoWAddon/AllTheThings), MIT, below
--   CMaNGOS classic-db (https://github.com/cmangos/classic-db), GPL v3
--   Data from ForeverDB.net (https://foreverdb.net), GPL v3
-- This file is GPL v3, like the rest of Dovetail.
--
{license}
local _, ns = ...
if ns.TASKS then return end -- Retail

ns.QuestData = [==[
"""

ITEMS = """
-- The quests each item is for: item|quests
ns.QuestItems = [==[
"""

FLAGGED = """
-- Quests you can do again, and ones only there during an event.
ns.QuestRepeats = "{}"
ns.QuestEvents = "{}"
"""


def main():
    options = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    options.add_argument("--check", action="store_true", help="write nothing")
    args = options.parse_args()
    commit = json.loads(fetch(f"https://api.github.com/repos/{REPO}/commits/HEAD"))["sha"]
    raw = f"https://raw.githubusercontent.com/{REPO}/{commit}/Data/"
    with ThreadPoolExecutor() as pool:
        att, extra, ids = pool.map(fetch, [raw + "ATT_Quests.lua", raw + "Extra_Quests.lua", IDS])
    notice = re.search(r"^-- MIT License\n(?:--.*\n)+", att, re.M)
    if not notice:
        sys.exit("AllTheThings' licence notice has moved: find it before shipping its data")
    uses = wanted(att, extra)
    lines = build(att, extra, ids, set().union(*uses.values()))
    if len(lines) < LEAST:
        sys.exit(f"Only {len(lines)} quests: a source has changed shape")
    items = needed(uses, {int(line.split("|")[0]) for line in lines})
    if len(items) < LEAST_ITEMS:
        sys.exit(f"Only {len(items)} items: a source has changed shape")
    again, events = (" ".join(map(str, flagged(att, extra, letter))) for letter in "re")
    if len(again.split()) < LEAST_REPEATS:
        sys.exit("Hardly any repeatable quests: a source has changed shape")
    text = HEADER.format(repo=REPO, commit=commit, license=notice[0].rstrip()) + "\n".join(lines) + "\n]==]\n" + ITEMS + "\n".join(items) + "\n]==]\n" + FLAGGED.format(again, events)
    old = OUT.read_text(encoding="utf-8") if OUT.exists() else ""
    row = re.compile(r"^\d+\|.*$", re.M)
    was, now = set(row.findall(old)), set(lines + items)
    if not args.check:
        OUT.write_text(text, encoding="utf-8")
    located, levelled, inside = (sum(line.split("|")[at] != "" for line in lines) for at in (1, 9, 10))
    print(f"{len(lines)} quests, {located} with a start, {levelled} with a level, {inside} for dungeons and raids, {len(items)} items, "
          f"{len(text) // 1024} KB; "
          f"{len(now - was)} lines new or changed, {len(was - now)} gone")


if __name__ == "__main__":
    main()
