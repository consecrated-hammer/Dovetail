-- Built by tools/build_quests.py: don't edit it by hand.
-- WoW Forever quests, one a line, only read when a search opens:
-- id|map|x|y|faction|classes|races|needs first|how many of those|title
--
-- From DonData (https://github.com/WoW-Forever-Addons/dondata), commit f5c8394ef2f03fc17aef4a3de8b7ecfc2a61ac78,
-- which draws on:
--   AllTheThings (https://github.com/ATTWoWAddon/AllTheThings), MIT, below
--   CMaNGOS classic-db (https://github.com/cmangos/classic-db), GPL v3
--   Data from ForeverDB.net (https://foreverdb.net), GPL v3
-- This file is GPL v3, like the rest of Dovetail.
--
-- MIT License
-- 
-- Copyright (c) 2026 AllTheThings WoW Addon
-- 
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
-- 
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
-- 
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE.
local _, ns = ...
if ns.TASKS then return end -- Retail

ns.QuestData = [==[
2|1440|75.8|69.6|H|||6383||Sharptalon's Claw
5|1431|18.2|56.3|A|||||Jitters' Growling Gut
6|1429|48.1|42.9|A|||18||Bounty on Garrick Padfoot
7|1429|48.9|41.6|A|||||Kobold Camp Cleanup
8|1420|38.2|56.6|H|||||A Rogue's Deal
9|1436|56|31.2|A|||||The Killing Fields
10|1446|50.2|27.5||||82||The Scrimshank Redemption
11|1429|24.2|74.5|A|||||Riverpaw Gnoll Bounty
12|1436|56.3|47.6|A|||||The People's Militia
13|1436|56.3|47.6|A|||12||The People's Militia
14|1436|56.3|47.6|A|||13||The People's Militia
15|1429|48.9|41.6|A|||7||Investigate Echo Ridge
17|1432|37.1|49.4|A|||2500||Uldaman Reagent Run
18|1429|48.2|42.8|A|||783||Brotherhood of Thieves
19|1433|28.4|49|A|||||Tharil'zun
20|1433|28.4|49|A|||||Blackrock Menace
21|1429|48.9|41.6|A|||15||Skirmish at Echo Ridge
22|1436|56.4|30.6|A|||||Goretusk Liver Pie
23|1440|41.6|66.6|H|||6383||Ursangous's Paw
24|1440|59.8|54.6|H|||6383||Shadumbra's Head
25|1440|73.7|60|H|||||Stonetalon Standstill
26|1457|35.2|8|A|11||||A Lesson to Learn
27|1456|76.4|27.6|H|11||||A Lesson to Learn
28|1450|56.2|30.6|H|11|6|||Trial of the Lake
29|1450|56.2|30.6|A|11|4|||Trial of the Lake
30|1450|36.5|40.1|H|11|6|||Trial of the Sea Lion
31|1450|56.2|30.6|H|11|6|||Aquatic Form
32|1446|50.2|27.5|H|||113||Rise of the Silithid
33|1429|48.9|40.1|A|||||Wolves Across the Border
34|1433|16.8|46.3|A|||||An Unwelcome Guest
35|1429|42.1|65.9|A|||40||Further Concerns
36|1436|60|19.4|A|||||Westfall Stew
37|1429|74|72.2|A|||35||Find the Lost Guards
38|1436|56.4|30.6|A|||36||Westfall Stew
39|1429|74|72.2|A|||71||Deliver Thomas' Report
40|1429|42.1|67.3|A|||||A Fishy Peril
45|1429|72.7|60.3|A|||37||Discover Rolf's Fate
46|1429|74|72.3|A|||39||Bounty on Murlocs
47|1429|42.1|67.3|A|||||Gold Dust Exchange
48|1436|44.6|80.2|A|||||Sweet Amber
49|1436|44.6|80.2|A|||48||Sweet Amber
50|1436|44.6|80.2|A|||49||Sweet Amber
51|1436|44.6|80.2|A|||50||Sweet Amber
52|1429|74|72.2|A|||||Protect the Frontier
53|1436|44.6|80.2|A|||51||Sweet Amber
54|1429|48.9|41.6|A|||21||Report to Goldshire
55|1431|7.8|34|A|||325||Morbent Fel
56|1431|73.6|46.9|A|||||The Night Watch
57|1431|73.6|46.9|A|||56||The Night Watch
58|1431|73.6|46.9|A|||57||The Night Watch
59|1429|42.2|65.8|A|||39||Cloth and Leather Armor
60|1429|43.3|65.7|A|||||Kobold Candles
61|1429|43.2|65.8|A|||60||Shipment to Stormwind
62|1429|42.1|65.9|A|||||The Fargodeep Mine
63|1413|65.8|43.8|H|7|2 6 8 96|220||Call of Water
64|1436|60|19.4|A|||||The Forgotten Heirloom
65|1436|56.3|47.6|A|||||The Defias Brotherhood
66|1431|75.8|45.3|A|||||The Legend of Stalvan
67|1431|72.6|46.9|A|||66||The Legend of Stalvan
68|1436|41.5|66.7|A|||67||The Legend of Stalvan
69|1431|72.6|46.9|A|||68||The Legend of Stalvan
70|1429|43.8|65.9|A|||69||The Legend of Stalvan
71|1429|79.8|55.5|A|||45||Report to Thomas
72|1453|42.6|72.2|A|||70||The Legend of Stalvan
74|1453|42.6|72.2|A|||72||The Legend of Stalvan
75|1429|84.6|69.3|A|||74||The Legend of Stalvan
76|1429|42.1|65.9|A|||62||The Jasperlode Mine
77|1425|26.6|48.4|H|||650||A Sticky Situation
78|1429|84.6|69.3|A|||75||The Legend of Stalvan
79|1431|73.8|44.4|A|||78||The Legend of Stalvan
80|1431|73.6|46.9|A|||79||The Legend of Stalvan
81|1425|26.6|48.4|H|||77||Ripple Delivery
82|1446|50.2|27.5||||992||Noxious Lair Investigation
83|1429|79.5|68.7|A|||||Red Linen Goods
84|1429|34.5|84.3|A|||86||Back to Billy
85|1429|34.5|84.3|A|||||Lost Necklace
86|1429|43.1|85.7|A|||85||Pie for Billy
87|1429|43.1|85.7|A|||84||Goldtooth
88|1429|34.7|84.5|A|||||Princess Must Die!
89|1433|27|48.6|A|||125||The Everstill Bridge
90|1431|73.8|43.5|A|||||Seasoned Wolf Kabobs
91|1433|24.6|44.3|A|||||Solomon's Law
92|1433|17.6|43.8|A|||||Redridge Goulash
93|1431|73.8|43.5|A|||5||Dusky Crab Cakes
94|1429|65.2|69.8|A|||||A Watchful Eye
95|1431|7.8|34|A|||||Sven's Revenge
96|1421|38.6|44.6|H|7|2 6 8 96|100||Call of Water
97|1431|72.6|46.9|A|||80||The Legend of Stalvan
98|1431|73.6|46.9|A|||97||The Legend of Stalvan
99|1421|44.2|39.8|H|||424||Arugal's Folly
100|1421|38.3|44.6|H|7|2 6 8 96|63||Call of Water
101|1431|75.8|45.3|A|||||The Totem of Infliction
102|1436|56.4|47.6|A|||||Patrolling Westfall
103|1436|30|86||||||Keeper of the Flame
104|1436|30|86||||||The Coastal Menace
105|1422|26.5|56|H|||5098||Alas, Andorhal
106|1429|43.2|89.6|A|||||Young Lovers
107|1429|34.9|83.9|A|||111||Note to William
109|1429|42.1|65.8|A|||||Report to Gryan Stoutmantle
110|1446|50.2|27.5||||10||Insect Part Analysis
111|1429|29.8|86|A|||106||Speak with Gramma
112|1429|43.3|65.7|A|||107||Collecting Kelp
113|1446|50.9|27||||110||Insect Part Analysis
114|1429|43.3|65.7|A|||112||The Escape
115|1433|28.4|49|A|||20||Shadow Magic
116|1433|21.4|44|A|||||Dry Times
118|1433|25.9|47.3|A|||||The Price of Shoes
119|1429|41.7|65.5|A|||118||Return to Verner
120|1433|24.9|44.4|A|||||Messenger to Stormwind
121|1453|69|82.8|A|||120||Messenger to Stormwind
122|1433|25.9|47.3|A|||119||Underbelly Scales
123||||A|||||The Collector
124|1433|25.9|47.3|A|||119||A Baying of Gnolls
125|1433|27|48.6|A|||||The Lost Tools
126|1433|25.9|47.3|A|||124||Howling in the Hills
127|1433|22.6|47.4|A|||||Selling Fish
128|1433|26.5|57.9|A|||||Blackrock Bounty
129|1433|22|45|A|||||A Free Lunch
130|1433|10.4|71.4|A|||129||Visit the Herbalist
131|1433|16.8|46.3|A|||130||Delivering Daffodils
132|1433|21.4|45.3|A|||65||The Defias Brotherhood
133|1431|28|31.5|A|||159||Ghoulish Effigy
134|1431|28|31.5|A|||133||Ogre Thieves
135|1436|56.3|47.6|A|||132||The Defias Brotherhood
136|||||||||Captain Sanders' Hidden Treasure
138|1436|25.9|47.8||||136||Captain Sanders' Hidden Treasure
139|1436|40.5|47.8||||138||Captain Sanders' Hidden Treasure
140|1436|40.6|17||||139||Captain Sanders' Hidden Treasure
141|1453|78.3|70.7|A|||135||The Defias Brotherhood
142|1436|56.3|47.6|A|||141||The Defias Brotherhood
143|1433|24.9|44.4|A|||121||Messenger to Westfall
144|1436|56.2|47.6|A|||143||Messenger to Westfall
145|1433|24.9|44.4|A|||144||Messenger to Darkshire
146|1431|72|46.6|A|||145||Messenger to Darkshire
147|1429|42.1|65.9|A|||123||Manhunt
148|1431|28|31.5|A|||||Supplies from Darkshire
149|1431|75.8|45.3|A|||148||Ghost Hair Thread
150|1433|22.6|47.4|A|||||Murloc Poachers
151|1436|60|19.4|A|||||Poor Old Blanchy
152|1436|30|86||||||The Coast Isn't Clear
153|1436|54|53|A|||||Red Leather Bandanas
154|1431|81.9|59.1|A|||149||Return the Comb
155|1436|55.6|47.5|A|||142||The Defias Brotherhood
156|1431|73.8|44.4|A|||158||Gather Rot Blossoms
157|1431|75.8|45.3|A|||154||Deliver the Thread
158|1431|28|31.5|A|||157||Zombie Juice
159|1431|73.8|44.4|A|||156||Juice Delivery
160|1431|28|31.5|A|||134||Note to the Mayor
161|1432|46|13.6|A|||199||A Dark Threat Looms
162|1446|50.2|27.5|A|||113||Rise of the Silithid
163|1431|75.3|48.7|A|||||Raven Hill
164|1431|75.3|48.7|A|||||Deliveries to Sven
165|1431|75.3|48.7|A|||||The Hermit
166|1436|56.3|47.5|A|||155||The Defias Brotherhood
167|1453|70.2|40.8|A|||||Oh Brother. . .
168|1453|70.2|40.8|A|||||Collecting Memories
169|1433|24.6|46.2|A|||||Wanted: Gath'Ilzogg
170|1426|29.6|71.2|A|||179||A New Threat
171|1453|56.3|54|A|||558 4822||A Warden of the Alliance
172|1454|70.8|25.6|H|||||Children's Week
173|1431|75.3|48|A|||||Worgen in the Woods
174|1431|79.8|48|A|||||Look To The Stars
175|1431|79.8|48|A|||174||Look To The Stars
176|1429|24.5|74.7|A|||||Wanted: "Hogger"
177|1431|81.9|59.1|A|||175||Look To The Stars
178||||A|||||Theocritus' Retrieval
179|1426|29.9|71.2|A|||||Dwarven Outfitters
180|1433|21.7|46.5|A|||||Wanted: Lieutenant Fangore
181|1431|79.8|48|A|||177||Look To The Stars
182|1426|25|75.8|A|||||The Troll Cave
183|1426|22.6|71.4|A|||||The Boar Hunter
184||||A|||||Furlbrow's Deed
185|1434|35.6|10.6||||583||Tiger Mastery
186|1434|35.6|10.6||||185||Tiger Mastery
187|1434|35.6|10.6||||186||Tiger Mastery
188|1434|35.6|10.6||||187||Tiger Mastery
189|1434|27|77.1||||||Bloodscalp Ears
190|1434|35.6|10.6||||583||Panther Mastery
191|1434|35.6|10.6||||190||Panther Mastery
192|1434|35.6|10.6||||191||Panther Mastery
193|1434|35.6|10.6||||192||Panther Mastery
194|1434|35.7|10.8||||583||Raptor Mastery
195|1434|35.7|10.8||||194||Raptor Mastery
196|1434|35.7|10.8||||195||Raptor Mastery
197|1434|35.7|10.8||||196||Raptor Mastery
198|1434|26.9|77.2|A|||||Supplies to Private Thorsen
199|1432|56.1|13.3|A|||250||A Dark Threat Looms
200|1434|38|3|A|||215||Bookie Herod
201|1434|26.9|77.2||||||Investigate the Camp
202|1434|38|3|A|||574||Colonel Kurzen
203|1434|38|3.3|A|||||The Second Rebellion
204|1434|38|3.3|A|||||Bad Medicine
205|1434|37.8|3.6|A|||207||Troll Witchery
206|1434|37.8|3.6|A|||202 205||Mai'Zoth
207|1434|37.8|3.6|A|||203 204||Kurzen's Mystery
208|1434|35.7|10.8||||193 197 188||Big Game Hunter
209|1434|27|77.1||||189||Skullsplitter Tusks
210|1434|37.7|3.3|A|||||Krazek's Cookery
211|1422|42.7|84|A|||5097||Alas, Andorhal
212|1453|51.8|93.7|A|||||A Meal Served Cold
213|1434|27|77.1||||||Hostile Takeover
214|1436|56.7|47.4|A|||153 155||Red Silk Bandanas
215|1434|38|3.5|A|||||Jungle Secrets
216|1440|11.8|34.4|H|||||Between a Rock and a Thistlefur
217|1432|23.2|73.8|A|||263 267||In Defense of the King's Lands
218|1426|25|75.8|A|||182||The Stolen Journal
219|1433|23.4|12.6|A|||||Missing In Action
220|1413|43.4|77.4|H|7|2 6 8 96|1534||Call of Water
221|1431|75.3|48|A|||173||Worgen in the Woods
222|1431|75.3|48|A|||221||Worgen in the Woods
223|1431|75.3|48|A|||222||Worgen in the Woods
224|1432|22.1|73.2|A|||||In Defense of the King's Lands
225|1431|17.7|29.2|A|||||The Weathered Grave
226|1431|7.7|33.4|A|||||Wolves at Our Heels
227|1431|72.6|47.7|A|||225||Morgan Ladimore
228|1431|73.6|46.9|A|||227||Mor'Ladim
229|1431|73.6|46.9|A|||228||The Daughter Who Lived
230|1431|49.9|77.7|A|||95||Sven's Camp
231|1431|73.6|46.8|A|||229||A Daughter's Love
232|1458|50|68.4|H|||||Errand for Apothecary Zinge
233|1426|29.9|71.2|A|||179||Coldridge Valley Mail Delivery
234|1426|22.6|71.4|A|||233||Coldridge Valley Mail Delivery
235|1454|49.4|62.7|H|||||The Ashenvale Hunt
237|1432|23.4|76.2|A|||224||In Defense of the King's Lands
238|1458|58.2|55.2|H|||232||Errand for Apothecary Zinge
239|1429|42.1|65.9|A|||76||Westbrook Garrison Needs Help!
240|1431|73.8|43.5|A|||93||Return to Jitters
243|1458|50.1|68|H|||238||Into the Field
244|1433|10.4|71.4|A|||||Encroaching Gnolls
245|1431|45.1|67|A|||||Eight-Legged Menaces
246|1433|25.6|60|A|||244||Assessing the Threat
247|1440|73.6|61.4|H|||24 2 23||The Hunt Completed
248|1433|79.2|46.7|A|||94||Looking Further
249|1429|65.2|69.7|A|||248||Morganth
250|1432|46|13.6|A|||||A Dark Threat Looms
251|1431|71.9|46.5|A|||160||Translate Abercrombie's Note
252|1431|72.6|47.7|A|||401||Translation to Ello
253|1431|71.9|46.5|A|||252||Bride of the Embalmer
255|1432|34.6|44.5|A|||||Mercenaries
256|1432|37.2|46.4|A|||||WANTED: Chok'sul
257|1432|83.4|65.2|A|||||A Hunter's Boast
258|1432|83.4|65.2|A|||257||A Hunter's Challenge
261|1443|66.4|7.8|A|||||Down the Scarlet Path
262|1431|7.8|34|A|||230||The Shadowy Figure
263|1432|23.4|74.6|A|||237||In Defense of the King's Lands
264|1456|28.2|25.3|H|||||Until Death Do Us Part
265|1431|75.8|45.3|A|||262||The Shadowy Search Continues
266|1431|72.6|46.9|A|||265||Inquire at the Inn
267|1432|23.3|73.8|A|||||The Trogg Threat
268|1431|18.2|56.3|A|||453||Return to Sven
269|1431|7.8|34|A|||323||Seeking Wisdom
270|1453|50|46|A|||269||The Doomed Fleet
271|1432|81.8|64.2|A|||258||Vyrin's Revenge
272|1450|36.5|40.1|A|11|4|||Trial of the Sea Lion
273|1432|37.2|47.4|A|||302||Resupplying the Excavation
274|1437|50|18.2|A|||161||A Dark Threat Looms
275|1437|56.3|40.4|A|||277||Blisters on The Land
276|1437|56.3|40.4|A|||||Tramping Paws
277|1437|56.3|40.4|A|||276||Fire Taboo
278|1432|46|13.6|A|||274||A Dark Threat Looms
279|1437|8.3|58.5|A|||||Claws from the Deep
280|1432|46|13.6|A|||278||A Dark Threat Looms
281|1437|8.4|58.6|A|||279||Reclaiming Goods
282|1426|25|75.8|A|||218||Senir's Observations
283|1432|50.6|14.4|A|||280||A Dark Threat Looms
284|1437|13.5|41.4|A|||281||The Search Continues
285|1437|13.6|38.2|A|||284||Search More Hovels
286|1437|14|34.8|A|||285||Return the Statuette
287|1426|46.6|53.8|A|||||Frostmane Hold
288|1437|10.9|59.6|A|||||The Third Fleet
289|1437|10.9|59.6|A|||288||The Cursed Crew
290|1437|10.9|59.6|A|||289||Lifting the Curse
291|1426|46.6|53.8|A|||287||The Reports
292|1437|14.5|24|A|||290||The Eye of Paleth
293|1437|10.6|60.5|A|||292||Cleansing the Eye
294|1437|38|51.2|A|||||Ormer's Revenge
295|1437|38|51.2|A|||294||Ormer's Revenge
296|1437|38|51.2|A|||295||Ormer's Revenge
297|1432|64.9|66.7|A|||||Gathering Idols
298|1432|65.9|65.6|A|||||Excavation Progress Report
299|1437|38.8|52.2|A|||||Uncovering the Past
301|1432|37.2|47.4|A|||298||Report to Ironforge
302|1455|74.4|12|A|||301||Powder to Ironband
303|1437|49.7|18.3|A|||||The Dark Iron War
304|1437|49.8|18.3|A|||||A Grim Task
305|1437|11.5|52.2|A|||||In Search of The Excavation Team
306|1437|38.8|52.2|A|||305||In Search of The Excavation Team
307|1432|24.7|18.3|A|||||Filthy Paws
309|1432|52.2|69.4|A|||454||Protecting the Shipment
310|1426|30.2|45.6|A|||||Bitter Rivals
311|1426|47.7|52.7|A|||310||Return to Marleth
312|1426|34.6|51.6|A|||||Tundra MacGrann's Stolen Stash
313|1426|49.6|48.6|A|||||The Grizzled Den
314|1426|63|49.8|A|||||Protecting the Herd
315|1426|30.2|45.8|A|||||The Perfect Stout
317|1426|49.4|48.4|A|||||Stocking Jetsteam
318|1426|49.4|48.4|A|||317||Evershine
319|1426|30.2|45.8|A|||318||A Favor for Evershine
320|1426|30.2|45.8|A|||319||Return to Bellowfiz
321|1437|10.6|60.5|A|||270||Lightforge Iron
322|1437|10.6|60.5|A|||526 324||Blessed Arm
323|1431|7.8|34|A|||268||Proving Your Worth
324|1437|12.1|64.1|A|||321||The Lost Ingots
325|1453|59.7|33.8|A|||322||Armed and Ready
328|1434|43.7|9.4|A|||200||The Hidden Key
329|1434|32.2|27.8|A|||328||The Spy Revealed!
330|1434|38|3|A|||329||Patrol Schedules
331|1434|37.7|3.4|A|||330||Report to Doren
332|1453|63.8|73.6|A|||||Wine Shop Advert
333|1453|62.3|67.9|A|||||Harlan Needs a Resupply
334|1453|58.1|67.5|A|||333||Package for Thurman
335|1453|40.1|85.3|A|||||A Noble Brew
336|1453|40.1|85.3|A|||335||A Noble Brew
337||||A|||||An Old History Book
338|1434|35.7|10.5||||583||The Green Hills of Stranglethorn
339|1434|35.7|10.5||||||Chapter I
340|1434|35.7|10.5||||||Chapter II
341|1434|35.7|10.5||||||Chapter III
342|1434|35.7|10.5||||||Chapter IV
343|1453|55|54.2|A|||||Speaking of Fortitude
344|1453|77.1|30.2|A|||343||Brother Paxton
345|1429|49.6|40.4|A|||344||Ink Supplies
346|1429|49.6|40.4|A|||347||Return to Kristoff
347|1433|27|48.6|A|||345||Rethban Ore
348|1434|27.6|76.7||||||Stranglethorn Fever
350|1453|78.3|70.7|A|||393||Look to an Old Friend
351|||||||||Find OOX-17/TN!
353|1453|59.7|33.8|A|||||Stormpike's Delivery
354|1420|61.7|52.3|H|||||Deaths in the Family
355|1420|61.7|52.3|H|||354||Speak with Sevren
356|1420|65.4|60.2|H|||||Rear Guard Patrol
357|1458|84.2|17.4|H|||405||The Lich's Identity
358|1420|61.2|50.8|H|||||Graverobbers
359|1420|61.2|50.8|H|||358||Forsaken Duties
360|1420|65.4|60.2|H|||359||Return to the Magistrate
361|1420|61.6|52.6|H|||||A Letter Undelivered
362|1420|61.7|52.3|H|||||The Haunted Mills
363|1420|30.2|71.6|H||5|||Rude Awakening
364|1420|30.8|66.2|H|||||The Mindless Ones
365|1420|40.9|54.2|H|||||Fields of Grief
366|1458|84.2|17.4|H|||357||Return the Book
367|1420|59.5|52.4|H|||||A New Plague
368|1420|59.5|52.4|H|||367||A New Plague
369|1420|59.5|52.4|H|||368||A New Plague
370|1420|60.6|51.8|H|||427||At War With The Scarlet Crusade
371|1420|60.6|51.8|H|||370||At War With The Scarlet Crusade
372|1420|60.6|51.8|H|||371||At War With The Scarlet Crusade
373|1436|42.5|71.7|A|||||The Unsent Letter
374|1420|60.8|52|H|||427||Proof of Demise
375|1420|61.9|52.7|H|||||The Chill of Death
376|1420|30.9|66.1|H|||||The Damned
377|1431|72|46.8|A|||||Crime and Punishment
378|1437|49.8|18.2|A|||303||The Fury Runs Deep
379|1446|52.4|28.4|H|||243||Slake That Thirst
380|1420|32.2|66|H|||376||Night Web's Hollow
381|1420|32.2|66|H|||380||The Scarlet Crusade
382|1420|32.2|66|H|||381||The Red Messenger
383|1420|32.2|66|H|||382||Vital Intelligence
384|1426|46.8|52.4|A|||||Beer Basted Boar Ribs
385|1432|81.8|61.8|A|||||Crocolisk Hunting
386|1433|21.2|46.6|A|||||What Comes Around...
387|1453|51.6|69.4|A|||||Quell The Uprising
388|1453|76.6|60.4|A|||||The Color of Blood
389|1453|57.7|47.9|A|||373||Bazil Thredd
391|1453|51.6|69.4|A|||389||The Stockade Riots
392|1453|51.6|69.4|A|||391||The Curious Visitor
393|1453|57.7|47.9|A|||392||Shadow of the Past
394|1453|66|74.1|A|||434||The Head of the Beast
395|1453|78.3|70.7|A|||394||Brotherhood's End
396|1453|57.7|47.9|A|||395||An Audience with the King
397|1453|40.1|85.3|A|9||336||You Have Served Us Well
398|1420|60.7|51.5|H|||||Wanted: Maggot Eye
399|1453|57.7|47.9|A|||||Humble Beginnings
400|1426|46|51.6|A|||||Tools for Steelgrill
401|1431|72.6|47.7|A|||251||Wait for Sirra to Finish
404|1420|58.2|51.5|H|||||A Putrid Task
405|1420|61.2|50.8|H|||358||The Prodigal Lich
407|1420|59.5|52.4|H|||365||Fields of Grief
408|1420|61.2|50.8|H|||355||The Family Crypt
409|1420|68.2|42|H|||366||Proving Allegiance
411|1420|68.2|42|H|||409||The Prodigal Lich Returns
412|1426|45.8|49.2|A|||||Operation Recombobulation
413|1426|30.2|45.8|A|||315||Shimmer Stout
414|1426|86.2|48.8|A|||413||Stout to Kadrell
416|1432|33.6|48.6|A|||||Rat Catching
417|1426|79.7|36.2|A|||419||A Pilot's Revenge
418|1432|34.8|49.3|A|||||Thelsamar Blood Sausages
419|1426|83.8|39.2|A|||||The Lost Pilot
420|1426|33.4|71.8|A|||||Senir's Observations
421|1421|44.2|39.8|H|||||Prove Your Worth
422|1421|44.2|39.8|H|||421||Arugal's Folly
423|1421|44.2|39.8|H|||422||Arugal's Folly
424|1421|44.2|39.8|H|||423||Arugal's Folly
425|1421|53.4|13.4|H|||91921||Ivar the Foul
426|1420|58.2|51.5|H|||404||The Mills Overrun
427|1420|60.6|51.8|H|||||At War With The Scarlet Crusade
428|1421|43.4|40.8|H|||||Lost Deathstalkers
429|1421|53.4|13.4|H|||||Wild Hearts
430|1421|43.4|40.8|H|||429||Return to Quinn
432|1426|69|56.2|A|||||Those Blasted Troggs!
433|1426|68.6|56|A|||||The Public Servant
434|1453|73.2|35.7|A|||2746||The Attack!
435|1421|56.2|9.2|H|||||Escorting Erland
436|1432|37.2|47.4|A|||||Ironband's Excavation
437|1421|43.4|40.8|H|||||The Dead Fields
438|1421|43.4|40.8|H|||437||The Decrepit Ferry
439|1421|58.4|34.9|H|||438||Rot Hide Clues
440|1421|43.4|40.8|H|||439||The Engraved Ring
441|1420|61.2|50.8|H|||440||Raleigh and the Undercity
442|1421|43.4|40.8|H|||448||Assault on Fenris Isle
443|1421|43.4|40.8|H|||439||Rot Hide Ichor
444|1421|43.4|40.8|H|||443||Rot Hide Origins
445|1420|59.5|52.4|H|||||Delivery to Silverpine Forest
446|1458|84.2|17.4|H|||444||Thule Ravenclaw
447|1421|43.4|40.8|H|||||A Recipe For Death
448|1421|43.4|40.8|H|||446||Report to Hadrec
449|1421|53.4|13.4|H|||435||The Deathstalkers' Report
450|1458|48.6|69.4|H|||447||A Recipe For Death
451|1421|43.4|40.8|H|||450||A Recipe For Death
452|1421|46.4|74.2|H|||||Pyrewood Ambush
453|1431|73.8|44.4|A|||266||Finding the Shadowy Figure
454|1432|52.2|69.2|A|||273||After the Ambush
455|1432|25.5|10.5|A|||||The Algaz Gauntlet
456|1438|58.6|44.2|A|||||The Balance of Nature
457|1438|58.6|44.2|A|||456||The Balance of Nature
458|1438|59.8|42.4|A|||||The Woodland Protector
459|1438|57.8|45|A|||458||The Woodland Protector
460|1421|65.2|32.8|H|||||Resting in Pieces
461|1421|67.8|24.8|H|||460||The Hidden Niche
463|1437|10.9|59.6|A|||||The Greenwarden
464|1437|9.8|57.4|A|||||War Banners
465|1437|9.8|57.4|A|||464||Nek'rosh's Gambit
466|1426|49.6|48.4|A|||||Search for Incendicite
467|1432|34.8|47|A|||||Stonegear's Search
468|1432|33.6|49|A|||||Report to Mountaineer Rockgar
469|1437|49.8|39.4|A|||||Daily Delivery
470|1437|11.8|58|A|||||Digging Through the Ooze
471|1437|8.5|55.7|A|||484||Apprentice's Duties
472|1437|10.8|55.9|A|||||Fall of Dun Modr
473|1437|10.1|56.9|A|||455||Report to Captain Stoutfist
474|1437|47.5|46.9|A|||465||Defeat Nek'rosh
475|1438|56|57.4|A|||||A Troubling Breeze
476|1438|66.2|58.6|A|||475||Gnarlpine Corruption
477|1421|44|41|H|||||Border Crossings
478|1421|49.9|60.4|H|||477||Maps and Runes
479|1421|44|41|H|||482||Ambermill Investigations
480|1421|44|41|H|||479||The Weaver
481|1421|44|41|H|||478||Dalar's Analysis
482|1421|44.2|39.8|H|||481||Dalaran's Intentions
483|1438|56|57.4|A|||476||The Relics of Wakening
484|1437|8.5|55.7|A|||||Young Crocolisk Skins
485|||||||||Find OOX-09/HL!
486|1438|56|57.4|A|||483||Ursal the Mauler
487|1438|52.7|57|A|||||The Road to Darnassus
488|1438|60.4|56.2|A|||||Zenn's Bidding
489|1438|56.1|57.7|A|||488||Seek Redemption!
490|1438|40.4|50.7|A|||||Bounty: Gnarlpine Furbolg
491|1421|65.3|24.8|H|||461||Wand to Bethor
492|1420|59.5|52.4|H|||369||A New Plague
493|1421|43.4|40.8|H|||||Journey to Hillsbrad Foothills
494|1424|20.8|47.4|H|||||Time To Strike
495|1458|57.6|93.8|H|||||The Crown of Will
496|1424|61.5|19.1|H|||||Elixir of Suffering
498|1424|63.2|20.7|H|||||The Rescue
499|1424|61.5|19.1|H|||496||Elixir of Suffering
500|1424|49.6|58.6|A|||||Crushridge Bounty
501|1424|61.5|19.1|H|||499||Elixir of Pain
502|1424|61.5|19.1|H|||501||Elixir of Pain
503|1424|63.2|20.7|H|||533||Gol'dir
504|1424|49.6|58.6|A|||500||Crushridge Warmongers
505|1424|48.2|59.4|A|||||Syndicate Assassins
506|1416|60|43.7|H|||503||Blackmoore's Legacy
507|1424|63.2|20.7|H|||506||Lord Aliden Perenolde
508|1416|39.3|14.3|H|||507||Taretha's Gift
509|1424|61.5|19.1|H|||502||Elixir of Agony
510|1416|58.3|68|A|||||Foreboding Plans
511|1416|58.3|68|A|||||Encrypted Letter
512|1424|48.2|59.4|A|||510||Noble Deaths
513|1424|61.5|19.1|H|||509||Elixir of Agony
514|1424|50.4|57|A|||511||Letter to Stormpike
515|1458|48.9|69.2|H|||513||Elixir of Agony
516|1421|44|41|H|||||Beren's Peril
517|1424|61.5|19.1|H|||515||Elixir of Agony
518|1424|62.6|20.6|H|||||The Crown of Will
519|1424|62.6|20.6|H|||518||The Crown of Will
520|1424|62.6|20.6|H|||519||The Crown of Will
521|1424|62.6|20.6|H|||520||The Crown of Will
522||||A|||||Assassin's Contract
523|1424|48.2|59.4|A|||522||Baron's Demise
524|1424|61.5|19.1|H|||517||Elixir of Agony
525|1455|74.4|12|A|||514||Further Mysteries
526|1437|10.6|60.6|A|||324||Lightforge Ingots
527|1424|62.3|20.3|H|||||Battle of Hillsbrad
528|1424|62.3|20.3|H|||527||Battle of Hillsbrad
529|1424|62.3|20.3|H|||528||Battle of Hillsbrad
530|1458|62|43|H|||441||A Husband's Revenge
531|1432|83.4|65.2|A|||271||Vyrin's Revenge
532|1424|62.3|20.3|H|||529||Battle of Hillsbrad
533|1424|63.2|20.7|H|||498||Infiltration
535|1416|57.1|69.5|H|||||Valik
536|1424|51.4|58.4|A|||||Down the Coast
537|1424|48.2|59.4|A|||525||Dark Council
538|1453|77.1|30.2|A|||337||Southshore
539|1424|62.3|20.3|H|||532||Battle of Hillsbrad
540|1424|50.6|57.1|A|||538||Preserving Knowledge
541|1424|62.3|20.3|H|||539||Battle of Hillsbrad
542|1424|50.6|57.1|A|||540||Return to Milton
543|1453|76.9|47.8|A|||||The Perenolde Tiara
544|1424|61.6|20.9|H|||||Prison Break In
545|1424|61.6|20.9|H|||544||Dalaran Patrols
546|1424|62.1|19.7|H|||527||Souvenirs of Death
547|1424|62.7|20.2|H|||||Humbert's Sword
549|1424|62.6|20.8|H|||||WANTED: Syndicate Personnel
550|1424|62.3|20.3|H|||541||Battle of Hillsbrad
551|1416|39.2|14.8|A|||||The Ensorcelled Parchment
552|1424|63.9|19.7|H|||||Helcular's Revenge
553|1424|63.9|19.7|H|||552||Helcular's Revenge
554|1424|50.4|57|A|||551||Stormpike's Deciphering
555|1424|51.9|58.7|A|||||Soothing Turtle Bisque
556|1424|61.5|20.9|H|||||Stone Tokens
557|1424|61.5|20.9|H|||556||Bracers of Binding
559|1424|51.4|58.4|A|||536||Farren's Proof
560|1424|51.4|58.4|A|||559||Farren's Proof
561|1424|49.5|58.6|A|||560||Farren's Proof
562|1424|51.4|58.4|A|||561||Stormwind Ho!
563|1424|51.4|58.4|A|||562||Reassignment
564|1424|52.4|56|A|||||Costly Menace
565|1424|49.4|55.5|A|||||Bartolo's Yeti Fur Cloak
566|1424|62.6|20.8|H|||549||WANTED: Baron Vardus
567|1424|62.6|19.7|H|||||Dangerous!
568|1434|32.2|28.8|H|||||The Defense of Grom'gol
569|1434|32.2|28.8|H|||568||The Defense of Grom'gol
570|1434|32|29.2|H|||||Mok'thardin's Enchantment
571|1434|32|29.2|H|||572||Mok'thardin's Enchantment
572|1434|32|29.2|H|||570||Mok'thardin's Enchantment
573|1434|32|29.2|H|||571||Mok'thardin's Enchantment
574|1434|38|3.3|A|||204 203||Special Forces
575|1434|28.3|77.6||||||Supply and Demand
576|1434|28.6|75.9||||595||Keep An Eye Out
577|1434|28.2|77.6||||575||Some Assembly Required
578|1434|27.2|76.9|A|||616||The Stone of the Tides
580|1434|27.1|77.5||||||Whiskey Slim's Lost Grog
581|1434|32.2|27.8|H|||||Hunt for Yenniku
582|1434|32.2|27.8|H|||581||Headhunting
583|1434|35.7|10.5||||||Welcome to the Jungle
584|1434|32.2|27.8|H|||582||Bloodscalp Clan Heads
585|1434|32.2|27.7|H|||584||Speaking with Nezzliok
586|1434|32.2|27.7|H|||584||Speaking with Gan'zulah
587|1434|26.9|77.3||||597||Up to Snuff
588|1434|32.2|27.7|H|||586 585||The Fate of Yenniku
589|1434|32.2|27.8|H|||588||The Singing Crystals
590|1420|38.2|56.6|H|||8||A Rogue's Deal
591|1434|32.2|27.8|H|||589||The Mind's Eye
592|1434|32.2|27.8|H|||591||Saving Yenniku
594|||||||||Message in a Bottle
595|1434|28.1|76.2||||||The Bloodsail Buccaneers
596|1434|32.2|27.8|H|||||Bloody Bone Necklaces
597|1434|27.3|69.5||||595||The Bloodsail Buccaneers
598|1434|32.2|27.8|H|||596 629||Split Bone Necklace
599|1434|28.1|76.2||||597||The Bloodsail Buccaneers
600|1434|27.1|77.2||||605||Venture Company Mining
601|1434|27.2|76.9|A|||578||Water Elementals
602|1434|27.2|76.8|A|||601||Magical Analysis
603|1416|14.2|59.8|A|||602||Ansirem's Key
604|1434|27.2|77||||599||The Bloodsail Buccaneers
605|1434|27.1|77.2||||||Singing Blue Shards
606|1434|27.8|77.1||||||Scaring Shaky
607|1434|26.9|73.6||||606||Return to MacKinley
608|1434|27.2|77||||604||The Bloodsail Buccaneers
609|1434|27.8|77.1||||607||Voodoo Dues
610|1434|27.3|77.5|A|||603||"Pretty Boy" Duncan
611|1434|27.3|77.5|A|||610||The Curse of the Tides
613|1434|27.8|77.1||||609||Cracking Maury's Foot
615|||||||||The Captain's Cutlass
616|1434|26.9|77.2|A|||||The Haunted Isle
617|1434|27.4|76.8||||||Akiris by the Bundle
620|||||||||The Monogrammed Sash
621|1434|27.1|77.2||||||Zanzil's Secret
622|1434|26.9|77.2|A|||627||Return to Corporal Kaleb
623|1434|27.4|76.8|A|||617||Akiris by the Bundle
624|1434|29.5|89.3||||||Cortello's Riddle
625|1435|22.8|48.1||||624||Cortello's Riddle
626|1445|31.1|66.1||||625||Cortello's Riddle
627|1434|26.9|77.2|A|||210||Favor for Krazek
628|1434|28.2|77.6||||577||Excelsior
629|1434|32.2|27.8|H|||||The Vile Reef
630|1434|38.4|80.6||||594||Message in a Bottle
631|1437|49.9|18.2|A|||||The Thandol Span
632|1437|51.3|8|A|||631||The Thandol Span
633|1437|49.9|18.2|A|||632||The Thandol Span
634|1437|49.9|18.2|A|||633||Plea To The Alliance
635|||||||||Crystal in the Mountains
637|1417|44.3|92.9|A|||||Sully Balloo's Letter
638|1434|32.2|27.8|H|||||Trollbane
639|1417|73.8|33.8|H|||||Sigil of Strom
640|1417|73.8|33.8|H|||639||The Broken Sigil
641|1417|74.6|36.4|H|||640||Sigil of Thoradin
642|1417|62.5|33.8||||||The Princess Trapped
643|1417|73.8|33.8|H|||641||Sigil of Arathor
644|1417|73.8|33.8|H|||643||Sigil of Trollbane
645|1417|73.8|33.8|H|||644||Trol'kalar
646|1417|28.9|59.6|H|||645||Trol'kalar
647|1417|43.2|92.6|A|||||MacKreel's Moonshine
648|1446|60.2|64.6||||351||Rescue OOX-17/TN!
649|1454|59.4|36.8|H|||||Ripple Recovery
650|1454|59.4|36.8|H|||649||Ripple Recovery
651|1417|84.3|30.9||||642||Stones of Binding
652|1417|36.2|57.5||||651||Breaking the Keystone
653|1417|36.1|57.9|A|||652||Myzrael's Allies
654|1446|52.4|28.4|H|||379||Tanaris Field Sampling
655|1417|72.6|34|H|||||Hammerfall
656|1418|51.4|76.8||||692||Summoning the Princess
657|1417|60.2|53.8|A|||658||Hints of a New Plague?
658|1417|60.2|53.8|A|||659||Hints of a New Plague?
659|1424|50.3|59|A|||||Hints of a New Plague?
660|1417|60.2|53.8|A|||657||Hints of a New Plague?
661|1417|60.2|53.8|A|||660||Hints of a New Plague?
662|1417|32.6|81.4||||663||Deep Sea Salvage
663|1417|31.6|82.6||||||Land Ho!
664|1417|33.8|80.8||||||Drowned Sorrows
665|1417|33.8|80.6||||||Sunken Treasure
666|1417|33.8|80.4||||665||Sunken Treasure
667|1417|32.2|81.6||||670||Death From Below
668|1417|33.8|80.4||||666||Sunken Treasure
669|1417|32.2|81.4||||668||Sunken Treasure
670|1434|27.2|77||||669||Sunken Treasure
671|1417|74.6|36.4|H|||||Foul Magics
672|1417|74.6|36.4|H|||655||Raising Spirits
673|1417|74.6|36.4|H|||671||Foul Magics
674|1417|74.6|36.4|H|||672||Raising Spirits
675|1417|72.6|34|H|||674||Raising Spirits
676|1424|61.9|19.6|H|||||The Hammer May Fall
677|1417|74.2|33.9|H|||676||Call to Arms
678|1417|74.2|33.9|H|||677||Call to Arms
679|1417|74.2|33.9|H|||678||Call to Arms
680|1417|74|33.2|H|||678||The Real Threat
681|1417|45.9|47.5|A|||||Northfold Manor
682|1417|45.9|47.5|A|||681||Stromgarde Badges
683|1455|63.5|67.2|A|||637||Sara Balloo's Plea
684|1417|46|47.7|A|||||Wanted! Marez Cowl
685|1417|46|47.7|A|||||Wanted! Otto and Falconcrest
686|1455|39.4|55.8|A|||683||A King's Tribute
687|1455|50.8|5.6||||653 688||Theldurin the Lost
688|1417|36.1|57.9|H|||652||Myzrael's Allies
689|1455|38.6|87|A|||686||A King's Tribute
690|1453|50.6|87.6|A|||||Malin's Request
691|1417|46.2|47.8|A|||||Worth Its Weight in Gold
692|1418|51.4|76.9||||687||The Lost Fragments
693|1417|46.6|47|A|||691||Wand over Fist
694|1417|46.6|47|A|||693||Trelane's Defenses
695|1417|46.2|47.8|A|||694||An Apprentice's Enchantment
696|1417|46.6|47|A|||695||Attack on the Tower
697|1417|46.6|47|A|||696||Malin's Request
698|1435|44.8|57.2|H|||||Lack of Surplus
699|1435|81.4|80.8|H|||698||Lack of Surplus
700|1455|38.6|87|A|||689||A King's Tribute
701|1417|74.6|36.4|H|||675||Guile of the Raptor
702|1417|74.6|36.4|H|||701||Guile of the Raptor
703|1418|42.4|52.9||||||Barbecued Buzzard Wings
704|1432|65.9|65.6|A|||739||Agmond's Fate
705|1418|42.4|52.9||||||Pearl Diving
706|1418|53.8|43.4|A|||||Fiery Blaze Enchantments
707|1455|74.6|11.7|A|||||Ironband Wants You!
709|1418|51.4|76.9||||||Solution to Doom
710|1418|25.8|45||||||Study of the Elements: Rock
711|1418|25.8|45||||710||Study of the Elements: Rock
712|1418|25.8|45||||711||Study of the Elements: Rock
713|1418|26|44.9||||||Coolant Heads Prevail
714|1418|26|44.9||||713||Gyro... What?
715|1418|25.8|44.2||||714 712||Liquid Stone
716|1418|25.8|44.4||||712||Stone Is Better than Cloth
717|1418|61.8|54.2|A|||732||Tremors of the Earth
718|1418|53.8|43.3|A|||||Mirages
719|1418|53.4|43.2|A|||||A Dwarf and His Tools
720|1418|53|34.1|A|||||A Sign of Hope
721|1418|53.4|43.4|A|||720||A Sign of Hope
722|1418|37.9|10.5|A|||721||Amulet of Secrets
723|1418|37.9|10.5|A|||722||Prospect of Faith
724|1418|53.4|43.2|A|||723||Prospect of Faith
725|1455|77.5|11.8|A|||724||Passing Word of a Threat
726|1455|77.3|9.7|A|||725||Passing Word of a Threat
727|1418|51.4|76.9|A|||709||To Ironforge for Yagyin's Digest
728|1418|51.4|76.9|H|||709||To the Undercity for Yagyin's Digest
729|1439|37.4|41.8|A|||||The Absent Minded Prospector
730|1457|31.2|84.2|A|||||Trouble In Darkshore?
731|1439|35.7|83.7|A|||729||The Absent Minded Prospector
732|1418|61.8|54.2|A|||718||Tremors of the Earth
733|1418|53.8|43.3|A|||718||Scrounging
734|1418|25.8|45||||714 712||This Is Going to Be Hard
735|1455|50.8|5.6|A|||727||The Star, the Hand and the Heart
736|1458|53.7|54.5|H|||728||The Star, the Hand and the Heart
737|1455|50.8|5.6||||735 736||Forbidden Knowledge
738|1432|65.9|65.6|A|||||Find Agmond
739|1418|50.9|62.4|A|||738||Murdaloc
741|1439|37.4|41.8|A|||731||The Absent Minded Prospector
742|1456|41.4|54.2|H|||||The Ashenvale Hunt
743|1412|46.6|64.9|H|||||Dangers of the Windfury
744|1456|37.6|59.8|H|||||Preparation for Ceremony
745|1412|46.7|63.4|H|||||Sharing the Land
746|1412|46.7|63.4|H|||||Dwarven Digging
747|1412|44.5|77.5|H|||||The Hunt Begins
748|1412|47.5|63.6|H||6|||Poison Water
749|1412|52.4|63.6|H|||||The Ravaged Caravan
750|1412|44.5|77.5|H|||747||The Hunt Continues
751|1412|51.9|53.4|H|||749||The Ravaged Caravan
752|1412|43.9|76.6|H|||||A Humble Task
753|1412|48.7|80.8|H|||752||A Humble Task
754|1412|47.5|63.6|H||6|748||Winterhoof Cleansing
755|1412|43.9|76.7|H|||753||Rites of the Earthmother
756|1412|47.5|63.6|H||6|754||Thunderhorn Totem
757|1412|42.6|90|H|||755||Rite of Strength
758|1412|47.5|63.6|H||6|756||Thunderhorn Cleansing
759|1412|47.5|63.6|H||6|758||Wildmane Totem
760|1412|47.5|63.6|H||6|759||Wildmane Cleansing
761|1412|47.7|62.7|H|||||Swoop Hunting
762|1455|77.5|11.8|A|||726||An Ambassador of Evil
763|1412|43.9|76.7|H|||757||Rites of the Earthmother
764|1412|52.4|63.6|H|||751||The Venture Co.
765|1412|52.4|63.6|H|||751||Supervisor Fizsprocket
766|1412|46.2|60.7|H|||||Mazzranache
767|1412|46.7|63.4|H|||763||Rite of Vision
768|1456|44|44.6|H|||||Gathering Leather
769|1456|44|44.6|H|||768||Kodo Hide Bag
770||||H|||||The Demon Scarred Cloak
771|1412|46.9|61.2|H|||767||Rite of Vision
772|1412|46.9|61.2|H|||771||Rite of Vision
773|1412|34.4|43.2|H|||772||Rite of Wisdom
775|1412|58.3|30.7|H|||773||Journey into Thunder Bluff
776|1456|59.8|51.6|H|||775||Rites of the Earthmother
777|1418|25.8|44.4||||734||This Is Going to Be Hard
778|1418|25.8|45||||777||This Is Going to Be Hard
780|1412|44.5|77.5|H|||750||The Battleboars
781|1412|59.9|82.1|H|||||Attack on Camp Narache
782|1418|2.8|45.8|H|||||Broken Alliances
783|1429|48.1|42.9|A|||||A Threat Within
784|1411|52|43.4|H|||||Vanquish the Betrayers
786|1411|54.2|73.2|H|||785||Thwarting Kolkar Aggression
788|1411|42|68.4|H|||||Cutting Teeth
789|1411|42|68.4|H|||788||Sting of the Scorpid
790|1411|40.6|62.6|H|||||Sarkoth
791|1411|49.8|40.4|H|||||Carry Your Weight
792|1411|42.9|69.1|H|1 2 3 4 5 7 8 11||||Vile Familiars
793|1418|2.8|45.8|H|||782||Broken Alliances
794|1411|42.8|69|H|||792 1499||Burning Blade Medallion
804|1411|40.6|62.6|H|||790||Sarkoth
805|1411|42.8|69|H|||794||Report to Sen'jin Village
806|1411|52.2|43.2|H|||823||Dark Storms
808|1411|56|74.6|H|||805||Minshina's Skull
809|1454|49.6|50.4|H|||829||Ak'Zeloth
812|1411|41.5|18.6|H|||||Need for a Cure
815|1411|51.1|42.5|H|||||Break a Few Eggs
816|1411|43.1|30.2|H|||||Lost But Not Forgotten
817|1411|56|73.9|H|||||Practical Prey
818|1411|55.8|74.4|H|||||A Solvent Spirit
819|1413|37.9|16.1|H|||||Chen's Empty Keg
821|1413|62.3|38.4|H|||819||Chen's Empty Keg
823|1411|56|74.6|H|||805||Report to Orgnil
824|1440|73.6|60|H|||1918||Je'neu of the Earthen Ring
825|1411|52|43.4|H|||784||From The Wreckage....
826|1411|56|74.6|H|||805||Zalazane
827|1411|56.4|20|H|||828||Skull Rock
828|1411|52.2|43.2|H|||806||Margoz
829|1411|56.4|20|H|||827||Neeru Fireblade
830||||H|||||The Admiral's Orders
831|1411|52|43.4|H|||830||The Admiral's Orders
832||||H|||||Burning Shadows
833|1412|57|34.6|H|||||A Sacred Burial
834|1411|46.4|23||||||Winds in the Desert
835|1411|46.4|23||||834||Securing the Lines
836|1425|49.4|37.6||||485||Rescue OOX-09/HL!
837|1411|52|43.4|H|||||Encroachment
838|1420|83.1|68.9|H|||5098||Scholomance
840|1411|50.8|43.5|H|||||Conscript of the Horde
842|1413|62.3|19.4|H|||||Crossroads Conscription
843|1413|46.1|76.4|H|||||Gann's Reclamation
844|1413|52.2|31|H|||||Plainstrider Menace
845|1413|52.2|31|H|||844||The Zhevra
846|1413|46.1|76.4|H|||843||Revenge of Gann
847|1417|72.6|34|H|||702||Guile of the Raptor
848|1413|51.4|30.2|H|||||Fungal Spores
849|1413|46.1|76.4|H|||846||Revenge of Gann
850|1413|45.3|28.4|H|||||Kolkar Leaders
851|1413|45.3|28.4|H|||850||Verog the Dervish
852|1413|45.3|28.4|H|||851||Hezrul Bloodmark
853|1413|51.4|30.1|H|||848||Apothecary Zamah
854|1413|44.8|58.6|H||6|||Journey to the Crossroads
855|1413|45.3|28.4|H|||||Centaur Bracers
857|1413|49|86.3|H|||||The Tear of the Moons
858|1413|56.5|7.5||||||Ignition
860|1456|61.5|80.9|H|||861||Sergra Darkthorn
861|1412|46.1|63.4|H|||||The Hunter's Way
862|1413|55.3|31.8|H|||||Dig Rat Stew
863|1413|56.5|7.5||||858||The Escape
864|1446|52.4|28.4|H|||654||Return to Apothecary Zinge
865|1413|62.4|37.6||||||Raptor Horns
866|1413|62.4|37.6||||||Root Samples
867|1413|51.6|30.9|H|||||Harpy Raiders
868|1413|51.1|29.6|H|||||Egg Hunt
869|1413|51.9|30.3|H|||||Raptor Thieves
870|1413|52.3|31.9|H|||||The Forgotten Pools
871|1413|51.5|30.9|H|||||Disrupt the Attacks
872|1413|51.5|30.9|H|||871||The Disruption Ends
873|1413|65.8|43.9|H|||874||Isha Awak
874|1413|44.9|59.1|H|||913||Mahren Skyseer
875|1413|51.6|30.9|H|||867||Harpy Lieutenants
876|1413|51.6|30.9|H|||875||Serena Bloodfeather
877|1413|52.3|31.9|H|||870||The Stagnant Oasis
878|1413|44.5|59.3|H|||||Tribes at War
879|1413|44.5|59.3|H|||5052||Betrayal from Within
880|1413|52.3|31.9|H|||877||Altered Beings
881|1413|52.2|31|H|||903||Echeyakee
882|1413|44.9|59.1|H|||3261||Ishamuhale
883|1413|47.6|51.6|H|||||Lakota'mani
884|1413|49.6|59.6|H|||||Owatanka
885|1413|44.8|78.8|H|||||Washte Pawne
886|1456|78.6|28.6|H|||||The Barrens Oases
887|1413|62.7|36.2||||||Southsea Freebooters
888|1413|62.7|36.2||||892||Stolen Booty
890|1413|62.7|36.2||||887||The Missing Shipment
891|1413|62.3|39|H|||||The Guns of Northwatch
892|1413|63.4|38.5||||890||The Missing Shipment
893|1413|45.1|57.7|H|||||Weapons of Choice
894|1413|63|37.2||||||Samophlange
895|1413|62.6|37.5||||||WANTED: Baron Longshore
896|1413|63.4|38.5||||||Miner's Fortune
897||||H|||||The Harvester
898|1413|62|55|H|||||Free From the Hold
899|1413|52|31.6|H|||||Consumed by Hatred
900|1413|52.4|11.6||||894||Samophlange
901|1413|52.4|11.6||||900||Samophlange
902|1413|52.4|11.6||||901||Samophlange
903|1413|52.2|31|H|||845||Prowlers of the Barrens
905|1413|52.2|31|H|||881||The Angry Scytheclaws
906|1413|44.5|59.3|H|||879||Betrayal from Within
907|1413|44.9|59.1|H|||882||Enraged Thunder Lizards
908|1440|11.6|34.3|H|||||Amongst the Ruins
909|||||||||Baron Aquanis
913|1413|44.9|59.1|H|||907||Cry of the Thunderhawk
914|1456|75.6|31.2|H|||1490||Leaders of the Fang
916|1438|57.8|41.6|A|||||Webwood Venom
917|1438|57.8|41.6|A|||916||Webwood Egg
918|1438|60.8|68.4|A|||997||Timberling Seeds
919|1438|60.8|68.4|A|||997||Timberling Sprouts
920|1438|57.8|41.6|A|||917||Tenaron's Summons
921|1438|59|39.4|A|||920||Crown of the Earth
922|1438|60.8|68.4|A|||918||Rellian Greenspyre
923|1457|38.2|21.6|A|||922||Tumors
924|1413|62.4|20|H|||809||The Demon Seed
928|1438|59|39.4|A|||921||Crown of the Earth
929|1438|56.2|61.7|A|||928||Crown of the Earth
930|1438|42.6|76.1|A|||||The Glowing Fruit
931|1438|34.7|28.8|A|||||The Shimmering Frond
932|1438|55.4|56.8|A|||||Twisted Hatred
933|1438|56.2|61.7|A|||929||Crown of the Earth
934||||A|||||Crown of the Earth
935|1438|56.2|61.7|A|||7383||Crown of the Earth
936|1454|54.2|68.4|H|||||Assisting Arch Druid Runetotem
937|1438|38.2|34.4|A|||||The Enchanted Glade
938|1438|31.4|31.6|A|||||Mist
939||||A|||4906||Flute of Xavaric
940|1438|38.2|34.4|A|||98398||Teldrassil
941|1438|60.8|68.4|A|||927||Planting the Heart
942|1457|31.2|84.2|A|||741||The Absent Minded Prospector
943|1437|10.8|60.4|A|||942||The Absent Minded Prospector
944|1439|43.5|76.3|A|||948||The Master's Glaive
945|1439|38.6|87.3|A|||||Therylune's Escape
947|1439|37.3|43.6|A|||||Cave Mushrooms
948|1439|37.3|43.7|A|||947||Onu
949|1439|38.6|86.2|A|||944||The Twilight Camp
950|1439|38.7|86.1|A|||949||Return to Onu
951|1439|43.5|76.3|A|||950||Mathystra Relics
952|1457|34.8|8.8|A|||940||Grove of the Ancients
953|1439|40.3|59.7|A|||||The Fall of Ameth'Aran
954|1439|37.4|40.2|A|||||Bashal'Aran
955|1439|44.2|36.3|A|||954||Bashal'Aran
956|1439|44.2|36.3|A|||955||Bashal'Aran
957|1439|44.2|36.3|A|||956||Bashal'Aran
958|1439|37.4|40.2|A|||||Tools of the Highborne
959|1413|63.1|37.6||||||Trouble at the Docks
962|1456|23.6|21.4|H|||||Serpentbloom
963|1439|35.8|43.7|A|||||For Love Eternal
964|1422|26.7|56.3|H|||||Skeletal Fragments
965|1439|39|43.6|A|||||The Tower of Althalaxx
966|1439|55|24.9|A|||965||The Tower of Althalaxx
967|1439|55|24.9|A|||966||The Tower of Althalaxx
968||||A|||||The Powers Below
969|1452|61.8|38.2||||||Luck Be With You
970|1440|26.2|38.7|A|||967||The Tower of Althalaxx
971|1455|50.8|5.6|A|||968||Knowledge in the Deeps
973|1440|26.2|38.6|A|||970||The Tower of Althalaxx
974|1449|30.8|50.4||||||Finding the Source
975|1452|61.8|38.2||||969||Cache of Mau'ari
976|1440|26.2|38.9|A|||973||Supplies to Auberdine
977|1452|60.8|37.6||||3783||Are We There, Yeti?
978|1438|55.5|92.1|A|||3661||Moontouched Wildkin
979|1438|55.5|92.1|A|||978||Find Ranshalla
980|1449|30.8|50.4||||974||The New Springs
981|1439|55|24.9|A|||1143||The Tower of Althalaxx
982|1439|38.1|41.2|A|||||Deep Ocean, Vast Sea
983|1439|37|44|A|||||Buzzbox 827
984|1439|39.4|43.5|A|||||How Big a Threat?
985|1439|39.4|43.5|A|||984||How Big a Threat?
986|1439|39.4|43.5|A|||985||A Lost Master
990|1439|39.3|43.5|A|||994 995|1|Trek to Ashenvale
991|1440|36.6|49.6|A|||||Raene's Cleansing
992|1446|50.2|27.5||||||Gadgetzan Water Survey
993|1439|39.4|43.5|A|||986||A Lost Master
994|1439|45|85.4|A|||993||Escape Through Force
997|1438|56|57.8|A|||||Denalan's Earth
1000|1456|41.4|54.2|H|||||The New Frontier
1001|1439|36.7|46.3|A|||983||Buzzbox 411
1002|1439|42|28.7|A|||1001||Buzzbox 323
1003|1439|51.3|24.6|A|||1002||Buzzbox 525
1004|1458|68.8|48.4|H|||||The New Frontier
1007|1440|14.8|31.3|A|||||The Ancient Statuette
1008|1440|34.7|48.9|A|||||The Zoram Strand
1009|1440|14.8|31.3|A|||1007||Ruuzel
1010|1440|26.4|38.6|A|||||Bathran's Hair
1011|1440|85.3|44.7|A|||||Forsaken Diseases
1012|1440|85.3|44.7|A|||1011||Insane Druids
1013|1458|54|54.6|H|||||The Book of Ur
1014|1421|44.2|39.8|H|||||Arugal Must Die
1015|1453|62.1|72.9|A|||||The New Frontier
1016|1440|49.8|67.2|A|||||Elemental Bracers
1017|1440|49.8|67.2|A|||1016||Mage Summoner
1018|1454|46.6|64.6|H|||||The New Frontier
1019|1455|56.7|49.5|A|||||The New Frontier
1020|1440|26.4|38.6|A|||1010||Orendil's Cure
1021|1440|21.7|53.4|A|||||Vile Satyr! Dryads in Danger!
1022|1440|22.2|53|A|||||The Howling Vale
1023|1440|20.2|42.2|A|||991||Raene's Cleansing
1024|1440|36.6|49.6|A|||1023||Raene's Cleansing
1025|1440|36.6|49.6|A|||1023||An Aggressive Defense
1026|1440|53.5|46.3|A|||1024||Raene's Cleansing
1027|1440|53.5|46.3|A|||1026||Raene's Cleansing
1028|1440|53.5|46.3|A|||1027||Raene's Cleansing
1029|1440|53.5|46.3|A|||1055||Raene's Cleansing
1030|1440|36.6|49.6|A|||1029||Raene's Cleansing
1031|1440|78.3|44.8|A|||1021||The Branch of Cenarius
1032|1440|21.8|53.2|A|||1031||Satyr Slaying!
1033|1440|37.3|51.8|A|||1020||Elune's Tear
1034|1440|37.3|51.8|A|||1033||The Ruins of Stardust
1035|1440|37.3|51.8|A|||1034||Fallen Sky Lake
1036|1434|27.4|69.4||||||Avast Ye, Scallywag
1037|1440|22.2|53|A|||1022||Velinde Starsong
1038|1457|61.8|39.4|A|||1037||Velinde's Effects
1039|1457|61.8|39.4|A|||1038||The Barrens Port
1040|1413|63.4|38.5|A|||1039||Passage to Booty Bay
1041|1434|27.4|74.1|A|||1040||The Caravan Road
1042|1431|72.6|46.9|A|||1041||The Carevin Family
1043|1431|75.3|49.2|A|||1042||The Scythe of Elune
1044|1431|75.3|49.2|A|||1043||Answered Questions
1045|1440|50.8|75|A|||1030||Raene's Cleansing
1046|1440|50.8|75|A|||1045||Raene's Cleansing
1047|1457|48.9|41.5|A|||||The New Frontier
1048|1458|56.3|92.2|H|||||Into The Scarlet Monastery
1049|1456|34.6|47.2|||2 6 8|||Compendium of the Fallen
1050|1455|75|12.5|A|||||Mythology of the Titans
1051||||H|||||Vorrel's Revenge
1052|1443|66.5|7.9|A|||261||Down the Scarlet Path
1053|1424|51.5|58.4|A|||1052||In the Name of the Light
1054|1440|36.6|49.6|A|||||Culling the Threat
1055|1440|56.4|49.2|A|||1028||Raene's Cleansing
1056|1440|35.6|49.2|A|||||Journey to Stonetalon Peak
1057|1442|37.1|8.1|A|||||Reclaiming the Charred Vale
1058|1442|74.5|97.8|H|||||Jin'Zil's Forest Magic
1059|1442|37.1|8.1|A|||1057||Reclaiming the Charred Vale
1060|1413|51.6|30.9|H|||876||Letter to Jin'Zil
1061|1454|39|38|H|||||The Spirits of Stonetalon
1062|1413|35.3|27.8|H|||||Goblin Invaders
1063|1413|35.3|27.8|H|||1062||The Elder Crone
1064|1456|69.8|30.9|H|||1063||Forsaken Aid
1065|1456|22.9|20.9|H|||1064||Journey to Tarren Mill
1066|1424|61.4|19.2|H|||1065||Blood of Innocents
1067|1424|61.4|19.2|H|||1066||Return to Thunder Bluff
1068|1413|35.3|27.8|H|||1062||Shredding Machines
1069|1413|62.4|37.3||||||Deepmoss Spider Eggs
1070|1440|34.9|49.8|A|||||On Guard in Stonetalon
1071|1442|59.6|67|A|||1085||A Gnome's Respite
1072|1442|59.6|67|A|||1071||An Old Colleague
1073|1455|71.9|51.9|A|||1072||Ineptitude + Chemicals = Fun
1074|1455|71.9|51.9|A|||1073||Ineptitude + Chemicals = Fun
1075|1442|59.6|67|A|||1071||A Scroll from Mauren
1076|1453|53|86.6|A|||1075||Devils in Westfall
1077|1453|53|86.6|A|||1076||Special Delivery for Gaxim
1078|1453|53|86.6|A|||||Retrieval for Mauren
1079|1442|59.6|67|A|||1074 1077||Covert Ops - Alpha
1080|1442|59.6|67|A|||1074 1077 1079||Covert Ops - Beta
1081|1440|34.8|49.8|A|||1082||Reception from Tyrande
1082|1442|59.9|66.8|A|||1083 1084||Update for Sentinel Thenysil
1083|1442|59.9|66.8|A|||1091||Enraged Spirits
1084|1442|59.9|66.8|A|||1091||Wounded Ancients
1085|1442|59.9|66.8|A|||||On Guard in Stonetalon
1086|1456|22.9|20.9|H|||1067||The Flying Machine Airport
1087|1442|45.9|60.4|H|||||Cenarius' Legacy
1088|1442|45.9|60.4|H|||1087||Ordanus
1089|1442|45.9|60.4|H|||1088||The Den
1090|1442|71.8|60||||||Gerenzo's Orders
1091|1442|59.6|67|A|||1079 1080||Kaela's Update
1092|1442|71.8|60||||1090||Gerenzo's Orders
1093|1442|59|62.5||||||Super Reaper 6000
1094|1442|59|62.5||||1093||Further Instructions
1095|1413|63|37.2||||1094||Further Instructions
1096|1442|59|62.5||||1095||Gerenzo Wrenchwhistle
1097|1429|41.7|65.6|A|||||Elmore's Task
1098|1421|43.4|40.8|H|||||Deathstalkers in Shadowfang
1100|1441|30|24|A|||||Lonebrow's Journal
1101|1444|89.6|46.6|A|||1100||The Crone of the Kraul
1102|1456|36.2|59.8|H|||||A Vengeful Fate
1104|1441|78.1|77.1||||||Salt Flat Venom
1105|1441|78.1|77.1||||||Hardened Shells
1106|1441|78.1|77.1||||1105 1104||Martek the Exiled
1107|1441|78.1|77.1||||1105||Encrusted Tail Fins
1108|1418|42.2|52.7||||1106||Indurium
1109|1458|49|69.8|H|||||Going, Going, Guano!
1110|1441|77.8|77.2||||||Rocket Car Parts
1111|1441|77.8|77.2||||||Wharfmaster Dizzywig
1112|1413|63.4|38.5||||1111||Parts for Kravel
1113|1458|48.8|69.3|H|||1109||Hearts of Zeal
1114|1441|77.8|77.2||||1112||Delivery to the Gnomes
1115|1441|77.8|77.2||||1114||The Rumormonger
1116|1434|27|77.2||||1115||Dream Dust in the Swamp
1117|1434|27|77.2||||1116||Rumors for Kravel
1118|1441|77.8|77.2||||1117||Back to Booty Bay
1119|1434|27.1|77.2||||1118||Zanzil's Mixture and a Fool's Stout
1120|1441|77.8|77.2||||1119||Get the Gnomes Drunk
1121|1441|77.8|77.2||||1119||Get the Goblins Drunk
1122|1441|77.8|77.2||||1120 1121|1|Report Back to Fizzlebub
1123|1456|78.4|28.4|H|||1000 1004 1018|1|Rabine Saturna
1124|1450|51.7|45.1||||1123 6762||Wasteland
1125|1451|81.8|18.8||||1124||The Spirits of Southwind
1126|1451|81.8|18.8||||1125||Hive in the Tower
1130|1413|44.8|59|H|||||Melor Sends Word
1131|1456|61.5|80.9|H|||||Steelsnap
1132|1437|9.9|57.9|A|||||Fiora Longears
1133|1445|66.4|45.2|A|||||Journey to Astranaar
1134|1440|34.7|48.9|A|||1008||Pridewings of Stonetalon
1135|1445|66.5|45.2|A|||||Highperch Venom
1136|1456|61.5|80.9|H|||1131||Frostmaw
1137|1418|42.2|52.7||||1108||News for Fizzle
1138|1439|36.1|44.9|A|||||Fruit of the Sea
1139|1455|77.3|9.7|A|||762||The Lost Tablets of Will
1140|1440|26.2|38.6|A|||973||The Tower of Althalaxx
1141|1439|36.1|44.9|A|||||The Family and the Fishing Pole
1142|1413|42.9|90.2|A|||||Mortality Wanes
1143|1439|55|24.9|A|||1167||The Tower of Althalaxx
1144|||||||||Willix the Importer
1145|1413|51.1|29.6|H|||||The Swarm Grows
1146|1454|75|34.2|H|||1145||The Swarm Grows
1147|1441|67.6|63.9|H|||1146||The Swarm Grows
1148|1441|70.2|87|H|||||Parts of the Swarm
1149|1441|53.9|41.5|H|||||Test of Faith
1150|1441|53.9|41.5|H|||1149||Test of Endurance
1151|1441|53.9|41.5|H|||1150||Test of Strength
1152|1441|53.9|41.5|H|||1151||Test of Lore
1153|1413|45.1|57.7|H|||893||A New Ore Sample
1154|1442|78.8|45.7|H|||1152||Test of Lore
1159|1442|78.8|45.7|H|||6627||Test of Lore
1160|1458|57.8|65.4|H|||1159||Test of Lore
1164|1458|64.8|49.6|H|||||To Steal From Thieves
1166|1445|36.2|31.4|H|||||Overlord Mok'Morokk's Concern
1167|1440|26.2|38.6|A|||1140||The Tower of Althalaxx
1168|1445|37.2|31.4|H|||||Army of the Black Dragon
1169|1445|37|33|H|||||Identifying the Brood
1170|1445|37|33|H|||1169||The Brood of Onyxia
1171|1445|36.2|31.4|H|||1170||The Brood of Onyxia
1172|1445|37|33|H|||1171||The Brood of Onyxia
1173|1445|36.2|31.4|H|||1172||Challenge Overlord Mok'Morokk
1175|1441|81.6|77.9||||||A Bump in the Road
1176|1441|80.2|75.9||||||Load Lightening
1177|1445|35.2|38.3||||||Hungry!
1178|1441|80.2|75.9||||1176||Goblin Sponsorship
1179|1455|72.4|93.6|A|||||The Brassbolts Brothers
1180|1413|62.7|36.2||||1178||Goblin Sponsorship
1181|1434|26.3|73.6||||1180||Goblin Sponsorship
1182|1434|27.2|76.9||||1181||Goblin Sponsorship
1183|1434|27.2|76.9||||1182||Goblin Sponsorship
1184|1413|51|29.6|H|||1148||Parts of the Swarm
1185|1450|47.7|39.5||||6845||Under the Chitin Was...
1186|1441|80.2|75.9||||1183||The Eighteenth Pilot
1187|1441|80.3|76.1||||1186||Razzeric's Tweaking
1188|1441|80.3|76.1||||1187||Safety First
1189|1446|50.9|27||||1188||Safety First
1190|1441|80.2|75.9||||1137||Keeping Pace
1194|1441|77.2|77.4||||1190||Rizzle's Schematics
1195|1456|55|51.3|H|||||The Sacred Flame
1196|1456|55|51.3|H|||1195||The Sacred Flame
1197|1441|46.1|51.7|H|||1196||The Sacred Flame
1198|1457|55.4|25|A|||||In Search of Thaelrid
1199|1457|55.2|24|A|||||Twilight Falls
1200||||A|||||Blackfathom Villainy
1201|1445|35.2|30.6|H|||||Theramore Spies
1202|1445|35.2|30.6|H|||1201||The Theramore Docks
1203|1445|55.4|26.2||||1206||Jarl Needs a Blade
1204|1445|66.4|45.4|A|||||Mudrock Soup and Bugs
1205|1456|61.5|80.9|H|||||Deadmire
1206|1445|55.4|26.2||||1218||Jarl Needs Eyes
1218|1445|55.4|26.2||||||Soothing Spices
1219|1445|55.4|26|A|||||The Orc Report
1220|1445|65.1|47.1|A|||1219||Captain Vimes
1221|1413|62.4|37.6||||||Blueleaf Tubers
1222|1445|46.9|17.5|A|||||Stinky's Escape
1238|1445|55.4|26|H|||||The Lost Report
1239|1445|55.4|26|H|||1238||The Severed Head
1240|1445|35.2|30.6|H|||1239||The Troll Witchdoctor
1241|1453|80.3|44.1|A|||1274||The Missing Diplomat
1242|1453|76.3|85.1|A|||1241||The Missing Diplomat
1243|1453|66|74.1|A|||1242||The Missing Diplomat
1244|1431|74.5|41|A|||1243||The Missing Diplomat
1245|1431|74.3|40.4|A|||1244||The Missing Diplomat
1246|1453|66|74.1|A|||1245||The Missing Diplomat
1247|1453|74.3|59.2|A|||1447||The Missing Diplomat
1248|1453|66|74.1|A|||1247||The Missing Diplomat
1249|1437|10.6|60.7|A|||1248||The Missing Diplomat
1250|1437|10.6|60.3|A|||1249||The Missing Diplomat
1251|1445|29.6|48.5|H|||||The Black Shield
1252|1445|29.8|48.2|A|||||Lieutenant Paval Reethe
1253|1445|29.6|48.5|A|||||The Black Shield
1258|1445|66.4|45.4|A|||1204||... and Bugs
1259|1445|68.2|48.6|A|||1252||Lieutenant Paval Reethe
1260|1453|51.8|93.7|A|||||Morgan Stern
1261|1434|32.2|27.7|H|||1240||Marg Speaks
1262|1445|35.2|30.6|H|||1261||Report to Zor
1264|1437|10.6|60.7|A|||1250||The Missing Diplomat
1265|1445|68|48.6|A|||1264||The Missing Diplomat
1266|1445|59.7|41.2|A|||1265||The Missing Diplomat
1267|1445|45.2|24.2|A|||1324||The Missing Diplomat
1268|1445|29.7|47.7|H|||||Suspicious Hoofprints
1269|1445|29.8|48.2|H|||||Lieutenant Paval Reethe
1270|1445|46.9|17.5|H|||||Stinky's Escape
1271|1453|51.8|93.7|A|||1258 1222||Feast at the Blue Recluse
1273|1445|40.8|36.6|H|||1269||Questioning Reethe
1274|1453|49.6|44.5|A|||||The Missing Diplomat
1275|1439|38.3|43|A|||||Researching the Corruption
1276|1445|36.4|31.8|H|||1273||The Black Shield
1282|1445|66|46|A|||||They Call Him Smiling Jim
1284|1445|29.7|47.7|A|||||Suspicious Hoofprints
1285|1445|68|48.1|A|||1259||Daelin's Men
1286|1445|68.2|48.6|A|||1285||The Deserters
1287|1445|36|54.2|A|||1286||The Deserters
1301|1453|51.1|95.5|A|||||James Hyal
1302|1437|10.8|60.4|A|||||James Hyal
1319|1445|68.2|48.6|A|||1253||The Black Shield
1320|1445|64.6|50.4|A|||1319||The Black Shield
1321|1445|36.4|31.8|H|||1251||The Black Shield
1322|1445|36.4|30.8|H|||1321||The Black Shield
1323|1445|36.4|30.8|H|||1322||The Black Shield
1324|1445|45.2|24.6|A|||1266||The Missing Diplomat
1338|1432|24.7|18.3|A|||||Stormpike's Order
1339|1432|33.3|49.2|A|||||Mountaineer Stormpike's Task
1358|1458|50|68.4|H|||1359||Sample for Helbrim
1359|1421|43.4|40.8|H|||3221||Zinge's Delivery
1360|1455|74.2|9.4|A|||||Reclaimed Treasures
1361|1424|63.2|20.7|H|||||Regthar Deathgate
1362|1413|45.2|28.4|H|||||The Kolkar of Desolace
1363|1453|51.8|74.3|A|||||Mazen's Behest
1364|1453|51.4|73.8|A|||1363||Mazen's Behest
1365|1443|56.2|59.4|H|||1362||Khan Dez'hepah
1366|1443|56.2|59.4|H|||1365||Centaur Bounty
1367|1443|56.2|59.6|H|||||Magram Alliance
1368|1443|56.2|59.6|H|||||Gelkis Alliance
1369|1443|74.8|68||||1386 1367||Broken Tears
1370|1443|36.2|79.2||||1384||Stealing Supplies
1371|1443|74.8|68||||1369||Gizmo for Warug
1372|1431|87.6|35.6|H|||||Nothing But The Truth
1373|1443|36.2|79.2||||1370||Ongeku
1374|1443|36.2|79.2||||||Khan Jehn
1380|1443|36.2|79.2||||||Khan Hratha
1381|1443|75|68.2||||||Khan Hratha
1382|1443|66.7|11|A|||||Strange Alliance
1383|1431|87.4|35.4|H|||1372||Nothing But The Truth
1384|1443|36.2|79.2|A|||1382||Raid on the Kolkar
1385|1443|66.7|11|A|||||Brutal Politics
1386|1443|74.8|68|A|||1385||Assault on the Kolkar
1387|1443|66.7|10.9|A|||||Centaur Bounty
1388|1431|87.4|35.4|H|||1383||Nothing But The Truth
1389|1435|26|31.4||||||Draenethyst Crystals
1391|1431|87.6|35.6|H|||1388||Nothing But The Truth
1392|||||||||Noboru the Cudgel
1393|1435|65.4|18.1||||||Galen's Escape
1394|1458|57.8|65.4|H|||6628||Final Passage
1395|1431|75.8|46.2|A|||||Supplies for Nethergarde
1396|1435|26.8|59.8|A|||||Encroaching Wildlife
1398|1435|26.8|59.8|A|||1421||Driftwood
1418|1435|47.8|55.2|H|||||Neeka Bloodscar
1419|1418|6.4|47|H|||||Coyote Thieves
1420|1418|6.5|47.2|H|||||Report to Helgrum
1421|1435|26.8|59.8|A|||1396||The Lost Caravan
1422|1435|81.3|81|H|||699||Threat From the Sea
1424|1435|48|54.8|H|||||Pool of Tears
1425|1435|26.8|59.8|A|||1398||Deliver the Shipment
1426|1435|83.8|80.4|H|||1422||Threat From the Sea
1427|1435|83.8|80.4|H|||1426||Threat From the Sea
1428|1435|83.8|80.4|H|||1427||Continued Threat
1429|1435|48|54.8|H|||1424||The Atal'ai Exile
1430|1435|44.8|57.2|H|||||Fresh Meat
1431|1454|49.8|47.8|H|||||Alliance Relations
1432|1454|22.4|52.8|H|||1431||Alliance Relations
1433|1443|52.6|54.2|H|||1432||Alliance Relations
1434|1443|52.6|54.2|H|||1432||Befouled by Satyr
1435|1443|52.2|53.4|H|||1433||The Burning of Spirits
1436|1443|52.6|54.2|H|||1434 1435||Alliance Relations
1437|1443|66.4|11.8|A|||||Vahlarriel's Search
1438|1443|66.4|11.8|A|||1465||Vahlarriel's Search
1439|1443|54.8|26.2|A|||1438||Search for Tyranis
1440|1443|54.8|26.2|A|||1439||Return to Vahlarriel
1444|1425|33.6|75.2|H|||1429||Return to Fel'Zerul
1445|1435|48|54.8|H|||1444||The Temple of Atal'Hakkar
1446|1425|33.6|75.2||||||Jammal'an the Prophet
1447|1453|74.3|59.2|A|||1246||The Missing Diplomat
1448|1453|69.5|40.4|A|||||In Search of The Temple
1449|1453|69.5|40.4|A|||1448||To The Hinterlands
1450|1425|11.8|46.8|A|||1449||Gryphon Master Talonaxe
1451|1425|9.8|44.5|A|||1450||Rhapsody Shindigger
1452|1425|26.8|48.4|A|||1451||Rhapsody's Kalimdor Kocktail
1453|1455|68.1|17.5|A|||||Reclaimers' Business in Desolace
1454|1443|66.2|9.6|A|||||The Karnitol Shipwreck
1455|1443|36.1|30.4|A|||1454||The Karnitol Shipwreck
1456|1443|66.2|9.6|A|||1455||The Karnitol Shipwreck
1457|1443|66.2|9.6|A|||1456||The Karnitol Shipwreck
1458|1443|66.2|9.6|A|||||Reagents for Reclaimers Inc.
1459|1443|66.2|9.6|A|||1458||Reagents for Reclaimers Inc.
1465|1443|56.6|17.8|A|||1437||Vahlarriel's Search
1466|1443|66.2|9.6|A|||1459||Reagents for Reclaimers Inc.
1467|1443|66.2|9.6|A|||1466||Reagents for Reclaimers Inc.
1468|1453|56.3|54|A|||||Children's Week
1469|1425|26.8|48.4|A|||1452||Rhapsody's Tale
1470|1420|31|66.4|H|9|5|||Piercing the Veil
1471|1458|85|25.6|H|9|2 5|1473||The Binding
1472|1458|85|25.6|H|9|2 5 6 8|||Devourer of Souls
1473|1458|85|25.6|H|9|2 5|||Creature of the Void
1474|1458|85|25.6|H|9||1476||The Binding
1475|1453|69.4|40.5|A|||1469||Into The Temple of Atal'Hakkar
1476|1458|85|14.8|H|9|2 5 6 8|||Hearts of the Pure
1477|1453|48.7|87.6|A|||||Vital Supplies
1478|1420|61.6|52.6|H|9|2 5 6 8|||Halgar's Summons
1480||||H|||||The Corrupter
1481|1443|52.2|53.4|H|||1480||The Corrupter
1482|1443|52.2|53.4|H|||1481||The Corrupter
1483|1413|63|37.2||||||Ziz Fizziks
1484|1443|52.2|53.4|H|||1482||The Corrupter
1485|1411|42.6|69|H|9||||Vile Familiars
1486|1414|51.9|55.4||||||Deviate Hides
1487|1414|51.9|55.5||||||Deviate Eradication
1488|1443|52.6|54.2|H|||1484||The Corrupter
1489|1413|52.3|31.9|H|||880||Hamuul Runetotem
1490|1456|78.3|28.5|H|||1489||Nara Wildmane
1491|1413|62.4|37.6||||865||Smart Drinks
1492|1413|51.4|30.1|H|||||Wharfmaster Dizzywig
1498|1413|61.4|21.1|H|1||1505||Path of Defense
1499|1411|42.6|69|H|9||1485||Vile Familiars
1501|1454|48.2|45.6|H|9|2 5 8|||Creature of the Void
1502|1413|61.4|21.1|H|1||1498||Thun'grim Firegaze
1503|1413|57.2|30.3|H|1||1502||Forged Steel
1504|1454|48.2|45.6|H|9|2 5 8|1501||The Binding
1505|1411|54.2|42.5|H|1||||Veteran Uzzek
1506|1411|54.2|41.2|H|9|2 5 8|||Gan'rul's Summons
1507|1454|48.2|45.3|H|9|2 5 6 8|||Devourer of Souls
1508|1454|47.2|46.6|H|9|2 5 6 8|||Blind Cazul
1509|1454|37|59.6|H|9|2 5 6 8|1508||News of Dogran
1510|1413|51.8|30.2|H|9|2 5 6 8|1509||News of Dogran
1511|1442|73.2|95|H|9|2 5 6 8|1510||Ken'zigla's Draught
1512|1413|43.2|47.8|H|9|2 5 6 8|1515||Love's Gift
1513|1454|48.2|45.6|H|9||1512||The Binding
1515|1413|44.6|59.2|H|9|2 5 6 8|1511||Dogran's Captivity
1516|1411|42.4|69|H|7||||Call of Earth
1517|1411|42.4|69|H|7||1516||Call of Earth
1518|1411|44|76|H|7||1517||Call of Earth
1519|1412|44.4|76.8|H|7||||Call of Earth
1520|1412|44.4|76.8|H|7||1519||Call of Earth
1521|1412|51.9|80.3|H|7||1520||Call of Earth
1522|1454|37.8|37.4|H|7|2 6 8 96|||Call of Fire
1523|1456|25.2|21|H|7|2 6 8 96|||Call of Fire
1524|1413|55.8|20|H|7|2 6 8 96|||Call of Fire
1525|1411|38.6|58.8|H|7|2 6 8 96|1524||Call of Fire
1526|1411|38.6|58.8|H|7|2 6 8 96|1525||Call of Fire
1527|1411|38.9|58.2|H|7|2 6 8 96|1526||Call of Fire
1528|1454|38|37.7|H|7|2 6 8 96|||Call of Water
1529|1456|25.2|20.5|H|7|2 6 8 96|||Call of Water
1530|1413|65.8|43.8|H|7|2 6 8 96|||Call of Water
1531|1454|37.8|37.4|H|7|2 6 8 96|||Call of Air
1532|1456|25.2|21|H|7|2 6 8 96|||Call of Air
1534|1413|43.4|77.4|H|7|2 6 8 96|1536||Call of Water
1535|1413|43.4|77.4|H|7|2 6 8 96|1530||Call of Water
1536|1413|43.4|77.4|H|7|2 6 8 96|1535||Call of Water
1559|1418|42.4|52.9||||705||Flash Bomb Recipe
1560|1446|32|74.1||||||Tooga's Quest
1578|1455|48.5|43|A|||||Supplying the Front
1579|1439|37|44|A|||||Gaffer Jacks
1580|1439|37|44|A|||1579||Electropellers
1581|1438|56|57.8|A|||||Elixirs for the Bladeleafs
1582|1457|64.4|22.2|A|||||Moonglow Vest
1598|1429|49.9|42.6|A|9||||The Stolen Tome
1599|1426|28.6|66.1|A|9||||Beginnings
1618|1455|48.6|43|A|||||Gearing Redridge
1638|1429|41|65.8|A|1||||A Warrior's Training
1639|1453|77.1|53.3|A|1||1638||Bartleby the Drunk
1640|1453|76.8|52.5|A|1||1639||Beat Bartleby
1642|1453|50.5|47.5|A|2|1|1641||The Tome of Divinity
1643|1453|50.5|47.5|A|2|1|1642||The Tome of Divinity
1644|1453|63.8|72.2|A|2|1|1643||The Tome of Divinity
1646||||A|2|3|1645||The Tome of Divinity
1647|1455|27.4|12|A|2|3|1646||The Tome of Divinity
1648|1455|25.8|67.2|A|2|3|1647||The Tome of Divinity
1649|1453|50.5|47.5|A|2|1 3|1793 1794|1|The Tome of Valor
1650|1453|50.5|47.5|A|2|1 3|1649||The Tome of Valor
1651|1436|42.4|88.4|A|2|1 3|1650||The Tome of Valor
1652|1436|41.9|88.8|A|2|1 3|1651||The Tome of Valor
1653|1453|50.5|47.5|A|2|1 3|1652||The Test of Righteousness
1654|1426|52.6|36.8|A|2|1 3|1653||The Test of Righteousness
1656|1412|39.2|81.3|H|||||A Task Unfinished
1657|1420|55.6|69.9|H|||||Stinking Up Southshore
1658|1424|50|57.2|A|||||Crashing the Wickerman Festival
1661|1453|50.5|47.5|A|2|1 3|4485 4486|1|The Tome of Nobility
1665|1453|76.8|52.5|A|1||1640||Bartleby's Mug
1666|1453|77.1|53.3|A|1||1665||Marshal Haggard
1667|1429|84.6|69.4|A|1||1666||Dead-tooth Jack
1678|1455|70.6|90.4|A|1||1679||Vejrek
1679|1426|47.2|52.6|A|1||||Muren Stormpike
1680|1455|70.6|90.4|A|1||1678||Tormus Deepforge
1681|1455|49|42.6|A|1||||Ironband's Compound
1682|1455|49|42.6|A|1||1681||Grey Iron Weapons
1683|1457|57.3|34.6|A|1||||Vorlus Vilehoof
1684|1439|39|43.4|A|1||||Elanaria
1685|1429|44.4|66.2|A|9|1 7|||Gakin's Summons
1686|1457|57.8|34.4|A|1||1683||The Shade of Elura
1688|1453|39.2|85.2|A|9|1 7|||Surena Caledon
1689|1453|39.2|85.2|A|9|1 7|1688||The Binding
1690|1446|52.5|28.5||||||Wastewander Justice
1691|1446|52.5|28.5||||1690||More Wastewander Justice
1692|1457|57.4|34.8|A|1||1686||Smith Mathiel
1693|1457|59.2|45.4|A|1||1692||Weapons of Elunite
1698|1457|58.6|35.5|A|1||||Yorus Barleybrew
1699|1433|21.5|44.7|A|1||||The Rethban Gauntlet
1700|1453|64.6|37.2|A|1|1|1701||Grimand Elmore
1701|1453|64.6|37.2|A|1||1702||Fire Hardened Mail
1702|1433|21.5|44.7|A|1||1699||The Shieldsmith
1703|1453|64.6|37.2|A|1|4|1701||Mathiel
1704|1453|64.6|37.2|A|1|3 7|1701||Klockmort Spannerspan
1705|1453|59.7|33.8|A|1||||Burning Blood
1706|1453|59.7|33.8|A|1||1705||Grimand's Armor
1707|1446|52.4|28.4||||||Water Pouch Bounty
1708|1455|68.2|46.2|A|1||||Iron Coral
1709|1455|68.2|46.2|A|1||1708||Klockmort's Creation
1710|1457|59.2|45.4|A|1||||Sunscorched Shells
1711|1457|59.2|45.4|A|1||1710||Mathiel's Armor
1712|1416|80.4|66.8||1||||Cyclonian
1713|1416|80.4|66.8||1||1712||The Summoning
1715|1455|47.6|9.6|A|9|1 7|||The Slaughtered Lamb
1716|1453|39.2|85.2|A|9|1 7|||Devourer of Souls
1717|1455|47.6|9.6|A|9|1 7|||Gakin's Summons
1718|1413|26.7|45.4||1||||The Islander
1719|1413|68.6|49||1||1718||The Affray
1738|1413|49.2|57|A|9|1 7|||Heartswood
1739|1453|39.2|85.2|A|9|1 7|1738||The Binding
1740|1413|49.2|57.2||9||||The Orb of Soran'ruk
1758|1411|33.3|73.6|A|9||||Tome of the Cabal
1778|1455|34.8|78.7|A|2|3|1648||The Tome of Divinity
1779|1455|27.4|12|A|2|3|1778||The Tome of Divinity
1780|1453|63.8|72.2|A|2|1|1644||The Tome of Divinity
1781|1453|50.5|47.5|A|2|1|1780||The Tome of Divinity
1782|1453|64.6|37.2|A|1||1701||Furen's Armor
1783|1455|23.6|8.6|A|2|3|1779||The Tome of Divinity
1784|1426|78.2|58|A|2|3|1783||The Tome of Divinity
1785|1455|23.6|8.6|A|2|3|1784||The Tome of Divinity
1786|1453|49.5|44.9|A|2|1|1781||The Tome of Divinity
1787|1429|72.6|51.6|A|2|1|1786||The Tome of Divinity
1788|1453|49.5|44.9|A|2|1|1787||The Tome of Divinity
1791|1413|68.6|49||1||1719||The Windwatcher
1792|1416|80.5|66.9||1||1713||Whirlwind Weapon
1795|1413|62.6|35.4||9||1804 1805||The Binding
1796|1413|62.4|35.4||9||||Components for the Enchanted Gold Bloodrobe
1798|1453|39.2|85.2|A|9||||Seeking Strahad
1799|1413|62.4|35.4||9||||Fragments of the Orb of Orahil
1801|1411|33.3|73.6|H|9|2 5 6 8|||Tome of the Cabal
1802|1455|74.2|9.4|A|9||1758||Tome of the Cabal
1803|1458|75.9|37.9|H|9|2 5 6 8|1801||Tome of the Cabal
1804|1455|74.2|9.4|A|9||1802||Tome of the Cabal
1805|1458|75.9|37.9|H|9|2 5 6 8|1803||Tome of the Cabal
1806|1426|52.6|36.8|A|2|1 3|1654||The Test of Righteousness
1818|1420|61.8|52.5|H|1||||Speak with Dillinger
1819|1420|58.2|51.5|H|1||||Ulag the Cleaver
1820|1420|58.2|51.5|H|1||1819||Speak with Coleman
1821|1420|61.7|52.3|H|1||||Agamand Heirlooms
1822|1420|61.7|52.3|H|1||1821||Heirloom Weapon
1823|1454|80.2|32.4|H|1||||Speak with Ruga
1824|1413|44.7|59.4|H|1||||Trial at the Field of Giants
1825|1413|44.7|59.4|H|1||1824||Speak with Thun'grim
1838|1413|57.2|30.3|H|1||1825||Brutal Armor
1839|1413|57.2|30.2|H|1||1838||Ula'elek and the Brutal Gauntlets
1840|1413|57.2|30.2|H|1||1838||Orm Stonehoof and the Brutal Helm
1841|1413|57.2|30.2|H|1||1838||Velora Nitely and the Brutal Legguards
1842|1411|56.2|74.4|H|1||||Satyr Hooves
1843|1411|56.2|74.4|H|1||1842||Brutal Gauntlets
1844|1456|39|55.8|H|1||||Chimaeric Horn
1845|1456|39|55.8|H|1||1844||Brutal Helm
1846|1458|62.4|39.2|H|1||||Dragonmaw Shinbones
1847|1458|62.4|39.2|H|1||1846||Brutal Legguards
1848|1413|57.2|30.3|H|1||1838||Brutal Hauberk
1858|1454|42.7|53.5|H|4|2 8|1963||The Shattered Hand
1859|1411|52|43.7|H|4|2|||Therzok
1860|1429|43.3|66.2|A|8||||Speak with Jennea
1861|1453|49.5|85.8|A|8||||Mirror Lake
1879|1426|47.4|52|A|8||||Speak with Bink
1880|1455|27.3|8.3|A|8||||Mage-tastic Gizmonitor
1881|1420|61.8|52.4|H|8|5 8|||Speak with Anastasia
1882|1458|85|10.2|H|8|5 8|||The Balnir Farmstead
1883|1454|39|86|H|8|5 8|||Speak with Un'thuwa
1884|1411|56.2|75|H|8|5 8|||Ju-Ju Heaps
1885|1420|61.6|52|H|4|5|||Mennet Carkad
1886|1458|83.2|69|H|4|5|||The Deathstalkers
1898|1458|83.2|69|H|4|5|1886||The Deathstalkers
1899|1458|54.6|75.6|H|4|5|1898||The Deathstalkers
1918|1440|50.8|71.6|H|||25||The Befouled Element
1919|1429|43.3|66.3|A|8|1 7|||Report to Jennea
1920|1453|49.5|85.8|A|8|1 7|||Investigate the Blue Recluse
1921|1453|49.5|85.8|A|8|1 7|1920||Gathering Materials
1938|1453|48.7|87.6|A|8||||Ur's Treatise on Shadow Magic
1939|1455|27|8.2|A|8|1 7|||High Sorcerer Andromath
1940|1453|48.7|87.6|A|8|1 7|1938||Pristine Spider Silk
1941|1453|52|83.6|A|8|1 7|1921||Manaweave Robe
1942|1453|52|83.6|A|8||1940||Astral Knot Garment
1943|1458|85|10.2|H|8|5 8|||Speak with Deino
1944|1454|38.6|86|H|8|5 8|||Waters of Xavian
1945|1454|38.6|86|H|8|5 8|1944||Laughing Sisters
1946|1413|52.2|31.6|H|8|5 8|1945||Nether-lace Garment
1947|1454|38.4|86||8||||Journey to the Marsh
1948|1445|46|57||8||1951||Items of Power
1949|1445|46|57||8||||Hidden Secrets
1950|1441|78.2|75.8||8||1949||Get the Scoop
1951|1441|78.3|75.7||8||1950||Rituals of Power
1952|1445|46|57||8||1948||Mage's Wand
1953|1454|38.4|86||8||||Return to the Marsh
1954|1445|46|57||8||||The Infernal Orb
1955|1445|46|57||8||1954||The Exorcism
1956|1445|46|57||8||1955||Power in Uldaman
1957|1445|46|57||8||1956||Mana Surges
1958|1445|46|57||8||1957||Celestial Power
1959|1454|39|86|H|8||||Report to Anastasia
1960|1458|85|10.2|H|8||||Investigate the Alchemist Shop
1961|1458|85|10.2|H|8||1960||Gathering Materials
1962|1458|70.2|30.2|H|8||1961||Spellfire Robes
1963|1454|42.7|53.5|H|4|2 8|||The Shattered Hand
1978|1458|83.2|69|H|4|5|1899||The Deathstalkers
1998|1458|83.6|67.6|H|4|5|||Fenwick Thatros
1999|1458|83.2|69|H|4|5|1998||Tools of the Trade
2038|1432|63.6|47.8|A|||||Bingles' Missing Supplies
2039|1455|69.4|50.6|A|||||Find Bingles
2040|1453|62.8|34.8|A|||||Underground Assault
2041|1455|69.4|50.8|A|||||Speak with Shoni
2078|1439|56.7|13.5|A|||2098||Gyromast's Revenge
2098|1439|56.7|13.5|A|||||Gyromast's Retrieval
2118|1439|38.8|43.4|A|||||Plagued Lands
2138|1439|38.8|43.4|A|||2118||Cleansing of the Infected
2139|1439|38.8|43.4|A|||2138||Tharnariun's Hope
2158|1429|45.6|47.8|A|||||Rest and Relaxation
2159|1438|61.2|47.6|A|||||Dolanaar Delivery
2160|1426|33.8|72.2|A|||||Supplies to Tannok
2161|1411|52|68.2|H|||||A Peon's Burden
2178|1439|37.7|40.7|A|||||Easy Strider Living
2198||||A|||||The Shattered Necklace
2199|1455|36.4|3.6|A|||2198||Lore for a Price
2200|1455|36.4|3.6|A|||2199||Back to Uldaman
2201||||A|||2200||Find the Gems
2202|1418|2.6|46|H|||2258||Uldaman Reagent Run
2203|1418|2.6|46|H|||2202||Badlands Reagent Run II
2204||||A|||2201||Restoring the Necklace
2205|1429|43.9|65.9|A|4||||Seek out SI: 7
2206|1453|78.3|70.7|A|4||||Snatch and Grab
2218|1426|47.6|52.6|A|4||||Road to Salvation
2238|1455|51.6|14.8|A|4||||Simple Subterfugin'
2239|1426|25.2|44.4|A|4||2238||Onin's Report
2240||||A|||||The Hidden Chamber
2241|1438|56.4|60.1|A|4||||The Apple Falls
2242|1457|37|21.9|A|4||||Destiny Calls
2258|1418|2.6|46|H|||||Badlands Reagent Run
2259|1438|56.4|60.1|A|4||2241||Erion Shadewhisper
2260|1457|34.6|25.6|A|4||||Erion's Behest
2278|||||||||The Platinum Discs
2279||||A|||2278||The Platinum Discs
2280||||H|||2278||The Platinum Discs
2281|1453|78.8|70.8|A|4||||Redridge Rendezvous
2282|1433|23|52|A|4||2281||Alther's Mill
2283|1454|59.4|36.8|H|||||Necklace Recovery
2284|1454|59.4|36.8|H|||2283||Necklace Recovery, Take 2
2298|1455|51.6|14.8|A|4||||Kingly Shakedown
2299|1426|47.6|52.6|A|4||2218||To Hulfdan!
2300|1429|43.8|65.8|A|4||||SI:7
2318||||H|||2284||Translating the Journal
2338|1418|2.6|46|H|||2318||Translating the Journal
2339|1418|2.6|46|H|||2338||Find the Gems and Power Source
2340|1418|2.6|46|H|||2339||Deliver the Gems
2341|1454|59.4|36.8|H|||2340||Necklace Recovery, Take 3
2342|1458|62.3|48.6|H|||||Reclaimed Treasures
2359|1436|68.5|70.2|A|4||2360||Klaven's Tower
2360|1453|78.3|70.7|A|4||||Mathias and the Defias
2361|1455|36.4|3.6|A|||2204||Restoring the Necklace
2378|1458|83.2|69|H|4||||Find the Shattered Hand
2379|1454|43|53.4|H|4||2378 2380|1|Zando'zan
2380|1411|52|43.7|H|4||||To Orgrimmar!
2381|1413|63|36.4|H|4||2382||Plundering the Plunderers
2382|1454|42.8|53|H|4||2379||Wrenix of Ratchet
2383|1411|42|68.4|H|1|2|788||Simple Parchment
2398|1455|74.6|11.7|A|||||The Lost Dwarves
2399|1438|60.8|68.5|A|||931||The Sprouted Fronds
2418|1418|42.4|52.9||||||Power Stones
2438|1438|55.4|56.8|A|||||The Emerald Dreamcatcher
2439|1455|69.9|18.6|A|||2279||The Platinum Discs
2440|1456|34.6|47.2|H|||2280||The Platinum Discs
2458|1454|43|53.4|H|4||2460||Deep Cover
2459|1438|55.4|56.8|A|||2438||Ferocitas the Dream Eater
2460|1454|43|53.4|H|4||2378 2380|1|The Shattered Salute
2478|1413|55.4|5.6|H|4||2458||Mission: Possible But Not Probable
2479|1454|43|53.4|H|4||2478||Hinott's Assistance
2480|1424|61.6|19.2|H|4||2479||Hinott's Assistance
2498|1457|38.4|21.6|A|||923||Return to Denalan
2499|1438|60.8|68.4|A|||2498||Oakenscowl
2500|1432|37.1|49.4|A|||||Badlands Reagent Run
2501|1432|37.1|49.4|A|||17||Badlands Reagent Run II
2518|1457|36.4|86|A|||||Tears of the Moon
2519|1457|29|45.4|A|||||The Temple of the Moon
2520|1457|36.4|86|A|||2518||Sathrah's Sacrifice
2541|1438|45|61.4|A|||||The Sleeping Druid
2561|1438|44.9|61.6|A|||2541||Druid of the Claw
2581|1419|50.6|14.2||||||Snickerfang Jowls
2583|1419|50.6|14.2||||||A Boar's Vitality
2585|1419|50.6|14.2||||||The Decisive Striker
2601|1419|50.6|14.3||||||The Basilisk's Bite
2603|1419|50.6|14.3||||||Vulture's Vigor
2605|1446|51.8|28.6||||||The Thirsty Goblin
2606|1446|51.8|28.6||||2605||In Good Taste
2607|1453|78.3|70.7|A|4||2359||The Touch of Zanzil
2608|1453|80.1|69.9|A|4||2607||The Touch of Zanzil
2609|1453|80.1|69.9|A|4||2608||The Touch of Zanzil
2621|1435|34.3|66.2|H|||2784||The Disgraced One
2622|1435|47.8|55|H|||2621||The Missing Orders
2623|1435|45|57.2|H|||2622||The Swamp Talker
2641|1446|51.1|26.9||||2606||Sprinkle's Secret Ingredient
2661|1446|51|26.8||||2641||Delivery for Marin
2662|1446|51.8|28.6||||2661||Noggenfogger Elixir
2681|1435|34.3|66.2||||2801||The Stones That Bind Us
2701|1435|33.5|66||||2702||Heroes of Old
2702|1435|34.3|66.2||||2681||Heroes of Old
2721|1435|34.3|66.2||||2701||Kirith
2742|1425|30.6|47|H|||||Rin'ji is Trapped!
2743|1419|68.4|31.2||||2721||The Cover of Darkness
2744|1435|34.3|66.2||||2743||The Demon Hunter
2745|1453|66|74.1|A|||350||Infiltrating the Castle
2746|1453|73.2|35.7|A|||2745||Items of Some Consequence
2751|1454|79.4|22.4|H|||||Barbaric Battlements
2752|1454|79.4|22.4|H|||2751||On Iron Pauldrons
2753|1454|79.4|22.4|H|||2752||Trampled Under Foot
2754|1454|79.4|22.4|H|||2753||Horns of Frenzy
2755|1454|79.4|22.4|H|||2754||Joys of Omosh
2756|1454|80.6|23.2|H|||||The Old Ways
2757|1454|80.4|23.2|H|||2756||Booty Bay or Bust!
2758|1453|63|36.4|A|||||The Origins of Smithing
2759|1453|63|36.4|A|||2758||In Search of Galvan
2760|1434|28.8|75.4||||2757 2759||The Mithril Order
2761|1434|50.6|20.4||||2760||Smelt On, Smelt Off
2762|1434|50.6|20.4||||2760||The Great Silver Deceiver
2763|1434|50.6|20.4||||2760||The Art of the Imbue
2764|1434|50.6|20.4||||2761 2762 2763||Galvan's Finest Pupil
2765|1434|50.6|20.4||||2761 2762 2763||Expert Blacksmith!
2766|||||||||Find OOX-22/FE!
2767|1444|53.4|55.6||||2766||Rescue OOX-22/FE!
2768|1446|52.5|28.5||||||Divino-matic Rod
2769|1455|68.2|46.2|A|||||The Brassbolts Brothers
2770|1441|78|77||||||Gahz'rilla
2771|1446|51.4|28.7||||2764||A Good Head On Your Shoulders
2772|1446|51.4|28.7||||2764||The World At Your Feet
2773|1446|51.4|28.7||||2764||The Mithril Kid
2781|1446|51.9|27||||||WANTED: Caliph Scorpidsting
2782|1425|86.3|59.1|H|||2742||Rin'ji's Secret
2783|1419|67.6|19.2|A|||||Petty Squabbles
2784|1435|34.3|66.2|H|||||Fall From Grace
2801|1435|34.3|66.2||||||A Tale of Sorrow
2821|1444|30.6|42.7|A|||||The Mark of Quality
2822|1444|74.4|42.8|H|||||The Mark of Quality
2841|1454|75.8|25.2|H|||||Rig Wars
2842|1454|75.6|25.2|H|||||Chief Engineer Scooty
2843|1434|27.6|77.4|H|||2842||Gnomer-gooooone!
2844|1444|42.4|22|A|||||The Giant Guardian
2845|1444|38.2|10.3|A|||2844||Wandering Shay
2846|1445|46|57||||||Tiara of the Deep
2847|1444|30.6|42.7|A|||||Wild Leather Armor
2848|1444|30.6|42.7|A|||2847||Wild Leather Shoulders
2849|1444|30.6|42.7|A|||2847||Wild Leather Vest
2850|1444|30.6|42.7|A|||2847||Wild Leather Helmet
2851|1444|30.6|42.7|A|||2847||Wild Leather Boots
2852|1444|30.6|42.7|A|||2847||Wild Leather Leggings
2853|1444|30.6|42.7|A|||2848 2849 2850 2851 2852||Master of the Wild Leather
2854|1444|74.4|42.9|H|||||Wild Leather Armor
2855|1444|74.4|42.9|H|||2854||Wild Leather Shoulders
2856|1444|74.4|42.9|H|||2854||Wild Leather Vest
2857|1444|74.4|42.9|H|||2854||Wild Leather Helmet
2858|1444|74.4|42.9|H|||2854||Wild Leather Boots
2859|1444|74.4|42.9|H|||2854||Wild Leather Leggings
2860|1444|74.4|42.9|H|||2855 2856 2857 2858 2859||Master of the Wild Leather
2861|1456|25.7|14.2||||||Tabetha's Task
2862|1444|74.8|42.6|H|||||War on the Woodpaw
2863|1444|74.8|42.6|H|||2862||Alpha Strike
2864|1434|27|77.2||||||Tran'rek
2865|1446|51.6|26.8||||||Scarab Shells
2866|1444|30.2|46|A|||||The Ruins of Solarsal
2867|1444|26.3|52.3|A|||2866||Return to Feathermoon Stronghold
2869|1444|30.4|46.2|A|||3130||Against the Hatecrest
2870|1444|30.4|46.2|A|||2869||Against Lord Shalzaru
2871|1444|30.4|46.2|A|||2870||Delivering the Relic
2872|1434|27.8|77||||||Stoley's Debt
2873|1446|67.1|24||||||Stoley's Shipment
2874|1446|67.1|24||||2873||Deliver to MacKinley
2875|1446|51.9|27||||||WANTED: Andre Firebeard
2876|||||||||Ship Schedules
2877|1425|14.8|44.6|A|||||Skulk Rock Clean-up
2879|1444|31.8|45.4|A|||2943||The Stave of Equinex
2880|1425|14.8|44.6|A|||||Troll Necklace Bounty
2902|1444|74.8|42.6|H|||2863||Woodpaw Investigation
2903|1444|71.6|55.9|H|||2902||The Battle Plans
2904|||||||||A Fine Mess
2922|1455|70.4|49.4|A|||||Save Techbot's Brain!
2923|1453|51.6|48.6|A|||||Tinkmaster Overspark
2924|1455|68.2|46.2|A|||||Essential Artificials
2925|1457|59.2|45.2|A|||||Klockmort's Essentials
2926|1426|45.8|49.2|A|||||Gnogaine
2927|1455|69.6|50.6|A|||||The Day After
2928|1453|62.8|34.8|A|||||Gyrodrillmatic Excavationators
2929|1455|69.2|49.2|A|||||The Grand Betrayal
2930|1455|70.2|48.4|A|||||Data Rescue
2931|1442|59.6|67|A|||||Castpipe's Task
2932|1434|32.2|27.8|H|||||Grim Message
2933|1425|23.6|58.7|H|||||Venom Bottles
2934|1424|61.4|19.2|H|||2933||Undamaged Venom Sac
2935|1424|61.4|19.2|H|||2934||Consult Master Gadrin
2936|1411|56|74.6|H|||2935||The Spider God
2937|1411|56|74.6|H|||2936||Summoning Shadra
2938|1424|61.4|19.2|H|||2937||Venom to the Undercity
2939|1444|31.8|45.5|A|||||In Search of Knowledge
2940|1438|55.2|91.4|A|||2939||Feralas: A History
2941|1438|55.4|92.2|A|||2940||The Borrower
2942|1444|38.9|13.2|A|||2879||The Morrow Stone
2943|1438|55.4|92.2|A|||2944||Return to Troyas
2944|1446|52.2|26.8|A|||2941||The Super Snapper FX
2945|||||||||Grime-Encrusted Ring
2946|1455|77.2|11.8|A|||2963||Seeing What Happens
2947||||A|||2945||Return of the Ring
2948|1455|36.2|3.8|A|||2947||Gnome Improvement
2949||||H|||2945||Return of the Ring
2950|1454|75.8|25.2|H|||2949||Nogg's Ring Redo
2951|||||||||The Sparklematic 5200!
2952|||||||2951||The Sparklematic 5200!
2954|1446|37.7|81.5||||2946 2966||The Stone Watcher
2962|1426|45.8|49.2|A|||2926||The Only Cure is More Green Glow
2963|1455|69.8|18.4|A|||2439||Portents of Uldum
2964|1455|77.2|11.8|A|||2977||A Future Task
2965|1456|34.6|47.2|H|||2440||Portents of Uldum
2966|1456|75.6|31.2|H|||2965||Seeing What Happens
2967|1446|37.7|81.5|H|||2954||Return to Thunder Bluff
2968|1456|75.4|31.4|H|||2967||A Future Task
2969|1444|65.8|45.6|A|||||Freedom for All Creatures
2970|1444|65.8|45.6|A|||2969||Doling Justice
2972|1444|65.8|45.6|A|||2970||Doling Justice
2973|1444|76|42.8|H|||||A New Cloak's Sheen
2974|1444|76|42.8|H|||2973||A Grim Discovery
2975|1444|74.2|44.6|H|||||The Ogres of Feralas
2976|1444|76|42.8|H|||2974||A Grim Discovery
2977|1446|37.7|81.5|A|||2954||Return to Ironforge
2978|1444|75.2|28.7|H|||||The Gordunni Scroll
2979|1444|74.2|44.6|H|||2978||Dark Ceremony
2980|1444|74.2|44.6|H|||2975||The Ogres of Feralas
2981|1454|75|34.2|H|||||A Threat in Feralas
2982|1444|31.8|45.6|A|||||The High Wilderness
2983|1411|54.4|42.6|H|7|2 6 8 96|||Call of Fire
2984|1412|47.4|62.6|H|7|2 6 8 96|||Call of Fire
2985|1411|54.4|42.6|H|7|2 6 8 96|||Call of Water
2986|1412|47.4|62.6|H|7|2 6 8 96|||Call of Water
2987|1444|75.6|44.2|H|||||Gordunni Cobalt
2988|1425|9.8|44.5|A|||||Witherbark Cages
2989|1425|9.8|44.5|A|||2988||The Altar of Zul
2990|1425|9.8|44.5|A|||2989||Thadius Grimshade
2991|1419|67|19.4|A|||2990||Nekrum's Medallion
2992|1419|67|19.4|A|||2991||The Divination
2993|1419|67|19.4|A|||2992||Return to the Hinterlands
2994|1425|9.8|44.5|A|||2993||Saving Sharpbeak
2995|1458|73.3|32.4|H|||||Lines of Communication
2996|1454|48.2|45.6|H|9|2 5 6 8|||Seeking Strahad
2997|1426|47.6|52|A|2|3|||The Tome of Divinity
2998|1429|41|66|A|2|1|||The Tome of Divinity
2999|1455|23.4|6.2|A|2|3|||The Tome of Divinity
3000|1453|48.6|50|A|2|3|||The Tome of Divinity
3001|1458|85|25.6|H|9|2 5 6 8|||Seeking Strahad
3002|1444|74.2|44.6|H|||2979||The Gordunni Orb
3022|1446|52.2|26.8|A|||||Handle With Care
3042|1446|51.4|28.8||||||Troll Temper
3062|1444|76|43.8|H|||||Dark Heart
3063|1444|76|43.8|H|||||Vengeance on the Northspring
3065|1411|42|68.4|H|1|8|788||Simple Tablet
3082|1411|42|68.4|H|3|8|788||Etched Tablet
3083|1411|42|68.4|H|4|8|788||Encrypted Tablet
3084|1411|42|68.4|H|7|8|788||Rune-Inscribed Tablet
3085|1411|42|68.4|H|5|8|788||Hallowed Tablet
3086|1411|42|68.4|H|8|8|788||Glyphic Tablet
3087|1411|42|68.4|H|3|2|788||Etched Parchment
3088|1411|42|68.4|H|4|2|788||Encrypted Parchment
3089|1411|42|68.4|H|7|2|788||Rune-Inscribed Parchment
3090|1411|42.1|68.3|H|9|2|788||Tainted Parchment
3091|1412|44.5|77.5|H|1|6|747||Simple Note
3092|1412|44.5|77.5|H|3|6|747||Etched Note
3093|1412|44.5|77.5|H|7|6|747||Rune-Inscribed Note
3094|1412|44.5|77.5|H|11|6|747||Verdant Note
3095|1420|30.8|66.2|H|1|5|364||Simple Scroll
3096|1420|30.8|66.2|H|4|5|364||Encrypted Scroll
3097|1420|30.8|66.2|H|5|5|364||Hallowed Scroll
3098|1420|30.8|66.2|H|8|5|364||Glyphic Scroll
3099|1420|30.8|66.2|H|9|5|364||Tainted Scroll
3100|1429|48.8|41.6|A|1|1|7||Simple Letter
3101|1429|48.9|41.6|A|2|1|7||Consecrated Letter
3102|1429|48.9|41.6|A|4|1|7||Encrypted Letter
3103|1429|48.9|41.6|A|5|1|7||Hallowed Letter
3104|1429|48.9|41.6|A|8|1|7||Glyphic Letter
3105|1429|48.8|41.6|A|9|1|7||Tainted Letter
3106|1426|29.9|71.2|A|1|3|179||Simple Rune
3107|1426|29.9|71.2|A|2|3|179||Consecrated Rune
3108|1426|29.9|71.2|A|3|3|179||Etched Rune
3109|1426|29.9|71.2|A|4|3|179||Encrypted Rune
3110|1426|29.9|71.2|A|5|3|179||Hallowed Rune
3112|1426|29.9|71.2|A|1|7|179||Simple Memorandum
3113|1426|29.9|71.2|A|4|7|179||Encrypted Memorandum
3114|1426|29.9|71.2|A|8|7|179||Glyphic Memorandum
3115|1426|29.9|71.2|A|9|7|179||Tainted Memorandum
3116|1438|58.6|44.2|A|1|4|456||Simple Sigil
3117|1438|58.6|44.2|A|3|4|456||Etched Sigil
3118|1438|58.6|44.2|A|4|4|456||Encrypted Sigil
3119|1438|58.6|44.2|A|5|4|456||Hallowed Sigil
3120|1438|58.6|44.2|A|11|4|456||Verdant Sigil
3121|1444|74.4|43.4|H|||||A Strange Request
3122|1454|49.6|50.6|H|||3121||Return to Witch Doctor Uzer'i
3123|1444|74.4|43.4|H|||3122||Testing the Vessel
3124|1444|74.4|43.4|H|||3123||Hippogryph Muisek
3125|1444|74.4|43.4|H|||3124||Faerie Dragon Muisek
3126|1444|74.4|43.4|H|||3125||Treant Muisek
3127|1444|74.4|43.4|H|||3126||Mountain Giant Muisek
3128|1444|74.4|43.4|H|||3122||Natural Materials
3129|1444|74.4|43.4|H|||3127 3128||Weapons of Spirit
3130|1444|30.3|46.2|A|||2867||Against the Hatecrest
3141|1447|60.8|66.4||||2744||Loramus
3161|1446|52.6|45.8||||||Gahz'ridian
3181|1427|73|77.2|A|||||The Horn of the Beast
3182|1432|18.2|84|A|||3181||Proof of Deed
3201|1455|74|17.8|A|||3182||At Last!
3221|1421|43.4|40.8|H|||449||Speak with Renferrel
3261|1413|52.2|31|H|||905||Jorn Skyseer
3281|1413|51.9|30.3|H|||869||Stolen Silver
3301|1413|52.3|31.9|H|||880||Mura Runetotem
3321|1446|51.4|28.7||||2771 2773 2772||Did You Lose This?
3341|1458|74|32.8|H|||||Bring the End
3361|1426|28.6|67.8|A|||||A Refugee's Quandary
3362|1446|51.6|26.8||||||Thistleshrub Valley
3364|1426|25|76|A|||||Scalding Mornbrew Delivery
3365|1426|28.8|66.4|A|||3364||Bring Back the Mug
3367|1427|63.8|60.8|A|||||Suntara Stones
3368|1427|74.5|19.3|A|||3367||Suntara Stones
3369|1413|48.2|32.8|H|||6981||In Nightmares
3370|1413|48.2|32.8|A|||6981||In Nightmares
3371|1455|71.3|11.8|A|||3368||Dwarven Justice
3372|1427|41.2|25.6|A|||3371||Release Them
3373|||||||||The Essence of Eranikus
3374|1435|13.7|71.7||||3373||The Essence of Eranikus
3376|1412|44.4|77.1|H|||||Break Sharptusk!
3377|1427|29.6|26.6|A|||||Prayer to Elune
3378|1427|29.6|26.6|A|||3377||Prayer to Elune
3379|1427|41|75||||||Shadoweaver
3380|1444|74.4|43.4|H|||||The Sunken Temple
3382|1447|53|87.8||||||A Crew Under Fire
3385|1427|41|75||||3379||The Undermarket
3402|1427|41|75||||3385||The Undermarket
3441|1427|39.1|39||||||Divine Retribution
3442|1427|39.1|39||||3441||The Flawless Flame
3443|1427|39.1|39||||3442||Forging the Shaft
3444|1446|52.6|45.8||||3445 3380||The Stone Circle
3445|1444|31.8|45.6|A|||||The Sunken Temple
3446|1446|52.6|45.8||||3444||Into the Depths
3447|1446|52.6|45.8||||3444||Secret of the Circle
3448|1455|77.2|11.8|A|||||Passing the Burden
3449|1455|31.2|4.6|A|||3448||Arcane Runes
3450|1455|31.2|4.6|A|||3448||An Easy Pickup
3451|1455|71|94.2|A|||3450||Signal for Pickup
3452|1427|39.1|39||||3443||The Flame's Casing
3453|1427|39.1|39||||3452||The Torch of Retribution
3454|1427|39.1|39||||3453||The Torch of Retribution
3461|1447|77.8|91.4|A|||3449||Return to Tymor
3462|1427|39.1|39||||3454||Squire Maltrake
3463|1427|39.1|39.1||||3462||Set Them Ablaze!
3481|1427|39|38.9||||3463||Trinkets...
3501|1419|51.8|35.6||||||Everything Counts In Large Amounts
3505|1447|22.2|51.4|H|||||Betrayed
3508|1447|60.8|66.4||||3141||Breaking the Ward
3509|1447|60.8|66.4||||3508||The Name of the Beast
3510|1447|77.2|42.8||||3509||The Name of the Beast
3511|1447|77.2|42.8||||3510||The Name of the Beast
3512|1435|13.7|71.7||||3374||In Eranikus' Own Words
3513||||H|||||The Runed Scroll
3514|1413|48.1|5.4|H|||3513||Horde Presence
3517|1447|22.4|51.4|H|||||Stealing Knowledge
3518|1447|22.4|51.4|H|||3517||Delivery to Magatha
3519|1438|54.6|33|A|||4495||A Friend in Need
3520|1446|67|22.4||||||Screecher Spirits
3521|1438|60.8|42|A|||3519||Iverron's Antidote
3522|1438|60.8|42|A|||3521||Iverron's Antidote
3523|||||||||Scourge of the Downs
3524|1439|36.6|45.6|A|||||Washed Ashore
3525|||||||3523||Extinguishing the Idol
3526|1458|75.6|74.6|H|||||Goblin Engineering
3527|1446|67|22.4||||3520||The Prophecy of Mosh'aru
3528|1446|66.8|22.4||||4787||The God Hakkar
3541|1447|22.4|51.4|H|||3517||Delivery to Jes'rimon
3542|1447|22.4|51.4|H|||3517||Delivery to Andron Gant
3561|1447|22.4|51.4|H|||3517||Delivery to Archmage Xylem
3562|1456|70.2|30.8|H|||3518||Magatha's Payment to Jediga
3563|1454|55.6|34|H|||3541||Jes'rimon's Payment to Jediga
3564|1458|54.6|75.6|H|||3542||Andron's Payment to Jediga
3565|1447|29.2|40.2|H|||3561||Xylem's Payment to Jediga
3566|1427|41.2|25.6|A|||3372||Rise, Obsidion!
3568|1458|48.8|71.7|H|||||Seeping Corruption
3569|1458|48.8|71.7|H|||3568||Seeping Corruption
3570|1458|48.8|71.7|H|||3569||Seeping Corruption
3601|1447|53.4|21.8||||||Kim'jael Indeed!
3602|1447|60.8|66.4||||3511||Azsharite
3621|1447|60.8|66.4||||3602||The Formation of Felbane
3625|1434|50.6|20.4||||3621||Enchanted Azsharite Fel Weaponry
3626|1434|50.6|20.4||||3625||Return to the Blasted Lands
3627|1435|34.3|66.2||||3626||Uniting the Shattered Amulet
3628|1435|34.3|66.2||||3627||You Are Rakh'likh, Demon
3629|1453|62.2|31.1|A|||||Goblin Engineering
3630|1453|62.2|31.1|A|||||Gnome Engineering
3631|1454|48.4|45.6|H|9||||Summon Felsteed
3632|1455|68.8|45.2|A|||||Gnome Engineering
3633|1413|62.6|36.2||||||Goblin Engineering
3634|1413|62.6|36.2|A|||||Gnome Engineering
3635|1458|75.6|74.6|H|||||Gnome Engineering
3636|1453|50.3|45.6|A|||||Bring the Light
3637|1413|62.6|36.2|H|||||Gnome Engineering
3638|1446|52.5|27.3||||3526 3629 3633 4181|1|The Pledge of Secrecy
3639|1446|52.5|27.3||||3638||Show Your Work
3640|1455|69.8|50.2|A|||3630||The Pledge of Secrecy
3641|1455|69.8|50.2|A|||3640||Show Your Work
3642|1434|28.2|76.2|H|||3635 3637|1|The Pledge of Secrecy
3643|1434|28.2|76.2|H|||3642||Show Your Work
3661|1438|55.5|92.1|A|||||Favored of Elune?
3681|1455|23.4|6.2|A|2|1|||The Tome of Divinity
3701|1455|38.4|55.3|A|||3702||The Smoldering Ruins of Thaurissan
3702|1455|38.4|55.3|A|||||The Smoldering Ruins of Thaurissan
3721|1434|28.2|76.2||||648 836 2767||An OOX of Your Own
3741|1433|24.2|53.6|A|||||Hilary's Necklace
3761|1456|78.4|28.4|H|||||Un'Goro Soil
3762|1456|45.8|64.4|H|||||Assisting Arch Druid Runetotem
3763|1457|67.4|15.7|A|||||Assisting Arch Druid Staghelm
3764|1457|35.2|9|A|||3763 3790 3789|1|Un'Goro Soil
3765|1453|36.2|67.6|A|||||The Corruption Abroad
3781|1457|34.8|8.8|A|||3764||Morrowgrain Research
3782|1456|78.4|28.4|H|||3761||Morrowgrain Research
3783|1452|60.8|37.6||||||Are We There, Yeti?
3784|1458|67.6|38.2|H|||||Assisting Arch Druid Runetotem
3785|1457|35.2|8|A|||3781||Morrowgrain Research
3786|1456|70.8|33.8|H|||3782||Morrowgrain Research
3787|1453|54.3|84|A|||3785||Jonespyre's Request
3788|1444|31|43.4|A|||3785||Jonespyre's Request
3789|1453|60.4|75.3|A|||||Assisting Arch Druid Staghelm
3790|1455|18.1|51.5|A|||||Assisting Arch Druid Staghelm
3791|1444|32.4|43.8|A|||||The Mystery of Morrowgrain
3801|1428|29|28.9||||||Dark Iron Legacy
3802|1428|29|28.9||||3801||Dark Iron Legacy
3821|1418|3.4|48|H|||||Dreadmaul Rock
3822|1428|79.8|45.4|H|||3821||Krom'Grul
3823|1428|84.6|68.8|A|||||Extinguish the Firegut
3824|1428|84.6|68.6|A|||3823||Gor'tesh the Brute Lord
3825|1428|84.6|68.8|A|||3824||Ogre Head On A Stick = Party
3841|1444|65.8|45.6|A|||2972||An Orphan Looking For a Home
3842|1441|78.4|74.7|A|||3841||A Short Incubation
3843|1441|78.4|74.7|A|||3842||The Newest Member of the Family
3844|1449|63.1|68.5||||||It's a Secret to Everybody
3845|1449|63.1|68.5||||3844||It's a Secret to Everybody
3881|1449|43.9|7.1||||||Expedition Salvation
3882|1449|43.6|7.4||||||Roll the Bones
3883|1449|43.8|7.2||||||Alien Ecology
3884|||||||||Williden's Journal
3901|1420|30.8|66.2|H|||364||Rattling the Rattlecages
3902|1420|31.6|65.6|H|||376||Scavenging Deathknell
3903|1429|48.2|42.8|A|||18||Milly Osworth
3904|1429|50.7|39.3|A|||3903||Milly's Harvest
3905|1429|50.7|39.3|A|||3904||Grape Manifest
3906|1418|3.3|48.3|H|||||Disharmony of Flame
3907|1418|3.3|48.3|H|||3906||Disharmony of Fire
3908|1449|44.6|8.2||||3845||It's a Secret to Everybody
3909|1452|31.2|45.2||||3908||The Videre Elixir
3911|||||||||The Last Element
3912|1452|31.2|45.2||||3909||Meet at the Grave
3913|1446|54|23.4||||3912||A Grave Situation
3914|1446|53.9|29||||3913||Linken's Sword
3921|1413|63|37.2|H|||902||Wenikee Boltbucket
3922|1413|49|11.2|H|||3921||Nugget Slugs
3923|1413|49|11.2|H|||3922||Rilli Greasygob
3924|1454|76.5|24.5|H|||3923||Samophlange Manual
3941|1449|44.6|8.2||||3914||A Gnome's Assistance
3942|1449|41.8|2.6||||3941||Linken's Memory
3961|1449|41.8|2.6||||4005||Linken's Adventure
3962|1449|44.6|8.2||||3961||It's Dangerous to Go Alone
3981|1418|5.8|47.6|H|||3906||Commander Gor'shak
3982||||H|||3981||What Is Going On?
4001||||H|||3982||What Is Going On?
4002|1454|31.6|37.8|H|||4001||The Eastern Kingdoms
4003|1454|31.6|37.8|H|||4002||The Royal Rescue
4004||||H|||4003||The Princess Saved?
4005|1448|51.2|81.6||||4084||Aquementas
4021|1413|45.3|28.4|H|||852||Counterattack!
4022|1428|95.1|31.6||||3481||A Taste of Flame
4024|1428|95.1|31.6||||4022 4023|1|A Taste of Flame
4061|1418|3|47.8|H|||||The Rise of the Machines
4062|1418|3|47.8|H|||4061||The Rise of the Machines
4063|1418|25.9|44.9|H|||4062||The Rise of the Machines
4081|1418|3.9|47.4|H|||||KILL ON SIGHT: Dark Iron Dwarves
4082|1418|3.9|47.4|H|||4081||KILL ON SIGHT: High Ranking Dark Iron Officials
4083|||||||||The Spectral Chalice
4084|1448|51.2|81.6||||3942||Silver Heart
4101|1448|54.1|86.8|A|||||Cleansing Felwood
4102|1448|46.7|83.1|H|||||Cleansing Felwood
4120|1444|76|43.8|H|||||The Strength of Corruption
4121|1428|40.2|34.2|H|||4122||Precarious Predicament
4122|1418|5.9|47.6|H|||4082||Grark Lorkrub
4123|1428|65.2|23.9||||||The Heart of the Mountain
4124|1444|30.4|46.2|A|||||The Missing Courier
4125|1444|31.9|45.1|A|||4124||The Missing Courier
4126|1426|46.8|52.4|A|||||Hurley Blackbreath
4127|1444|45.4|65|A|||4125||Boat Wreckage
4128|1419|63.6|20.6|A|||||Ragnar Thunderbrew
4129|1444|31.9|45.1|A|||4127||The Knife Revealed
4130|1444|32.5|43.8|A|||4129||Psychometric Reading
4131|1444|31.9|45.1|A|||4130||The Woodpaw Gnolls
4132|1418|5.8|47.5|H|||4121||Operation: Death to Angerforge
4133|1458|50.1|68|H|||||Vivian Lagrave
4134|1418|2.9|47.8|H|||||Lost Thunderbrew Recipe
4135|1444|73.3|56.3|A|||4131||The Writhing Deep
4136|1428|66.1|21.9||||||Ribbly Screwspigot
4141|1449|42.9|9.6|A|||||Muigin and Larion
4142|1449|42.9|9.6|A|||4141||A Visit to Gregan
4143|1444|45.1|25.6|A|||4142||Haze of Evil
4144|1449|42.9|9.6|A|||4143||Bloodpetal Sprouts
4145|1449|45.6|8.6|H|||||Larion and Muigin
4146|1413|62.5|38.7|H|||4147||Zapper Fuel
4147|1449|45.6|8.6|H|||4145||Marvon's Workshop
4148|1449|45.6|8.6|H|||4146||Bloodpetal Zapper
4161|1438|57|61.2|A|||||Recipe of the Kaldorei
4181|1455|68.8|45.2|A|||||Goblin Engineering
4182|1428|85.8|69|A|||||Dragonkin Menace
4183|1428|85.8|69|A|||4182||The True Masters
4184|1433|24.9|44.4|A|||4183||The True Masters
4185|1453|80.2|38.4|A|||4184||The True Masters
4186|1453|80.2|38.4|A|||4185||The True Masters
4201|||||||||The Love Potion
4223|1433|24.9|44.4|A|||4186||The True Masters
4224|1428|84.7|69|A|||4223||The True Masters
4241|1428|84.7|69|A|||4224||Marshal Windsor
4242||||A|||4241||Abandoned Hope
4243|1449|46.4|13.5||||||Chasing A-Me 01
4244|1449|67.6|16.8||||4243||Chasing A-Me 01
4245|1449|67.6|16.8||||4244||Chasing A-Me 01
4261|1448|49.5|29.7|A|||4442||Ancient Spirit
4262|1428|85.4|70.1|A|||||Overmaster Pyron
4263|1428|85.4|70.1|A|||4262||Incendius!
4264||||A|||4242||A Crumpled Up Note
4265|1444|72.1|63.7|A|||4135||Freed from the Hive
4266|1444|31.8|45.2|A|||4265||A Hero's Welcome
4267|1444|30.3|46.2|A|||4266||Rise of the Silithid
4281|1444|73.3|56.3|A|||4135||Thalanaar Delivery
4282||||A|||4264||A Shred of Hope
4283|1428|84.6|68.8|A|||||FIFTY! YEP!
4284|1449|41.8|2.6||||||Crystals of Power
4285|1449|41.8|2.6||||4284||The Northern Pylon
4286|1428|84.6|68.7|A|||||The Good Stuff
4287|1449|41.8|2.6||||4284||The Eastern Pylon
4288|1449|41.8|2.6||||4284||The Western Pylon
4289|1449|71.6|76||||||The Apes of Un'Goro
4290|1449|71.6|76||||||The Fare of Lar'korwi
4291|1449|71.6|76||||4290||The Scent of Lar'korwi
4292|1449|71.6|76||||4291||The Bait for Lar'korwi
4293|1458|47.6|73|H|||||A Sample of Slime...
4294|1458|47.6|73|H|||||... and a Batch of Ooze
4296|1428|65.2|23.8||||||Tablet of the Seven
4297|1425|14.1|43.6|A|||3843||Food for Baby
4298|1425|14.1|43.6|A|||4297||Becoming a Parent
4300|1454|55.6|34.2|H|||||Bone-Bladed Weapons
4301|1449|71.6|76||||4289||The Mighty U'cha
4321|1449|41.8|2.6||||4287 4285 4288||Making Sense of It
4322||||A|||4282||Jail Break!
4324|1446|67|24||||||Yuka Screwspigot
4341|1455|39.1|56.2|A|||3701||Kharan Mighthammer
4342||||A|||4341||Kharan's Tale
4361||||A|||4342||The Bearer of Bad News
4362|1455|39.1|56.2|A|||4361||The Fate of the Kingdom
4363||||A|||4362||The Princess's Surprise
4402|1411|42.6|67.2|H|||788||Galgar's Cactus Apple Surprise
4421|1448|51.4|81.5|A|||||The Corruption of the Jadefire
4441|1448|51.4|81.5|A|||939||Felbound Ancients
4442|1448|51.2|81.6|A|||4441||Purified!
4449|1427|65.5|62.2||||||Caught!
4450|1427|65.5|62.2||||4449||Ledger from Tanaris
4451|1427|65.6|62.5||||||The Key to Freedom
4485|1453|49.6|49.9|A|2|1 3|||The Tome of Nobility
4486|1455|23.6|6.6|A|2|1 3|||The Tome of Nobility
4487|1455|50.2|6|A|9||||Summon Felsteed
4488|1453|39.6|84.6|A|9||||Summon Felsteed
4489|1458|86|15.6|H|9||||Summon Felsteed
4490|1413|62.6|35.4||9||4487 3631 4488 4489|1|Summon Felsteed
4491|1449|52|50||||4492||A Little Help From My Friends
4492|1449|43.6|8.5||||||Lost!
4493|1457|42|85.8|A|||162||March of the Silithid
4494|1454|56.4|46.6|H|||32||March of the Silithid
4495|1438|60.8|42|A|||||A Good Friend
4496|1446|50.8|27||||4494 4493||Bungle in the Jungle
4501|1449|43.6|8.4||||||Beware of Pterrordax
4502|1413|62.4|38.6||||||Volcanic Activity
4503|1449|44.2|11.6||||||Shizzle's Flyer
4504|1446|51.6|26.8||||||Super Sticky
4505|1448|34.2|52.4|H|||||Well of Corruption
4506|1448|34.2|52.4|H|||4504||Corrupted Sabers
4507|1446|50.9|27||||4496||Pawn Captures Queen
4508|1446|50.9|27|A|||4507||Calm Before the Storm
4509|1446|50.9|27|H|||4507||Calm Before the Storm
4510|1457|42|85.8|A|||4508||Calm Before the Storm
4511|1454|56.4|46.6|H|||4509||Calm Before the Storm
4512|1455|75.4|23.4|A|||||A Little Slime Goes a Long Way
4513|1455|75.4|23.4|A|||4512||A Little Slime Goes a Long Way
4521|1448|34.6|52.6|H|||||Wild Guardians
4542|1441|32.2|22.2|H|||||Message to Freewind Post
4581|1440|34.7|48.9|A|||||Kayneth Stillwind
4601|||||||||The Sparklematic 5200!
4602|||||||||The Sparklematic 5200!
4605|||||||4601||The Sparklematic 5200!
4606|||||||4602||The Sparklematic 5200!
4621|1434|30.6|90.6||||||Avast Ye, Admiral!
4641|1411|43.2|68.4|H|||||Your Place In The World
4642|1458|47.6|73|H|||4294 4293||Melding of Influences
4681|1439|36.6|45.6|A|||3524||Washed Ashore
4701|1428|85.6|69|A|||||Put Her Down
4721|1448|34.6|52.6|H|||4741||Wild Guardians
4722|1439|37.2|62.2|A|||4681||Beached Sea Turtle
4723|1439|42|31.6|A|||4681||Beached Sea Creature
4724|1418|5.8|47.6|H|||||The Pack Mistress
4725|1439|44.2|20.7|A|||4681||Beached Sea Turtle
4726|1428|65.2|23.8||||||Broodling Essence
4727|1439|53.1|18.1|A|||4681||Beached Sea Turtle
4728|1439|36|70.8|A|||4681||Beached Sea Creature
4729|1428|65.8|22||||||Kibler's Exotic Pets
4730|1439|32.7|80.9|A|||4681||Beached Sea Creature
4731|1439|31.7|83.7|A|||4681||Beached Sea Turtle
4732|1439|31.2|85.6|A|||4681||Beached Sea Turtle
4733|1439|31.2|87.4|A|||4681||Beached Sea Creature
4734|1428|65.2|23.8||||||Egg Freezing
4735|1428|65.2|23.8||||4734||Egg Collection
4736|1455|50.2|6|A|9||||In Search of Menara Voidrender
4737|1454|48.4|45.6|H|9||||In Search of Menara Voidrender
4738|1453|39.6|84.6|A|9||||In Search of Menara Voidrender
4739|1458|86|15.6|H|9||||In Search of Menara Voidrender
4740|1439|37.2|44.2|A|||||WANTED: Murkdeep!
4741|1448|34.6|52.6|H|||4521||Wild Guardians
4742|||||||||Seal of Ascension
4743|||||||4742||Seal of Ascension
4761|1439|39.4|43.5|A|||984||Thundris Windweaver
4762|1439|37.4|40.2|A|||4761||The Cliffspring River
4763|1439|37.4|40.2|A|||4762||The Blackwood Corrupted
4764|1428|84.8|69|A|||4766||Doomrigger's Clasp
4765|1428|84.8|69|A|||4764||Delivery to Ridgewell
4766|1453|76.9|47.6|A|||||Mayara Brightwing
4767|1441|44.8|49|H|||||Wind Rider
4768|1418|3|47.6|H|||||The Darkstone Tablet
4769|1458|49.8|68.2|H|||||Vivian Lagrave and the Darkstone Tablet
4770|1441|17.8|40.6|H|||||Homeward Bound
4771|1423|71.7|50||||5531||Dawn's Gambit
4781|1413|62.4|35.4||9||1796||Components for the Enchanted Gold Bloodrobe
4782|1434|28.6|76.8||9||4781||Components for the Enchanted Gold Bloodrobe
4783|1413|62.4|35.4||9||4782||Components for the Enchanted Gold Bloodrobe
4784|1413|62.4|35.4||9||4783||Components for the Enchanted Gold Bloodrobe
4786|1413|62.4|35.4||9||4784||The Completed Robe
4787|1446|67|22.4||||3527||The Ancient Egg
4788|1446|66.8|24||||5065||The Final Tablets
4808|1428|65.2|23.8||||4726||Felnok Steelspring
4809|1452|61.6|38.6||||4808||Chillwind Horns
4810|1452|61.6|38.6||||4809||Return to Tinkee
4811|1439|37.7|43.4|A|||||The Red Crystal
4812|1439|37.7|43.4|A|||4811||As Water Cascades
4813|1439|47.3|48.7|A|||4812||The Fragments Within
4821|1441|44.6|50.3|H|||||Alien Egg
4841|1441|45.6|50.8|H|||||Pacify the Centaur
4842|1452|31.2|45.2||||980||Strange Sources
4861|1452|52|30.4|A|||||Enraged Wildkin
4862|1428|65.8|22||||||En-Ay-Es-Tee-Why
4863|1452|59|59.7|A|||4861||Enraged Wildkin
4864|1452|61.4|60.6|A|||4863||Enraged Wildkin
4865|1441|44.6|50.3|H|||4821||Serpent Wild
4866|1428|65|23.6||||||Mother's Milk
4867|||||||||Urok Doomhowl
4881|1441|21.2|32|H|||||Assassination Plot
4882||||H|||4741||Guarding Secrets
4883|1448|34.6|52.6|H|||4882||Guarding Secrets
4901|1452|63|59.4|A|||979||Guardians of the Altar
4902|1438|55.5|92.1|A|||4901||Wildkin of Elune
4903|1418|5.8|47.6|H|||||Warlord's Command
4904|1441|38|26.6|H|||||Free at Last
4906|1448|51.4|81.5|A|||4421||Further Corruption
4907|1452|61.6|38.6||||4810||Tinkee Steamboil
4921|1413|52|31.6|H|||||Lost in Battle
4941|1418|5.8|47.6|H|||4903||Eitrigg's Wisdom
4961|1445|46|57||9||1799||Cleansing of the Orb of Orahil
4962|1413|62.5|35.5||9||||Shard of a Felhound
4963|1413|62.6|35.2||9||||Shard of an Infernal
4964|1413|62.4|35.4||9||4976 4962||The Completed Orb of Dar'Orahil
4965|1455|50.2|6|A|9||||Knowledge of the Orb of Orahil
4966|1441|21.3|32|H|||4881||Protect Kanati Greycloud
4967|1454|48.4|45.6|H|9||||Knowledge of the Orb of Orahil
4968|1453|39.6|84.6|A|9||||Knowledge of the Orb of Orahil
4969|1458|86|15.6|H|9||||Knowledge of the Orb of Orahil
4971|1422|39.4|66.8||||||A Matter of Time
4972|1422|39.4|66.8||||4971||Counting Out Time
4974|1454|32|37.8|H|||4941||For The Horde!
4975|1413|62.4|35.4||9||4976 4963||The Completed Orb of Noh'Orahil
4976|1445|46|57||9||4961||Returning the Cleansed Orb
4981|1418|5.8|47.6|H|||||Operative Bijou
4982||||H|||||Bijou's Belongings
4983||||H|||4982||Bijou's Reconnaissance Report
4984|1422|53.6|64.6||||||The Wildlife Suffers Too
4985|1422|53.6|64.6||||4984||The Wildlife Suffers Too
4986|1422|53.7|64.7|A|||4985||Glyphed Oaken Branch
4987|1422|53.7|64.7|H|||4985||Glyphed Oaken Branch
5001||||A|||||Bijou's Belongings
5002||||A|||5001||Message to Maxwell
5021|1422|38.4|54||||||Better Late Than Never
5022|1422|38.7|55.2|A|||5021||Better Late Than Never
5023|1422|38.7|55.2|H|||5021||Better Late Than Never
5041|1413|51.5|30.9|H|||871||Supplies for the Crossroads
5047|||||||||Pip Quickwit, At Your Service!
5048|1453|57.3|48.1|A|||5022||Good Natured Emma
5049|1458|69.6|43.6|H|||5023||The Jeremiah Blues
5050|1453|60.2|57||||||Good Luck Charm
5051|1422|38.4|54||||5050||Two Halves Become One
5052|1413|44.5|59.3|H|||878||Blood Shards of Agamaggan
5054|1452|61.8|38.4|H|||||Ursius of the Shardtooth
5055|1452|61.8|38.4|H|||5054||Brumeran of the Chillwind
5056|1452|61.8|38.4|H|||5055||Shy-Rotam
5057|1452|61.8|38.4|H|||5056||Past Endeavors
5058|1422|47.8|50.7||||||Mrs. Dalson's Diary
5060|1422|47.4|49.7||||||Locked Away
5061|1450|56.2|30.6|A|11|4|||Aquatic Form
5062|1441|21.6|32.3|H|||4865||Sacred Fire
5064|1441|45.6|50.8|H|||4841||Grimtotem Spying
5065|1446|66.8|24||||3528||The Lost Tablets of Mosh'aru
5081|1428|84.6|68.8|A|||5002||Maxwell's Mission
5082|1452|31.2|45.2||||||Threat of the Winterfall
5083|||||||||Winterfall Firewater
5084|1452|31.2|45.2||||5083||Falling to Corruption
5085|1448|60.2|5.9||||5084||Mystery Goo
5086|1452|31.2|45.2||||5085||Toxic Horrors
5087|1452|31.2|45.2||||5086||Winterfall Runners
5088|1456|69.8|30.9|H|||5062||Arikara
5089||||A|||||General Drakkisath's Command
5090|1455|54.3|48|A|||||A Call to Arms: The Plaguelands!
5092|1422|42.7|84.1|A|||5066 5090 5091|1|Clear the Way
5093|1454|46.6|64.6|H|||||A Call to Arms: The Plaguelands!
5094|1458|64|44|H|||||A Call to Arms: The Plaguelands!
5095|1456|41.4|54.2|H|||||A Call to Arms: The Plaguelands!
5096|1420|83|69|H|||||Scarlet Diversions
5097|1422|42.7|84|A|||5092||All Along the Watchtowers
5098|1422|26.5|56|H|||5096||All Along the Watchtowers
5102|1428|84.6|68.8|A|||5089||General Drakkisath's Demise
5103|||||||||Hot Fiery Death
5121|1452|31.2|45.2||||5087||High Chief Winterfall
5123|1452|69.6|38.2||||5087||The Final Piece
5124|1452|61|38.8||||5103||Fiery Plate Gauntlets
5125|||||||5122||Aurius' Reckoning
5126|1452|63.8|73.8||||||Lorax's Tale
5127|1452|63.8|73.8||||5126||The Demon Forge
5128|1452|31.2|45.2||||5123||Words of the High Chief
5141|1447|37.4|65.4|A|||||Dragonscale Leatherworking
5142|1422|49.2|78.4||||||Little Pamela
5143|1444|89.4|46.5|A|||2853||Tribal Leatherworking
5144|1427|63.6|76|A|||||Elemental Leatherworking
5145|1418|62.6|57.4|H|||||Dragonscale Leatherworking
5146|1417|28.2|45|H|||||Elemental Leatherworking
5147|1441|46|50.9|H|||||Wanted - Arnak Grimtotem
5148|1434|36.6|34.2|H|||2860||Tribal Leatherworking
5149|1423|31.1|78||||5142 5601|1|Pamela's Doll
5151|1441|21.4|32.5|H|||||Hypercapacitor Gizmo
5152|1423|31.1|78||||5149||Auntie Marlene
5153|1422|49.2|78.4||||5152||A Strange Historian
5154|1422|39.4|66.8||||5153||The Annals of Darrowshire
5155|1448|51.2|82.2||||||Forces of Jaedenar
5156|1448|50.9|81.6||||||Verifying the Corruption
5157|1448|51.2|82.2||||5155||Collection of the Corrupt Water
5158|1448|51.2|82.2||||5157||Seeking Spiritual Aid
5159|1413|65.8|43.8||||5158||Cleansed Water Returns to Felwood
5160|||||||||The Matron Protectorate
5161|1452|54.4|51.2||||5160||Wrath of the Blue Flight
5162|1452|54.4|51.2||||5161||Wrath of the Blue Flight
5163|1452|60.8|37.6||||977||Are We There, Yeti?
5164|1422|39.4|66.8||||5162||Catalogue of the Wayward
5165|1448|51.2|82.2||||5159||Dousing the Flames of Protection
5166|1422|39.4|66.7||||5164||Breastplate of the Chromatic Flight
5167|1422|39.4|66.7||||5164||Legplates of the Chromatic Defier
5168|1423|71.6|50.1||||5210||Heroes of Darrowshire
5181|1423|71.6|50.1||||5210||Villains of Darrowshire
5202|||||||||A Strange Red Key
5203|1448|36.2|55.4||||5202||Rescue From Jaedenar
5204|1448|51.3|82||||5203||Retribution of the Light
5206|1423|71.6|50.1||||5181 5168 5154||Marauders of Darrowshire
5210|1422|39.4|66.8||||5154||Brother Carlin
5211|1423|71.6|50.1||||5241||Defenders of Darrowshire
5212|1423|71.6|49.9||||||The Flesh Does Not Lie
5213|1423|71.6|49.9||||5212||The Active Agent
5214|1423|71.8|48.4||||||The Great Ezra Grimm
5215|1422|42.7|84|A|||5092||The Scourge Cauldrons
5216|1422|43|84.5|A|||||Target: Felstone Field
5217|1422|37.2|56.8|A|||||Return to Chillwind Camp
5219|1422|43|84.5|A|||||Target: Dalson's Tears
5220|1422|46.2|51.9|A|||||Return to Chillwind Camp
5222|1422|43|84.5|A|||||Target: Writhing Haunt
5223|1422|53|65.6|A|||||Return to Chillwind Camp
5225|1422|43|84.5|A|||||Target: Gahrron's Withering
5226|1422|62.5|58.5|A|||||Return to Chillwind Point
5228|1422|26.5|56|H|||5096||The Scourge Cauldrons
5229|1422|26.4|59.1|H|||||Target: Felstone Field
5230|1422|37.2|56.8|H|||||Return to the Bulwark
5231|1422|26.4|59.1|H|||||Target: Dalson's Tears
5232|1422|46.2|51.9|H|||||Return to the Bulwark
5233|1422|26.4|59.1|H|||||Target: Writhing Haunt
5234|1422|53|65.6||||||Return to the Bulwark
5235|1422|26.4|59.1|H|||||Target: Gahrron's Withering
5236|1422|62.5|58.5|H|||||Return to the Bulwark
5237|1422|42.7|84|A|||||Mission Accomplished!
5238|1422|26.5|56|H|||||Mission Accomplished!
5241|1423|31.1|78||||5149||Uncle Carlin
5242|1448|51.2|82.2||||5165||A Final Blow
5243|1423|71.8|48.3||||||Houses of the Holy
5244|1452|52|30.2|A|||5250 5249|1|The Ruins of Kel'Theril
5245|1452|52|30.4|A|||5244||Troubled Spirits of Kel'Theril
5246|1423|46.4|16|A|||5245||Fragments of the Past
5247|1423|46.4|16|A|||5246||Fragments of the Past
5248|1423|46.4|16|A|||5247||Tormented By the Past
5249|1448|50.8|81.6|A|||||To Winterspring!
5250|1438|55.4|92.2|A|||||Starfall
5251|1423|71.6|50.1||||||The Archivist
5252|1452|56.2|44.4|A|||5248||Remorseful Highborne
5253|1452|52|30.2|A|||5252||The Crystal of Zin-Malor
5261|1429|48.2|42.9|A|||783||Eagan Peltskinner
5262|||||||5251||The Truth Comes Crashing Down
5263|1423|71.6|50.1||||5262||Above and Beyond
5264|1423|71.6|50.1||||5263||Lord Maxwell Tyrosus
5265|1423|71.8|48.4||||5264||The Argent Hold
5281|1423|70|53.7||||||The Restless Souls
5282|1423|11.3|26.5||||5281||The Restless Souls
5301|1454|79.8|23.8|H|||||The Art of the Armorsmith
5302|1454|79.6|23.6|H|||||The Way of the Weaponsmith
5306|1452|61.2|37||||||Snakestone of the Shadow Huntress
5307|1452|61.2|37.2||||||Corruption
5321|1439|44.4|76.4|A|||||The Sleeper Has Awakened
5341|1422|26.4|58.8|H|||||Barov Family Fortune
5342|1420|83.1|71.6|H|||5341||The Last Barov
5343|1416|79.8|28.6|A|||||Barov Family Fortune
5344|1422|43.5|83.7|A|||5343||The Last Barov
5361|1441|45.6|50.8|H|||||Family Tree
5381|1443|25.8|68.2|H|||||Hand of Iruxos
5382|1422|70.2|73.7||||||Doctor Theolen Krastinov, the Butcher
5384|1422|70.2|73.7||||5515||Kirtonos the Herald
5385|1448|38.4|50.4||||5204||The Remains of Trey Lightforge
5386|1443|55.4|55.8|H|||||Catch of the Day
5401|1422|43|83.5||||||Argent Dawn Commission
5405|1422|26.6|55.5||||||Argent Dawn Commission
5441|1411|44.6|68.6|H|||||Lazy Peons
5461|1422|70.6|74.1||||5384||The Human, Ras Frostwhisper
5462|1422|70.6|74.1||||5461||The Dying, Ras Frostwhisper
5463|1423|71.9|48.3||||5462||Menethil's Gift
5464|||||||5463||Menethil's Gift
5465|1423|71.9|48.3||||5464||Soulbound Keepsake
5466|1422|70.6|74.1||||5465||The Lich, Ras Frostwhisper
5481|1420|49.6|56.6|H|||||Gordo's Task
5482|1420|58.2|49.8|H|||5481||Doom Weed
5501|1443|62.3|39||||||Bone Collector
5502|1454|70.8|25.6|H|||925 915||A Warden of the Horde
5503|1423|71.6|50.1||||||Argent Dawn Commission
5504|1422|26.6|55.2|H|||||Mantles of the Dawn
5505|1422|42.7|83.8|A|||5803||The Key to Scholomance
5507|1422|42.8|83.7|A|||||Mantles of the Dawn
5511|1422|26.5|56|H|||5804||The Key to Scholomance
5513|1423|71.8|50.2||||||Mantles of the Dawn
5514|1422|26.7|56.3|H|||||Mold Rhymes With...
5515|1422|70.2|73.7||||5382||Krastinov's Bag of Horrors
5518|||||||||The Gordok Ogre Suit
5522|1428|65.2|23.8||||4735||Leonid Barthalomew
5525|||||||||Free Knot!
5526|1450|51.7|45.1||||5527||Shards of the Felvine
5528|||||||||The Gordok Taste Test
5529|1423|71.7|50||||||Plagued Hatchlings
5531|1423|71.9|48.3||||5522||Betina Bigglezink
5533|1422|42.7|84|A|||5097||Scholomance
5534|1447|53.4|21.8||||3601||Kim'jael's "Missing" Equipment
5535|1447|11.4|78.2||||||Spiritual Unrest
5536|1447|11.4|78.2||||||A Land Filled with Hatred
5537|1422|42.7|83.8|A|||||Skeletal Fragments
5538|1422|42.7|83.8|A|||||Mold Rhymes With...
5541|1426|50|49.4|A|||||Ammo for Rumbleshot
5542|1423|5.2|35.5||||||Demon Dogs
5543|1423|5.2|35.5||||||Blood Tinged Skies
5544|1423|5.2|35.5||||||Carrion Grubbage
5545|1429|81.4|66.1|A|||||A Bundle of Trouble
5561|1443|60.8|61.8||||||Kodo Roundup
5581|1443|25.8|68.2|H|||5381||Portals of the Legion
5601|1452|61.2|39||||||Sister Pamela
5621|1438|55.6|56.8|A|5|4|||Garments of the Moon
5622|1438|59.2|40.4|A|5|4|||In Favor of Elune
5623|1429|49.8|39.6|A|5|1|||In Favor of the Light
5624|1429|43.4|65.6|A|5|1|||Garments of the Light
5625|1426|47.2|52.2|A|5|3|||Garments of the Light
5626|1426|28.6|66.4|A|5|3|||In Favor of the Light
5627|1457|39.2|81|A|5|4|||Stars of Elune
5628|1429|43.4|65.6|A|5|4|||Returning Home
5629|1438|55.6|56.8|A|5|4|||Returning Home
5630|1426|47.2|52.2|A|5|4|||Returning Home
5631|1453|49.5|45.2|A|5|4|||Returning Home
5632|1453|35.8|63.3|A|5|4|||Returning Home
5633|1455|24.6|9.2|A|5|4|||Returning Home
5636|1438|55.6|56.8|A|5|3|||Desperate Prayer
5637|1426|47.2|52.2|A|5|3|||Desperate Prayer
5638|1453|35.8|63.3|A|5|3|||Desperate Prayer
5639|1455|26.4|7.6|A|5|3|||Desperate Prayer
5640|1457|39.6|80.8|A|5|3|||Desperate Prayer
5641|1455|25|8.2|A|5|3|||A Lack of Fear
5642|1456|26|15.8|H|5|8|||Shadowguard
5643|1458|49|18.3|H|5|8|||Shadowguard
5644|1456|26|15.8|H|5|5|||Dark Sacrifice
5645|1453|49.7|44.9|A|5|3|||A Lack of Fear
5646|1454|35.6|87.6|H|5|5|||Dark Sacrifice
5647|1457|39.2|81|A|5|3|||A Lack of Fear
5648|1411|54.2|42.8|H|5|8|5649||Garments of Spirituality
5649|1411|42.4|68.8|H|5|8|||In Favor of Spirituality
5650|1420|61.6|52.2|H|5|5|5651||Garments of Darkness
5651|1420|31|66|H|5|5|||In Favor of Darkness
5652|1454|35.6|87.6|H|5|8|||Hex of Weakness
5654|1411|54.2|42.8|H|5|8|||Hex of Weakness
5655|1412|46.2|62.2|H|5|8|||Hex of Weakness
5656|1456|26|15.8|H|5|8|||Hex of Weakness
5657|1458|49|18.3|H|5|8|||Hex of Weakness
5658|1458|49|18.3|H|5|5|||Touch of Weakness
5660|1411|54.2|42.8|H|5|5|||Touch of Weakness
5661|1412|46.2|62.2|H|5|5|||Touch of Weakness
5662|1454|35.6|87.6|H|5|5|||Touch of Weakness
5663|1456|26|15.8|H|5|5|||Touch of Weakness
5672|1457|39.2|81|A|5|4|||Elune's Grace
5673|1453|49.7|45|A|5|4|||Elune's Grace
5675|1455|25|8.2|A|5|4|||Elune's Grace
5676|1453|49.7|45|A|5|1|||Arcane Feedback
5677|1455|26.4|7.6|A|5|1|||Arcane Feedback
5678|1457|40|80|A|5|1|||Arcane Feedback
5679|1458|49|18.3|H|5|5|||Dark Sacrifice
5680|1454|35.6|87.6|H|5|8|||Shadowguard
5713|1439|45.9|90.3|A|||||One Shot. One Kill.
5721|1422|39.4|66.8||||5941||The Battle of Darrowshire
5722|1456|70.6|31.4|H|||||Searching for the Lost Satchel
5723|1456|70.6|31.4|H|||||Testing an Enemy's Strength
5724||||H|||5722||Returning the Lost Satchel
5725|1458|56.2|91.8|H|||||The Power to Destroy...
5726|1454|32|37.8|H|||||Hidden Enemies
5727|1454|32|37.8|H|||5726||Hidden Enemies
5728|1454|32|37.8|H|||5727||Hidden Enemies
5729|1454|32|37.8|H|||5728||Hidden Enemies
5730|1454|49.6|50.6|H|||5729||Hidden Enemies
5741|1443|38.8|27.2||||||Sceptre of Light
5742|1423|5|35.5||||5543 5544 5542||Redemption
5761|1454|49.6|50.6|H|||5727||Slaying the Beast
5762|1441|77.8|77.2||||||Hemet Nesingwary
5763|1443|25|72.2|H|||||Hunting in Stranglethorn
5781|1423|5|35.5||||5742||Of Forgotten Memories
5801|1446|51.5|28.8|A|||||Fire Plume Forged
5802|1446|51.5|28.8|H|||||Fire Plume Forged
5803|1422|42.7|83.8|A|||||Araj's Scarab
5804|1422|26.7|56.3|H|||||Araj's Scarab
5845|1423|5|35.5||||5781||Of Lost Honor
5846|1423|5|35.5||||5845||Of Love and Family
5848|1422|65.6|75.4||||5846||Of Love and Family
5861|1423|5.2|35.5||||5848||Find Myranda
5862|1422|50.8|77.8||||5861||Scarlet Subterfuge
5863|1446|52.8|27.4||||||The Dunemaul Compound
5881|1442|47.2|61.1|H|||||Calling in the Reserves
5882|1448|54.2|86.7|A|||4101||Salve via Hunting
5883|1448|54.2|86.7|A|||4101||Salve via Mining
5884|1448|54.2|86.7|A|||4101||Salve via Gathering
5885|1448|54.2|86.7|A|||4101||Salve via Skinning
5886|1448|54.2|86.7|A|||4101||Salve via Disenchanting
5887|1448|46.8|83|H|||4102||Salve via Hunting
5888|1448|46.8|83|H|||4102||Salve via Mining
5889|1448|46.8|83|H|||4102||Salve via Gathering
5890|1448|46.8|83|H|||4102||Salve via Skinning
5891|1448|46.8|83|H|||4102||Salve via Disenchanting
5901|1420|83.3|72.3|H|||||A Plague Upon Thee
5902|1420|83.3|72.3|H|||||A Plague Upon Thee
5903|1422|43.4|84.8|A|||||A Plague Upon Thee
5904|1422|43.4|84.8|A|||||A Plague Upon Thee
5921|1457|35.2|8|A|11||5923 5924 5925|1|Moonglade
5922|1456|76.4|27.6|H|11||5926 5927 5928|1|Moonglade
5924|1453|36.2|64.2|A|11|4|||Heeding the Call
5925|1438|56|61.6|A|11|4|||Heeding the Call
5926|1456|45.8|64.4|H|11|6|||Heeding the Call
5927|1454|54.2|68.4|H|11|6|||Heeding the Call
5928|1412|47.4|62.9|H|11|6|||Heeding the Call
5929|1450|56.2|30.6|A|11|4|||Great Bear Spirit
5930|1450|56.2|30.6|H|11|6|||Great Bear Spirit
5931|1450|56.2|30.4|A|11||5929||Back to Darnassus
5932|1450|56.2|30.4|H|11||5930||Back to Thunder Bluff
5941|1423|71.6|50.1||||5206||Return to Chromie
5942|1423|31.1|78||||5721||Hidden Treasures
5943|1443|45.4|75.3||||||Gizelton Caravan
5944|1422|42|14.8||||5862||In Dreams
5961|1458|57.8|91.8|H|||||The Champion of the Banshee Queen
6001|1457|35.2|8|A|11||5931||Body and Heart
6002|1456|76.4|27.6|H|11||5932||Body and Heart
6004|1422|52|28||||||Unfinished Business
6021|1423|69.8|53.7||||||Zaeldarr the Outcast
6022|1423|22.3|63.6|H|||||To Kill With Purpose
6023|1422|52|28||||6004||Unfinished Business
6024|1423|22.9|73||||||Hameya's Plea
6025|1422|52|28||||6023||Unfinished Business
6026|1423|70.9|48.4||||||That's Asking A Lot
6027|1443|38.8|27.2||||5741||Book of the Ancients
6028|1452|61.3|39|A|||||The Everlook Report
6029|1452|61.3|39|H|||||The Everlook Report
6030|1452|61.2|38.8||||||Duke Nicholas Zverenhoff
6031|1448|65.6|2.8||||||Runecloth
6032|1448|65.6|2.8||||||Sacred Cloth
6041|1423|70.9|48.4||||6026||When Smokey Sings, I Get Violent
6042|1423|22.3|63.6|H|||||Un-Life's Little Annoyances
6061|1412|46.9|59.6|H|3|6|6065 6066 6067|1|Taming the Beast
6062|1411|51.8|43.4|H|3|2 5 8|6068 6069 6070|1|Taming the Beast
6063|1438|56.6|59.6|A|3|4|||Taming the Beast
6064|1426|45.8|53|A|3|3|6074 6075 6076|1|Taming the Beast
6065|1456|58.4|88|H|3|6|||The Hunter's Path
6066|1412|44|76.4|H|3|6|||The Hunter's Path
6067|1411|51.9|43.5|H|3|6|||The Hunter's Path
6068|1454|67.8|17.8|H|3|2 5 8|||The Hunter's Path
6069|1411|56.1|74.2|H|3|2 5 8|||The Hunter's Path
6070|1456|58.4|88|H|3|2 5 8|||The Hunter's Path
6071|1457|40.2|8.8|A|3|4|||The Hunter's Path
6072|1439|39.2|43.4|A|3|4|||The Hunter's Path
6073|1457|42.2|7.6|A|3|4|||The Hunter's Path
6074|1455|70|84.6|A|3|3|||The Hunter's Path
6075|1426|30.6|45.4|A|3|3|||The Hunter's Path
6076|1453|67.6|36.4|A|3|3|||The Hunter's Path
6081|1411|51.8|43.4|H|3|2 5 8|6082||Training the Beast
6082|1411|51.8|43.4|H|3|2 5 8|6083||Taming the Beast
6083|1411|51.8|43.4|H|3|2 5 8|6062||Taming the Beast
6084|1426|45.8|53|A|3|3|6064||Taming the Beast
6085|1426|45.8|53|A|3|3|6084||Taming the Beast
6086|1426|45.8|53|A|3|3|6085||Training the Beast
6087|1412|46.9|59.6|H|3|6|6061||Taming the Beast
6088|1412|46.9|59.6|H|3|6|6087||Taming the Beast
6089|1412|46.9|59.6|H|3|6|6088||Training the Beast
6101|1438|56.6|59.6|A|3|4|6063||Taming the Beast
6102|1438|56.6|59.6|A|3|4|6101||Taming the Beast
6103|1438|56.6|59.6|A|3|4|6102||Training the Beast
6121|1457|35.2|8|A|11||5923 5924 5925|1|Lessons Anew
6122|1450|56.2|30.4|A|11||6121||The Principal Source
6123|1439|37.6|40.6|A|11||6122||Gathering the Cure
6124|1439|37.6|40.6|A|11||6123||Curing the Sick
6125|1450|56.2|30.6|A|11|4|||Power over Poison
6126|1456|76.4|27.6|H|11||5926 5927 5928|1|Lessons Anew
6127|1450|56.2|30.4|H|11||6126||The Principal Source
6128|1413|52.2|31.8|H|11||6127||Gathering the Cure
6129|1413|52.2|31.8|H|11||6128||Curing the Sick
6130|1450|56.2|30.6|H|11|6|||Power over Poison
6132|1443|36|59.1||||||Get Me Out of Here!
6133|1423|22.3|63.6|H|||||The Ranger Lord's Behest
6134|1443|47.8|61.8||||||Ghost-o-plasm Round Up
6135|1423|22.3|63.6|H|||6133 6022 6042||Duskwing, Oh How I Hate Thee...
6136|1423|22.3|63.6|H|||6133||The Corpulent One
6141|1453|52.5|43.3|A|||||Brother Anton
6142|1443|22.6|72|H|||||Clam Bait
6143|1443|23.2|72.8|H|||||Other Fish to Fry
6144|1423|22.3|63.6|H|||6135 6136||The Call to Command
6145|1458|56.2|92.6|H|||6144||The Crimson Courier
6146|1423|22.3|63.6|H|||6145||Nathanos' Ruse
6147|1423|77.7|73.8|H|||6146||Return to Nathanos
6148|1423|22.3|63.6|H|||6147||The Scarlet Oracle, Demetria
6161|1443|36.1|30.4||||||Claim Rackmore's Treasure!
6162|1448|34.8|52.6|H|||||A Husband's Last Battle
6163|1423|22.3|63.6|H|||6135||Ramstein
6164|1423|11.3|26.5||||||Augustus' Receipt Book
6181|1436|56.9|47.2|A||1|||A Swift Message
6182|1453|79.8|38.6|A|||||The First and the Last
6183|1453|78.3|70.7|A|||6182||Honor the Dead
6184|1453|78.3|70.7|A|||6183||Flint Shadowmore
6185|1422|43.6|84.5|A|||6184||The Eastern Plagues
6186|1422|43.6|84.5|A|||6185||The Blightcaller Cometh
6187|1453|79.8|38.6|A|||6186||Order Must Be Restored
6261|1453|77|61.2|A||1|6281||Dungar Longdrink
6281|1436|56.4|52.6|A||1|6181||Continue to Stormwind
6282|1442|47.2|61.1|H|||||Harpies Threaten
6283|1442|47.2|61.1|H|||6282||Bloodfury Bloodline
6284|1442|59.1|75.8|H|||||Arachnophobia
6285|1453|71|72.5|A||1|6261||Return to Lewis
6301|1442|47.4|58.5|H|||||Cycle of Rebirth
6321|1421|43.4|41.6|H||5|||Supplying the Sepulcher
6322|1458|61.6|41.8|H||5|6323||Michael Garrett
6323|1421|45.6|42.4|H||5|6321||Ride to the Undercity
6324|1458|63.1|48.6|H||5|6322||Return to Podrig
6341|1438|56.2|92.4|A||4|||The Bounty of Teldrassil
6342|1438|58.4|94|A||4|6341||Flight to Auberdine
6343|1439|36.8|44.2|A||4|6342||Return to Nessa
6344|1457|70.6|45.3|A||4|||Nessa Shadowsong
6361|1413|51.2|29|H||6|||A Bundle of Hides
6362|1413|51.5|30.3|H||6|6361||Ride to Thunder Bluff
6363|1456|45.7|55.9|H||6|6362||Tal the Wind Rider Master
6364|1456|46.8|50|H||6|6363||Return to Jahan
6365|1413|52.6|29.8|H||2 8|||Meats to Orgrimmar
6381|1442|47.4|58.5|H|||6301||New Life
6382|1413|44.9|59.1|H|||882||The Ashenvale Hunt
6383|1440|73.6|61.4|H|||||The Ashenvale Hunt
6384|1413|51.5|30.3|H||2 8|6365||Ride to Orgrimmar
6385|1454|54.1|68.4|H||2 8|6384||Doras the Wind Rider Master
6386|1454|45.2|63.6|H||2 8|6385||Return to the Crossroads.
6387|1432|37|47.8|A||3 7|||Honor Students
6388|1455|51|26|A||3 7|6391||Gryth Thurden
6389|1422|48.3|32|A|||||A Plague Upon Thee
6390|1422|48.3|32|H|||||A Plague Upon Thee
6391|1432|33.9|50.9|A||3 7|6387||Ride to Ironforge
6392|1455|55.6|48|A||3 7|6388||Return to Brock
6393|1442|47.3|64.3|H|||||Elemental War
6394|1411|44.6|68.6|H|||5441||Thazz'ril's Pick
6395|1420|30.9|66.1|H|||376||Marla's Last Wish
6401|1413|35.2|27.8|H|||6523||Kaya's Alive
6402|1428|84.7|69|A|||4322||Stormwind Rendezvous
6403|1453|64.7|76.8|A|||6402||The Great Masquerade
6421|1442|47.2|64.1|H|||||Boulderslide Ravine
6441|1440|73|61.4|H|||||Satyr Horns
6442|1440|11.6|34.8|H|||||Naga at the Zoram Strand
6461|1442|71.2|95|H|||||Blood Feeders
6462|1440|11.6|34.8|H|||||Troll Charm
6481|1442|47.2|64.1|H|||6421||Earthen Arise
6482|1440|41.4|34.4|H|||||Freedom to Ruul
6501|1453|80.2|38.4|A|||6403||The Dragon's Eye
6502|1452|54.5|51.2|A|||6501||Drakefire Amulet
6503|1440|71|68.2|H|||||Ashenvale Outrunners
6504|1440|70|71|H|||||The Lost Pages
6521|1458|56.3|92.2|H|||6522||An Unholy Alliance
6522||||H|||||An Unholy Alliance
6523|1442|73.5|85.7|H|||||Protect Kaya
6541|1413|51.5|30.9|H|||||Report to Kadrak
6542|1442|73.2|94.9|H|||||Report to Kadrak
6543|1413|48.1|5.4|H|||6541 6542|1|The Warsong Reports
6544|1440|68.2|75.2|H|||||Torek's Assault
6548|1413|35.2|27.8|H|||||Avenge My Village
6561||||H|||||Blackfathom Villainy
6562|1442|47.3|64.4|H|||||Trouble in the Deeps
6563|1440|11.6|34.3|H|||||The Essence of Aku'Mai
6564||||H|||6563||Allegiance to the Old Gods
6565|1440|11.6|34.3|H|||6564||Allegiance to the Old Gods
6566|1454|32|37.8|H|||4974||What the Wind Carries
6567|1454|32|37.8|H|||6566||The Champion of the Horde
6568|1443|54|3.2|H|||6567||The Testament of Rexxar
6569|1422|50.8|77.8|H|||6568||Oculus Illusions
6570|1422|50.8|77.8|H|||6569||Emberstrife
6571|1440|71.4|67.6|H|||||Warsong Supplies
6582|1445|56.8|87.4|H|||6570||The Test of Skulls, Scryer
6583|1445|56.8|87.4|H|||6570||The Test of Skulls, Somnus
6584|1445|56.8|87.4|H|||6570||The Test of Skulls, Chronalis
6585|1445|56.8|87.4|H|||6584 6582 6583||The Test of Skulls, Axtroz
6601|1445|56.8|87.4|H|||6585||Ascension...
6602|1443|54|3.2|H|||6601||Blood of the Black Dragon Champion
6603|1452|61.4|38.4||||||Trouble in Winterspring!
6604|1452|61|38.4|A|||||Enraged Wildkin
6605|1452|61|38.4|H|||||A Strange One
6607|1445|58.6|60||||6609 6608|1|Nat Pagle, Angler Extreme
6608|1454|69.6|29.2|H|||||You Too Good.
6609|1455|48.2|6.6|A|||||I Got Nothin' Left!
6610|1446|52.6|28.1||||6611 6612|1|Clamlette Surprise
6611|1454|57.4|53.6|H|||||To Gadgetzan You Go!
6621|1440|11.8|34.4|H|||216||King of the Foulweald
6622|1417|73.4|36.9|H|||||Triage
6623|1454|34|84.6|H|||||Horde Trauma
6624|1445|67.7|48.9|A|||||Triage
6626|1413|49|94||||||A Host of Evil
6627|1442|78.8|45.7|H|||1154||Test of Lore
6628|1458|57.8|65.4|H|||1160||Test of Lore
6629|1413|35.2|27.8|H|||6548||Kill Grundig Darkcloud
6641|1440|12|34.6|H|||||Vorsha the Lasher
6661||||A|||||Deeprun Rat Roundup
6662||||A|||6661||Me Brother, Nipsy
6681|||||4||||The Manor, Ravenholdt
6721|1455|69.8|83.6|A|3|4|||The Hunter's Path
6722|1426|45.8|53|A|3|4|||The Hunter's Path
6761|1457|34.8|8.8|A|||1015 1019 1047|1|The New Frontier
6762|1457|35.2|8|A|||6761||Rabine Saturna
6844|1451|81.8|18.8||||1126||Umber, Archivist
6845|1450|47.8|39.5||||6844||Uncovering Past Secrets
6921|1440|11.6|34.3|H|||||Amongst the Ruins
6922||||H|||||Baron Aquanis
6961|1454|53.2|66.6|H|||||Great-father Winter is Here!
6963|1454|53.2|66.6|H|||||Stolen Winter Veil Treats
6964|1454|51|71.1|H|||||The Reason for the Season
6981|1413|63|37.2||||||The Glowing Shard
6983|1416|35.4|72.5|H|||||You're a Mean One...
6984|1454|53.3|66.5|H|||||A Smokywood Pastures Thank You!
7003|1444|44.8|43.4||||||Zapped Giants
7021|1456|43.8|58.6|H|||||Great-father Winter is Here!
7022|1455|33.4|67|A|||||Greatfather Winter is Here!
7023|1453|62.8|70.2|A|||||Greatfather Winter is Here!
7024|1458|68|39|H|||||Great-father Winter is Here!
7025|1455|33.2|65.4|A|||||Treats for Greatfather Winter
7028|1443|62.2|39.6||||||Twisted Evils
7029|1443|23.2|70.3|H|||||Vyletongue Corruption
7041|1443|68.5|8.9|A|||||Vyletongue Corruption
7042|1455|33.4|67|A|||||Stolen Winter Veil Treats
7043|1416|35.4|72.5|A|||||You're a Mean One...
7044|1414|38.8|58.1||||||Legends of Maraudon
7045|1455|33.7|67.2|A|||||A Smokywood Pastures Thank You!
7046|||||||7044||The Scepter of Celebras
7061|1454|38.6|36.2|H|||6964||The Feast of Winter Veil
7062|1455|30.2|59.8|A|||||The Reason for the Season
7063|1455|77.2|11.8|A|||7062||The Feast of Winter Veil
7064|1443|26.9|77.7|H|||||Corruption of Earth and Seed
7065|1443|63.8|10.7|A|||||Corruption of Earth and Seed
7066|||||||||Seed of Life
7067|1443|44.5|85.9||||||The Pariah's Instructions
7068|1454|39.2|86.3|H|||||Shadowshard Fragments
7070|1445|66.4|49.3|A|||||Shadowshard Fragments
7081|1416|36.8|77.2|A|||||Alterac Valley Graveyards
7082|1416|65.6|55.1|H|||||The Graveyards of Alterac
7101|1416|65.6|55.1|H|||||Towers and Bunkers
7102|1416|36.8|77.2|A|||||Towers and Bunkers
7121|1459|45.6|16.7|A|||||The Quartermaster
7122|1416|36.8|77.2|A|||||Capture a Mine
7123|1459|50.8|81.4|H|||||Speak with our Quartermaster
7124|1416|65.6|55.1|H|||||Capture a Mine
7141|1416|41|79.6|A|||||The Battle of Alterac
7142|1416|63.6|60.4|H|||||The Battle for Alterac
7161|1416|62.2|59|H|||||Proving Grounds
7162|1416|39.6|81|A|||||Proving Grounds
7163|1416|62.2|59|H|||7161||Rise and Be Recognized
7164|1416|62.2|59|H|||7163||Honored Amongst the Clan
7165|1416|62.2|59|H|||7164||Earned Reverence
7166|1416|62.2|59|H|||7165||Legendary Heroes
7167|1416|62.2|59|H|||7166||The Eye of Command
7168|1416|39.6|81|A|||7162||Rise and Be Recognized
7169|1416|39.6|81|A|||7168||Honored Amongst the Guard
7170|1416|39.6|81|A|||7169||Earned Reverence
7171|1416|39.6|81|A|||7170||Legendary Heroes
7172|1416|39.6|81|A|||7171||The Eye of Command
7201|1418|2.9|47.8|H|||3906||The Last Element
7223|1459|43.5|15.5|A|||||Armor Scraps
7224|1459|49.5|82.7|H|||||Enemy Booty
7241|1454|49.8|71.2|H|||||In Defense of Frostwolf
7261|1455|32|63.7|A|||||The Sovereign Imperative
7281|1459|50.4|65.5|H|||||Brotherly Love
7282|1459|50.9|30.8|A|||||Brotherly Love
7301|1459|49|14.6|A|||||Fallen Sky Lords
7302|1459|49.5|88.2|H|||||Fallen Sky Lords
7321|1416|61.1|80.7|H|||||Soothing Turtle Bisque
7383|1438|56.2|61.7|A|||933||Crown of the Earth
7441|1444|76.7|37.2||||||Pusillin and the Elder Azj'Tordin
7461|||||||||The Madness Within
7463|||||8||||Arcane Refreshment
7481|1444|75.2|43.8|H|||||Elven Legends
7482|1444|31.2|43.9|A|||||Elven Legends
7488|1444|30.4|46.2|A|||||Lethtendris's Web
7489|1444|76.2|43.8|H|||||Lethtendris's Web
7490||||H|||||Victory for the Horde
7491|1454|32|37.8|H|||7490||For All To See
7492|1454|46.6|64.6|H|||||Camp Mojache
7493|1454|52.2|75.8|H|||7491||The Journey Has Just Begun
7494|1457|39|63.6|A|||||Feathermoon Stronghold
7495||||A|||||Victory for the Alliance
7496|1453|67.2|85.1|A|||7495||Celebrating Good Times
7497|1453|67|85|A|||7496||The Journey Has Just Begun
7498|||||4||||Garona: A Study on Stealth and Treachery
7499|||||1||||Codex of Defense
7500|||||8||||The Arcanist's Cookbook
7501|||||2||||The Light and How To Swing It
7502|||||9||||Harnessing Shadows
7503|||||3||||The Greatest Race of Hunters
7504|||||5||||Holy Bologna: What the Light Won't Tell You
7505|||||7||||Frost Shock and You
7506|||||11||||The Emerald Dream...
7507|||||1 2||||Nostro's Compendium
7508|||||1 2||7507||The Forging of Quel'Serrar
7509|||||1 2||7508||The Forging of Quel'Serrar
7541|1454|39|38|H|||1262||Service to the Horde
7562|1453|39.5|84.5||9||||Mor'zul Bloodbringer
7563|1428|12.6|31.6||9||||Rage of Blood
7564|1428|12.6|31.6||9||7563||Wildeyes
7581|1419|34|50.2||9||||The Prison's Bindings
7582|1419|34|50.2||9||||The Prison's Casing
7583|1419|34|50.2||9||7581 7582||Suppression
7601|1448|41.4|44.8||9||||What Niby Commands
7602|1448|41.6|44.8||9||7601||Flawless Fel Essence
7603|1448|41.6|45||9||7602||Kroshius' Infernal Core
7621|1423|17.1|12.8||5||||A Warning
7622|1423|17.1|12.8||5||7621||The Balance of Light and Shadow
7623|1428|12.4|31.6||9||7564||Lord Banehollow
7624|1448|36|44.6||9||7623||Ulathek the Traitor
7625|1448|36|44.6||9||7624||Xorothian Stardust
7626|1428|12.6|31.6||9||7564||Bell of Dethmoora
7627|1428|12.6|31.6||9||7564||Wheel of the Black March
7628|1428|12.6|31.6||9||7564||Doomsday Candle
7629|1428|12.4|31.6||9||7625 7630||Imp Delivery
7630|1428|12.4|31.6||9||7626 7627 7628||Arcanite
7631|1428|12.6|31.6||9||7629||Dreadsteed of Xoroth
7634|1448|47|24.5||3||7633||Ancient Sinew Wrapped Lamina
7635|1448|47|24.5||3||7633||A Proper String
7636|1448|47|24.5||3||7633||Stave of the Ancients
7637|1453|48.6|50|A|2|1 3|7670 7638|1|Emphasis on Sacrifice
7638|1453|50.5|47.5|A|2|1 3|||Lord Grayson Shadowbreaker
7639|1455|25|8.2|A|2|1 3|7637||To Show Due Judgment
7640|1453|48.6|50|A|2|1 3|7639||Exorcising Terrordale
7641|1453|48.6|50|A|2|1 3|7640||The Work of Grimand Elmore
7642|1453|59.7|33.8|A|2|1 3|7641||Collection of Goods
7643|1453|48.6|50|A|2|1 3|7642||Ancient Equine Spirit
7644|1453|48.6|50|A|2|1 3|7643||Blessed Arcanite Barding
7645|1424|52|55.6|A|2|1 3|||Ancient Equine Spirit
7646|1453|48.6|50|A|2|1 3|7644||The Divination Scryer
7647|1453|48.6|50|A|2|1 3|7646||Judgment and Redemption
7648|1453|59.7|33.8|A|2|1 3|7642||Grimand's Finest Work
7652|1446|51.4|28.7||||||A Blue Light Bargain
7653|1446|51.4|28.7||||7652||Imperial Plate Belt
7654|1446|51.4|28.7||||7652||Imperial Plate Boots
7655|1446|51.4|28.7||||7652||Imperial Plate Bracer
7656|1446|51.4|28.7||||7652||Imperial Plate Chest
7657|1446|51.4|28.7||||7652||Imperial Plate Helm
7658|1446|51.4|28.7||||7652||Imperial Plate Leggings
7659|1446|51.4|28.7||||7652||Imperial Plate Shoulders
7667|1454|39.2|48.4|H|7|2 5 6 8 96|||Material Assistance
7668|1454|38.7|35.9|H|7|2 6 8 96|7667||The Darkreaver Menace
7670|1455|23.4|6.2|A|2|1 3|||Lord Grayson Shadowbreaker
7701|1427|37.7|26.5||||||WANTED: Overseer Maltorius
7703|||||||||Unfinished Gordok Business
7721|1444|44.8|43.4||||||Fuel for the Zapping
7722|1427|38.8|28.5||||||What the Flux?
7723|1427|38.6|27.8||||||Curse These Fat Fingers
7724|1427|38.6|27.8||||||Fiery Menace!
7727|1427|38.6|27.8||||||Incendosaurs? Whateverosaur is More Like It
7728|1427|37.7|26.5||||||STOLEN: Smithing Tuyere and Lookout's Spyglass
7729|1427|37.7|26.5||||||JOB OPPORTUNITY: Culling the Competition
7730|1444|74.8|42.6|H|||2903||Zukk'ash Infestation
7731|1444|74.8|42.6|H|||2903||Stinglasher
7732|1444|74.8|42.6|H|||7731 7730||Zukk'ash Report
7733|1444|30.6|42.7|A|||2821||Improved Quality
7734|1444|74.4|42.8|H|||2822||Improved Quality
7741|1448|51|81.8||||5128||Praise from the Emerald Circle
7790|1422|70.1|44.1||||||River Ends
7791|1453|53.9|81.7|A|||||A Donation of Wool
7792|1457|64|23|A|||||A Donation of Wool
7793|1453|53.9|81.7|A|||||A Donation of Silk
7794|1453|53.9|81.7|A|||||A Donation of Mageweave
7795|1453|53.9|81.7|A|||||A Donation of Runecloth
7798|1457|64|23|A|||||A Donation of Silk
7799|1457|64|23|A|||||A Donation of Mageweave
7800|1457|64|23|A|||||A Donation of Runecloth
7802|1455|43.2|31.9|A|||||A Donation of Wool
7803|1455|43.2|31.9|A|||||A Donation of Silk
7804|1455|43.2|31.9|A|||||A Donation of Mageweave
7805|1455|43.2|31.9|A|||||A Donation of Runecloth
7807|1455|74.1|48.1|A|||||A Donation of Wool
7808|1455|74.1|48.1|A|||||A Donation of Silk
7809|1455|74.1|48.1|A|||||A Donation of Mageweave
7810|1434|30.5|47.8||||||Arena Master
7811|1455|74.1|48.1|A|||||A Donation of Runecloth
7813|1458|71.8|29|H|||||A Donation of Wool
7814|1458|71.8|29|H|||||A Donation of Silk
7815|1425|80.2|81.4|H|||||Snapjaws, Mon!
7816|1425|80.2|81.4|H|||7815||Gammerita, Mon!
7817|1458|71.8|29|H|||||A Donation of Mageweave
7818|1458|71.8|29|H|||||A Donation of Runecloth
7820|1456|43.2|42.8|H|||||A Donation of Wool
7821|1456|43.2|42.8|H|||||A Donation of Silk
7822|1456|43.2|42.8|H|||||A Donation of Mageweave
7823|1456|43.2|42.8|H|||||A Donation of Runecloth
7824|1454|63.4|51|H|||||A Donation of Runecloth
7826|1454|63.4|51|H|||||A Donation of Wool
7827|1454|63.4|51|H|||||A Donation of Silk
7828|1425|79|79.6|H|||||Stalking the Stalkers
7829|1425|79|79.6|H|||||Hunt the Savages
7830|1425|79|79.6|H|||||Avenging the Fallen
7831|1454|63.4|51|H|||||A Donation of Mageweave
7833|1454|37.8|87.6|H|||||A Donation of Wool
7834|1454|37.8|87.6|H|||||A Donation of Silk
7835|1454|37.8|87.6|H|||||A Donation of Mageweave
7836|1454|37.8|87.6|H|||||A Donation of Runecloth
7839|1425|77.6|80.2|H|||||Vilebranch Hooligans
7840|1425|78.2|81.2|H|||||Lard Lost His Lunch
7841|1425|79.2|79|H|||||Message to the Wildhammer
7842|1425|79.2|79|H|||7841||Another Message to the Wildhammer
7843|1425|79.2|79|H|||7842||The Final Message to the Wildhammer
7844|1425|78.8|78.4|H|||||Cannibalistic Cousins
7845|1425|78.2|81.2|H|||||Kidnapped Elder Torntusk!
7846|1425|59.6|77.8|H|||7845||Recover the Key!
7847|1425|59.6|77.8|H|||7846||Return to Primal Torntusk
7849|1425|79|79.6|H|||||Separation Anxiety
7850|1425|78.2|81.2|H|||||Dark Vessels
7861|1425|79|79|H|||||Wanted: Vile Priestess Hexx and Her Minions
7862|1425|79|79|H|||||Job Opening: Guard Captain of Revantusk Village
7863|1440|61.6|83.8|A|||||Sentinel Basic Care Package
7864|1440|61.6|83.8|A|||||Sentinel Standard Care Package
7865|1440|61.6|83.8|A|||||Sentinel Advanced Care Package
7866|1413|46.6|8.4|H|||||Outrider Basic Care Package
7867|1413|46.6|8.4|H|||||Outrider Standard Care Package
7868|1413|46.6|8.4|H|||||Outrider Advanced Care Package
7877|||||||7461||The Treasure of the Shen'dralar
7905|1455|26.6|62.1|A|||||The Darkmoon Faire
7908|||||||||Arena Master
7926|1454|52.2|66|H|||||The Darkmoon Faire
8105|1417|45.8|45.6|A|||||The Battle for Arathi Basin!
8115|1417|45.8|45.6|A|||8114||Control Five Bases
8120|1417|73.3|29.7|H|||||The Battle for Arathi Basin!
8121|1417|73.3|29.7|H|||||Take Four Bases
8122|1417|73.3|29.7|H|||8121||Take Five Bases
8149|1426|52.6|36|A|||||Honoring a Hero
8150|1411|46|13.6|H|||||Honoring a Hero
8151|1456|58.5|88.3||3||||The Hunter's Charm
8152|1423|2|26||||7790||Rapid Escape
8153|1447|42.2|42.6||3||8151||Courser Antlers
8166|1417|45.8|45.6|A|||||The Battle for Arathi Basin!
8167|1417|45.8|45.6|A|||||The Battle for Arathi Basin!
8168|1417|45.8|45.6|A|||||The Battle for Arathi Basin!
8169|1417|73.3|29.7|H|||||The Battle for Arathi Basin!
8170|1417|73.3|29.7|H|||||The Battle for Arathi Basin!
8171|1417|73.3|29.7|H|||||The Battle for Arathi Basin!
8181|1446|66.8|24||||4788||Confront Yeh'kinya
8182|1446|66.8|24||||8181||The Hand of Rastakhan
8193|1434|27.4|76.9||||||Master Angler
8231|1447|42.2|42.6||3||8153||Wavethrashing
8232|1447|42.2|42.6||3||8231||The Green Drake
8233|1454|43.9|54.6||4||||A Simple Request
8234|1416|86|79||4||||Sealed Azure Bag
8235|1447|29.6|40.6||4||8234||Encoded Fragments
8236|1447|29.6|40.6||4||8235||The Azure Key
8249|1416|84.4|80.3||4||||Junkboxes Needed
8250|1456|25.2|21||8||||Magecraft
8251|1447|29.6|40.6||8||||Magic Dust
8252|1447|29.6|40.6||8||8251||The Siren's Coral
8253|1447|29.6|40.6||8||8252||Destroy Morphaz
8254|1453|49.5|44.6||5||||Cenarion Aid
8255|1447|42.2|42.6||5||8254||Of Coursers We Know
8256|1447|42.2|42.6||5||8255||The Ichor of Undeath
8257|1447|42.2|42.6||5||8256||Blood of Morphaz
8258|1454|38.7|35.9|H|7|2 6 8 96|7667||The Darkreaver Menace
8259|1454|38.7|35.9|H|7|2 6 8 96|7668||A More Fitting Reward
8262|1417|46|45.2|A|||||Arathor Advanced Care Package
8263|1417|73.4|29.8|H|||||Defiler's Basic Care Package
8264|1417|73.4|29.8|H|||||Defiler's Standard Care Package
8265|1417|73.4|29.8|H|||||Defiler's Advanced Care Package
8271|1416|41|79.6|A|||7141||Hero of the Stormpike
8272|1416|63.6|60.4|H|||7142||Hero of the Frostwolf
8273|1458|73.4|32.4|H|||2782||Oran's Gratitude
8275|1455|58.5|47.3|A|||||Taking Back Silithus
8276|1454|47.6|65.8|H|||||Taking Back Silithus
8277|1451|51.6|38.6||||||Deadly Desert Venom
8278|1451|51.6|38.6||||8277||Noggle's Last Hope
8279|1451|67|69.6||||8285||The Twilight Lexicon
8280|1451|51.2|38.3||||8275 8276|1|Securing the Supply Lines
8281|1451|51.2|38.3||||8280||Stepping Up Security
8282|1451|51.6|38.5||||8278||Noggle's Lost Satchel
8283|1451|51.3|38.3||||||Wanted - Deathclasp, Terror of the Sands
8284|1451|49.7|37.5||||||The Twilight Mystery
8285|1451|49.7|37.5||||8284||The Deserter
8287|1451|67|69.6||||8279||A Terrible Purpose
8304|1451|49.2|34.2||||||Dearest Natalia
8306|1451|49.2|34.2||||8304||Into The Maw of Madness
8308|||||||||Brann Bronzebeard's Lost Letter
8309|1451|41.2|88.4||||8304||Glyph Chasing
8310|1451|40.8|88.6||||8304||Breaking the Code
8311|1453|56.6|51.8|A|||||Hallow's End Treats for Jesper!
8312|1454|71.2|22.8|H|||||Hallow's End Treats for Spoops!
8313|1451|37.9|45.3||||8307||Sharing the Knowledge
8314|1451|41.2|88.4||||8310 8309||Unraveling the Mystery
8315|1451|49.7|37.5||||8314||The Calling
8316|1451|49.7|37.5||1||8315||Armaments of War
8317|1451|51.8|39||||8313||Kitchen Assistance
8318|1451|48.6|37.8||||||Secret Communication
8320|1451|48.7|37.9||||||Twilight Geolords
8321|1451|48.7|37.9||||8320||Vyral the Vile
8322|1420|55.6|69.9|H|||||Rotten Eggs
8323|1451|67|69.6||||8279||True Believers
8332|1451|52|38.2||||||Dukes of the Council
8341|1451|52|38.2||||||Lords of the Council
8343|1451|48.6|37.9||||||Goldleaf's Discovery
8348|1451|48.6|37.8||||||Signet of the Dukes
8349|1451|52|38.2||||8332||Bor Wildmane
8351|1451|52|38.2||||8341||Bor Wishes to Speak
8352|1451|48.6|37.8||||8351||Scepter of the Council
8361|1451|48.6|37.8||||||Abyssal Contacts
8365|1446|66.6|22.3||||||Pirate Hats Ahoy!
8366|1446|67.1|23.9||||||Southsea Shakedown
8367|1413|26.7|44.3|H|||||For Great Honor
8368|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8369|1413|26.7|44.3|H|||||Invaders of Alterac Valley
8370|1413|26.7|44.3|H|||||Conquering Arathi Basin
8371|1455|69.7|89.7|A|||||Concerted Efforts
8372|1455|69.7|89.7|A|||||Fight for Warsong Gulch
8373|1424|50|57.2|A|||||The Power of Pine
8374|1455|69.7|89.7|A|||||Claiming Arathi Basin
8375|1455|69.7|89.7|A|||||Remember Alterac Valley!
8376|1451|49.7|37.5||2||8315||Armaments of War
8377|1451|49.7|37.5||3||8315||Armaments of War
8378|1451|49.7|37.5||4||8315||Armaments of War
8379|1451|49.7|37.5||5||8315||Armaments of War
8380|1451|49.7|37.5||7||8315||Armaments of War
8381|1451|49.7|37.5||8 9||8315||Armaments of War
8382|1451|49.7|37.5||11||8315||Armaments of War
8394|1417|45.7|45.7|A|||||Claiming Arathi Basin
8395|1417|45.7|45.7|A|||||Claiming Arathi Basin
8396|1417|45.7|45.7|A|||||Claiming Arathi Basin
8401|1440|61.9|83.8|A|||||Fight for Warsong Gulch
8402|1440|61.9|83.8|A|||||Fight for Warsong Gulch
8403|1440|61.9|83.8|A|||||Fight for Warsong Gulch
8409|1424|51.4|59|H|||8322||Ruined Kegs
8410|1454|38|37.8|H|7|2 6 8 96|||Elemental Mastery
8411|1416|80.5|66.9|H|7||||Mastering the Elements
8412|1416|80.4|66.8|H|7|2 6 8 96|8410||Spirit Totem
8413|1416|80.4|66.8|H|7|2 6 8 96|8412||Da Voodoo
8414|1422|42.8|84|A|2|1 3|||Dispelling Evil
8415|1455|23.6|6.6|A|2|1 3|||Chillwind Camp
8416|1422|52.2|83.6|A|2|1 3|8414||Inert Scourgestones
8417|1456|57.2|87.4||1||||A Troubled Spirit
8418|1422|42.8|84|A|2|1 3|8416||Forging the Mightstone
8419|1454|48.4|45.6||9||||An Imp's Request
8420|1448|41.6|45||9||||Hot and Itchy
8421|1448|41.6|45||9||8419 8420|1|The Wrong Stuff
8422|1448|41.6|45||9||8421||Trolls of a Feather
8423|1435|34.3|66.2||1||||Warrior Kinship
8424|1435|34.3|66.2||1||8423||War on the Shadowsworn
8425|1435|34.3|66.2||1||8424||Voodoo Feathers
8426|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8427|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8428|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8429|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8430|1413|26.7|44.3|H|||||Battle of Warsong Gulch
8436|1413|26.7|44.3|H|||||Conquering Arathi Basin
8437|1413|26.7|44.3|H|||||Conquering Arathi Basin
8438|1413|26.7|44.3|H|||||Conquering Arathi Basin
8439|1413|26.7|44.3|H|||||Conquering Arathi Basin
8458||||H|||||Completes with The Corrupter
8460|1448|50.9|85||||||Timbermaw Ally
8461|1448|64.8|8.2||||||Deadwood of the North
8462|1448|50.9|85||||8460||Speak to Nafien
8464|1452|27.8|34.6||||||Winterfall Activity
8465|1448|64.8|8.2||||8461||Speak to Salfa
8470|||||||||Deadwood Ritual Totem
8471|||||||||Winterfall Ritual Totem
8481|1448|65.2|2.6||||||The Root of All Evil
8551|1434|26.7|73.6||||||The Captain's Chest
8552|||||||||The Monogrammed Sash
8553|1434|26.6|73.6||||8552||The Captain's Cutlass
8554|1434|26.7|73.6||||8553||Facing Negolash
8619|35|39.1|18.1||||||Morndeep the Elder
8635|1443|35.7|55.5||||||Splitrock the Elder
8636|1428|82.2|46.5||||||Rumblerock the Elder
8642|1432|33.3|46.5||||||Silvervein the Elder
8643|1425|50|48||||||Highpeak the Elder
8644|||||||||Stonefort the Elder
8645|1421|44.9|41.1||||||Obsidian the Elder
8646|1453|36.3|66.1||||||Hammershout the Elder
8647|1419|58.8|51.6||||||Bellowrage the Elder
8648|1458|66.6|38.2||||||Darkcore the Elder
8649|1429|39.8|63.8||||||Stormbrow the Elder
8650|1423|71.7|50.7||||||Snowcrown the Elder
8651|1427|21.3|79||||||Ironband the Elder
8652|1420|61.9|53.8||||||Graveborn the Elder
8653|1426|46.8|51.6||||||Goldwell the Elder
8654|1451|23.1|11.8||||||Primestone the Elder
8670|1411|53.1|44.2||||||Runetotem the Elder
8671|1446|36.3|80.5||||||Ragetotem the Elder
8672|1452|61.4|37.8||||||Stonespire the Elder
8673|1412|47.4|57.6||||||Bloodhoof the Elder
8674|1434|27.6|74.2||||||Winterhoof the Elder
8675|1436|56.7|47.1||||||Skychaser the Elder
8676|1446|39|19||||||Wildmane the Elder
8677|1454|40.9|33.9||||||Darkhorn the Elder
8678|1456|73|23.4||||||Proudhorn the Elder
8679|1444|76.7|37.9||||||Grimtotem the Elder
8680|1413|62.7|36.7||||||Windtotem the Elder
8681|1449|50.3|76.2||||||Thunderhorn the Elder
8682|1441|45.4|50.1||||||Skyseer the Elder
8683|1428|64.5|24.1||||||Dawnstrider the Elder
8684|1446|51.5|27.8||||||Dreamseer the Elder
8685|1444|62.5|31||||||Mistwalker the Elder
8686|1413|45|58||||||High Mountain the Elder
8688|1423|34.1|64.1||||||Windrun the Elder
8713|1435|69.2|54.8||||||Starsong the Elder
8714|1422|69|73||||||Moonstrike the Elder
8715|1438|56.9|60.5||||||Bladeleaf the Elder
8716|1434|53.1|18.5||||||Starglade the Elder
8717|1413|51.4|30.7||||||Moonwarden the Elder
8718|1457|33.5|14.3||||||Bladeswift the Elder
8719|1451|49|37.7||||||Bladesing the Elder
8720|1447|72.4|85.4||||||Skygleam the Elder
8721|1439|36.8|46.7||||||Starweave the Elder
8722|1422|66|47.8||||||Meadowrun the Elder
8723|1448|37.7|53||||||Nightwind the Elder
8724|1441|79.2|77.1||||||Morningdew the Elder
8725|1440|35.5|48.9||||||Riversong the Elder
8726|1452|55.6|43.7||||||Brightspear the Elder
8727|1423|41.6|15.9||||||Farwhisper the Elder
8744|1455|33.5|66.5||||||A Carefully Wrapped Present
8746|1454|53.2|66.6|H|||||Metzen the Reindeer
8762|1455|33.4|67|A|||||Metzen the Reindeer
8763|1455|33.4|67|A|||8762||The Hero of the Day
8767|1455|33.5|65.6||1 3 4||||A Gently Shaken Gift
8768|1455|33.6|66.3||||||A Gaily Wrapped Present
8769|1455|33.6|66.5||||||A Ticking Present
8788|1455|33.5|65.6||5 8 9 7 11||||A Gently Shaken Gift
8798|1452|60.8|37.6||||5163||A Yeti of Your Own
8799|1454|53.2|66.6|H|||8746||The Hero of the Day
8803|1455|33.6|66.1||||||A Festive Gift
8827|1453|67.9|71.4|A|||||Winter's Presents
8828|1453|67.9|71.4|H|||||Winter's Presents
8861|1453|67.9|71.4|H|||||New Year Celebrations!
8862|1450|53.6|35.3||||||Elune's Candle
8866|1455|29.1|17||||||Bronzebeard the Elder
8867|1429|32.5|53||||||Lunar Fireworks
8868|1450|53.6|35.3||||||Elune's Blessing
8870|1453|37.1|64.7|A|||||The Lunar Festival
8871|1453|37.1|64.7|A|||||The Lunar Festival
8872|1453|37.1|64.7|A|||||The Lunar Festival
8873|1454|40.8|30.5|H|||||The Lunar Festival
8874|1454|40.8|30.5|H|||||The Lunar Festival
8875|1454|40.8|30.5|H|||||The Lunar Festival
8883|1429|32.5|53||||8867||Valadar Starsong
8897|1453|63.8|70.7|A|||||Dearest Colara,
8898|1455|32.4|66|A|||||Dearest Colara,
8899|1457|42|42|A|||||Dearest Colara,
8900|1454|51.2|70.2|H|||||Dearest Elenia,
8901|1456|44.8|59.6|H|||||Dearest Elenia,
8902|1420|60.6|59.6|H|||||Dearest Elenia,
8903|1453|61.9|75.2|A|||||Dangerous Love
8904|1458|66.8|44.4|H|||||Dangerous Love
8905|1455|43.5|52.6|A|11|1 3 4 7 95|||An Earnest Proposition
8906|1455|43.5|52.6|A|3||||An Earnest Proposition
8907|1455|43.5|52.6|A|8|1 3 4 7 95|||An Earnest Proposition
8908|1455|43.5|52.6|A|2||||An Earnest Proposition
8909|1455|43.5|52.6|A|5||||An Earnest Proposition
8910|1455|43.5|52.6|A|4||||An Earnest Proposition
8911|1455|43.5|52.6|A|9||||An Earnest Proposition
8912|1455|43.5|52.6|A|1||||An Earnest Proposition
8913|1454|34.9|38.3|H|11||||An Earnest Proposition
8914|1454|34.9|38.3|H|3||||An Earnest Proposition
8915|1454|34.9|38.3|H|8|2 5 8|||An Earnest Proposition
8916|1454|34.9|38.3|H|5||||An Earnest Proposition
8917|1454|34.9|38.3|H|4||||An Earnest Proposition
8918|1454|34.9|38.3|H|7||||An Earnest Proposition
8919|1454|34.9|38.3|H|9||||An Earnest Proposition
8920|1454|34.9|38.3|H|1||||An Earnest Proposition
8921|1446|52.4|27.2||||8922 8923|1|The Ectoplasmic Distiller
8922|1455|43.5|52.6|A|||||A Supernatural Device
8923|1454|34.9|38.3|H|||||A Supernatural Device
8924|1446|52.4|27.2||||8921||Hunting for Ectoplasm
8925|1446|52.4|27.2||||8924||A Portable Power Source
8928|1446|52.4|27.2||||8925||A Shifty Merchant
8929|1455|43.5|52.6|A|||||In Search of Anthion
8930|1454|34.9|38.3|H|||||In Search of Anthion
8945|1423|26.2|11.3||||8929 8930|1|Dead Man's Plea
8946|||||||8945||Proof of Life
8947|1423|26.2|11.3||||8946||Anthion's Strange Request
8948|1423|26.2|11.3||||8947||Anthion's Old Friend
8949|||||||8948||Falrin's Vendetta
8950|||||||8949||The Instigator's Enchantment
8960|1455|43.5|52.6|A|||||Bodley's Unfortunate Fate
8961|1427|39.9|96.5||||8960 9032|1|Three Kings of Flame
8962|1427|39.9|96.5||1 8||8961||Components of Importance
8963|1427|39.9|96.5||9 11||8961||Components of Importance
8964|1427|39.9|96.5||3 4||8961||Components of Importance
8965|1427|39.9|96.5||2 5 7||8961||Components of Importance
8966|1427|39.9|96.5||1 8||8962||The Left Piece of Lord Valthalak's Amulet
8967|1427|39.9|96.5||9 11||8963||The Left Piece of Lord Valthalak's Amulet
8968|1427|39.9|96.5||3 4||8964||The Left Piece of Lord Valthalak's Amulet
8969|1427|39.9|96.5||2 5 7||8965||The Left Piece of Lord Valthalak's Amulet
8970|1427|39.9|96.5||||8966 8967 8968 8969||I See Alcaz Island In Your Future...
8977|1446|52.5|27.2|A|||8928||Return to Deliana
8979|1458|66.8|44.4|H|||8904||Fenstad's Hunch
8980|1458|50|68.6|H|||8979||Zinge's Assessment
8982|1458|66.8|44.4|H|||8980||Tracing the Source
8983|1458|67.6|38.2|H|||8982||Tracing the Source
8984|1458|70.8|28.8|H|||8983||The Source Revealed
8985|1427|39.9|96.5||1 4||8970||More Components of Importance
8986|1427|39.9|96.5||11 2 7||8970||More Components of Importance
8987|1427|39.9|96.5||5 8||8970||More Components of Importance
8988|1427|39.9|96.5||3 9||8970||More Components of Importance
8989|1427|39.9|96.5||11 2 7||8986||The Right Piece of Lord Valthalak's Amulet
8990|1427|39.9|96.5||1 4||8985||The Right Piece of Lord Valthalak's Amulet
8991|1427|39.9|96.5||5 8||8987||The Right Piece of Lord Valthalak's Amulet
8992|1427|39.9|96.5||3 9||8988||The Right Piece of Lord Valthalak's Amulet
8994|1427|39.9|96.5||||8990 8989 8991 8992||Final Preparations
8995|1427|39.9|96.5||||8994||Mea Culpa, Lord Valthalak
8996|||||||8995||Return to Bodley
8997|1427|39.9|96.5|A|||8996||Back to the Beginning
8998|1427|39.9|96.5|H|||8996||Back to the Beginning
9015|||||||8950||The Challenge
9024|1453|61.9|75.2|A|||8903||Aristan's Hunch
9025|1453|63.2|74.6|A|||9024||Morgan's Discovery
9026|1453|61.9|75.2|A|||9025||Tracing the Source
9027|1453|60.6|75|A|||9026||Tracing the Source
9028|1453|50.5|60.6|A|||9027||The Source Revealed
9029|1416|89.3|75.1||||9028 8984||A Bubbling Cauldron
9032|1454|34.9|38.3|H|||||Bodley's Unfortunate Fate
9051|1449|71.6|76||11||9052||Toxic Test
9052|1449|71.6|76||11||9063||Bloodpetal Poison
9053|1449|71.6|76||11||9051||A Better Ingredient
9063|1457|34.8|8.6||11||||Torwa Pathfinder
9272|1434|30.6|90.6||||||Dressing the Part
9319|1453|49.5|71.7||||||A Light in Dark Places
9322|1453|49.5|71.7||||||Wild Fires in Kalimdor
9323|1453|49.5|71.7||||||Wild Fires in the Eastern Kingdoms
9324|1454|46.9|38.7|A|||||Stealing Orgrimmar's Flame
9325|1456|21.1|25.6|A|||||Stealing Thunder Bluff's Flame
9326|1458|62.6|66.9|A|||||Stealing the Undercity's Flame
9330|1453|38.9|62.3|H|||||Stealing Stormwind's Flame
9331|1455|64.6|24.8|H|||||Stealing Ironforge's Flame
9332|1438|56.6|92.3|H|||||Stealing Darnassus's Flame
9339|1454|46.8|38|H|||9332 9331 9330|1|A Thief's Reward
9362|1447|29.6|40.6||8||||Warlord Krellian
9364|1447|29.6|40.6||8||9362||Fragmented Magic
9365|1453|49.5|71.7|A|||9324 9325 9326|1|A Thief's Reward
9367|1453|49.5|71.7|A|||||The Festival of Fire
9368|1454|46.8|38|H|||||The Festival of Fire
9388|1438|56.5|92.2||||||Flickering Flames in Kalimdor
9389|1438|56.5|92.2||||||Flickering Flames in Eastern Kingdoms
9415|1451|50.7|34.7|A|||||Report to Marshal Bluewall
9416|1451|49|36.7|H|||||Report to General Kirika
9419|1451|33.3|51.1|A|||||Scouring the Desert
9422|1451|50.8|69.5|H|||||Scouring the Desert
9664|1423|71.5|49.7|A|||||Establishing New Outposts
9665|1423|70.3|47.9|H|||||Bolstering Our Defenses
55296|||||||||Completed when turning in Chen's Empty Keg
65593|1458|85|25.6|H|9||||Hearts of the Lovers
65597|1458|85|25.6|H|9||65593||The Binding
65601|1454|47.2|46.6|H|9||||Love Hurts
65602|1453|39.2|85.2|A|9||||What Is Love?
65603|1453|39.2|85.2|A|9||65602||The Binding
65604|1454|48.2|45.6|H|9||65610||The Binding
65610|1454|63.6|50|H|9||65601||Wish You Were Here
76156|1456|39.6|65.6|H|1 7 11|2 6 8|||Stalk With The Earthmother
76160|1456|39.6|65.6|H|1 7 11|2 6 8|76156||Stalk With The Earthmother
76240|1456|39.6|65.6|H|1 7 11|2 6 8|76160||Stalk With The Earthmother
78088|1439|56.2|26.4|A|2|1 3|||A Strange Artifact
78089|1440|26.2|38.6|A|2|1 3|78088||Advice From Stormwind
78090|1453|48.6|49.2|A|2|1 3|78089||A Second Opinion
78091|1453|40|84.3|A|2|1 3|78090||Earning Your Salt
78092|1453|40|84.3|A|2|1 3|78091||It Must Be Destroyed
78093|1440|89.4|77|A|2|1 3|78092||Return to Delgren
78124|||||||||Nar'thalas Almanac
78127|||||||||The Dalaran Digest
78142|||||||||Bewitchments and Glamours
78143|||||||||Secrets of the Dreamers
78145|||||||||Arcanic Systems Manual
78146|||||||||Goaz Scrolls
78147|||||||||Crimes Against Anatomy
78148||||A|||||Runes of the Sorceror-Kings
78149|||||||||Fury of the Land
78150|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|10|Friend of the Library
78261|1421|47.1|71.1||4||||The Horn of Xelthos
78307|1421|47.1|71.1||4||78261||The Horn of Xelthos
78676|1421|47.1|71.1||4||78307||The Eye of Bhossca
78699|1421|47.1|71.1||4||78676||The Eye of Bhossca
78823|||||||||Terror of the Desert Skies
78830|1434|35.6|10.8||||78823||Terror of the Desert Skies
79007|1413|46.4|73.9|H|||||... and that note you found
79008|1436|37.5|50.7|A|||||... and that note you found
79091||||A|||||Archmage Antonidas: The Unabridged Autobiography
79092||||A|||||Archmage Theocritus's Research Journal
79093||||A|||||Rumi of Gnomeregan: The Collected Works
79094||||H|||||The Lessons of Ta'zo
79095||||H|||||The Apothecary's Metaphysical Primer
79096||||H|||||Ataeric: On Arcane Curiosities
79097|||||||||Baxtan: On Destructive Magics
79192|1413|46.4|73.8||||79008 79007|1|Stepping Stones
79229|1443|47.5|54.6||||||Highway Robbery
79235|1443|62.3|39||||79229||On the Lam
79236|1434|27|77.2||||79235||Cherry for Your Thoughts?
79242|1434|27|77.2||||79236||No Honor Among Thieves
79358|1417|59.8|27.4|A|7|3|96264||Storm, Earth, and Fire
79360|1441|46|51.6|H|7|2 6 8 96|1531 1532 96136|1|Elemental Aid
79361|1441|53.6|42.8|H|7|2 6 8 96|79364||Storm, Earth, and Fire
79362|1431|72.6|47.6|A|||||Grant's Shield
79363|1431|72.6|47.6|A|||||Silvia's Sword
79364|1441|46|51.6|H|7|2 6 8 96|79360||Eyes on the Sky
79365|1416|80.4|63|H|7|2 6 8 96|||With Wind Beneath Your Wings
79366|1441|46|51.6|H|7|2 6 8 96|79361||Heed My Call
79442|1441|46|51.6|H|7|2 6 8 96|79366||The Tempest's Weapons
79535|||||||||Basilisks: Should Petrification be Feared?
79536|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|12|Greater Friend of the Library
79624|||||||||Anyone Can Cook
79677|1417|57.6|74.6||||79624||A Quick Grocery Run
79678|1417|57.6|74.6||||79677||Taste Testing
79939|1443|52.7|84.8|A|2|1 3|96438||The Broken Hammer
79940|1453|48.6|49.2|A|2|1 3|79939||A Lost Brother
79945||||A|2|1 3|79940||Orders from the Grand Crusader
79946|1453|48.6|49.2|A|2|1 3|79945||A Brother In Need
79947|||||||||Geomancy: The Stone-Cold Truth
79948|||||||||Defensive Magics 101
79949|||||||||A Web of Lies: Debunking Myths and Legends
79950|||||||||Demons and You
79951|||||||||Mummies: A Guide to the Unsavory Undead
79952|||||||||RwlRwlRwlRwl!
79963||||A|2|1 3|79946||By The Light's Grace
79970||||A|2|1 3|79963||Aeonas the Vindicated
79974|1442|39.6|49.9||||79980||Wet Job
79975|1432|49.5|12.8||||79974||Eagle's Fist
79976|1417|22.5|24.2||||79975||This Must Be The Place
79980|1442|40.8|52.5||||79192||Scramble
80056|||||||||completed when accepting Returning to Port
80411|1416|84.4|80.3||4||80526||The Talisman of Kazdor
80453|1416|84.4|80.3||4||80411||Best Laid Plans
80454|1416|86|80||4||80453||One Last Drop
80455|1421|47.1|71.1||4||80454||Biding Our Time
80526|1416|84.4|80.3||4||||Fool Me Twice
81570|||||||||Jarl Needs a Blade
81762|1453|37.6|31.6|A|2|1 3|79970||Some Good News
81764|1453|48.6|49.2|A|2|1 3|81762||The Mysterious Merchant
81765|1445|66.4|45.4|A|2|1 3|81764||Elrick, Paladin of the Silver Hand
81766||||A|2|1 3|81764||The Bloody Missive
81790|1448|44.6|52|A|2||||Materials of Significance
81879|||||||||Aeonas: Journey to Felwood
81883|||||||||Aeonas: Trust in a Friend
81884|||||||||Gregory: You Can Trust Me... Probably.
81885|1448|45|52|A|2||81790||The Ritual
81900|1427|14.5|36.4||||||The Burning Beast
81917|1419|50.6|14.2||1 3 11||81900||Chains That Bind
81919|1419|50.6|14.2||3 11||81917||Brought to Heel
81924|1444|57.2|69||11||||Wisdom of the Guardians
81944|1424|67.4|14.8|A|2||||A Newly Discovered Purpose...
81947|||||||||Sanguine Sorcery
81949|||||||||Legends of the Tidesages
81952|||||||||Everyday Etiquette
81953|||||||||Stonewrought Design
81954|||||||||Venomous Journeys
81955|||||||||A Mind of Metal
81956|||||||||Conjurer's Codex
82062|||||||||Ever After
82084|||||8||||A Lesson in Literacy
82135|1448|45|52|A|2||81885||The Price of Hope
82208|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|12|Greater Friend of the Library
83934|1434|28.5|75.8||||||Show Me the Money!
83965|||||||||Completed when killing Tendris Warpwood
83966|||||||||Completed when killing Magister Kalendris
83968|||||||||Completed when killing Illyanna Ravenoak
83969|||||||||Completed when killing Immol'thar
83970|||||||||Completed when killing Prince Tortheldrin
84135|1446|59.2|91.5||||||Beach Bot
84137|1446|59.2|91.5||||84135||Mechanical Romance
84138|1414|59.2|99.6||||84137||Frosty Favors
84146|1452|61.2|37||||84138||Red Bag Blues
84149|1455|43.2|52.1||||||An Earnest Proposition
84150|1455|43.5|52.5|A|2||||An Earnest Proposition
84154|1455|43.5|51.8||||||An Earnest Proposition
84155|1454|34.8|38.1||||||An Earnest Proposition
84156|1454|34.7|38.2||||||An Earnest Proposition
84157|1454|34.9|38||||||An Earnest Proposition
84159|1454|34.8|38.2||||||An Earnest Proposition
84160|1454|35|38|H|7||||An Earnest Proposition
84162|1454|34.8|38.2||||||An Earnest Proposition
84166|1455|43.5|52.5|A|2||8977||Just Compensation
84176|1454|35|38|H|7||8978||Just Compensation
84182|1423|26.2|11.3|A|2||9015||Anthion's Parting Words
84192|1423|26.2|11.3|H|7||9015||Anthion's Parting Words
84198|1455|43.5|52.5|A|2||8997||Saving the Best for Last
84208|1454|35|38|H|7||8998||Saving the Best for Last
84211|1428|53|24.8||||84146||Poacher's Den
84212|1452|61.2|37||||84211||Bookin' it Back
84213|1414|59.2|99.6||||84212||Rift Away
84318|1423|34|55.9||2||||Oi!
84319|1423|53.5|58.5||2||84318||Oh No Ye Don't!
84330|||||2||84319||A Wee Bit O' Necromancy
84332|1423|23|73.5||2||84414||A Thane's Gratitude
84377||||A|||||End of the Dark Horde
84394|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|35|Greater Friend of the Library
84395|||||||||Undead Potatoes
84396|||||||||Magma or Lava?
84397|||||||||Northern Kalimdor - A Comprehensive Guide
84398|||||||||A Study of the Light
84399|||||||||Ka-Boom!
84400|||||||||The Knight and the Lady
84401|||||||||Scourge: Undead Menace or Misunderstood?
84402|||||||||Necromancy 101
84414|1423|23|73.5||2||84330||Send Me On Me Way
86574|1442|48.6|39.8|A|||||Stonetalon Supply Run
86576|1442|47.2|61|H|||||Bloodfury Trinkets
86577|1448|51|81.8||||||A Sampling of Putrescence
86585|1432|31.8|86.2|A|||||Banner of the Fallen
86611|1448|42|47.4|A|||||Stag Lord's Bauble
86612|1448|42|47.4|H|||||Stag Lord's Bauble
86614|1432|50.6|53.4|A|||||Silver of the Waves
86615|1425|11.8|46.8|A|||||Treaty Obligations
86616|1425|14.4|42.6|A|||||Repurposed Totems
86620|1425|9.8|44.5|A|||||Fledgling Rescue
86667|1432|36.4|48.2|A|||||Snowbound
86746|1447|42|38.8|A|||||The Legashi Threat
86752|1447|42|38.8||||||Report to Rageroar
86757|1440|49.4|67|A|||||Slowing the Orc Advance
86758|1432|81.8|61.8|A|||||Twisting the Knife
86777|1447|62.8|21.6||||||Master Feardred
86784|1420|58.3|50.4|H|||||Sticks and Bones
86791|1447|42.4|20.2||||86752||Missing Blackmaw Scouts
86792|1447|62.8|21.6||||||Thinning Their Forces
86796|1447|65.8|14.8||||||Later, Satyr
86797|1447|62.8|21.6||||86777||Return to Rageroar
86798|1447|42.4|20.2||||86797||Timbermaw Reinforcements
86799|1447|45.2|22.2||||||Encroaching Corruption
86804|1447|41.6|19.6||||86799||An Unlikely Source
86812|1447|41.6|19.6||||86927||Transmuted Tincture
86813|1447|41.6|19.6||||86812||Potential Panacea
86814|1448|65.2|2.6||||87346||Blackmaw Counter-Offensive
86925|1447|57.7|21||||86804||Toil and Trouble
86926|1447|57.7|21||||86925||Felfire Burn, Cauldron Bubble
86927|1447|57.7|21||||86926||Running Firewater
87288|1438|55.4|57.2|A|||||Soft Saber Pelts
87295|1419|63.4|16.8||||||Deflective Surface
87346|1448|65.2|2.6||||86798||Chieftain Bloodmaw
87451||||H|||||Memories of Rockard
87491|1437|45.7|16.6|A|||||Spark of Freedom
87492|1449|71.6|76||||||Uncanny Crystal
87494|||||||||Microcrystal Contamination
87760|1439|36.6|45.6|A|||||Holy Diver
88756|1437|50|18.2|A|||||Bring Back a Bang
88807|1447|11.8|78.2|A|||||Slay the Spitelash
88809|1447|11.8|78.2|A|||||Preserving Eldarath
88812|1447|11.8|78.2|A|||||Reclaiming Ravencrest
88813|1447|11.8|78.2|A|||88809 88812||The Head of the Serpent
88821|1447|11.8|78.2|A|||||Making Contact
88857|1447|20.7|62|A|||||Saving a Sentinel
88884|1447|50.4|42.6|A|||88917||Highborne Tablets
88917|1447|50.4|42.6|A|||88821||Slithering Looters
89001|1447|12.6|77.2|A|||||Home on the Range
89013|1447|12.4|77.2|A|||||Gettin' Buzzed
89015|1447|12.6|77.2|A|||||Deadliest Catch
89037|1447|50.4|42.6|A|||88884||Murloc Thieves
89038|1447|50.4|42.6|A|||89037||A Monumental Task
89053|1447|50.4|42.6|A|||89038||Your Final Reward
89228|1447|12.6|77.2|A|||||Winter Frontier Fishery
89470||||A|||||Ill Tidings
90487|2482|73.2|81.8||||||Ancient Allies
90647|2482|73.2|81.8||||||The Staff of the Mountain
90702|2482|22.5|48.8|A|||||Disturbed Grave
90750|2482|15.6|54.6|A|||||More Work?
90789|1447|29.2|40.2||8||||Scalebeard
90813||||A|||||Pay Dirt!
90817|||||||||Completed together with Pay Dirt!
90854|2482|14|54.8|H|||||Leather for Inclement Weather
90865|2482|18.8|61.8||||||Eyes of the Watchers
90902|1420|31|66.2|H|2|5|91282||Rediscovering the Light
91208|1420|31|66.2|H|2|5|||Coming to Terms
91209|1420|31|66.2|H|2|5|91208||Continue Your Training
91282|1420|60.2|52.6|H|2|5|||A Second Home
91285|1420|21.9|45.3|H|2|5|||Murlocs at the Gates
91294|1420|21.8|45.2|H|2|5|91285||Touring the Grounds
91316|1420|22.6|44.8|H|2|5|||Making Repairs
91317|1420|22.1|44.7|H|2|5|||The Tarnished
91488|1447|21.8|52|H|||||Home on the Range
91497||||H|||3505||Seals of the Sin'dorei
91500||||H|||91497||An Explosive Gambit
91531|1447|22.2|51.4|H|||91500||Revenge Exacted
91538||||H|||||Sin'dorei Tome of Summoning
91547|1447|22.4|51.4|H|||91538||Sin'dorei Tome of Summoning
91548|1454|48.2|45.6|H|||91547||Vek'zol
91564|2482|15.6|50.2|A|||||Itching for a Fixing
91568|1447|22.4|51.8|H|||||Long Walks on the Beach
91569|1447|22.4|51.8|H|||||Blue Gold
91607||||H|||||Pay Dirt!
91608|1447|21.8|52|H|||||Gettin' Buzzed
91610|1447|21.8|52|H|||||Winter Frontier Fishery
91611|1447|21.8|52|H|||||Deadliest Catch
91685|1447|22.4|51.8|H|||||Ley of the Land
91688|2482|15.6|54.6|A|||||To the Summit of Eternity
91696|2482|31.5|58.4||||||Open Season
91697|2482|21|80||||||Meet the Elders
91698|2482|31.6|58.6||||||Barkskin Breakout
91723|1429|65|69.8|A|||||Delicate Instruments
91724|1429|65|69.8|A|||91723||Delicate Instruments
91725|1429|63.2|72.6|A|||||Stolen Enchanting Supplies
91732|1429|82.6|63.8|A|||||Good Steel
91733|1429|76.6|72|A|||||Downstream
91734|1458|54.8|75.6|H|||||Remote Contact
91735|1454|55.6|34|H|||||Remote Contact
91737|1456|70.2|30.8|H|||||Remote Contact
91740||||A|||||Croaky's Head
91741||||A|||||Nibbled on Book
91743|1429|49.6|40.4|A|||92124||Rascally Rodents
91745|1429|49.6|40.4|A|||91743||Mining Consultant
91746||||A|||||Elmpaw's Head
91751|1429|46.2|62.2|A|||||Rough Wolf Pelts
91752|1429|47.2|32.2|A|||91745||The Big Picture
91753|1429|64.8|70.6|A|||||An Enchanting Lesson
91754|2482|54|84.2||||||Rub Some Dirt In It
91755|2482|54|84.2||||||Leaves to Ligatures
91758|1429|48.9|41.6|A|||91752||Follow That Kobold!
91770|2482|54|84.2||||||Bark Bite
91772|1429|51.2|40.9|A|||91758||Shhh! We're Hunting Kobolds
91775|1429|42.2|65.8|A|||91772||Book Return
91777|1429|42.2|65.8|A|||91775||Rare Books
91794|2482|13.6|53|H|||||Flags of Our Forebears
91858|1420|22.1|44.7|H|2|5|||Diplomatic Incident
91859|1421|43.4|41|H|2|5|91858||A Curious Pair
91860|1421|45.6|41.8|H|2|5|91859||A Grim Fate
91861|1421|65|34.2|H|2|5|91860||Into Fenris Keep
91862|1421|64|34|H|2|5|||Lumina Windsinger
91877|1447|60.8|66.4||||||Demon Hunter's Hunter
91881|2482|48.2|85.8|A|||||The Western Post
91882|1419|67.4|19.2|A|||||The Grand Alliance
91883|2482|54.2|63.8||||||Spear of the Skylord
91920|1421|53.4|12.6|H|||430||Wild Eyes
91921|1421|42.8|40.9|H|||91920||Return to Quinn
91923|2482|55.8|84.2||||||Celastrus the Bitter
91952|1448|51.2|82.2||||||The Source of the Corruption
92008|2482|60.2|61.4||||96796||Premiere Parts
92009|1452|61.2|37||||92008||Crate Expectations
92011|2482|60.2|61.4||||92009||Rubble Rummage
92014|2482|43.8|37.8|A|||92015||Fox Hole
92015|2482|43.8|37.8|A|||||Area Denial Skunks
92016|2482|68.4|46.6||||||Rootwork
92017|2482|68.4|46.6||||||Cleansing Winds
92020|1449|43.8|7.2||||||Hol'anyee's Big Book of Big Lizards
92064|2482|25.2|76|A|||92702||Tree Free
92065|1447|42.4|20.2||||86814||Blackmaw Reclamation
92066|1447|41.4|20||||||The Twin Bears
92069|1447|42.4|42.6||||||Claws That Rend, Tusks that Gore
92070|||||||||A Lost Memento
92094||||A|||||Rocket Gnomes
92100|2482|22|56||||||Anywhere But Here
92102|1441|31.8|24.4|||2 4 6 8 96|92101||Praise
92109|1415|41.2|79.1|A|||||My First Alchemy Set
92110|1436|41|79|A|||||My First Real Potion
92111|2482|20.6|71.6||||||Of Friend and Fur
92124|1429|49.6|40.4|A|||91741||Book Inventory
92147|2482|54.4|63.8||||||Highfeather Helper
92169|2482|68.8|50.4||||90647||Paying Back the Pact
92171|2482|73.2|81.8||||||Taking to New Heights
92317|2482|27|50.2||||96939||Stolen Life
92328|2482|60.2|61.4||||92011||Siegecraft
92329|2482|60.2|61.4||||92328||Drum Up Trouble
92335|2482|60|49.2||||96931||Ashes of the Legion Ascent
92343|1456|75.6|31.2|H|||92346||Get to the Roots of It
92344|1457|35.2|8|A|||92345||Get to the Roots of It
92345|1447|11.8|78.2|A|||||Beneath Nordrassil
92346|1447|22.4|51.4|H|||||Beneath Nordrassil
92401|1421|44.4|43|H|||||A Frightened Request
92415||||A|||||Remember That I Love You
92421|1458|57.8|89.8|H|||||Light's Justice
92422|1420|65.2|60.2|H|||99156||The Wrath of Rath'mael
92432|1424|48.3|60.1|A|||||An Alarming Request
92433|2482|15.6|50.2|A|||||Now We're Cooking
92434|1424|61.6|20.9|H|||545 93680||Blood in the Streets
92446|2482|14|54.8|H|||||Head Scratcher
92449|2482|15.6|54.6|A|||||Blight No More
92456|1453|31.4|63|A|||||A Green Sample
92457|1421|68.6|45.2|A|||92432||Starving Arcane
92458|1421|68.6|45.2|A|||92432||Heart of Disruption
92459|1421|68.6|45.2|A|||92458||Friend of the Kirin Tor
92460|2521|42.8|23.4||||||Coming of Age
92461|2521|42.1|23.5||||92460||Harmony in Balance
92462|2521|43.4|24.8||||92460||Infestation Investigation
92463|2521|43.4|24.8||||92462||The Cirrusfly Queen
92464|2521|42.1|23.5||||92461||Elemental Unrest
92465|2521|47.3|21.9||||||Agitators
92466|2521|42.8|23.6|H|7||||Call of Earth
92467|2521|42.8|23.6|H|7||92466||Call of Earth
92468|2521|49.6|24|H|7||92467||Call of Earth
92469|2521|47.2|21.8||||92465||Return to Rorian
92470|2521|42.8|23.7||||92471||Foul Matriarch
92471|2521|42.1|23.5||||||Aetheen of the Gales
92472|2521|42.6|23.6||||92470||The Next Step
92473|2521|42.4|25.2||||92471||Aggressive Encroachment
92474|2521|43.6|24|||95 96|||Falling With Style
92479|1429|48.9|41.6|A|3|1 3 4 7 95|||A Scribbled Letter
92481|2521|42.1|23.5|A|8||92461||A Student of the Arcane
92482|2521|42.1|23.5||3||92461||The Way of the Hunter
92483|2521|42.1|23.5||4||92461||At Home in the Shadows
92484|2521|42.1|23.5|H|7||92461||Embracing the Elements
92485|2521|42.1|23.5||11||92461||A Student of Nature
92489|1453|48.7|87.6|A|||||Power Overwhelming
92500|2482|54.2|63.8||||92171||A Bit of the Sky
92514|2521|45.6|45.4|H|||||Welcome to Shen'dar Village
92515|2521|44.6|44.4||||92514 93461|1|The Problem With Prideclaws
92516|2521|44.4|45||||92514 93461|1|Hippogryph Harassment
92517|2521|45.6|45.4||||93461 92514||The Criminal Element
92519|1417|73.4|36.4|H|||97539||Ward Restocking
92528|2521|46.8|56.2||||92529||Among the Faithful
92529|2521|44.8|45.4||||93036||Falaath Village
92532|2521|42.1|23.5||1||92461||The Warrior's Path
92533|2482|69|47.4||||||Twisted Tools
92542|||||||||Completed after accepting quest Falaath Village
92544|2521|38.2|30.2||||||Al'Aketh Thugs
92550|2521|45.6|45.4||||92528||Havoc in the Highlands
92551|2521|45.2|45.2||||92528||Stolen Supplies
92553|2521|43.8|43.8||||92514 93461|1|Restocking the Larders
92579|2521|45.6|45.4|H|||92550 93927||To Valanaar
92591|2482|15.6|54.6|A|||||Final Death
92592|2482|14|54.8|H|||||Final Death
92593|2482|43.8|37.8|A|||96992||Avalanche of Corruption
92594|2482|60.2|61.4||||||Kindling, Kinda
92595|2521|43.6|44.8|H|||||The Windshapers
92596|2521|45|46.4|A|||92472||The High Order
92597|2521|43.3|24.9|A||95|92461||Reading the Leylines
92598|2521|42.6|24.4|H||96|||The Gift of Skysight
92609|2482|14|54.8|H|||||Feathers in Flight
92612|2482|73.2|81.8||||96131||Aid from Moonglade
92640|2521|66.2|76.6||||94568||Desperate Times
92642|2521|69.6|67||||93320||Disrupting Logistics
92643|2521|66.2|76.6||||92881||The Turncoat
92644|2521|56|58.8||||92643||Unfortunate News
92645|2521|69.6|67||||93320||Breaking the Breaker
92646|2521|65.2|50.4|H|||93958||Confront Lorthuna
92679|2521|62|73.2||||||Blood Tithe
92682|2521|46.6|81.8||||92679||Make Yourself Useful
92683|2521|46.6|81.8||||92679||Flutterfly Dust
92684|2521|46.6|81.8||||92679||Ornery Ornery Galestriders
92685|2521|46.6|81.8||||92682 92683 92684||The Hills Have Eyes
92693|2521|47.2|80||||92685||Standing Our Ground
92698|2521|48.6|78.2||||92679||What Is My Purpose?
92699|2521|66.2|76.6|A|||92701||The Supreme Magister
92700|2521|66.2|76.6|H|||92579||The Grand Skyseer
92701|2521|45.6|45.4|A|||92550 93927||To Valanaar
92702|2482|25.2|76|A|||92094||Branch Out
92703|2521|47|80.8||||92693||Deliver the News
92706|1413|62.6|37.5||||||WANTED: Bruuz
92707||||H|||||The Giant in the Den
92708|2521|59|79.6|H|||92700||A Grand Adventure
92709|2521|66.6|79.8|A|||92699||A Grand Adventure
92727|2521|66.2|79.8|A|||92699||The Missing Scholar
92741|2521|66.2|79.6|A|||92699||Unwelcome Visitors
92742|1436|52.5|53|A|||||Testing the Wells
92743|1443|74.8|68||||1369||A Conqueror's Crown
92744|1436|52.5|53|A|||||Murloc Gills
92745|1436|52.5|53|A|||92744 92742||The State of the Mines
92747|1436|52.5|53|A|||92745||Moonbrook Espionage
92748|1436|52.5|53|A|||92747||Explosive Consultation
92749|1453|61.8|30.8|A|||92748||A Dynamite Plan
92750|1453|61.8|30.8|A|||92748||Detonation at a Distance
92751|1453|80|70|A|||92750||Detonation at a Distance
92752|1453|61.8|30.8|A|||92749 92751||Explosive Consultation
92753|1436|52.5|53|A|||92752||Destruction in Deadmines
92754|1443|70.5|70.4||||||A New Need for Shadow Protection
92755|1443|35.5|92.2|A|||||Mysterious Mysticism
92814|1443|35.6|92||||||I Need a Tailor
92817|1443|34.5|87||||||Leather Technique
92818|1443|69.6|78||||||Big, No, MASSIVE Iron Axes
92819|1436|38.6|83.6|A|||92753||Destruction in Deadmines
92822|||||||||Accepting Umarak's offer to change your centaur clan
92823|||||||||Accepting Umarak's offer to change your centaur clan
92833|2482|68.8|50.4||||92169||Ve'han's Fall
92834|2521|66.6|79.8|A|||92840||Avenged Tenfold
92840|2521|66.6|79.8|A|||99260||Catching Wind
92841|1443|74.8|68||||92743||Valley of Bones
92842|1422|43|83.6||||||A Cousin Abroad
92844|2652|35.6|12||||92841||Mountain of Bones
92846|2652|35.6|12||||92841||Outcast Necromancers
92847|2652|35.6|12||||92844 92846||Corrupting Tears
92849|2521|53.3|72.1|A|||92727||The Missing Scholar
92850|2521|52|69.4|A|||92849||The Missing Scholar
92858|1444|31.1|43.9|A|||||WANTED: Ohk'zi
92859|1452|60.8|37.8||||||Shroud of the Winter Wilds
92860|2521|66.6|79.8|A|||92840||In Service of Zephras
92867|1417|27|57.2|A|||||Ground to Keep
92871|2521|59|79.6|H|||93746||In Service of Zephras
92872|1417|29.2|59.6|A|||||Dutiful Steps
92873|2652|35.6|12||||92847||Proof of Concept
92878|1444|74.8|44|H|||||Lost for Words
92880|2521|69.6|67||||92642 92645||Return to Valanaar
92881|2521|66.2|76.6||||92880||The High Elder's Request
92893|2652|35.6|12||||92873||No Mercy for the Weak
92894|2652|35.6|12||||92873||Bone Raising
92909|1436|51.6|32.2|A|||||Harvesting the Harvesters
92910||||A|||||Harvesting the Harvesters
92911|1436|51.6|32.2|A|||92910||Harvesting the Harvesters
92914|2652|43.5|34.1||||||Strange Pylons
92947|2521|61.2|71||||93065||Making Our Move
92959|2482|53.6|84.4||||||The Dying Ancients
92960|2482|43.8|32.2||||||Siphoned Ephemeral Essence
93016|2652|35|46.5||||96018||A Brief History Lesson
93030|1420|17.6|67.4|H|2|5|||The Knight of Mourning
93034|1443|36.2|79.2||||1373||Valley of Bones
93035|2652|20.9|22.5||||93034||Ravaging Ravagers
93036|2521|45.6|45.4||||92517||Infiltrating the Cult
93037|2652|20.8|22.7||||93034||Outing Outcasts
93041|2652|21|22.6||||93035 93037||Facing the Truth
93044|1443|36.2|79.2||||93041||A Cleansing Cry
93045|1443|36.2|79.2||||93044||Test Your Theory
93058|2652|20.8|22.3||||93045||Saving Our Own
93062|2652|20.9|22.6||||93045||Bone Burying
93065|2521|66.2|76.6||||92640||Prepare for Battle
93066|2652|35.6|12||||92893 92894||Bristleback Retreat
93072|2652|59.2|54||||93066||Long-Term Solutions
93089|2521|66.2|76.6|A|||94369||What Comes Next
93090|2521|66.2|76.6|H|||93836||What Comes Next
93122|2652|21|22.6||||93058 93062||Checking Things Out
93125|2652|34.1|78||||93058 93062||Going Home
93127|2482|68.8|50.4||||||Summit Sentries
93128|2652|20.9|22.9||||93122||Khan Jehn
93129|2652|59.2|54||||93066||Threat of Starvation
93159|2521|54|39||||||The Strange Hermit
93160|2521|54|39||||93159||The Forest's Bounty
93161|2521|58.1|24.1||||||The Ancient Hilt
93163|||||||||Heart of the Obliterator
93165|2521|63.8|36||||94484||Mercy Falls on Deaf Ears
93172|2521|54|39||||93159||Free the Hollows
93175|||||||||Reported completed in southern Zephras Isle
93176|1435|25|53.4||||||My Little Friends
93188|2652|59.2|54||||93072 93129||Return to Orgrul
93196|2652|35.6|12.8||||93188||Khan Jehn
93197|2482|70.8|51.4||||||Mending Communications
93224|1443|66.4|10.8|A|||||Carved Centaur Totems
93225|1443|56.2|59.4|H|||||Carved Centaur Totems
93226|1443|66.4|10.8|A|||||Buying Friendship: Magram
93227|1443|66.4|10.8|A|||||Buying Friendship: Gelkis
93269|1452|61.2|38.8||||93406||Top of the Post
93317|2521|60.6|72.6||||||Crab Season
93318|2521|43.4|45.9||||92514 93461|1|WANTED: Vulgara the Insatiable
93319|2521|44.4|45||||92514 93461|1|Pilfered Windstones
93320|2521|66.2|76.6||||92860 92871|1|Tower Defense
93341|2652|53|75.8||||93394||Forlorn Gardens
93362|2652|53|75.8||||93341||What They've Done to My Peonies
93383|2482|25.4|74.4|A|||96559||Contents Under Pressure
93394|2652|35|46.5||||93016||Meeting the Magister
93404|2652|69.4|71.8||||93594||Rot and Regret
93406|1452|61.2|38.8||||93197||Unfrozen Deliveries
93407|2482|68.8|50.4||||||A Thorn in the Paw
93422|2482|70.6|51.2||||||Blackthorne Blackout
93429|1435|24.8|32.4||||||Blood of My Blood
93430|1435|26.4|30.5||||||Taking the Bait Back
93443|1434|38|3|A|||||Lost Shipping Crate
93444|2482|68.6|44||||||Bait the Beast
93450|2652|42|78.8||||93394||Phantasmal Problems
93451|||||||||Phantasmal Problems: completes with Phantasmal Problems
93458|||||||||Completed by the 'Flag Tracking Quest' spell
93461|2521|45.6|45.4|A|||||Welcome to Shen'dar Village
93462|||||||||Completed by the 'DNT Windshapers' spells
93463|||||||||Triggered when turning in 'The High Order', likely a shared quest flag for either faction having completed their initial introduction quest.
93464|1435|26|31.4||||||The Visiting Mage
93465|1443|38.8|27.2||||93464||Notes on Draenethyst
93510|2482|8.8|46.4|||1 3 5 7 95|96550||Wake Memories
93521|2482|76.9|35.4||||||Challenger of the Gods
93546|2652|42|78.8||||93450||Spectral Iron Ore
93547|2482|68.8|50.4||||93407||A Thorny Solution
93551|1433|30.4|56.8|||1 3 5 7 95|93510||Praise
93552|2521|43.4|24||||92461||Harvesting Windstones
93567|2482|27.6|50.8||||92102 93551|1|Ends Meet
93568|||||||||Partially Digested Collar
93572|||||||||To Serve The Draenei
93574|||||||||Corpsefeeder's Carapace
93584|2482|69|49.8||||||Cult Closure
93585|1435|22|50.6|A|||||This Light of Mine
93594|2652|53|75.8||||93341||Word of the Woods
93601|2652|69.4|71.8||||93404||Passing the Blame
93604|2652|72.6|31.4||||93601||Agamaggan's Blood
93606|2652|72.6|31.4||||93604||Not on Squealing Terms
93609|||||||||Forlorn Necklace
93615|2482|31.4|50||||||Kits and Cats
93617|2482|28.6|43.2||||||Prey and Predator
93644|||||||||Tattered Journal
93653|||||||||Barely Legible Journal Entry, Page I
93654|||||||||Barely Legible Journal Entry, Page II
93655|||||||||Barely Legible Journal Entry, Page III
93656|||||||||Barely Legible Journal Entry, Page IV
93657|||||||||Barely Legible Journal Entry, Page V
93658|||||||||Barely Legible Journal Entry, Page VI
93659|||||||||Barely Legible Journal Entry, Page VII
93660|||||||||Barely Legible Journal Entry, Page VIII
93661|||||||||Barely Legible Journal Entry, Page IX
93662|||||||||Barely Legible Journal Entry, Page X
93663|1435|44.8|57.2|H|||||Lost in Transit
93678|1443|38.8|27.2||||93465||Abridged Notes on Draenethyst
93679|1435|26|31.4||||93678||Visions of Another
93680|1424|61.6|20.9|H|||||Key to the City
93684|1435|26|31.4||||93679||The Found One
93685|1419|51.8|35.4||||93684||To Serve Kum'isha
93735|2521|59|79.6|H|||92700||The Broken Construct
93736|2521|58.2|78.2|H|||92700||Unwelcome Spirits
93737|2521|59|73|H|||93735||The Broken Construct
93738|2521|59|73|H|||93737||The Broken Construct
93739|1454|32|37.8|H||96|95350||Exploring the Horde
93740|2521|59|79.6|H|||93746||Blood for Blood
93746|2521|59|79.6|H|||93738||A Firm Response
93747|2482|73.2|81.8||||||Violence Into Verdure
93759|2482|73.2|81.8||||||The Bounty of Nature
93773|1450|56.2|30.4||||95006||The Pact
93786|2548|59.4|45.4|H|||||A Message in Blood
93787|2548|59.4|45.4|H|||||Food for the Taking
93788|2548|59.8|46|H|||||Borrowed Blades
93791|2521|62.9|77.4|A|8||||Speak with Belann
93797|2521|62.8|77.4|A|8||93791||Boughs in the Wind
93825|2482|20.8|79.8||||||Barkbound Blessings
93826|2482|21.6|79||||||Deal Dread to Deadwood
93827|2482|20.6|78.8||||||Windswept Wards
93831|2482|21|80||||92111||Sweetpaw Jam
93835|2521|65.2|50.4|A|||93958||Confront Lorthuna
93836|2521|59|79.6|H|||92646||The Fate of Zephras
93848|2482|68.8|50.4||||92833||Work Well Done
93926|2521|45.6|45.4||||92528||The Western Watch
93927|2521|42.4|62||||93926||A Last Request
93948|2521|45.6|45.4||||92550 93927||Deliver the Signet
93949|2521|66.2|76.6||||93948||Bugged
93951|2521|44.8|44.2||||92514 93461|1|A Little Beauty
93952|2482|20.6|71.6||||||Balance Through Strength
93958|2521|63.8|50.4||||92947||The Inner Sanctum
93963|1453|80.1|38.4|A||95|94947||Exploring the Alliance
93971||||H|||||Farholde Scouting Report
93976|2548|59.8|46|H|||93788||The Goblin Trader
94003|2521|59.8|72.8||1|95 96|||The Skybreaker Bulwark
94004|1416|38.4|61.2||||||Craftsman's Writ: Elixir of Ogre's Strength
94006|2521|64|75||11|95 96|||The Great Ursera Spirit
94007|2521|45.2|44.2||3|95 96|||Taming the Beast
94013|2521|59.6|72.6||3|95 96|94979||Taming the Beast
94050|2521|59.6|72.6||3|95 96|94013||Training the Beast
94212|1417|48.8|55.8||||||Craftsman's Writ: Elixir of Wisdom
94213|1440|60.2|72.4||||||Craftsman's Writ: Lesser Mana Potion
94214|1431|81.4|19.8||||||Craftsman's Writ: Shadow Protection Potion
94215|1424|62.2|69.2||||||Craftsman's Writ: Free Action Potion
94216|1442|59|62.4||||||Craftsman's Writ: Elixir of Lesser Agility
94217|1434|29.4|47.4||||||Craftsman's Writ: Lesser Troll's Blood Elixir
94218|1441|77.2|77.4|H|||||Craftsman's Writ: Elixir of Defense
94219|1437|50.2|37.8||||||Craftsman's Writ: Draught of Water Breathing
94220|1416|30.4|61.2|H|||||Craftsman's Writ: Pearl-Handled Dagger
94221|1417|48.8|55.8||||||Craftsman's Writ: Golden Rod
94222|1440|78.4|68.8||||||Craftsman's Writ: Iridescent Hammer
94223|1431|26.1|36.2||||||Craftsman's Writ: Silver Skeleton Key
94224|1424|80|48.2||||||Craftsman's Writ: Heavy Bronze Mace
94225|1442|59|62.4||||||Craftsman's Writ: Rough Bronze Leggings
94226|1434|27.8|77||||||Craftsman's Writ: Green Iron Gauntlets
94227|1441|79.4|75.6||||||Craftsman's Writ: Big Bronze Knife
94228|1437|50.2|37.8||||||Craftsman's Writ: Green Iron Boots
94229|1416|30.4|61.2||||||Craftsman's Writ: Ornate Spyglass
94230|1417|34|23.2||||||Craftsman's Writ: Explosive Sheep
94231|1440|82.2|50.8||||||Craftsman's Writ: Moonsight Rifle
94232|1431|81.4|19.8||||||Craftsman's Writ: Minor Recombobulator
94233|1424|80|48.2||||||Craftsman's Writ: Practice Lock
94234|1442|59|62.4||||||Craftsman's Writ: Shadow Goggles
94235|1434|27.4|77.4||||||Craftsman's Writ: Gnomish Universal Remote
94236|1441|80.2|76||||||Craftsman's Writ: Big Bronze Bomb
94237|1437|50.2|37.8||||||Craftsman's Writ: Crafted Solid Shot
94238|1416|38.4|61.2||||||Craftsman's Writ: Heavy Leather Ball
94239|1417|34|23.2||||||Craftsman's Writ: Fine Leather Pants
94240|1440|64.6|80||||||Craftsman's Writ: Herbalist's Gloves
94241|1431|81.4|19.8||||||Craftsman's Writ: Dark Leather Tunic
94242|1424|80|39||||||Craftsman's Writ: Pilferer's Gloves
94243|1442|59|62.4||||||Craftsman's Writ: Heavy Quiver
94244|1434|28.2|74.4||||||Craftsman's Writ: Dark Leather Shoulders
94245|1441|79.8|76.4||||||Craftsman's Writ: Barbaric Gloves
94246|1437|50.2|37.8||||||Craftsman's Writ: Red Whelp Gloves
94247|1416|30.4|61.2||||||Craftsman's Writ: Lesser Wizard's Robe
94248|1417|34|23.2||||||Craftsman's Writ: Blue Overalls
94249|1440|78.4|68.8||||||Craftsman's Writ: Azure Silk Hood
94250|1431|81.4|19.8||||||Craftsman's Writ: Small Silk Pack
94251|1416|80.2|62.6|H|||||Craftsman's Writ: Phoenix Pants
94252|1442|59|62.4|A|||||Craftsman's Writ: Red Woolen Boots
94253|1434|50.4|19.2|H|||||Craftsman's Writ: Colorful Kilt
94254|1441|78.2|75.8||||||Craftsman's Writ: Greater Adept's Robe
94255|1437|50.2|37.8|H|||||Craftsman's Writ: Spider Silk Slippers
94256|1418|25.8|45||||||Craftsman's Writ: Frost Protection Potion
94257|1443|50.4|86.6||||||Craftsman's Writ: Lesser Invisibility Potion
94258|1445|35|38.2||||||Craftsman's Writ: Lesser Stoneshield Potion
94259|1448|51.2|82.2||||||Craftsman's Writ: Nature Protection Potion
94260|1444|72.4|52.4||||||Craftsman's Writ: Catseye Draught
94261|1450|56.2|30.4||||||Craftsman's Writ: Great Rage Potion
94262|2548|76.8|54.2||||||Craftsman's Writ: Mana Potion
94263|1427|41|58.4||||||Craftsman's Writ: Fire Protection Potion
94264|1435|62.2|52.8||||||Craftsman's Writ: Shadow Oil
94265|1446|50.8|27||||||Craftsman's Writ: Goblin Rocket Fuel
94266|1425|80|55.4||||||Craftsman's Writ: Elixir of Agility
94267|1449|43.6|7.4||||||Craftsman's Writ: Wildvine Potion
94268|1418|44.4|11.4||||||Craftsman's Writ: Steel Plate Helm
94269|1443|62.2|38.8||||||Craftsman's Writ: Inlaid Mithril Cylinder
94270|1445|40.8|28||||||Craftsman's Writ: Steel Weapon Chain
94271|1448|50.8|81.6||||||Craftsman's Writ: Ornate Mithril Shoulders
94272|1444|72.4|52.4||||||Craftsman's Writ: Blue Glittering Axe
94273|1450|51.2|42.2||||||Craftsman's Writ: Moonsteel Broadsword
94274|2548|76.8|54||||||Craftsman's Writ: Golden Scale Coif
94275|1427|38.6|28.4||||||Craftsman's Writ: Solid Sharpening Stone
94276|1435|62.2|52.8||||||Craftsman's Writ: Wicked Mithril Blade
94277|1446|52.4|28.4||||||Craftsman's Writ: Truesilver Rod
94278|1425|26.6|48.4||||||Craftsman's Writ: Golden Scale Gauntlets
94279|1449|71.6|76||||||Craftsman's Writ: Heavy Mithril Axe
94280|1418|67.6|51.4||||||Craftsman's Writ: Mechanical Dragonling
94281|1443|62.2|38.8||||||Craftsman's Writ: Advanced Target Dummy
94282|1445|54|56.4||||||Craftsman's Writ: Craftsman's Monocle
94283|1448|51.2|82||||||Craftsman's Writ: Goblin Land Mine
94284|1444|72.4|52.4||||||Craftsman's Writ: Catseye Ultra Goggles
94285|1450|53.2|42.6||||||Craftsman's Writ: Unstable Trigger
94286|2548|76.8|54||||||Craftsman's Writ: Flash Bomb
94287|1427|41|58.4||||||Craftsman's Writ: Fire Goggles
94288|1435|70|41.4||||||Craftsman's Writ: Mithril Frag Bomb
94289|1446|52.2|26.8||||||Craftsman's Writ: Gyromatic Micro-Adjuster
94290|1425|26.8|48.4||||||Craftsman's Writ: Mechanical Repair Kit
94291|1449|44|7.2||||||Craftsman's Writ: Dark Iron Bomb
94292|1418|61.8|54.2||||||Craftsman's Writ: Comfortable Leather Hat
94293|1443|38.8|27.2||||||Craftsman's Writ: Guardian Cloak
94294|1445|54|56.4||||||Craftsman's Writ: Dusky Bracers
94295|1448|50.8|81.6||||||Craftsman's Writ: Wild Leather Helmet
94296|1444|72.4|52.4||||||Craftsman's Writ: Wild Leather Shoulders
94297|1450|53.2|42.6||||||Craftsman's Writ: Quickdraw Quiver
94298|2548|76.8|54||||||Craftsman's Writ: Swift Boots
94299|1427|38.4|27.8||||||Craftsman's Writ: Nightscape Shoulders
94300|1435|62.2|52.8||||||Craftsman's Writ: Big Voodoo Mask
94301|1446|67|22.4||||||Craftsman's Writ: Big Voodoo Robe
94302|1425|80|55.4||||||Craftsman's Writ: Turtle Scale Breastplate
94303|1449|43.2|7.8||||||Craftsman's Writ: Thick Leather Ammo Pouch
94304|1418|42.4|52.8||||||Craftsman's Writ: Mageweave Bag
94305|1443|62.2|39.6||||||Craftsman's Writ: Shadoweave Gloves
94306|1445|46|57||||||Craftsman's Writ: Crimson Silk Robe
94307|1448|51.2|81.6||||||Craftsman's Writ: Shadoweave Robe
94308|1448|41.4|44.8||||||Craftsman's Writ: Enchanted Mageweave Pouch
94309|1450|51.8|32.8||||||Craftsman's Writ: Star Belt
94310|2548|76.8|54||||||Craftsman's Writ: Black Mageweave Vest
94311|1427|37.6|26.6||||||Craftsman's Writ: Red Mageweave Pants
94312|1435|70|41.4||||||Craftsman's Writ: Orange Martial Shirt
94313|1446|51|27.4||||||Craftsman's Writ: White Bandit Mask
94314|1425|33.6|75.2||||||Craftsman's Writ: Cindercloth Robe
94315|1449|43.6|7.2||||||Craftsman's Writ: Earthen Silk Belt
94316|1447|29.2|40.2||||||Craftsman's Writ: Potion of Demonslaying
94317|1419|51.8|35.4||||||Craftsman's Writ: Dreamless Sleep Potion
94318|1428|12.4|31.4||||||Craftsman's Writ: Greater Fire Protection Potion
94319|1430|47.2|75||||||Craftsman's Writ: Draught of Detect Demon
94320|1423|44.1|6.7||||||Craftsman's Writ: Gift of Arthas
94321|||||||||Craftsman's Writ: Flask of Chromatic Resistance
94322|1451|82|18||||||Craftsman's Writ: Limited Invulnerability Potion
94323|1422|59.4|53.2||||||Craftsman's Writ: Major Rejuvenation Potion
94324|1452|64.8|33||||||Craftsman's Writ: Distilled Firewater
94325|1447|30|40.2||||||Craftsman's Writ: Radiant Circlet
94326|1419|51.8|35.4||||||Craftsman's Writ: Radiant Belt
94327|1428|38.2|35||||||Craftsman's Writ: Orcish War Leggings
94328|1430|48|68.2||||||Craftsman's Writ: Mithril Spurs
94329|||||||||Craftsman's Writ: Imperial Plate Chest
94330|||||||||Craftsman's Writ: Darkrune Gauntlets
94331|||||||||Craftsman's Writ: Huge Thorium Battleaxe
94332|||||||||Craftsman's Writ: Arcanite Skeleton Key
94333|1452|60.8|38.6||||||Craftsman's Writ: Ebon Shiv
94334|1447|30|40.2||||||Craftsman's Writ: Masterwork Target Dummy
94335|1419|51.8|35.4||||||Craftsman's Writ: Green Lens
94336|1428|38.2|35||||||Craftsman's Writ: Lifelike Mechanical Toad
94337|1430|47.2|75||||||Craftsman's Writ: Gnomish Alarm-O-Bot
94338|1423|69.8|53.7||||||Craftsman's Writ: Goblin Jumper Cables XL
94339|2482|59.9|62.7||||||Craftsman's Writ: Field Repair Bot 74A
94340|1451|48.8|37||||||Craftsman's Writ: Truesilver Transformer
94341|1422|65.4|76||||||Craftsman's Writ: Sniper Scope
94342|||||||||Craftsman's Writ: Tranquil Mechanical Yeti
94343|||||||||Craftsman's Writ: Wicked Leather Pants
94344|||||||||Craftsman's Writ: Gordok Ogre Suit
94345|||||||||Craftsman's Writ: Volcanic Breastplate
94346|1430|47|75.2||||||Craftsman's Writ: Runic Leather Headband
94347|1423|71.6|50.2||||||Craftsman's Writ: Wicked Leather Bracers
94348|1452|53.8|90.2||||||Craftsman's Writ: Chimeric Vest
94349|||||||||Craftsman's Writ: Heavy Scorpid Helm
94350|1422|38|72.6||||||Craftsman's Writ: Runic Leather Bracers
94351|1452|61.6|37.8||||||Craftsman's Writ: Frostsaber Boots
94352|1447|30|40.2||||||Craftsman's Writ: Wizardweave Turban
94353|1419|51.8|35.4||||||Craftsman's Writ: Runecloth Bag
94354|1428|12.4|31.4||||||Craftsman's Writ: Runecloth Boots
94355|1430|47|75.2||||||Craftsman's Writ: Tuxedo Jacket
94356|1423|8.6|20||||||Craftsman's Writ: Felcloth Boots
94357|||||||||Craftsman's Writ: Cenarion Herb Bag
94358|1451|67|69.6||||||Craftsman's Writ: Shadoweave Mask
94359|1422|49.8|77.6||||||Craftsman's Writ: Ghostweave Vest
94360|1452|57.6|88.2||||||Craftsman's Writ: Soul Pouch
94369|2521|66.6|79.8|A|||93835||The Fate of Zephras
94373|1426|28.8|66.2|A|7|3|98581||Call of Earth
94374|1426|28.8|66.2|A|7|3|94373||Call of Earth
94375|1426|24.9|61.9|A|7|3|94374||Call of Earth
94411|2521|43.6|44.8|H|||92595||Meddlesome Mages
94413|2521|45|46.4|A|||92596||A Magical Affront
94414|2521|43.8|24||||||The Anchors of Zephras
94427|1420|22.1|44.7|H|2|5|||A Lesson in Divinity
94434|1458|65.6|37.8|H|2|5|||A Lesson in Divinity
94435|1458|65.6|37.8|H|2|5|||A Lesson in Divinity
94436|1420|22.1|44.7|H|2|5|94435||A Lesson in Divinity
94438|1420|22|44.6|H|2|5|94436||A Lesson in Divinity
94440|1420|86.6|47.6|H|2|5|94438||A Lesson in Divinity
94441|1420|21.9|44.5|H|2|5|94440||A Lesson in Divinity
94449|1455|47.1|13.5|A|7|3|||Call of Fire
94465|1426|87.9|44.8|A|7|3|94449||Call of Fire
94466|1432|32.2|66|A|7|3|94465||Call of Fire
94467|1432|32.2|66|A|7|3|94466||Call of Fire
94468|1432|31.8|64.5|A|7|3|94467||Call of Fire
94479|2482|75.3|77.4||||||One Person's Trash
94480|2548|59.4|45.4|H|||||A Gift From Our Enemies
94481|2548|58.6|44.5|H|||94480||A Serving of Strength
94483|2548|59.4|45.4|H|||||Show Them How It's Done
94484|2521|64|75||||||Unnerving Silence
94485|2521|61.6|39.2||||94484||Tears of the Lady
94486|2521|61.6|39.2||||94484||Feathers for Binding
94487|2521|61.6|39.2||||94484||Unwanted and Unworthy
94488|2521|61.6|39.2||||94485 94486 94487||The Ties That Bind
94489|2521|61.6|39.2||||94485 94486 94487||The Wounds of Betrayal
94490|2521|65.4|36.2||||94485 94486 94487||Ripped Missive
94491|2521|61.6|39.2||||94490||The Fate of the Den
94494|1455|47.2|12.2|A|7|3|||Call of Water
94495|1432|41.8|18.9|A|7|3|||Call of Water
94497|1437|65.7|76.4|A|7|3|94495||Call of Water
94499|1437|65.7|76.4|A|7|3|94497||Call of Water
94500|1437|65.7|76.4|A|7|3|94499||Call of Water
94501|1437|65.7|76.4|A|7|3|94500||Call of Water
94502|1432|41.8|18.9|A|7|3|94501||Call of Water
94503|1436|45.6|59.9|A|7|3|94502||Call of Water
94504|2482|21.6|79||||||Barkskin Beginnings
94505|1436|46.3|59.3|A|7|3|||Call of Water
94532|2548|60.4|47.8|H|||96109||Gnoll Infestation
94533|2548|60.4|47.8|H|||96109||Snargl's Snout
94535|2548|59.8|46|H|||96109 96105||Bristle Hills Bandits
94556|2548|73.5|24.7|H|||||Jom-jom's Escape
94568|2521|66.2|76.6||||92644||The Cult's True Plans
94613|2548|66.6|81|A|||||My Kingdom for a Horse
94614|2548|54.6|72.8|A|||||Freshwater Fiends
94615|2548|54.6|72.8|A|||94613||Foal Play
94617|2548|54.6|72.8|A|||94615||Coyote Huntin'
94618|2548|54.6|72.8|A|||||Wheeler's Fleeing Steeds
94638|2521|69.8|61.6||11|95 96|92840||Strength and Mercy
94668|2548|64.5|14.8|H|||95424 95425||Bloodmaster's Ring
94669|2548|65.6|21.4|H|||94668||Pay to Play
94670|2548|65.6|21.4|H|||94669||Bloodmaster's Ring
94672|2548|59.4|44|H|||||Encroaching Twilight
94678|2548|39.5|74.6|A|||||Gnoll Infestation
94679|2548|39.5|74.6|A|||||Snargl's Snout
94680|2548|59.4|44|H|||||Twilight Missives
94727|2548|59.4|44|H|||94680||Digging for Answers
94733|2548|65.6|21.4|H|||94964||Our Ogre Friend
94734|2548|66.8|17.2|H|||94733||A Boar's Delight
94737|2548|66.8|17.2|H|||94734||A Treat for a Friend
94739|2548|65.6|21.4|H|||94670||Bloodmaster's Ring
94744|2548|59.4|45.4|H|||95428||The Wayward Warrior
94745|2548|33.4|38|H|||94744||Carving a Path
94748|2548|33.4|38|H|||94744||Break Their Chains
94768|2548|33.4|38|H|||94748 94745||Bring Me His Head
94773|1453|49.7|44.9|A|5|1|||Divine Grace
94774|1429|43.3|65.7|A|5|1|||Divine Grace
94775|1438|55.4|56.8|A|5|1|||Divine Grace
94776||||A|5|1|||Divine Grace
94777|1453|35.5|63.4|A|5|1|||Divine Grace
94778|1455|23.6|7|A|5|1|||Divine Grace
94779||||A|5|1|||Divine Grace
94782|2482|48.2|85.8|H|||||The Western Post
94789|1455|47.2|12.2|A|7|3|||Call of Air
94792|1429|41.1|66.3|A|3|1|||Taming the Beast
94793|1429|41.1|66.3|A|3|1|94864||Training the Beast
94817|1455|24.8|9.4|A|5|7|||Confounding Flash
94818|1455|24.8|9.4|A|5|7|||Contingency Plan
94819|1453|49.7|44.9|A|5|7|||Contingency Plan
94821|1453|49.7|44.9|A|5|7|||Confounding Flash
94822|1429|43.4|65.6|A|5|7|||Confounding Flash
94823|1438|55.4|56.8|A|5|7|||Confounding Flash
94824|1426|47.3|52.2|A|5|7|||Confounding Flash
94829|2548|52.8|42.4|A|||||What We Lost
94832|2482|15.6|54.6|A|||||Belle's Ring
94841|1443|64.6|10.3|A|||||Lost Shipping Crate
94842|2548|41|62.8|A|||||Unsavory Plant Food
94843|2548|41|62.8|A|||||From Seed to Sprout
94857|2548|46.1|71|A|||||If a Tree Falls, and No One Hears...
94858|2548|52.8|42.4|A|||94829||All That's Left
94861|2548|41.4|64.5|A|||||Helping Hands
94863|1429|41.1|66.3|A|3|1|94792||Taming the Beast
94864|1429|41.1|66.3|A|3|1|94863||Taming the Beast
94872|1443|56.2|59.4|H|||||Buying Friendship: Magram
94873|1443|56.2|59.4|H|||||Buying Friendship: Gelkis
94877|2548|66.6|81|A|||||Saving Sunnyglade
94879|2548|66.6|81|A|||||Scraps of Knowledge
94881|2548|66.6|81|A|||||Curious Trinkets
94884|2548|47.6|47.2|A|||||An Unsettling Discovery
94885||||A|||||Field Marshal's Log
94886|2548|66.6|81|A|||||The Western Front
94887|2548|66.6|81|A|||94885||Saving Marshal Ryan
94888|2548|30.7|49.1|A|||||No Soldier Left Behind
94889|2548|30.7|49.1|A|||||Carving a Path
94890|2548|30.7|49.1|A|||||Bring Me His Head
94891|2548|30.7|49.1|A|||94890||News to Farholde
94892|2548|26.2|40.8|A|||94887||Dying Wish
94893|2548|66.6|81|A|||94892||Delivering Closure
94894|2548|66.6|81|A|||||The Twilight Threat
94895|1443|23.4|72.6|H|||||Lost Shipping Crate
94896|2521|65.8|74.4||||||Aid For The Refugees
94897|2521|65.8|74.4||||||The Fate of a Loved One
94907|2548|66.6|81|A|||||A Small Favor
94911|1412|33.4|22.5|H|11|96|||Child of Nature
94912|1416|11.8|56.6|A|11|95|||Child of Nature
94913|1456|76.4|27.4|H|11|96|||Moonglade
94914|1453|35.9|67.3|A|11|95|||Moonglade
94923|2548|43.4|82.6|A|||||Hats Off
94924|2548|59.3|63.8|A|||||Hunting the Hunters
94925|2548|59.5|63.9|A|||||A Fur Trade
94926||||A|||||Drop the Hammer
94927||||A|||||Dunston Checks Out
94928|2548|59.5|63.9|A|||94925||A Few Furs for Friz
94930|1441|45|49.2|H|||||Lost Shipping Crate
94931|2548|41|62.8|A|||||Stolen Saws
94946|2521|66.6|79.9|A|||93089||The Magical City of Dalaran
94947|1416|12.3|56.4|A||95|94946||Welcome to Azeroth
94961|2548|47.4|51.2||||||Biting the Hand
94962|2548|65.6|21.4|H|||94739||Bloodmaster's Ring
94963|2548|47.3|51.3||||94961||Biting the Hand
94964|2548|65.6|21.4|H|||94962||Bloodmaster's Ring
94965|2548|65.6|21.4|H|||94737||Bloodmaster's Ring
94968|2548|59.4|45.4|H|||95278||Eye of Mugg
94971|1420|22|44.6|H|2|5|97022||A Paladin's Steed
94972|2548|59.4|44|H|||95278||Tome of Twilight
94973||||H|||||Krol'dok Moulding
94974|2548|59.8|46|H|||94973||Key Ingredients
94975|2548|33.4|38|H|||94768||A Token of Vengeance
94978|2521|59.6|72.6||3|95 96|||Taming the Beast
94979|2521|59.6|72.6||3|95 96|94978||Taming the Beast
94980||||A|||||Krol'dok Moulding
94981|2548|64.4|82|A|||94980||Key Ingredients
94982|2548|66.6|81|A|||||Eye of Mugg
94983|2548|30.7|49.1|A|||||Twilight Mementos
94984|2548|66.6|81|A|||94907||Tome of Twilight
94992|2548|53.4|66.4|A|||||Rescue Roundup
94997|2548|30.7|49.1|A|||94983||Lingering Essence
94998|2548|66.6|81|A|||94997||Curios of Curiosity
94999|2548|43.5|82.5|A|||||Eyes for the Watchman
95006|1450|41|43.6||||96209||Stolen Power
95026|2482|14|54.8|H|||||Blight No More
95027|2482|15.6|50.2|A|||||Feathers in Flight
95033|2548|58.2|45.2|H|||||On the Other Side
95034|1421|43.2|41|H|2|5|||The Debt
95036|1421|43.2|41|H|2|5|95034||A Moon-Kissed Blade
95041|1455|67.7|44.2|A|||||Data Hoaders
95059|2548|77|52.8|A|||||Frazzlespark's Crate
95062|2548|77|52.8|H|||||Frazzlespark's Crate
95063|2548|65.6|21.4|H|||94965||Bloodmaster's Ring
95064|2548|59.5|63.9|A|||||Preventative Measures
95065|1453|26.2|47|A|||||Fishin' Time
95066|2548|59.5|63.9|A|||||The Rog'mar Situation
95111|1421|43.4|41|H|2|5|95036||An Underrated Talent
95118|2548|79.4|52.6||||||Saltwater Savages
95119|2548|79.4|52.6||||||Unfriendly Competition
95120|2548|78.5|53.9||||||WANTED: Old Rot-Chum
95121|2548|78.8|54.2||||||A Taste of the Sea
95122|2548|79.4|52.6||||95119||Unchecked Expansion
95123|2548|79.4|52.6||||95119||A Blast Ye Scurvy Dogs!
95124|2548|79.4|52.6||||95122 95123||Admiral Lamora
95125|1424|60.4|26|H|2|5|95111||Ott's Masterwork
95126|1424|60.4|26|H|2|5|95125||The Moonsilver Blade
95140|1421|43.2|41|H|2|5|95126||Old Fire-Eye
95141|1434|32.2|28.8|H|||||Report to Rog'mar
95143|1417|74.6|36.4|H|||||Finding Tan'jani
95144|1446|52.4|27.8||||||Overseas Delivery
95147|2548|23.6|67.9|A|||||The Lost Scout
95148|2548|39.5|74.6|A|||95147||Southern Watch Gnoll Report
95156|2548|66|79.6|A|||||Stuff 'Em and Stick 'Em
95161|1453|56.2|54.2|A|||92415||Remember That I Love You
95162|2548|70.6|28|H|||||Paletusk Harvesting
95163|2548|70.6|28|H|||||Drive Them Back
95165|2548|79.4|52.6||||95122 95123||See Ya, Scallywags!
95183|2548|67.2|21.6|H|||95424 95425||Step One: Rock
95184|2548|66|79.6|A|||||The Sharpest of Blades
95189||||A|||||Crest of Lordaeron
95194|1453|78.4|70.6|A|||||Our Man in Theramore
95195||||A|||||Bloodied Insignia
95196|1445|66.2|45.2|A|||95194||Watch Yer Back
95198|1445|63.4|42.4|A|||95196||The Return of the King?
95204||||H|||||Crest of Lordaeron
95212|1426|63.1|49.9|A|||||Never Saddle on Quality
95213||||A|||||Stolen Blasting Powder
95214|1426|69|54.8|A|||||Stolen Blasting Powder
95216|1458|46.6|72|H|||451||The New Plague
95217|1426|68.8|55.8|A|1 2 7|3 7 95|||The Quarry's Smith
95218|2482|15.4|52|A|||||More of the Same
95219|2548|77|52.8|A|||||From Port to Port
95248|2482|14|54.8|H|||||To the Summit of Eternity
95250||||A|||||Abominable Creatures
95254|2548|78.5|53.9||||||WANTED: Trapclaw
95260|2548|72.3|61.8||||||Terrors From the Deep
95261|2548|79.9|52.4||||||It Takes Guts
95262|1445|63.4|42.4|A|||95198||The Secret Prison
95263||||A|||95262||Somber News
95264|1445|63.4|42.4|A|||95263||Shaw Needs To Know
95267|2548|79.8|52.4||||||The Monster Surfaces
95278|2548|33.4|38|H|||94768||It Is Time, Brother...
95283|1454|34.2|39|H|||||The Missing Kor'kron
95284|1445|35.2|30.6|H|||95283||The Elite of the Elite
95285|1445|70.3|19.1|H|||95284||Right Place, Wrong Time
95288|2548|77|52.8||||93976 94928||Smuggler's Paradise
95293|2548|77|52.8||||95288||Smuggler's Special
95294|2548|91.2|39.6||||95293||Smuggler's Bargain
95295|2548|77|52.8||||95294||I Know a Guy
95296|2548|77|52.8||||95294||Shipping and Handling
95309|1445|70.3|19.1|H|||95285||No Orc Left Behind
95312|1446|67.3|23.9||||95383||Coming to Collect
95314|1420|59.4|52.3|H|||||That Shadowvale Green Elixir
95315|1417|45.8|47.4|A|||||The Riverglades Report
95316|2482|48.2|85.8||||||The Experimental Method
95317|2482|48.2|85.8||||||Notation, Notation, Notation
95318|2482|49.4|77.2||||||Taste of Ash
95319|2482|49.4|77.2||||95318||Crystalline Collection
95320|2482|48.2|85.8||||||A Curious Question
95321|1446|51.6|27.5||||95312||Tazzik's Dues
95322|1434|27.4|74.1||||95295||Get the Goods
95325|1434|27.4|74.1||||95322||We've Been Robbed!
95326|1434|42.7|18.5||||||The Big Payback
95327|1434|27.4|74.1||||||All's Well That Ends Well
95328|1420|8.6|60.2|H|||||Whispering Horror Residue
95329|2548|66.6|81|A|||||Out in the Field
95330|2548|64.7|82.9|A|||||Love Thy Neighbor
95349|2521|59|79.6|H|||93090||The Earthen Ring
95350|1412|33.4|22.4|H||96|95349||Welcome to Azeroth
95378|2482|49.4|77.2||||||The Hydra's Head
95379|2482|49.4|77.2||||||A Revenge So Sweet
95380|2482|48.2|85.8||||||A Prolific Source
95383|1446|67.5|23||||95296||Shipping and Handling
95384|||||||||Partial Mystical Notes
95385|||||||||Torn Mystical Scroll
95417|2548|49.8|47|H|||94727||The Purple Ones
95418|2548|49.8|47|H|||95427||Spread the Word
95420|2548|59.4|44|H|||95418||Land of Giants
95424|2548|64.5|14.8|H|||95420||Might Makes Right
95425|2548|64.5|14.8|H|||95420||Unworthy Champion
95426|2548|59.5|63.9|A|||||Rog'mar Supplies
95427|2548|49.8|47|H|||95601||Twilight No More!
95428|2548|64.5|14.8|H|||95424 95425||Clugfist's Decree
95431|2548|33.4|38|H|||94744||Rumblings of Discontent
95432|2548|27.4|37|H|||95431||Rise Up!
95433|2548|27.4|37|H|||95432||Death to the Executioner
95454||||H|||||The Honor of the Kor'kron
95472|1446|67.3|23.9||||95321||Consolation Prize
95483||||H|||96369||Thrall Needs to Know
95494|1413|43.8|12.2|H|||||Bruised Pride and Lion Hides
95495|1413|43.8|12.2|H|||||The Hermit Tanner
95507|1413|43.8|12.2|H|||||Vrang's Game
95508|1413|42|11.4|H|||||Unwelcome Guests
95511|1457|38.4|15.6|A||4|||Your First Feline Friend
95534|1416|59.4|46.4||||||Strahnbrad Mystery
95555|||||||||Corrupted Nature
95561|2548|63.8|82.2|A|||||Apple of My Eye
95562|2548|47.6|47.2|A|||||Cut Off the Heads
95568|2482|73.2|81.8||||||Seeds for a New Season
95569|2482|73.2|81.8||||||Hope for Hatchlings
95599|||||||||The Old Key
95600|||||||||completed when opening the Old Chest after The Old Key
95601|2548|49.2|46.8|H|||95417||The Purple Ones
95602|2548|49.8|47|H|||94727||Sickening Lights
95603|2548|61.8|83.2|A|||||Bats in the Belfry
95611|2482|73.2|81.8||||||Rites of Respect
95613|2548|61.8|83.2|A|||||Keeping the Light On
95615|2548|61.8|83.2|A|||||In Memoriam
95621|1413|42|11.4|H|||||Trouble in the Valley
95642|2548|47.6|47.2|A|||||Abominable Magics
95643|2548|47.6|47.2|A|||||Indiscriminate Purge
95646|1437|56.2|40.5|A|||||Horrors in the Highland
95647|1437|11.8|58.6|A|||||Lost in the Thicket Things
95663|1417|74.4|35.6|H|||||Dragonmaw Rumors
95664||||H|||||Elder Knowledge
95682|1437|51.4|59.2|H|||95663||Open the Maw
95697|1454|57.4|53.4|H|||||Changing Tastes
95737|1440|35|48.4|A|||||Seeking Caitlin
95748|1434|32.2|27.8|H|||629||The Gurubashi Legends of Old
95751|||||7||||Odd Totems
95753|1446|43|41.2|A|7|3|95751||Challenge of the Desert Wolf
95766|2482|53.6|84.4||||||Fine Feathered Friend
95769|2482|13.6|53|H|||||Threading a Solution
95770|1434|32.2|27.8|H|||95748||Locating the Lost City
95771|1431|4.4|28.4|A|||||A Taste of Darkness
95772|1433|25.8|46.5|A|||||Songblade Search
95773|1434|32.2|28.8|H|||||Enemies in the Water
95774|1413|52|31.6|H|||4921||Her Name Is Olgra
95775|1434|32.2|27.8|H|||95770||The Drowned City
95776|1434|32.2|28.8|H|||||The Only Good Brinescale...
95786|1434|37.8|3.6|A|||205||An Acquaintance in Southshore
95787|1424|50.6|57.1|A|||95786||Take Two With Water
95788|1424|50.6|57.1|A|||95786||Magics of the Drowned City
95789|1434|27|77.2||||||Shady Saltseers
95790||||A|||||Digestible Research
95791|1434|27|77.2||||||The Saltseer Captain
95792|2548|30.2|69.1||||||Clear 'em Out
95793|2482|43.8|32||||||Stemming the Demon Tide
95795||||A|||95772||Fallen in the Fen
95798|1424|50.6|57.1|A|||||The Web of Magic
95799|1424|50.6|57.1|A|||||Findings for the Explorer's League
95803|1420|22.1|44.7|H|2|5|||A Token of Good Faith
95805|1412|42.5|90.1|H|||755||Grace of An'she and Mu'sha
95809||||A|||95647||Heartwoven
95810||||A|||||Lost Relic Carry
95817|1433|10.2|71.2|A|||95816||Rotgath Stonebeard
95818|1455|51.2|42.4|A|||95817||A Quick Craft
95819|1413|49.8|29.4|H|||||Sign Me Up!
95820|1413|49.8|29.4|H|||95819||Karolek
95821|1454|62.8|44.6|H|||95820||A Quick Craft
95882|2548|59.6|46.9|H|||||WANTED: Scoutmaster Vargas
95883|1421|58.1|69.8|H|||95884||The Tortured Soul
95884|1421|57.1|71|H|||||The Offering Stone
95885|1421|58.1|69.8|H|||95883||The Offering of Blood
95912|2548|65.9|81.1|A|||||WANTED: Blademaster Kaijo
95913|2548|63.8|82.2|A|||95561||Fit for a Princess
95924|1455|70.4|10.6|A|||||Panic at the Digsite
95925|1455|68.9|9.4|A|||||Mapping the Way Forward
95926|1458|48.4|69.4|H|||||The Dark Crystal
95928|1412|34.8|22|H|||||Crystalline Elements
95934|2548|30.2|69||||||Proof of Profit
95935||||A|||||Hail the Dragonslayer
95936||||H|||||Hail the Dragonslayer
95943|2548|63.2|80.6|A|||||Foreman's Plight
95951|2548|58.2|45.2|H|||||Fetch 'n' Fletch
95955|2548|58.2|45.2|H|||95951||Stick 'Em
95957|2548|78.8|54|A|||95988||Drink Up!
95961|2548|63.8|82.2|A|||95913||Stepped Out
95975|2548|78.8|54.1|A|||95957||Her World
95981|1421|44|40.9|H|||||Watching the Roads
95982|2548|75.8|52.6||||||Not My Circus
95983|2548|61.6|58.8|A|||||A Feast for Buzzards
95984|2548|59.5|63.9|A|||95983||Song of the Strider
95986|2548|59.5|63.9|A|||95984||King of the Wild Plains
95988|2548|78.8|54|A|||||Goes Down Smooth
95991|2548|65.6|80.8|A|||||WANTED: Ghostmaw
95992|2548|59.5|47|H|||||WANTED: Ghostmaw
95998|1429|44.9|63.3|A|||||The Great Outdoors
95999|1433|24.3|46.2|A|||||Wanted: Insinerator Gar'im
96003|2482|43.8|32.2||||92960||Drawing Down the Malevolent
96009|2548|63.4|80.4|A|||||High Stakes
96010|2652|35|46.5||||||Fragments of the Pylons
96015|2548|30.7|49.1|A|||||A Miner Problem
96016|1417|59.8|27.4|A|7|3|96135||The Tempest's Weapons
96018|2652|35|46.5||||96010||Powering the Pylons
96025|2482|43.8|32.2||||||As the Crow Flies
96026|2548|67.2|21.6|H|||95183 96027 96028|1|Step Two: More Rock
96044|1426|46.7|53.9|A|||96608||Camping 101: Blacksmithing
96045|1455|66.5|55.1|A|||96608||Camping 101: Alchemy
96046|1426|46.7|53.9|A|||96608||Camping 101: Mining
96047|1426|46.7|53.9|A|||96608||Camping 101: First Aid
96050|1426|46.7|53.9|A|||96608||Camping 101: Fishing
96055|1426|46.7|53.9|A|||96608||Camping 101: Herbalism
96056|1426|46.7|53.9|A|||96608||Camping 101: Skinning
96057|1426|46.7|53.9|A|||96608||Camping 101: Tailoring
96058|1426|46.7|53.9|A|||96608||Camping 101: Engineering
96060|2652|42|78.8||||93546||Tempered Expectations
96063|2548|68.2|48.7||||||Gaseous Gold
96067|2548|68.1|48.7||||96063||Rock 'em and Sock 'em
96075|1434|28.4|75.8|A|||||In Demand - Blackrock Legal Records
96077|2482|15.4|52|A|||||Belle's Ring
96078|1434|32.2|27.8|H|||95775||A Tale Spun Around the Fire
96081|2548|65.5|79|A|||||Wound Dressings
96082|2548|65.5|79|A|||||Doctor's Orderly
96083|2548|65.5|79|A|||||Clerical Quarantine
96084|2548|61.8|83.2|A|||||Something's in the Water
96085|2548|61.8|83.2|A|||||Upstream Contamination
96088|1434|28.4|75.8||||||In Demand - Titan Relics
96101|2521|41.6|44.8||||||The Great Outdoors
96102|1411|52|47.4|H|||96604||Camping 101: Tailoring
96103|2548|61.5|58.7|H|||||A Feast for Buzzards
96104|2548|60.4|47.8|H|||96103||Song of the Strider
96105|2548|60.4|47.8|H|||96104||King of the Wild Plains
96107|2548|60.4|47.8|H|||||Feathers for Fletching
96108|2548|60.4|47.8|H|||96107||Poison Tips
96109|2548|60.4|47.8|H|||96108||A Hunter's Quiver
96125|2548|59.5|63.9|A|||||In Need of Relief
96126|2548|68.7|12.6|A|||||An Ogre's Captive
96130|1412|46.9|59.6|H|||||Chakuyak
96131|2482|48.2|85.8||||96321||An Oldstone But An Old Friend
96135|1417|59.8|27.4|A|7|3|||Heed My Call
96136|1412|33.4|22.4|H|7|96|||Call of Air
96137|1431|72.6|47.6|A|||||Ira's Dagger
96138|1431|72.6|47.6|A|||||Merrick's Bow
96139|1431|72.6|47.6|A|||||The Valor Family
96145|2482|42|52||||||Past Wing and Claw
96204|1421|65.4|32.8|H|2|5|91862||The Windshaper's Wrath
96209|1450|56.2|30.4||||92612||The Ancient, Orokai
96222|1443|43.4|78.6||||||Khan Hratha
96241|1412|32.4|20.6||||||Talkin' bout Toxins, Mon
96243|1455|47.2|12.2|A|7|3|||Call of Earth
96252|2482|54.4|63.8||||||Tarnished Treasures
96255|2482|40.7|80.3||||96435||Amalgamated Marrow
96259|1412|33.4|22.4||||||Defending the Dead
96260|1412|32.4|20||||||Stronger than Steel
96261|1412|33.4|22.4|H|||||The Broodmother
96262|2482|48.2|85.8||||||Prickly Pinecones
96264|1417|59.8|27.4|A|7|3|94789||Elemental Aid
96265|||||||||Secret of the Barrow Deeps
96294|1412|33.4|22.4||||||A Darker Truth
96296|2482|48.5|56.3||||||Fetid Corruption
96301|2482|68.4|46.6||||||Power Wash
96302|2482|68.4|46.6||||||Arch Absolution
96303|2482|69|49.8||||||Memory Mist
96321|2482|36.6|78.2||||||The Dying God
96322|2482|49.4|77.2||||96255||A Revenge Now Bitter
96332|1445|70.3|19.1|H|||||A Little Payback
96334|1445|70.3|19.1|H|||||Blood Red Bandanas
96335|||||||||The Man in the Iron Chains
96337|||||||96335||More Valuable Than Gold
96369||||H|||95454||Bad News for Folkar
96376|1454|32.4|36|H|||96337||State Secrets
96377|1453|78.4|71|A|||96337||State Secrets
96379|1434|28.4|75.8||||96337||State Secrets
96381|1445|63.4|42.4|A|||95198||A Bit of Wet Work
96390|1426|64.8|58.4|A|||96392||Nip 'Em in the Bud
96391|1426|77.4|61.4|A|||||Underground Map
96392|1426|64.8|58.4|A|||||Farsen's Watch
96393|1426|64.8|58.4|A|||96391||Old Ironforge Incursion
96394|1455|33.2|47.8|A|||||The Restless Dead
96395|||||||||An Ancient Grudge
96403|1455|32.4|44.8||||||Important Heirlooms
96408|1426|50.4|49.1|A|||||A Visitor to Dun Morogh
96435|2482|49.4|77.2||||||A Fitting End
96449|1437|8|58.4|A|2|1 3|||Aeonas's Secret Refuge
96452|||||||||TODO: unknown trigger; completed at 21.7, 56.9 in Mount Hyjal
96476|1453|48.6|49.2|A|2|1 3|81766||In Search of Aeonas
96494|2482|43.8|37.8|A|||92593||Gathering Storm
96529|2482|43.8|37.8|A|||96494||A Shaw Deal
96550|2482|8.8|46.5||||||Battle Recall
96558|2482|27.6|50.8||||93567||Soldier's Solace
96559|2482|25.2|76|A|||92064||Supply Drop
96561|||||||||Last Wishes
96603|1416|14.2|60|A|||||Unstable Magic
96604|1411|52|47.4|H|||||The Great Outdoors
96605|1412|46.2|67.2|H|||||The Great Outdoors
96606|1438|57.6|56.6|A|||||The Great Outdoors
96607|1420|57.3|55.5|H|||||The Great Outdoors
96608|1426|46.7|53.9|A|||||The Great Outdoors
96609|1416|18.4|65.8|A|||||A Taste of Home
96616|2482|13|52.8|H|||||Herbs for the Bruised and Weary
96622|2482|13|52.8|H|||||A Rest Without Pain
96626|1429|44.9|63.3|A|||95998||Camping 101: Cooking
96627|1429|48.9|41.6|A|||21||The Adventurer
96628|1426|33.4|71.8|A|||218||The Adventurer
96629|1426|46.7|53.9|A|||96608||Camping 101: Cooking
96630|1438|59.1|39.5|A|||921||The Adventurer
96634|1438|57.6|56.6|A|||96606||Camping 101: Cooking
96638|2521|42.6|23.6||||92470||The Adventurer
96646|2521|41.6|44.8||||96101||Camping 101: Cooking
96652|1411|42.8|69.1|H|||794||The Adventurer
96655|1411|52|47.4|H|||96604||Camping 101: Cooking
96656|1420|32|66|H|||||The Adventurer
96658|1420|57.3|55.5|H|||96607||Camping 101: Cooking
96659|1412|43.9|76.6|H|||||The Adventurer
96661|1412|46.2|67.2|H|||96605||Camping 101: Cooking
96674|2482|15.8|52.6|A|||||Ewe Wandered Off
96676|1453|78.3|70.7|A|||96529||Unsealing Blackthorne Pact
96770|1416|15.4|73.8|A|||||The Witch Doctor's Head
96771|1416|17.9|66|A|||||Vengeance of the Highborne
96772|1416|15.4|73.8|A|||||The Dragon's Journal
96773|1416|15.4|73.8|A|||||The Coldbringer's Eye
96774|1412|32.4|20.6|H|||||Ancient Gurubashi Idol
96775|1412|32.4|20.6|H|||||Zum'rah's Head
96776|1412|32.6|24|H|||||An'she's Radiance
96779|1416|85|80.4||4||||Syndicate Sabotage
96781|1416|85|80.4||4||||What's the Big Idea?
96782|1416|85|80.4||4||96781||Covert Extraction
96783|1416|85|80.4||4||||A Way In
96784|1417|32.2|26.4||4||96783||Master of Disguise
96785|1417|26.8|64.4||4||||Ain't No Telling
96786|1417|26.8|64.4||4||||The Syndicate Sting
96796|2482|73.2|81.8||||94479||Woods Workshop
96797|1416|21.5|72.6|A|||||The Orphan
96798|1419|66|19.4|A|||96797||Into the Darkness
96799|1419|66|19.4|A|||96811||A Heavy Responsibility
96800|1416|9.4|62.6|A|||||Past Due
96811|1419|63.4|19.3|A|||||Escaping the Shadows
96812|1419|65.2|15.4|A|||96799||Thicker Than Water
96821|1411|56|73.9|H|||||Legging It
96822|1411|54|42.6|H|||||For Honor
96825|1411|51.1|42.5|H|||||This Fruit Could Bite Back
96830|2482|80|70.6|H|||||Farsight Guided
96833|2482|79.8|70.8||||||Venom Maws
96873|1411|56.6|73.6|H|||||A Pain in the Neck
96874|1454|80.6|23.4|H|||||This Is Spinal Axe
96875|1454|63.2|44.4|H|||||Beasts of Thunder Ridge
96876||||H|||||Ukor's Lost Pack
96877|1411|40.3|30|H|||||Halikor's Hoof
96895|1420|61.4|53.4|H|||||The Argent Emissary
96896|1420|22|44.8|H|||96899||A Righteous Cause
96897|1420|65.8|61|H|||||The Cult of the Damned
96898|1420|65.8|61|H|||||Remnants of War
96899|1420|65.8|61|H|||||Bandarion Keep
96912|1446|51.8|27||||||Field of Honor: Week 1
96913|1446|51.8|27.2||||||Field of Honor: Week 2
96914|1446|51.8|27.2||||||Field of Honor: Week 3
96915|1446|51.8|27.2||||||Field of Honor: Week 4
96916|1446|51.8|27.2||||||Field of Honor: Week 5
96917|1446|51.9|27.2||||||Field of Honor: Week 6
96918|1446|51.8|27.2||||||PvP Season Journey
96930|2482|73.2|81.8||||93773||The Capricious Corvid
96931|2482|48.2|85.8||||96930||Heading Up the Mountain
96939|2482|41.4|45||||||The Balance of Life and Death
96957|2482|27|50.2||||||Bone Sweet Bone
96959|2482|49.3|32.6||||||Blademaster's Bonfires
96964|2482|41.4|45||||||A Clever Creature
96971|2482|60|49.2||||||To Outfox a Demon
96978|2482|41.4|45||||||Violent Venison
96979|2482|32.8|54.2||||||Sacred Refreshment
96982|1412|46.6|61.9|H||6|||Your First Riding Kodo
96983|2482|49.3|32.6||||96959||Yashiro's Windwalk
96984|1421|68.6|45.2|H|||92434||Heart of Disruption
96986|1424|62.6|20.6|H|||||The Grave Knight
96987||||H|||||Opportunistic Education
96988|1458|46.6|74.4|H|||||Source of Power
96989|1411|55.2|75.6|H||8|||Your First Riding Raptor
96991|2482|32.8|54.2||||||Trail Assist
96992|2482|43.8|37.8|A|||92014||Resupply
96994|1454|69.2|12.6|H||2|||Your First Riding Wolf
96996|2521|53.8|81.2|H||96|||Your First Riding Galestrider
96997|1420|59.8|52.6|H||5|||A Steed in Death as They Were in Life
96998|2482|61.5|41.5|H|||||Tribal Colors
96999|2482|14|54.8|H|||96998||Wrap Return
97000|1458|54.8|38|H|||||Grain of Memory
97001|2482|33.3|41|H|||||Sawyer's Legacy
97003|1413|52.6|29|H|||||Chol'aruk the Ravener
97005|1413|61.8|39.4|A|||||Chol'aruk the Ravener
97006|1458|54.8|38|H|||||Notarized Claim
97007|1458|69.4|43.4|H|||||Wood Remains
97009|2482|63.3|25.9||||||Maerion's Misery
97010|2482|63.3|25.9||||97009||Blind Vengeance
97017|1426|63.4|50.6|A||3|||Your First Riding Ram
97018|1426|63.8|50.2|A||3|||Learning to Ride
97022|1458|47.6|14.8|H|2|5|||Report to Danitha
97029|2521|65.8|74.4|H|||||Eluvi'ana
97045|1429|84|65.4|A||1|97170||Your First Horse
97046|1426|49.2|48|A||7|||Your First Mechanostrider
97047|1434|44.2|8||||||The Cook in the Cage
97048|1434|44.2|8||||97047||Returning to Port
97049|1458|47.6|73|H|||||Essence of Seeping Slimes
97074|1457|38.6|16|A||4|||Learning to Ride
97119|2482|13|52.8|H|||||Now We're Cooking
97130|1416|15.4|74|A|||||Ancient Gurubashi Secrets
97168|1455|47.4|13.6|A|7|3|||Material Assistance
97169|1455|47.4|13.4|A|7|3|97168||The Darkreaver Menace
97170|1429|84.2|65|A||1|||Learning to Ride
97173|1416|15.4|73.8|A|||||Blackmaw Magic
97174|1420|21.8|45.2|H|2|5|||A Worthy Endeavor
97175|1420|22|44.6|H|2|5|97174||Due Sacrifice
97176|1420|22|44.6|H|2|5|97177||Exorcising Terrordale
97177|1454|35.2|87.6|H|2|5|97175||Acts of Mercy
97178|1420|22|44.6||2||||Ott of Tarren Mill
97179|1424|60.4|26|H|2|5|97178||Collection of Goods
97180|1424|60.4|26|H|2|5|97179||Ott's Finest Work
97182|1420|22|44.6|H|2|5|97176||An Offering of Vengeance
97183||||H|2|5|||Blessed Arcanite Barding
97184|1420|22|44.6|H|2|5|97183||The Divination Scryer
97185|1420|22|44.6|H|2|5|97184||Justice and Retribution
97186|1423|18.3|53.3|H|2|5|||Manna-Enriched Horse Feed
97188|1426|49.2|48|A||7|||Learning to Ride
97194|1454|69.2|13.2|H||2|||Learning to Ride
97196|1412|34.4|22.8|H|||||The Coldbringer's Eye
97197|1412|33.4|22.4|H|||||Fragment of the Firelands
97198|1412|33.4|22.4|H|||||Blackmaw Magic
97200|1411|55.2|75.4|H||8|||Learning to Ride
97203|1420|60|52.4|H||5|||Learning to Ride
97204|1412|46.7|61.9|H||6|||Learning to Ride
97205|2521|53.8|81.2|||95 96|||Learning to Ride
97220|1453|30.4|29|A|||||Philmor's Favor
97222|1453|66.4|73.6|A|||97220||Gatehouse Goods
97223|1411|55.2|75.4|H|||||Bloodtalon Matriarch
97225|1411|55.8|74.4|H|||||Forgotten Loa Idols
97234|1453|38.6|62|A|||||Reading Room
97235|1452|52.9|40.4||||||A Ring of Gems
97236|1438|56.6|26|A|||||Fang of Githyiss
97237|1453|75.2|30.2|A|||97234||Shelf Picked
97242|1454|56.2|34.2|H|||97246||Yelmak's Medley
97243|2521|58.2|78.4|H|7|96|||Call of Fire
97244|2521|51.2|86|H|7|96|97243||Call of Fire
97245|2521|51.2|86|H|7|96|97244||Call of Fire
97246|1454|55.6|72|H|||||Meal Appeal
97249|1454|57.4|53.4|H|||97246||Favorite Food
97250|1413|44.6|59.3|H|||||Wrongly Blamed, Justly Corrected
97253|1413|63|36.4||||||Parts and Pieces
97257|2521|51.2|86|H|7|96|97245||Call of Fire
97263|1455|72.6|48.5|A|||||Your Package Has Arrived
97264|1452|58.2|12.8|H|||||Shardtooth Pulling
97265|1443|25.2|67.2|H|||||Hate the Hatefury
97267|||||||||Unsullied Owl Statuette
97270|||||||||Brawl at the Maul
97275|1454|56.4|33.2|H|||||Whuut's the Rush
97277|1426|28.7|67.5|A|||||Grund and Gozwin
97279|1411|42|68.4|H|||||Wayward Weapons
97281|||||||||A Simmering Storm
97282|1411|46.4|23||||97281||Stormy Potential
97284|1443|66.4|11.4|A|||||Vahlarriel's Vengeance
97287|1424|61.6|20.9|H|||96984||Shrewd Negotiations
97288||||H|||||Unending Torment
97289|1458|48.4|69.4|H|||97288||Unending Torment
97290|1458|46.2|63|H|||97289||Unending Torment
97291|1458|48.4|69.4|H|||97290||Unending Torment
97292|1458|48.4|69.4|H|||97291||Unending Torment
97319|1420|83.2|68.4|H|||||A Cousin Abroad
97326|1454|36|28.2|H|||||Rocks to Rests
97327|1447|42|38.8||||||Blackmaw Pouches
97328|1434|31.4|12.8||||||Anything of Value
97329|1434|23.4|12.6||||||Where's the Key?
97331|1434|23.4|12.6||||97329||Zimmix's Great Escape
97332|1434|26.2|73.4||||||Twice Misplaced Trust
97378|1456|61.4|80.6|H|||||Mirrorscale
97386|1434|32.2|28.8|H|||||The Offense of Grom'gol
97403|1452|58.2|12.8|H|||||Two-Headed Ravagers
97404|1452|58.2|12.8|H|||||Too Bad to Bear
97405|1434|51|35.2|A|||||Noise Complaints
97411|1454|35|38|H|||||An Earnest Proposition
97412|1454|35|38|H|||||Just Compensation
97413|1454|35|38|H|||||Anthion's Parting Words
97414|1454|35|38|H|||||Saving the Best for Last
97420|1434|51|35.2|A|||||Reduce, Reuse, Reconcile
97446||||H||6|||Your First Riding Kodo
97453|1434|32.8|28.4|H|||||Weed Whacked
97485|1456|38.2|56.2|H|||||Traditions of the Bluff
97490|1452|61.8|38.2||||||Halt the Hail
97530|1446|67|23.8||||||Dunemaul Dues
97534|1446|51.2|27.8||||||Gritty Business
97536|1446|52.2|26.8|A|||||Gnomish Garbage
97538|1456|54.1|47|H|||||Pigments for Paints
97539|1417|73.4|36.4|H|||||Silky Sutures
97540|1446|66.5|25.8||||||Oasis
97558|1420|65.4|60|H|||||Hides for the Forsaken
97617|1418|54.5|12.8|A|||||Safety Checks
97663|1418|4.2|46.2|H|||||Supplies and Studies
97821|||||||||Mirage Mirror
97883|1453|78.4|70.6|A|||84377||End of the Dark Horde
97884|1458|61.6|28.4|H|||||Armory of Sunnyglade
97891|1458|58.2|55.2|H|||||Prompt Potion Runner
97894|1453|59.6|34.2|A|||||Business in Auberdine
97899|1411|52|47.4|H|||96604||Camping 101: Alchemy
97900|1411|52|47.4|H|||96604||Camping 101: Blacksmithing
97901|1411|52|47.4|H|||96604||Camping 101: Enchanting
97902|1411|52|47.4|H|||96604||Camping 101: Engineering
97903|1411|52|47.4|H|||96604||Camping 101: First Aid
97904|1411|52|47.4|H|||96604||Camping 101: Fishing
97905|1411|52|47.4|H|||96604||Camping 101: Herbalism
97906|1411|52|47.4|H|||96604||Camping 101: Leatherworking
97907|1411|52|47.4|H|||96604||Camping 101: Mining
97908|1411|52|47.4|H|||96604||Camping 101: Skinning
97914|1439|37.4|40.2|A|||||Expanding Horizons
97915|1429|44.9|63.3|A|||95998||Camping 101: Alchemy
97916|1429|44.9|63.3|A|||95998||Camping 101: Blacksmithing
97917|1429|44.9|63.3|A|||95998||Camping 101: Enchanting
97918|1429|44.9|63.3|A|||95998||Camping 101: Engineering
97919|1429|44.9|63.3|A|||95998||Camping 101: First Aid
97920|1429|44.9|63.3|A|||95998||Camping 101: Fishing
97921|1429|44.9|63.3|A|||95998||Camping 101: Herbalism
97922|1429|44.9|63.3|A|||95998||Camping 101: Leatherworking
97923|1429|44.9|63.3|A|||95998||Camping 101: Mining
97924|1429|44.9|63.3|A|||95998||Camping 101: Skinning
97925|1429|44.9|63.3|A|||95998||Camping 101: Tailoring
97926|1453|57.7|47.9|A|||97914||Making Do
97927|1412|46.2|67.2|H|||96605||Camping 101: Alchemy
97928|1412|46.2|67.2|H|||96605||Camping 101: Blacksmithing
97929|1412|46.2|67.2|H|||96605||Camping 101: Enchanting
97930|1412|46.2|67.2|H|||96605||Camping 101: Engineering
97931|1412|46.2|67.2|H|||96605||Camping 101: First Aid
97932|1412|46.2|67.2|H|||96605||Camping 101: Fishing
97933|1412|46.2|67.2|H|||96605||Camping 101: Herbalism
97934|1412|46.2|67.2|H|||96605||Camping 101: Leatherworking
97935|1412|46.2|67.2|H|||96605||Camping 101: Mining
97936|1412|46.2|67.2|H|||96605||Camping 101: Skinning
97937|1412|46.2|67.2|H|||96605||Camping 101: Tailoring
97938|1438|57.6|56.6|A|||96606||Camping 101: Alchemy
97939|1438|57.6|56.6|A|||96606||Camping 101: Blacksmithing
97940|1438|57.6|56.6|A|||96606||Camping 101: Enchanting
97941|1438|57.6|56.6|A|||96606||Camping 101: Engineering
97942|1438|57.6|56.6|A|||96606||Camping 101: First Aid
97943|1438|57.6|56.6|A|||96606||Camping 101: Fishing
97944|1438|57.6|56.6|A|||96606||Camping 101: Herbalism
97948|1438|57.6|56.6|A|||96606||Camping 101: Mining
97949|1438|57.6|56.6|A|||96606||Camping 101: Skinning
97950|1438|57.6|56.6|A|||96606||Camping 101: Tailoring
97951|1420|57.2|55.6|H|||96607||Camping 101: Alchemy
97952|1420|57.2|55.6|H|||96607||Camping 101: Blacksmithing
97953|1420|57.2|55.6|H|||96607||Camping 101: Enchanting
97954|1420|57.2|55.6|H|||96607||Camping 101: Engineering
97955|1420|57.2|55.6|H|||96607||Camping 101: First Aid
97956|1420|57.2|55.6|H|||96607||Camping 101: Fishing
97957|1420|57.2|55.6|H|||96607||Camping 101: Herbalism
97958|1420|57.2|55.6|H|||96607||Camping 101: Leatherworking
97959|1420|57.2|55.6|H|||96607||Camping 101: Mining
97960|1420|57.2|55.6|H|||96607||Camping 101: Skinning
97961|1420|57.2|55.6|H|||96607||Camping 101: Tailoring
97963|2521|41.6|44.8||||96101||Camping 101: Alchemy
97965|2521|41.6|44.8||||96101||Camping 101: First Aid
97967|2521|41.6|44.8||||96101||Camping 101: Fishing
97968|2521|41.6|44.8||||96101||Camping 101: Herbalism
97970|2521|41.6|44.8||||96101||Camping 101: Mining
97972|2521|41.6|44.8|H|||96101||Camping 101: Tailoring
97973|2521|41.6|44.8|A|||96101||Camping 101: Tailoring
97977|1438|57.8|45|A|||458||Nature's Call
97979|1438|59.2|40.4|A||4|456||The Goddess Provides
97985|1458|49.2|70.4|H|||||Thundering Hearts
97986|1423|70.9|48.3||||8152||Argent Arbiter
97987|1423|50.9|11.7|A|||98109||Stormwind's High Order
97988|1423|50.9|11.7|H|||||Orgrimmar's Windshapers
98013|1439|43.7|76.5|A||3 4 7 95|||Swelling Forces
98021|1453|80.1|38.4|A||95|94947||Journey to Sentinel Hill
98024|1454|31.7|37.8|H||96|95350||Journey to the Crossroads
98025|1439|37.2|44.2|A|||||WANTED: Jai'vhanel
98027|1440|63|71.6|A|||||Gleaming Crescent Necklace
98042|1439|38.5|86|A|||||It's All Fun and Games Until...
98046|1457|34.8|8.8|A|||935||Crown of the Earth
98059|1424|46.4|50.2|A|||||Hillsbrad's Hoard
98065|1457|40.2|88.2|A|||98046||Crown of the Earth
98067|1457|39.8|89.3|A|||||Eyes of the Sentinels
98069|1441|46|51.4|H|||||Stolen Freewind Supplies
98070|1441|46|51.4|H|||||Stop the Screeching
98071|1424|52|58.4|A|||||Brewer's Trade
98072|1437|8.5|55.7|A|||471||Crocs of the Sky
98093|1413|47.9|77.6|H|||||Field to Clear
98094|1424|62.3|20.4|H|||528||Scout Support
98095|1424|64|53.8|H|||98094||Valuable Vantages
98096|1457|39.6|88.9|A|||||Sisters In Duty
98109|1423|34.9|28.1||||97986||Bleeding Edge
98155|1444|89.4|46.2|A|||||Pristine Pesterhide Pelts
98156|1444|89.4|46.2|A|||98155||Packaged Pristine Pelts
98166||||A||1|97170||Your First Horse
98189|1437|8.4|58.6|A|||286||Return the Statuette
98190|1437|9.8|57.4|A|||98189||A Friend of the Family
98191|1453|80|38.6|A|||98190||A Friend of the Family
98192|1445|36.4|30.8|H|||||Skin Careful, Skin Sharp
98197|1437|10.1|56.8|A|||||Spoils of War
98203|1425|77.8|78|H|||||Witch Doctor Ti'ik
98205|1445|41|75.8||||||Whelps are the Worst!
98208|1437|8|55.9|A|||||Bloom of the Heavens
98209|1437|8|55.9|A|||98208||Bloom of the Heavens
98215|1445|41|75.8||||||Dragon Scales, Post Burnt Tails
98216|1437|38.8|52.2|A|||299||Understanding Our Present
98219|1453|48.6|50|A|||98191||The Shamed Lieutenant
98221|1437|9.9|57.4|A|||||From the Ashes
98223|1437|53.5|54.5|A|||||Old Habits
98224|||||||||Completed at 59.9, 39.0 in the Wetlands
98230|1437|9.8|57.4|A|||474||This Land Was Their Land
98231|1445|41|75.6||||||Active Ingredient
98233|1445|65.6|45.4|A|||||Sword in the Slime
98240|1437|8.6|55.6|A|||98072||Crimson Crate Delivery
98245|1437|49.3|42.1|A|||||Razormaw Needling
98246|1437|49.3|42.1|A|||||Trying Times
98248|1413|50|29.2|H|||||Shipping Label
98251|1440|40.4|61.4|H|||||Never Coming Back
98252|1440|40.4|61.4|H|||98251||A Void Path
98282|1437|11.9|58.8|A|||||Alchemical Hazards
98283|1437|56.2|40.4|A|||275||Carnage
98284|2521|41.6|44.8|H|||96101||Camping 101: Enchanting
98285|2521|54|38.9||||96101||Camping 101: Engineering
98286|2521|41.6|44.8|A|||96101||Camping 101: Enchanting
98287||||A|||95998||Camping 101: Engineering
98289|||||||||The Great Outdoors
98291|1437|49.3|42.1|A|||||Death to the Dragonmaw
98293|1437|58.8|45.1|A|||||Forced Disarmament
98294|||||||||Forced Disarmament?
98297|1437|49.3|42.1|A|||98291||Stopping the Cycle
98298|1421|44.2|39.8|H|||99||Arugal's Folly
98299|1421|44.2|39.8|H|||99||Stop the Spread
98300|1437|49.3|42.1|A|||98297||Word to Ironforge
98310|1437|38.8|52.2|A|||98216||Gleaning Our Future
98313|1437|38.8|52.2|A|||98310||For Further Study
98319|1426|44.1|57.1|A|||98322||Secure the Mountain
98321|1426|45.3|51.9|A|||||Flintfire's Shipment
98322|1426|46.8|53.8|A|||||Secure the Mountain
98323|1426|44.1|57.1|A|||98319||Secure the Mountain
98325|1418|5.8|47.4|H|||||Blood and Thunder
98326|1426|31.5|44.6|A|||||Frosthowl
98338|||||||||REUSE ME
98340|1456|76.4|27.6|H|11|6|||The Great Cat Spirit
98341|1450|56.2|30.4|A|11|95|98340||The Great Windborne Cat Spirit
98342|1450|58.4|73.5|H|11|6|||The Great Cat Spirit
98362|1450|56.2|30.6|H|11|6 96|||To Thunder Bluff
98372|1431|23.6|33.2||||||An Unfortunate End
98386|1433|27|48.6|A|||89||Alther's Mill
98387|1433|28.4|49|A|||||Blackrock Blockade
98389|1420|31|66.2|H|||||A Light in the Darkness
98391|1438|55.6|56.8|A|||||The Sisterhood of Elune
98392|1438|38.2|34.4|A|||937||Darkness in the Glade
98393|1457|35.2|8|A|11|4 95|||The Great Cat Spirit
98394|1450|56.2|30.6|A|11|4|||The Great Cat Spirit
98396|1450|54.4|74.9|A|11|4|98394||The Great Cat Spirit
98397|1450|56.2|30.6|A|11|4 95|||To Darnassus
98398|1438|38.2|34.4|A|||98392||The Oracle Tree
98403|1438|55.4|56.8|A|||932||Twisted Hatred
98404|1450|44|73.4|||95 96|||The Great Windborne Cat Spirit
98405|1450|56.2|30.6|H|11|6|||The Great Cat Spirit
98407|1433|25.6|60|A|||||Show of Force
98417|1440|86.2|45.8|A|||||Vengeful Trail
98418|1440|86.2|45.8|A|||98417||Shared Fury
98423||||A|||||The Treaty of Understanding
98424|1412|64.4|43.6|H|||||Fizsprocket's Notes
98427|1412|52.4|63.6|H||5 6|98424||Ceasing Operations
98430|1412|33|65.8|H||5 6|||The Longwalkers
98435|1412|47.5|63.6|H||6|760||Thunderhorn's Report
98447|1431|72.6|47.6|A|||79362 96137 96138 79363||The Valor Family
98459|1424|51.2|66.5|A|||||A Lack of Virtue
98461|1439|37.4|41.8|A|||||Unrequited Love
98463|1424|51.4|58.4|A|||||Talk of the Town
98477|1412|33.4|22.6|H|||||Unstable Magic
98512|2521|56.8|61||||||Al'Aketh Assassins
98517|1456|22.8|19.4|H|7|96|||Call of Fire
98545|1420|22|44.8|H|||96896||Leonid's Letter
98574|1426|29.9|71.2|A|5|7|179||Hallowed Memorandum
98575|1411|42.1|68.3|H|9|8|||Tainted Tablet
98576|1411|42.1|68.3|H|8|2|788||Glyphic Parchment
98581|1426|29.9|71.2|A|7|3|179||Archaic Rune
98601|1420|30.8|66.2|H|2|5|||A Difficult Path
98642|||||||||Narassin's Tome handed to Mordent Evenshade
98731|1450|54.5|74.8|A|11|4|||Blessings of the Great Cat Spirit
98738|1450|44|73.4|A|11|95|98404||Blessings of the Great Windborne Cat Spirit
98739|1450|58.4|73.5|H|11|6|||Blessings of the Great Cat Spirit
98815|1437|8.6|55.6|A|||484||Highland Hides
98823|1456|70.8|33.8|H|||95664||Earthen Echo
98824|1437|38.8|52.2|A|||95810||Prehistoric Prism
98830|||||||||The Broken Glaive
98887||||H|||||Conflict at Darkspear Islands
98889||||H|||||Conflict at Darkspear Islands
98891||||H|||||Conflict at Darkspear Islands
98893||||H|||||Conflict at Darkspear Islands
98895|1417|45.7|45.9|A|||||Darkspear Islands Clash
98897||||A|||||Darkspear Islands Clash
98899||||A|||||Darkspear Islands Clash
98901||||A|||||Darkspear Islands Clash
98903|1413|63.4|58.8|A|||||The Battle for Darkspear Islands!
98904|1413|63.4|58.8|A|||||The Battle for Darkspear Islands!
98905|1413|63.4|58.8|A|||||The Battle for Darkspear Islands!
98906|1413|65|34.8|H|||||The Battle for Darkspear Islands!
98907|1413|65|34.8|H|||||The Battle for Darkspear Islands!
98908|1413|65|34.8|H|||||The Battle for Darkspear Islands!
98910|1413|65|34.4|H|||||Darkspear's Basic Care Package
98912|1413|65|34.4|H|||||Darkspear's Advanced Care Package
98919|||||||||Conquering the Island
99046|1438|56|59.4|A|||||The Lost Runner
99047|1438|37.6|36.8|A|||||Not Dead Yet
99048|1411|52.2|43.2|H|||||A Missing Hand
99049|1411|58.6|45.6|H|||99048||Threat from Below
99050|1438|55.2|56.8|A|||99047||The Great Tree Provides
99051|1411|52.2|43.2|H|||99049||Threat from Below
99052|1411|52.2|43.2|H|||99051||Threat from Below
99053|1438|44.6|58.9|A|||||Escaping Ban'ethil
99073|1438|55.2|56.8|A|||99050||Easing Suffering
99079|1412|46.6|63|H|||||Longwalker Malah
99080|1412|46.6|63.4|H|||99101||Drive Them Out
99081|1412|57.6|63.2|H|||99079||Grim Tidings
99082|1412|46.6|63.4|H|||99080||The High Chieftain
99101|1412|46.6|63|H|||99081||Our Ancient Enemy
99108|1412|48.2|63.6|H|||||Sparring Match
99123|1411|46.2|78.6|H|||||Lost in the Shadows
99127|1429|47.4|62.2|A|||||A Net Disaster
99128|1429|47.4|62.2|A|||99127||Slimy Menace
99129|1429|47.4|62.2|A|||99128||A Man About a Murloc
99130|1429|42.2|67.2|A|||99129||An Enticing Offer
99131|1429|42.2|67.2|A|||99130||Baited for Success
99134|1420|60.6|51.7|H|||||Discipline
99141|1420|60.6|51.7|H|||||Patience
99142|1420|58.2|49.8|H|||5482||Tomb Weed
99143|1429|47.6|62.2|A|||||Bottles and Baubles
99144|1420|32|46.2|H||5|||Seeking Refuge
99152|1420|22|47.2|H||2 5|96896||As Above, So Below
99153|1420|20.2|46.4|H||2 5|96896||The One That Got Away
99156|1420|65.4|60.2|H|||356||Rear Guard Patrol
99158|1426|47.3|52.2|A|||||Dawn in the Mountains
99159|1426|57.7|44.9|A|||||Finding Warmth
99160|1426|57.7|44.9|A|||99159||Rime's Wrath
99161|1426|57.7|44.9|A|||99160||Rime's Wrath
99162|1426|57.7|44.9|A|||99159||Treacherous Cold
99187|1420|17.6|67.4|H|2|5|93030||The Reliquary of Tyr
99191|1416|11.6|57.9|A|||||A Donation of Wool
99192|1416|11.6|57.8|A|||||A Donation of Silk
99193|1416|11.6|57.8|A|||||A Donation of Mageweave
99194|1416|11.6|57.8|A|||||A Donation of Runecloth
99196|1412|34.2|22.4|H|||||A Donation of Wool
99197|1412|34.2|22.4|H|||||A Donation of Silk
99198|1412|34.2|22.4|H|||||A Donation of Mageweave
99199|1412|34.2|22.4|H|||||A Donation of Runecloth
99201|1411|55.2|75.4|H||8|||Swift as the Wind
99202|1412|46.8|61.8|H||6|||Swift as the Wind
99203|2521|53.8|81.2|H||96|||Swift as the Wind
99204|1454|69|13.8|H||2|||Swift as the Wind
99205|1457|38.4|15.8|A||4|||Swift as the Wind
99206|1429|84.2|65|A||1|||Swift as the Wind
99207|1426|49.2|48|A||7|||Swift as the Wind
99208|1420|60|52.4|H||5|||Swift as the Wind
99209|1426|63.8|50.2|A||3|||Swift as the Wind
99210|1426|63.4|50.4|A||3|||An Epic Ride
99211|1420|59.8|52.6|H||5|||An Epic Ride
99212|1426|49.2|48|A||7|||An Epic Ride
99213|1429|84|65.4|A||1|||An Epic Ride
99214|1457|38.2|15.4|A||4|||An Epic Ride
99215|1454|69.2|12.6|H||2|||An Epic Ride
99216|2521|53.8|81.2|||95 96|||An Epic Ride
99217|1412|46.6|62|H||6|||An Epic Ride
99218|1411|55.2|75.6|H||8|||An Epic Ride
99233|||||||||Brawl at the Maul
99257|2652|45.8|78.2||||93394||A Heart of Crystal
99258|2652|45.8|78.2||||99257||Mana Mania
99260|2521|66.2|79.9|A|||92850||Fillion's Mission
99326||||A||1|97170||Your First Horse
99366|||||||||Completed when turning in An Epic Ride
99367|||||||||Completed when turning in An Epic Ride
99411|1412|47.2|57.6|H|||||Kyle's Gone Missing!
99435|1453|74|90.4|A|||||The Great Masquerade
99582|||||||||Triggered around levels 5-7 in every starting zone
99670|2482|68.8|50.4||||||Return to Jereman
100360|1433|9.7|71||||||You're Hired!
100361|1413|50.1|29.3||||||You're Hired!
100362|1433|9.7|71||||||Special Deliveries
100363|1413|50.2|29.3||||||Special Deliveries
]==]
