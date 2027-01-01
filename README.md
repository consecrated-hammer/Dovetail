# Dovetail

**A quest tracker that auto-docks to your Zygor guide window, but can stand alone too.**<br>_Two windows walk into a bar. One walks out._

[![Retail](https://img.shields.io/badge/retail-supported-4c9a7a?style=flat-square)](https://www.curseforge.com/wow/addons/dovetail) [![WoW Forever](https://img.shields.io/badge/wow%20forever-supported-4c9a7a?style=flat-square)](https://www.curseforge.com/wow/addons/dovetail) [![Release](https://img.shields.io/github/v/release/consecrated-hammer/Dovetail?style=flat-square&color=4c9a7a&label=release)](https://github.com/consecrated-hammer/Dovetail/releases) [![License](https://img.shields.io/badge/license-GPL--3.0-4c9a7a?style=flat-square)](https://github.com/consecrated-hammer/Dovetail/blob/main/LICENSE.txt)

[![Discord](https://img.shields.io/badge/discord-join-5865F2?style=flat-square&logo=discord&logoColor=white)](https://discord.gg/z3xKxRygDc) [![GitHub](https://img.shields.io/badge/github-source-6e7681?style=flat-square&logo=github&logoColor=white)](https://github.com/consecrated-hammer/Dovetail) [![Buy Me a Coffee](https://img.shields.io/badge/buy%20me%20a%20coffee-support-FFDD00?style=flat-square&logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/consecratedhammer)

Questions, bugs or ideas? Come say hi on the [Consecrated Hammer Discord](https://discord.gg/z3xKxRygDc). Bug reports go in `#bug-reports`, or you can open a [GitHub issue](https://github.com/consecrated-hammer/Dovetail/issues).

---

Dovetail is a quest list for Retail and WoW Forever. It docks to Zygor's guide window and matches its colours and font, so the two look and move like one. No Zygor? It has a movable window of its own.

It's an unofficial addon and isn't made by, affiliated with or endorsed by Zygor. It doesn't include or change any of Zygor's files or guides, and you'll need your own copy to dock to it.

<img src=".github/images/all-quests.png" alt="Every quest grouped by zone, docked under Zygor's guide" width="300">
<img src=".github/images/zone-nearest.png" alt="Quests in this zone only, nearest first" width="300">

## What it does

- **Docks or stands alone.** Sit it under Zygor's window, or give it its own window that you can move, resize and lock. It can swap between the two as Zygor opens and closes.
- **Shows the quests you care about.** Your current zone, nearest first, to begin with. Filter to tracked quests or your guide step, and sort by distance, level, name or tracked order.
- **Finds any quest**, past your filters. On WoW Forever that includes over 4,000 you may not have picked up yet. On Retail, Zygor's guides add more if you have them.
- **Tells you what to keep.** On WoW Forever, item tooltips say whether a quest wants the item: Keep, Keep for later, Optional, Repeatable, Auctionable or Quests done.
- **Follows your party.** A dot per person on each quest, and who still has some to go. Nobody else needs Dovetail for it to work.
- **Handles the fiddly bits.** Quest item buttons, timed quests, pop-ups, and on Retail world quests and bonus objectives.

## Getting started

Open Zygor and the list is already there. Without Zygor, type `/dt standalone` to give it its own window. The gear in the list's header opens settings, and the ! beside it opens your quest log.

**Theme**, at the bottom of the settings window, has twelve looks to choose from, or **Random**. On WoW Forever it starts matched to your race.

## Commands

| Command | What it does |
| --- | --- |
| `/dt` or `/dovetail` | Opens settings |
| `/dt toggle` | Turns the list on or off |
| `/dt standalone` | Switches between Zygor's window and its own |
| `/dt search [words]` | Finds any quest |
| `/dt collapse` | Collapses or expands the list |
| `/dt all` | Switches between tracked and all quests |

## Licence

GPL v3, see [LICENSE.txt](https://github.com/consecrated-hammer/Dovetail/blob/main/LICENSE.txt).

## Development

"Zygor" is their trademark, so keep it out of the addon's name and logo, and only
use it to say what the addon works with.

`Dovetail.toc` loads
on Retail and `Dovetail_Camelot.toc` on Forever; keep their file lists the same. Blizzard's quest
sections go transparent rather than hidden, because Edit Mode manages them. If
Ellesmere's quest tracker is running, the addon asks once whether to turn it
off, and otherwise leaves Ellesmere alone.

Opening the quest log, finishing a pop-up quest and using an item have to run
as Blizzard's own code. `Clicks.lua` lays a secure button over the quest under
the pointer, and moves Blizzard's invisible pop-up blocks over their quests.
None of it moves in combat, so opening the log and using a quest-starting item
from the list wait until the fight ends.

- On Forever, item tooltips say whether to keep an item for a quest: Keep, Keep for later, Optional, Repeatable, Auctionable or Quests done, with the reasons underneath. Counts and the route come from Zygor's guides. Shift shows more. The switches are under Quests, Controls.
- `/dt search [words]` finds any quest, past the filters, as does the magnifying glass in the header. Quests you haven't picked up come from Dovetail's own list on Forever, and from Zygor's guides on either client. The row under the search box narrows it to quests in your log, new ones, this zone, ones you can start now, or dungeon and raid quests. Zone and Dungeon work with nothing typed. Quests you've completed are listed last with a tick, and Done turns them off. The level and dungeon of quests you haven't picked up are only known on Forever.

### Files

| File | Job |
| --- | --- |
| `Quests.lua` | Reads and sorts the quest log, and does the quest actions |
| `Party.lua` | How the rest of a party is getting on, read from the game's own tooltip |
| `Share.lua` | Swaps progress with party members who have Dovetail |
| `Catalogue.lua` | Finds quests that aren't in the log, for search |
| `Needed.lua` | Says which quests an item is for, on its tooltip; Forever only |
| `QuestData_Camelot.lua` | The Forever quest list, built by `tools/build_quests.py`; Retail skips it |
| `Dock.lua` | The window: docking, rows, folding, menus, hiding Zygor by place |
| `Items.lua` | Secure quest item buttons, changed only outside combat |
| `Clicks.lua` | Clicks that need Blizzard's own buttons, and its pop-ups |
| `Others.lua` | Hides and restores Blizzard's list |
| `Broker.lua` | What Titan Panel and other data bars show: Zygor's tracked goal, or a quest |
| `Options.lua` | Settings pages |
| `Setup.lua` | The one-time question about Ellesmere's tracker |

### Party progress

Nobody else needs Dovetail: WoW says who has each quest, and its own party
tooltip has their counts. `Party.lua` reads one quest every 0.2 seconds, or five
when someone's log changes, so a long list never costs one big frame. If WoW
hides the numbers, the last known ones stay, dimmed. Parties only, not raids.

- **Party dots:** one per person in party order. A ring is on it, full is done, faint grey doesn't have it.
- **Party progress:** one line per objective. Automatic shows it on every quest with up to two others, and on the focused or last progressed quest with more.
- **Show finished members:** adds anyone who's done, like 20/20. Someone seen ready to hand in who's then off the quest counts as handed in, until you leave the party, reload or finish the quest yourself.
- **Waiting on:** who still has some to go once you're done, and how much.
- **Share progress:** party members with Dovetail send each other their counts, so they're quicker and exact.

`Share.lua` sends only what's changed, one message a second at most, and nothing
until someone else in the party says hello. If WoW holds messages back, they go
out when it lets go, and the tooltip fills in meanwhile. The message format is at
the top of the file.

World quests and bonus objectives are Retail only, switched on by
`X-Dovetail-World-Quests` in `Dovetail.toc`. Blizzard's bonus section also holds
scenario bonus steps, so inside a scenario that section stays on screen and the
list leaves bonus objectives to it.

Settings, commands and the minimap button come from HammerCore, vendored in
`Libs/HammerCore`. Change it upstream and run `sync.py`; never edit the copy.

### Forever quest list

Run `python3 tools/build_quests.py` before each release to refresh it, or add
`--check` to see what would change. The quests come from
[DonData](https://github.com/WoW-Forever-Addons/dondata), which draws on
[AllTheThings](https://github.com/ATTWoWAddon/AllTheThings) (MIT),
[CMaNGOS](https://github.com/cmangos/classic-db) and
[ForeverDB.net](https://foreverdb.net) (both GPL v3). Zygor's guides are only
read in game and never copied into the addon.

### Test and stage

```sh
lua5.1 tests/test_dovetail.lua Dovetail.toc
lua5.1 tests/test_dovetail.lua Dovetail_Camelot.toc
python3 ../HammerCore/tools/toc_check.py .
python3 ../HammerCore/tools/stage.py . --client <retail|forever> --output /path/to/scratch
```

Then copy the scratch build into the client's AddOns folder. New textures and
TOC changes need a client restart to appear.
