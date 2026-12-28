-- Built by tools/build_quests.py: don't edit it by hand.
-- WoW Forever quests, one a line, only read when a search opens:
-- id|map|x|y|faction|classes|races|needs first|how many of those|from level|dungeon or raid|title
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
2|1440|75.8|69.6|H|||6383||20||Sharptalon's Claw
5|1431|18.2|56.3|A|||||17||Jitters' Growling Gut
6|1429|48.1|42.9|A|||18||2||Bounty on Garrick Padfoot
7|1429|48.9|41.6|A|||783||1||Kobold Camp Cleanup
8|1420|38.2|56.6|H|||||1||A Rogue's Deal
9|1436|56|31.2|A|||||8||The Killing Fields
10|1446|50.2|27.5||||82||39||The Scrimshank Redemption
11|1429|24.2|74.5|A|||||6||Riverpaw Gnoll Bounty
12|1436|56.3|47.6|A|||||9||The People's Militia
13|1436|56.3|47.6|A|||12||9||The People's Militia
14|1436|56.3|47.6|A|||13||9||The People's Militia
15|1429|48.9|41.6|A|||7||1||Investigate Echo Ridge
17|1432|37.1|49.4|A|||2500||38|Uldaman|Uldaman Reagent Run
18|1429|48.2|42.8|A|||783||2||Brotherhood of Thieves
19|1433|28.4|49|A|||20||18||Tharil'zun
20|1433|28.4|49|A|||||18||Blackrock Menace
21|1429|48.9|41.6|A|||15||1||Skirmish at Echo Ridge
22|1436|56.4|30.6|A|||||9||Goretusk Liver Pie
23|1440|41.6|66.6|H|||6383||20||Ursangous's Paw
24|1440|59.8|54.6|H|||6383||20||Shadumbra's Head
25|1440|73.7|60|H|||||23||Stonetalon Standstill
26|1457|35.2|8|A|11||||16||A Lesson to Learn
27|1456|76.4|27.6|H|11||||16||A Lesson to Learn
28|1450|56.2|30.6|H|11|6|26||16||Trial of the Lake
29|1450|56.2|30.6|A|11|4|27||16||Trial of the Lake
30|1450|36.5|40.1|H|11|6|28||16||Trial of the Sea Lion
31|1450|56.2|30.6|H|11|6|30||16||Aquatic Form
32|1446|50.2|27.5|H|||113||39||Rise of the Silithid
33|1429|48.9|40.1|A|||||1||Wolves Across the Border
34|1433|16.8|46.3|A|||||18||An Unwelcome Guest
35|1429|42.1|65.9|A|||40||7||Further Concerns
36|1436|60|19.4|A|||||9||Westfall Stew
37|1429|74|72.2|A|||35||7||Find the Lost Guards
38|1436|56.4|30.6|A|||36||9||Westfall Stew
39|1429|74|72.2|A|||71||7||Deliver Thomas' Report
40|1429|42.1|67.3|A|||||7||A Fishy Peril
45|1429|72.7|60.3|A|||37||7||Discover Rolf's Fate
46|1429|74|72.3|A|||39||7||Bounty on Murlocs
47|1429|42.1|67.3|A|||||4||Gold Dust Exchange
48|1436|44.6|80.2|A|||||40||Sweet Amber
49|1436|44.6|80.2|A|||48||40||Sweet Amber
50|1436|44.6|80.2|A|||49||40||Sweet Amber
51|1436|44.6|80.2|A|||50||40||Sweet Amber
52|1429|74|72.2|A|||||7||Protect the Frontier
53|1436|44.6|80.2|A|||51||40||Sweet Amber
54|1429|48.9|41.6|A|||21||1||Report to Goldshire
55|1431|7.8|34|A|||325||20||Morbent Fel
56|1431|73.6|46.9|A|||||18||The Night Watch
57|1431|73.6|46.9|A|||56||18||The Night Watch
58|1431|73.6|46.9|A|||57||18||The Night Watch
59|1429|42.2|65.8|A|||39||7||Cloth and Leather Armor
60|1429|43.3|65.7|A|||||3||Kobold Candles
61|1429|43.2|65.8|A|||60||3||Shipment to Stormwind
62|1429|42.1|65.9|A|||||4||The Fargodeep Mine
63|1413|65.8|43.8|H|7|2 6 8 96|220||20||Call of Water
64|1436|60|19.4|A|||||9||The Forgotten Heirloom
65|1436|56.3|47.6|A|||||14||The Defias Brotherhood
66|1431|75.8|45.3|A|||||22||The Legend of Stalvan
67|1431|72.6|46.9|A|||66||22||The Legend of Stalvan
68|1436|41.5|66.7|A|||67||22||The Legend of Stalvan
69|1431|72.6|46.9|A|||68||22||The Legend of Stalvan
70|1429|43.8|65.9|A|||69||22||The Legend of Stalvan
71|1429|79.8|55.5|A|||45||7||Report to Thomas
72|1453|42.6|72.2|A|||70||22||The Legend of Stalvan
74|1453|42.6|72.2|A|||72||22||The Legend of Stalvan
75|1429|84.6|69.3|A|||74||22||The Legend of Stalvan
76|1429|42.1|65.9|A|||62||4||The Jasperlode Mine
77|1425|26.6|48.4|H|||650||42||A Sticky Situation
78|1429|84.6|69.3|A|||75||22||The Legend of Stalvan
79|1431|73.8|44.4|A|||78||22||The Legend of Stalvan
80|1431|73.6|46.9|A|||79||22||The Legend of Stalvan
81|1425|26.6|48.4|H|||77||42||Ripple Delivery
82|1446|50.2|27.5||||992||39||Noxious Lair Investigation
83|1429|79.5|68.7|A|||||4||Red Linen Goods
84|1429|34.5|84.3|A|||86||5||Back to Billy
85|1429|34.5|84.3|A|||||5||Lost Necklace
86|1429|43.1|85.7|A|||85||5||Pie for Billy
87|1429|43.1|85.7|A|||84||5||Goldtooth
88|1429|34.7|84.5|A|||||6||Princess Must Die!
89|1433|27|48.6|A|||125||15||The Everstill Bridge
90|1431|73.8|43.5|A|||||18||Seasoned Wolf Kabobs
91|1433|24.6|44.3|A|||||17||Solomon's Law
92|1433|17.6|43.8|A|||||15||Redridge Goulash
93|1431|73.8|43.5|A|||5||17||Dusky Crab Cakes
94|1429|65.2|69.8|A|||||20||A Watchful Eye
95|1431|7.8|34|A|||||20||Sven's Revenge
96|1421|38.6|44.6|H|7|2 6 8 96|100||20||Call of Water
97|1431|72.6|46.9|A|||80||22||The Legend of Stalvan
98|1431|73.6|46.9|A|||97||22||The Legend of Stalvan
99|1421|44.2|39.8|H|||424||9||Arugal's Folly
100|1421|38.3|44.6|H|7|2 6 8 96|63||20||Call of Water
101|1431|75.8|45.3|A|||||18||The Totem of Infliction
102|1436|56.4|47.6|A|||||8||Patrolling Westfall
103|1436|30|86||||||10||Keeper of the Flame
104|1436|30|86||||||15||The Coastal Menace
105|1422|26.5|56|H|||5098||50||Alas, Andorhal
106|1429|43.2|89.6|A|||||5||Young Lovers
107|1429|34.9|83.9|A|||111||5||Note to William
109|1429|42.1|65.8|A|||||9||Report to Gryan Stoutmantle
110|1446|50.2|27.5||||10||39||Insect Part Analysis
111|1429|29.8|86|A|||106||5||Speak with Gramma
112|1429|43.3|65.7|A|||107||5||Collecting Kelp
113|1446|50.9|27||||110||39||Insect Part Analysis
114|1429|43.3|65.7|A|||112||5||The Escape
115|1433|28.4|49|A|||20||18||Shadow Magic
116|1433|21.4|44|A|||||12||Dry Times
117|1436|44.6|80.2|A|||||||Thunderbrew
118|1433|25.9|47.3|A|||||14||The Price of Shoes
119|1429|41.7|65.5|A|||118||13||Return to Verner
120|1433|24.9|44.4|A|||||14||Messenger to Stormwind
121|1453|69|82.8|A|||120||14||Messenger to Stormwind
122|1433|25.9|47.3|A|||119||14||Underbelly Scales
123||||A|||||7||The Collector
124|1433|25.9|47.3|A|||119||15||A Baying of Gnolls
125|1433|27|48.6|A|||||15||The Lost Tools
126|1433|25.9|47.3|A|||124||15||Howling in the Hills
127|1433|22.6|47.4|A|||||16||Selling Fish
128|1433|26.5|57.9|A|||||20||Blackrock Bounty
129|1433|22|45|A|||||12||A Free Lunch
130|1433|10.4|71.4|A|||129||12||Visit the Herbalist
131|1433|16.8|46.3|A|||130||12||Delivering Daffodils
132|1433|21.4|45.3|A|||65||14||The Defias Brotherhood
133|1431|28|31.5|A|||159||20||Ghoulish Effigy
134|1431|28|31.5|A|||133||20||Ogre Thieves
135|1436|56.3|47.6|A|||132||14||The Defias Brotherhood
136|||||||||10||Captain Sanders' Hidden Treasure
138|1436|25.9|47.8||||136||10||Captain Sanders' Hidden Treasure
139|1436|40.5|47.8||||138||10||Captain Sanders' Hidden Treasure
140|1436|40.6|17||||139||10||Captain Sanders' Hidden Treasure
141|1453|78.3|70.7|A|||135||14||The Defias Brotherhood
142|1436|56.3|47.6|A|||141||14||The Defias Brotherhood
143|1433|24.9|44.4|A|||121||14||Messenger to Westfall
144|1436|56.2|47.6|A|||143||14||Messenger to Westfall
145|1433|24.9|44.4|A|||144||18||Messenger to Darkshire
146|1431|72|46.6|A|||145||18||Messenger to Darkshire
147|1429|42.1|65.9|A|||123||7||Manhunt
148|1431|28|31.5|A|||||20||Supplies from Darkshire
149|1431|75.8|45.3|A|||148||20||Ghost Hair Thread
150|1433|22.6|47.4|A|||||20||Murloc Poachers
151|1436|60|19.4|A|||||9||Poor Old Blanchy
152|1436|30|86||||||10||The Coast Isn't Clear
153|1436|54|53|A|||||10||Red Leather Bandanas
154|1431|81.9|59.1|A|||149||20||Return the Comb
155|1436|55.6|47.5|A|||142||14||The Defias Brotherhood
156|1431|73.8|44.4|A|||158||20||Gather Rot Blossoms
157|1431|75.8|45.3|A|||154||20||Deliver the Thread
158|1431|28|31.5|A|||157||20||Zombie Juice
159|1431|73.8|44.4|A|||156||20||Juice Delivery
160|1431|28|31.5|A|||134||20||Note to the Mayor
161|1432|46|13.6|A|||199||16||A Dark Threat Looms
162|1446|50.2|27.5|A|||113||39||Rise of the Silithid
163|1431|75.3|48.7|A|||||17||Raven Hill
164|1431|75.3|48.7|A|||||17||Deliveries to Sven
165|1431|75.3|48.7|A|||||17||The Hermit
166|1436|56.3|47.5|A|||155||14|Deadmines|The Defias Brotherhood
167|1453|70.2|40.8|A|||||15|Deadmines|Oh Brother. . .
168|1453|70.2|40.8|A|||||14|Deadmines|Collecting Memories
169|1433|24.6|46.2|A|||||15||Wanted: Gath'Ilzogg
170|1426|29.6|71.2|A|||179||1||A New Threat
171|1453|56.3|54|A|||558 4822||10||A Warden of the Alliance
172|1454|70.8|25.6|H|||||10||Children's Week
173|1431|75.3|48|A|||||23||Worgen in the Woods
174|1431|79.8|48|A|||||20||Look To The Stars
175|1431|79.8|48|A|||174||20||Look To The Stars
176|1429|24.5|74.7|A|||||5||Wanted: "Hogger"
177|1431|81.9|59.1|A|||175||20||Look To The Stars
178||||A|||||15||Theocritus' Retrieval
179|1426|29.9|71.2|A|||||1||Dwarven Outfitters
180|1433|21.7|46.5|A|||||15||Wanted: Lieutenant Fangore
181|1431|79.8|48|A|||177||20||Look To The Stars
182|1426|25|75.8|A|||||1||The Troll Cave
183|1426|22.6|71.4|A|||||1||The Boar Hunter
184||||A|||||8||Furlbrow's Deed
185|1434|35.6|10.6||||583||28||Tiger Mastery
186|1434|35.6|10.6||||185||28||Tiger Mastery
187|1434|35.6|10.6||||186||28||Tiger Mastery
188|1434|35.6|10.6||||187||28||Tiger Mastery
189|1434|27|77.1||||||30||Bloodscalp Ears
190|1434|35.6|10.6||||583||28||Panther Mastery
191|1434|35.6|10.6||||190||28||Panther Mastery
192|1434|35.6|10.6||||191||28||Panther Mastery
193|1434|35.6|10.6||||192||28||Panther Mastery
194|1434|35.7|10.8||||583||28||Raptor Mastery
195|1434|35.7|10.8||||194||28||Raptor Mastery
196|1434|35.7|10.8||||195||28||Raptor Mastery
197|1434|35.7|10.8||||196||28||Raptor Mastery
198|1434|26.9|77.2|A|||||30||Supplies to Private Thorsen
199|1432|56.1|13.3|A|||250||16||A Dark Threat Looms
200|1434|38|3|A|||215||30||Bookie Herod
201|1434|26.9|77.2||||||28||Investigate the Camp
202|1434|38|3|A|||574||30||Colonel Kurzen
203|1434|38|3.3|A|||||30||The Second Rebellion
204|1434|38|3.3|A|||||30||Bad Medicine
205|1434|37.8|3.6|A|||207||30||Troll Witchery
206|1434|37.8|3.6|A|||202 205||30||Mai'Zoth
207|1434|37.8|3.6|A|||203 204||30||Kurzen's Mystery
208|1434|35.7|10.8||||193 197 188||28||Big Game Hunter
209|1434|27|77.1||||189||37||Skullsplitter Tusks
210|1434|37.7|3.3|A|||||32||Krazek's Cookery
211|1422|42.7|84|A|||5097||50||Alas, Andorhal
212|1453|51.8|93.7|A|||||35||A Meal Served Cold
213|1434|27|77.1||||||31||Hostile Takeover
214|1436|56.7|47.4|A|||153 155||14|Deadmines|Red Silk Bandanas
215|1434|38|3.5|A|||||30||Jungle Secrets
216|1440|11.8|34.4|H|||||21||Between a Rock and a Thistlefur
217|1432|23.2|73.8|A|||263 267||10||In Defense of the King's Lands
218|1426|25|75.8|A|||182||1||The Stolen Journal
219|1433|23.4|12.6|A|||||19||Missing In Action
220|1413|43.4|77.4|H|7|2 6 8 96|1534||20||Call of Water
221|1431|75.3|48|A|||173||23||Worgen in the Woods
222|1431|75.3|48|A|||221||23||Worgen in the Woods
223|1431|75.3|48|A|||222||23||Worgen in the Woods
224|1432|22.1|73.2|A|||||10||In Defense of the King's Lands
225|1431|17.7|29.2|A|||||28||The Weathered Grave
226|1431|7.7|33.4|A|||||19||Wolves at Our Heels
227|1431|72.6|47.7|A|||225||28||Morgan Ladimore
228|1431|73.6|46.9|A|||227||28||Mor'Ladim
229|1431|73.6|46.9|A|||228||28||The Daughter Who Lived
230|1431|49.9|77.7|A|||95||20||Sven's Camp
231|1431|73.6|46.8|A|||229||28||A Daughter's Love
232|1458|50|68.4|H|||||38||Errand for Apothecary Zinge
233|1426|29.9|71.2|A|||179||1||Coldridge Valley Mail Delivery
234|1426|22.6|71.4|A|||233||1||Coldridge Valley Mail Delivery
235|1454|49.4|62.7|H|||||20||The Ashenvale Hunt
237|1432|23.4|76.2|A|||224||10||In Defense of the King's Lands
238|1458|58.2|55.2|H|||232||38||Errand for Apothecary Zinge
239|1429|42.1|65.9|A|||76||6||Westbrook Garrison Needs Help!
240|1431|73.8|43.5|A|||93||17||Return to Jitters
243|1458|50.1|68|H|||238||38||Into the Field
244|1433|10.4|71.4|A|||||11||Encroaching Gnolls
245|1431|45.1|67|A|||||17||Eight-Legged Menaces
246|1433|25.6|60|A|||244||11||Assessing the Threat
247|1440|73.6|61.4|H|||24 2 23||20||The Hunt Completed
248|1433|79.2|46.7|A|||94||20||Looking Further
249|1429|65.2|69.7|A|||248||20||Morganth
250|1432|46|13.6|A|||||16||A Dark Threat Looms
251|1431|71.9|46.5|A|||160||20||Translate Abercrombie's Note
252|1431|72.6|47.7|A|||401||20||Translation to Ello
253|1431|71.9|46.5|A|||252||20||Bride of the Embalmer
254|1431|28.8|30.8|A|||||20||Digging Through the Dirt
255|1432|34.6|44.5|A|||||15||Mercenaries
256|1432|37.2|46.4|A|||||17||WANTED: Chok'sul
257|1432|83.4|65.2|A|||||11||A Hunter's Boast
258|1432|83.4|65.2|A|||257||11||A Hunter's Challenge
261|1443|66.4|7.8|A|||||34||Down the Scarlet Path
262|1431|7.8|34|A|||230||20||The Shadowy Figure
263|1432|23.4|74.6|A|||237||10||In Defense of the King's Lands
264|1456|28.2|25.3|H|||||12||Until Death Do Us Part
265|1431|75.8|45.3|A|||262||20||The Shadowy Search Continues
266|1431|72.6|46.9|A|||265||20||Inquire at the Inn
267|1432|23.3|73.8|A|||||10||The Trogg Threat
268|1431|18.2|56.3|A|||453||20||Return to Sven
269|1431|7.8|34|A|||323||20||Seeking Wisdom
270|1453|50|46|A|||269||20||The Doomed Fleet
271|1432|81.8|64.2|A|||258||15||Vyrin's Revenge
272|1450|36.5|40.1|A|11|4|29||16||Trial of the Sea Lion
273|1432|37.2|47.4|A|||302||10||Resupplying the Excavation
274|1437|50|18.2|A|||161||16||A Dark Threat Looms
275|1437|56.3|40.4|A|||277||20||Blisters on The Land
276|1437|56.3|40.4|A|||||20||Tramping Paws
277|1437|56.3|40.4|A|||276||20||Fire Taboo
278|1432|46|13.6|A|||274||16||A Dark Threat Looms
279|1437|8.3|58.5|A|||||20||Claws from the Deep
280|1432|46|13.6|A|||278||16||A Dark Threat Looms
281|1437|8.4|58.6|A|||279||20||Reclaiming Goods
282|1426|25|75.8|A|||218||1||Senir's Observations
283|1432|50.6|14.4|A|||280||16||A Dark Threat Looms
284|1437|13.5|41.4|A|||281||20||The Search Continues
285|1437|13.6|38.2|A|||284||20||Search More Hovels
286|1437|14|34.8|A|||285||20||Return the Statuette
287|1426|46.6|53.8|A|||||7||Frostmane Hold
288|1437|10.9|59.6|A|||||22||The Third Fleet
289|1437|10.9|59.6|A|||288||22||The Cursed Crew
290|1437|10.9|59.6|A|||289||22||Lifting the Curse
291|1426|46.6|53.8|A|||287||1||The Reports
292|1437|14.5|24|A|||290||22||The Eye of Paleth
293|1437|10.6|60.5|A|||292||22||Cleansing the Eye
294|1437|38|51.2|A|||||22||Ormer's Revenge
295|1437|38|51.2|A|||294||22||Ormer's Revenge
296|1437|38|51.2|A|||295||22||Ormer's Revenge
297|1432|64.9|66.7|A|||||13||Gathering Idols
298|1432|65.9|65.6|A|||||10||Excavation Progress Report
299|1437|38.8|52.2|A|||||22||Uncovering the Past
301|1432|37.2|47.4|A|||298||10||Report to Ironforge
302|1455|74.4|12|A|||301||10||Powder to Ironband
303|1437|49.7|18.3|A|||||25||The Dark Iron War
304|1437|49.8|18.3|A|||||26||A Grim Task
305|1437|11.5|52.2|A|||||21||In Search of The Excavation Team
306|1437|38.8|52.2|A|||305||21||In Search of The Excavation Team
307|1432|24.7|18.3|A|||||9||Filthy Paws
309|1432|52.2|69.4|A|||454||10||Protecting the Shipment
310|1426|30.2|45.6|A|||||2||Bitter Rivals
311|1426|47.7|52.7|A|||310||2||Return to Marleth
312|1426|34.6|51.6|A|||||7||Tundra MacGrann's Stolen Stash
313|1426|49.6|48.6|A|||||4||The Grizzled Den
314|1426|63|49.8|A|||||6||Protecting the Herd
315|1426|30.2|45.8|A|||||5||The Perfect Stout
317|1426|49.4|48.4|A|||||2||Stocking Jetsteam
318|1426|49.4|48.4|A|||317||2||Evershine
319|1426|30.2|45.8|A|||318||2||A Favor for Evershine
320|1426|30.2|45.8|A|||319||2||Return to Bellowfiz
321|1437|10.6|60.5|A|||270||20||Lightforge Iron
322|1437|10.6|60.5|A|||526 324||20||Blessed Arm
323|1431|7.8|34|A|||268||20||Proving Your Worth
324|1437|12.1|64.1|A|||321||20||The Lost Ingots
325|1453|59.7|33.8|A|||322||20||Armed and Ready
328|1434|43.7|9.4|A|||200||30||The Hidden Key
329|1434|32.2|27.8|A|||328||30||The Spy Revealed!
330|1434|38|3|A|||329||30||Patrol Schedules
331|1434|37.7|3.4|A|||330||30||Report to Doren
332|1453|63.8|73.6|A|||||1||Wine Shop Advert
333|1453|62.3|67.9|A|||||1||Harlan Needs a Resupply
334|1453|58.1|67.5|A|||333||1||Package for Thurman
335|1453|40.1|85.3|A|||||25||A Noble Brew
336|1453|40.1|85.3|A|||335||25||A Noble Brew
337||||A|||||20||An Old History Book
338|1434|35.7|10.5||||583||30||The Green Hills of Stranglethorn
339|1434|35.7|10.5||||||30||Chapter I
340|1434|35.7|10.5||||||30||Chapter II
341|1434|35.7|10.5||||||30||Chapter III
342|1434|35.7|10.5||||||30||Chapter IV
343|1453|55|54.2|A|||||20||Speaking of Fortitude
344|1453|77.1|30.2|A|||343||20||Brother Paxton
345|1429|49.6|40.4|A|||344||20||Ink Supplies
346|1429|49.6|40.4|A|||347||20||Return to Kristoff
347|1433|27|48.6|A|||345||20||Rethban Ore
348|1434|27.6|76.7||||||40||Stranglethorn Fever
349|1434|35.2|60.4||||||32||Stranglethorn Fever
350|1453|78.3|70.7|A|||393||16||Look to an Old Friend
351|||||||||43||Find OOX-17/TN!
353|1453|59.7|33.8|A|||||9||Stormpike's Delivery
354|1420|61.7|52.3|H|||||7||Deaths in the Family
355|1420|61.7|52.3|H|||354||7||Speak with Sevren
356|1420|65.4|60.2|H|||||6||Rear Guard Patrol
357|1458|84.2|17.4|H|||405||5||The Lich's Identity
358|1420|61.2|50.8|H|||||4||Graverobbers
359|1420|61.2|50.8|H|||358||6||Forsaken Duties
360|1420|65.4|60.2|H|||359||6||Return to the Magistrate
361|1420|61.6|52.6|H|||||4||A Letter Undelivered
362|1420|61.7|52.3|H|||||7||The Haunted Mills
363|1420|30.2|71.6|H||5|||1||Rude Awakening
364|1420|30.8|66.2|H|||||1||The Mindless Ones
365|1420|40.9|54.2|H|||||4||Fields of Grief
366|1458|84.2|17.4|H|||357||5||Return the Book
367|1420|59.5|52.4|H|||||6||A New Plague
368|1420|59.5|52.4|H|||367||6||A New Plague
369|1420|59.5|52.4|H|||368||6||A New Plague
370|1420|60.6|51.8|H|||427||5||At War With The Scarlet Crusade
371|1420|60.6|51.8|H|||370||5||At War With The Scarlet Crusade
372|1420|60.6|51.8|H|||371||5||At War With The Scarlet Crusade
373|1436|42.5|71.7|A|||||16|Deadmines|The Unsent Letter
374|1420|60.8|52|H|||427||5||Proof of Demise
375|1420|61.9|52.7|H|||||7||The Chill of Death
376|1420|30.9|66.1|H|||||2||The Damned
377|1431|72|46.8|A|||||22|The Stockade|Crime and Punishment
378|1437|49.8|18.2|A|||303||22|The Stockade|The Fury Runs Deep
379|1446|52.4|28.4|H|||243||38||Slake That Thirst
380|1420|32.2|66|H|||376||2||Night Web's Hollow
381|1420|32.2|66|H|||380||2||The Scarlet Crusade
382|1420|32.2|66|H|||381||2||The Red Messenger
383|1420|32.2|66|H|||382||2||Vital Intelligence
384|1426|46.8|52.4|A|||||5||Beer Basted Boar Ribs
385|1432|81.8|61.8|A|||||10||Crocolisk Hunting
386|1433|21.2|46.6|A|||||22|The Stockade|What Comes Around...
387|1453|51.6|69.4|A|||||22|The Stockade|Quell The Uprising
388|1453|76.6|60.4|A|||||22|The Stockade|The Color of Blood
389|1453|57.7|47.9|A|||373||16|The Stockade|Bazil Thredd
391|1453|51.6|69.4|A|||389||16|The Stockade|The Stockade Riots
392|1453|51.6|69.4|A|||391||16||The Curious Visitor
393|1453|57.7|47.9|A|||392||16||Shadow of the Past
394|1453|66|74.1|A|||434||16||The Head of the Beast
395|1453|78.3|70.7|A|||394||16||Brotherhood's End
396|1453|57.7|47.9|A|||395||16||An Audience with the King
397|1453|40.1|85.3|A|9||336||25||You Have Served Us Well
398|1420|60.7|51.5|H|||||6||Wanted: Maggot Eye
399|1453|57.7|47.9|A|||||10||Humble Beginnings
400|1426|46|51.6|A|||||2||Tools for Steelgrill
401|1431|72.6|47.7|A|||251||20||Wait for Sirra to Finish
404|1420|58.2|51.5|H|||||4||A Putrid Task
405|1420|61.2|50.8|H|||358||5||The Prodigal Lich
407|1420|59.5|52.4|H|||365||4||Fields of Grief
408|1420|61.2|50.8|H|||355||7||The Family Crypt
409|1420|68.2|42|H|||366||5||Proving Allegiance
410|1420|66.6|44.8|H|||||5||The Dormant Shade
411|1420|68.2|42|H|||409||5||The Prodigal Lich Returns
412|1426|45.8|49.2|A|||||7||Operation Recombobulation
413|1426|30.2|45.8|A|||315||8||Shimmer Stout
414|1426|86.2|48.8|A|||413||8||Stout to Kadrell
416|1432|33.6|48.6|A|||||10||Rat Catching
417|1426|79.7|36.2|A|||419||8||A Pilot's Revenge
418|1432|34.8|49.3|A|||||7||Thelsamar Blood Sausages
419|1426|83.8|39.2|A|||||8||The Lost Pilot
420|1426|33.4|71.8|A|||||1||Senir's Observations
421|1421|44.2|39.8|H|||||9||Prove Your Worth
422|1421|44.2|39.8|H|||421||9||Arugal's Folly
423|1421|44.2|39.8|H|||422||9||Arugal's Folly
424|1421|44.2|39.8|H|||423||9||Arugal's Folly
425|1421|53.4|13.4|H|||91921||10||Ivar the Foul
426|1420|58.2|51.5|H|||404||6||The Mills Overrun
427|1420|60.6|51.8|H|||383||5||At War With The Scarlet Crusade
428|1421|43.4|40.8|H|||||10||Lost Deathstalkers
429|1421|53.4|13.4|H|||||10||Wild Hearts
430|1421|43.4|40.8|H|||429||10||Return to Quinn
432|1426|69|56.2|A|||||5||Those Blasted Troggs!
433|1426|68.6|56|A|||||6||The Public Servant
434|1453|73.2|35.7|A|||2746||16||The Attack!
435|1421|56.2|9.2|H|||||10||Escorting Erland
436|1432|37.2|47.4|A|||||13||Ironband's Excavation
437|1421|43.4|40.8|H|||||10||The Dead Fields
438|1421|43.4|40.8|H|||437||10||The Decrepit Ferry
439|1421|58.4|34.9|H|||438||10||Rot Hide Clues
440|1421|43.4|40.8|H|||439||10||The Engraved Ring
441|1420|61.2|50.8|H|||440||10||Raleigh and the Undercity
442|1421|43.4|40.8|H|||448||10||Assault on Fenris Isle
443|1421|43.4|40.8|H|||439||10||Rot Hide Ichor
444|1421|43.4|40.8|H|||443||10||Rot Hide Origins
445|1420|59.5|52.4|H|||||9||Delivery to Silverpine Forest
446|1458|84.2|17.4|H|||444||10||Thule Ravenclaw
447|1421|43.4|40.8|H|||||9||A Recipe For Death
448|1421|43.4|40.8|H|||446||10||Report to Hadrec
449|1421|53.4|13.4|H|||435||10||The Deathstalkers' Report
450|1458|48.6|69.4|H|||447||9||A Recipe For Death
451|1421|43.4|40.8|H|||450||9||A Recipe For Death
452|1421|46.4|74.2|H|||||12||Pyrewood Ambush
453|1431|73.8|44.4|A|||266||20||Finding the Shadowy Figure
454|1432|52.2|69.2|A|||273||10||After the Ambush
455|1432|25.5|10.5|A|||||19||The Algaz Gauntlet
456|1438|58.6|44.2|A|||||1||The Balance of Nature
457|1438|58.6|44.2|A|||456||1||The Balance of Nature
458|1438|59.8|42.4|A|||||1||The Woodland Protector
459|1438|57.8|45|A|||458||1||The Woodland Protector
460|1421|65.2|32.8|H|||||12||Resting in Pieces
461|1421|67.8|24.8|H|||460||12||The Hidden Niche
463|1437|10.9|59.6|A|||||20||The Greenwarden
464|1437|9.8|57.4|A|||||23||War Banners
465|1437|9.8|57.4|A|||464||23||Nek'rosh's Gambit
466|1426|49.6|48.4|A|||||20||Search for Incendicite
467|1432|34.8|47|A|||||20||Stonegear's Search
468|1432|33.6|49|A|||||19||Report to Mountaineer Rockgar
469|1437|49.8|39.4|A|||||18||Daily Delivery
470|1437|11.8|58|A|||||19||Digging Through the Ooze
471|1437|8.5|55.7|A|||484||18||Apprentice's Duties
472|1437|10.8|55.9|A|||||25||Fall of Dun Modr
473|1437|10.1|56.9|A|||455||23||Report to Captain Stoutfist
474|1437|47.5|46.9|A|||465||23||Defeat Nek'rosh
475|1438|56|57.4|A|||||4||A Troubling Breeze
476|1438|66.2|58.6|A|||475||4||Gnarlpine Corruption
477|1421|44|41|H|||||10||Border Crossings
478|1421|49.9|60.4|H|||477||10||Maps and Runes
479|1421|44|41|H|||482||10||Ambermill Investigations
480|1421|44|41|H|||479||10||The Weaver
481|1421|44|41|H|||478||10||Dalar's Analysis
482|1421|44.2|39.8|H|||481||10||Dalaran's Intentions
483|1438|56|57.4|A|||476||4||The Relics of Wakening
484|1437|8.5|55.7|A|||||18||Young Crocolisk Skins
485|||||||||43||Find OOX-09/HL!
486|1438|56|57.4|A|||483||4||Ursal the Mauler
487|1438|52.7|57|A|||||5||The Road to Darnassus
488|1438|60.4|56.2|A|||||4||Zenn's Bidding
489|1438|56.1|57.7|A|||488||4||Seek Redemption!
490|1438|40.4|50.7|A|||||5||Bounty: Gnarlpine Furbolg
491|1421|65.3|24.8|H|||461||12||Wand to Bethor
492|1420|59.5|52.4|H|||369||6||A New Plague
493|1421|43.4|40.8|H|||||19||Journey to Hillsbrad Foothills
494|1424|20.8|47.4|H|||||19||Time To Strike
495|1458|57.6|93.8|H|||||34||The Crown of Will
496|1424|61.5|19.1|H|||||19||Elixir of Suffering
498|1424|63.2|20.7|H|||||17||The Rescue
499|1424|61.5|19.1|H|||496||19||Elixir of Suffering
500|1424|49.6|58.6|A|||||30||Crushridge Bounty
501|1424|61.5|19.1|H|||499||21||Elixir of Pain
502|1424|61.5|19.1|H|||501||21||Elixir of Pain
503|1424|63.2|20.7|H|||533||29||Gol'dir
504|1424|49.6|58.6|A|||500||30||Crushridge Warmongers
505|1424|48.2|59.4|A|||||26||Syndicate Assassins
506|1416|60|43.7|H|||503||29||Blackmoore's Legacy
507|1424|63.2|20.7|H|||506||29||Lord Aliden Perenolde
508|1416|39.3|14.3|H|||507||29||Taretha's Gift
509|1424|61.5|19.1|H|||502||24||Elixir of Agony
510|1416|58.3|68|A|||||26||Foreboding Plans
511|1416|58.3|68|A|||||30||Encrypted Letter
512|1424|48.2|59.4|A|||510||26||Noble Deaths
513|1424|61.5|19.1|H|||509||24||Elixir of Agony
514|1424|50.4|57|A|||511||30||Letter to Stormpike
515|1458|48.9|69.2|H|||513||24||Elixir of Agony
516|1421|44|41|H|||||16||Beren's Peril
517|1424|61.5|19.1|H|||515||24||Elixir of Agony
518|1424|62.6|20.6|H|||||34||The Crown of Will
519|1424|62.6|20.6|H|||518||34||The Crown of Will
520|1424|62.6|20.6|H|||519||34||The Crown of Will
521|1424|62.6|20.6|H|||520||34||The Crown of Will
522||||A|||||30||Assassin's Contract
523|1424|48.2|59.4|A|||522||30||Baron's Demise
524|1424|61.5|19.1|H|||517||24||Elixir of Agony
525|1455|74.4|12|A|||514||30||Further Mysteries
526|1437|10.6|60.6|A|||324||20||Lightforge Ingots
527|1424|62.3|20.3|H|||||19||Battle of Hillsbrad
528|1424|62.3|20.3|H|||527||19||Battle of Hillsbrad
529|1424|62.3|20.3|H|||528||19||Battle of Hillsbrad
530|1458|62|43|H|||441||10||A Husband's Revenge
531|1432|83.4|65.2|A|||271||15||Vyrin's Revenge
532|1424|62.3|20.3|H|||529||19||Battle of Hillsbrad
533|1424|63.2|20.7|H|||498||29||Infiltration
535|1416|57.1|69.5|H|||||29||Valik
536|1424|51.4|58.4|A|||||25||Down the Coast
537|1424|48.2|59.4|A|||525||30||Dark Council
538|1453|77.1|30.2|A|||337||20||Southshore
539|1424|62.3|20.3|H|||532||19||Battle of Hillsbrad
540|1424|50.6|57.1|A|||538||20||Preserving Knowledge
541|1424|62.3|20.3|H|||539||19||Battle of Hillsbrad
542|1424|50.6|57.1|A|||540||20||Return to Milton
543|1453|76.9|47.8|A|||||30||The Perenolde Tiara
544|1424|61.6|20.9|H|||||30||Prison Break In
545|1424|61.6|20.9|H|||544||30||Dalaran Patrols
546|1424|62.1|19.7|H|||527||20||Souvenirs of Death
547|1424|62.7|20.2|H|||||26||Humbert's Sword
549|1424|62.6|20.8|H|||||17||WANTED: Syndicate Personnel
550|1424|62.3|20.3|H|||541||19||Battle of Hillsbrad
551|1416|39.2|14.8|A|||||30||The Ensorcelled Parchment
552|1424|63.9|19.7|H|||||29||Helcular's Revenge
553|1424|63.9|19.7|H|||552||29||Helcular's Revenge
554|1424|50.4|57|A|||551||28||Stormpike's Deciphering
555|1424|51.9|58.7|A|||||28||Soothing Turtle Bisque
556|1424|61.5|20.9|H|||||30||Stone Tokens
557|1424|61.5|20.9|H|||556||30||Bracers of Binding
559|1424|51.4|58.4|A|||536||25||Farren's Proof
560|1424|51.4|58.4|A|||559||25||Farren's Proof
561|1424|49.5|58.6|A|||560||25||Farren's Proof
562|1424|51.4|58.4|A|||561||25||Stormwind Ho!
563|1424|51.4|58.4|A|||562||25||Reassignment
564|1424|52.4|56|A|||||30||Costly Menace
565|1424|49.4|55.5|A|||||29||Bartolo's Yeti Fur Cloak
566|1424|62.6|20.8|H|||549||35||WANTED: Baron Vardus
567|1424|62.6|19.7|H|||||19||Dangerous!
568|1434|32.2|28.8|H|||||33||The Defense of Grom'gol
569|1434|32.2|28.8|H|||568||33||The Defense of Grom'gol
570|1434|32|29.2|H|||||33||Mok'thardin's Enchantment
571|1434|32|29.2|H|||572||33||Mok'thardin's Enchantment
572|1434|32|29.2|H|||570||33||Mok'thardin's Enchantment
573|1434|32|29.2|H|||571||33||Mok'thardin's Enchantment
574|1434|38|3.3|A|||204 203||30||Special Forces
575|1434|28.3|77.6||||||26||Supply and Demand
576|1434|28.6|75.9||||595||37||Keep An Eye Out
577|1434|28.2|77.6||||575||31||Some Assembly Required
578|1434|27.2|76.9|A|||616||32||The Stone of the Tides
579|1453|75.2|30.2|A|||||1||Stormwind Library
580|1434|27.1|77.5||||||40||Whiskey Slim's Lost Grog
581|1434|32.2|27.8|H|||||30||Hunt for Yenniku
582|1434|32.2|27.8|H|||581||30||Headhunting
583|1434|35.7|10.5||||||28||Welcome to the Jungle
584|1434|32.2|27.8|H|||582||30||Bloodscalp Clan Heads
585|1434|32.2|27.7|H|||584||30||Speaking with Nezzliok
586|1434|32.2|27.7|H|||584||30||Speaking with Gan'zulah
587|1434|26.9|77.3||||597||37||Up to Snuff
588|1434|32.2|27.7|H|||586 585||30||The Fate of Yenniku
589|1434|32.2|27.8|H|||588||30||The Singing Crystals
590|1420|38.2|56.6|H|||8||1||A Rogue's Deal
591|1434|32.2|27.8|H|||589||30||The Mind's Eye
592|1434|32.2|27.8|H|||591||30||Saving Yenniku
593|1434|39|58.2|H|||||30||Filling the Soul Gem
594|||||||||45||Message in a Bottle
595|1434|28.1|76.2||||||37||The Bloodsail Buccaneers
596|1434|32.2|27.8|H|||||30||Bloody Bone Necklaces
597|1434|27.3|69.5||||595||37||The Bloodsail Buccaneers
598|1434|32.2|27.8|H|||596 629||30||Split Bone Necklace
599|1434|28.1|76.2||||597||37||The Bloodsail Buccaneers
600|1434|27.1|77.2||||605||30||Venture Company Mining
601|1434|27.2|76.9|A|||578||32||Water Elementals
602|1434|27.2|76.8|A|||601||32||Magical Analysis
603|1416|14.2|59.8|A|||602||32||Ansirem's Key
604|1434|27.2|77||||599||37||The Bloodsail Buccaneers
605|1434|27.1|77.2||||||30||Singing Blue Shards
606|1434|27.8|77.1||||||30||Scaring Shaky
607|1434|26.9|73.6||||606||30||Return to MacKinley
608|1434|27.2|77||||604||37||The Bloodsail Buccaneers
609|1434|27.8|77.1||||607||30||Voodoo Dues
610|1434|27.3|77.5|A|||603||32||"Pretty Boy" Duncan
611|1434|27.3|77.5|A|||610||32||The Curse of the Tides
613|1434|27.8|77.1||||609||30||Cracking Maury's Foot
615|||||||8552||||The Captain's Cutlass
616|1434|26.9|77.2|A|||||32||The Haunted Isle
617|1434|27.4|76.8||||||38||Akiris by the Bundle
619|1434|32.5|82||||||35||Enticing Negolash
620|||||||||||The Monogrammed Sash
621|1434|27.1|77.2||||||35||Zanzil's Secret
622|1434|26.9|77.2|A|||627||32||Return to Corporal Kaleb
623|1434|27.4|76.8|A|||617||38||Akiris by the Bundle
624|1434|29.5|89.3||||||35||Cortello's Riddle
625|1435|22.8|48.1||||624||35||Cortello's Riddle
626|1445|31.1|66.1||||625||35||Cortello's Riddle
627|1434|26.9|77.2|A|||210||32||Favor for Krazek
628|1434|28.2|77.6||||577||31||Excelsior
629|1434|32.2|27.8|H|||||30||The Vile Reef
630|1434|38.4|80.6||||594||42||Message in a Bottle
631|1437|49.9|18.2|A|||||28||The Thandol Span
632|1437|51.3|8|A|||631||28||The Thandol Span
633|1437|49.9|18.2|A|||632||28||The Thandol Span
634|1437|49.9|18.2|A|||633||28||Plea To The Alliance
635|||||||||30||Crystal in the Mountains
637|1417|44.3|92.9|A|||||25||Sully Balloo's Letter
638|1434|32.2|27.8|H|||||32||Trollbane
639|1417|73.8|33.8|H|||||32||Sigil of Strom
640|1417|73.8|33.8|H|||639||32||The Broken Sigil
641|1417|74.6|36.4|H|||640||32||Sigil of Thoradin
642|1417|62.5|33.8||||||30||The Princess Trapped
643|1417|73.8|33.8|H|||641||32||Sigil of Arathor
644|1417|73.8|33.8|H|||643||32||Sigil of Trollbane
645|1417|73.8|33.8|H|||644||32||Trol'kalar
646|1417|28.9|59.6|H|||645||32||Trol'kalar
647|1417|43.2|92.6|A|||||28||MacKreel's Moonshine
648|1446|60.2|64.6||||351||43||Rescue OOX-17/TN!
649|1454|59.4|36.8|H|||||42||Ripple Recovery
650|1454|59.4|36.8|H|||649||42||Ripple Recovery
651|1417|84.3|30.9||||642||30||Stones of Binding
652|1417|36.2|57.5||||651||30||Breaking the Keystone
653|1417|36.1|57.9|A|||652||30||Myzrael's Allies
654|1446|52.4|28.4|H|||379||38||Tanaris Field Sampling
655|1417|72.6|34|H|||||29||Hammerfall
656|1418|51.4|76.8||||692||30||Summoning the Princess
657|1417|60.2|53.8|A|||658||30||Hints of a New Plague?
658|1417|60.2|53.8|A|||659||30||Hints of a New Plague?
659|1424|50.3|59|A|||||30||Hints of a New Plague?
660|1417|60.2|53.8|A|||657||30||Hints of a New Plague?
661|1417|60.2|53.8|A|||660||30||Hints of a New Plague?
662|1417|32.6|81.4||||663||35||Deep Sea Salvage
663|1417|31.6|82.6||||||35||Land Ho!
664|1417|33.8|80.8||||||35||Drowned Sorrows
665|1417|33.8|80.6||||||35||Sunken Treasure
666|1417|33.8|80.4||||665||35||Sunken Treasure
667|1417|32.2|81.6||||670||35||Death From Below
668|1417|33.8|80.4||||666||35||Sunken Treasure
669|1417|32.2|81.4||||668||35||Sunken Treasure
670|1434|27.2|77||||669||35||Sunken Treasure
671|1417|74.6|36.4|H|||||30||Foul Magics
672|1417|74.6|36.4|H|||655||29||Raising Spirits
673|1417|74.6|36.4|H|||671||35||Foul Magics
674|1417|74.6|36.4|H|||672||29||Raising Spirits
675|1417|72.6|34|H|||674||29||Raising Spirits
676|1424|61.9|19.6|H|||||30||The Hammer May Fall
677|1417|74.2|33.9|H|||676||30||Call to Arms
678|1417|74.2|33.9|H|||677||30||Call to Arms
679|1417|74.2|33.9|H|||678||30||Call to Arms
680|1417|74|33.2|H|||678||30||The Real Threat
681|1417|45.9|47.5|A|||||30||Northfold Manor
682|1417|45.9|47.5|A|||681||30||Stromgarde Badges
683|1455|63.5|67.2|A|||637||25||Sara Balloo's Plea
684|1417|46|47.7|A|||||30||Wanted! Marez Cowl
685|1417|46|47.7|A|||||30||Wanted! Otto and Falconcrest
686|1455|39.4|55.8|A|||683||25||A King's Tribute
687|1455|50.8|5.6||||653 688||30||Theldurin the Lost
688|1417|36.1|57.9|H|||652||30||Myzrael's Allies
689|1455|38.6|87|A|||686||25||A King's Tribute
690|1453|50.6|87.6|A|||||30||Malin's Request
691|1417|46.2|47.8|A|||||30||Worth Its Weight in Gold
692|1418|51.4|76.9||||687||30||The Lost Fragments
693|1417|46.6|47|A|||691||30||Wand over Fist
694|1417|46.6|47|A|||693||30||Trelane's Defenses
695|1417|46.2|47.8|A|||694||30||An Apprentice's Enchantment
696|1417|46.6|47|A|||695||30||Attack on the Tower
697|1417|46.6|47|A|||696||30||Malin's Request
698|1435|44.8|57.2|H|||||35||Lack of Surplus
699|1435|81.4|80.8|H|||698||35||Lack of Surplus
700|1455|38.6|87|A|||689||25||A King's Tribute
701|1417|74.6|36.4|H|||675||29||Guile of the Raptor
702|1417|74.6|36.4|H|||701||29||Guile of the Raptor
703|1418|42.4|52.9||||||33||Barbecued Buzzard Wings
704|1432|65.9|65.6|A|||739||30|Dungeon|Agmond's Fate
705|1418|42.4|52.9||||||30||Pearl Diving
706|1418|53.8|43.4|A|||||40||Fiery Blaze Enchantments
707|1455|74.6|11.7|A|||||30||Ironband Wants You!
709|1418|51.4|76.9||||||30|Uldaman|Solution to Doom
710|1418|25.8|45||||||35||Study of the Elements: Rock
711|1418|25.8|45||||710||35||Study of the Elements: Rock
712|1418|25.8|45||||711||35||Study of the Elements: Rock
713|1418|26|44.9||||||35||Coolant Heads Prevail
714|1418|26|44.9||||713||35||Gyro... What?
715|1418|25.8|44.2||||714 712||35||Liquid Stone
716|1418|25.8|44.4||||712||35||Stone Is Better than Cloth
717|1418|61.8|54.2|A|||732||40||Tremors of the Earth
718|1418|53.8|43.3|A|||||35||Mirages
719|1418|53.4|43.2|A|||||35||A Dwarf and His Tools
720|1418|53|34.1|A|||||35||A Sign of Hope
721|1418|53.4|43.4|A|||720||35|Dungeon|A Sign of Hope
722|1418|37.9|10.5|A|||721||35|Dungeon|Amulet of Secrets
723|1418|37.9|10.5|A|||722||35||Prospect of Faith
724|1418|53.4|43.2|A|||723||35||Prospect of Faith
725|1455|77.5|11.8|A|||724||35||Passing Word of a Threat
726|1455|77.3|9.7|A|||725||35||Passing Word of a Threat
727|1418|51.4|76.9|A|||709||30||To Ironforge for Yagyin's Digest
728|1418|51.4|76.9|H|||709||30||To the Undercity for Yagyin's Digest
729|1439|37.4|41.8|A|||||15||The Absent Minded Prospector
730|1457|31.2|84.2|A|||||14||Trouble In Darkshore?
731|1439|35.7|83.7|A|||729||15||The Absent Minded Prospector
732|1418|61.8|54.2|A|||718||40||Tremors of the Earth
733|1418|53.8|43.3|A|||718||35||Scrounging
734|1418|25.8|45||||714 712||35||This Is Going to Be Hard
735|1455|50.8|5.6|A|||727||30||The Star, the Hand and the Heart
736|1458|53.7|54.5|H|||728||30||The Star, the Hand and the Heart
737|1455|50.8|5.6||||735 736||30||Forbidden Knowledge
738|1432|65.9|65.6|A|||||30||Find Agmond
739|1418|50.9|62.4|A|||738||30||Murdaloc
741|1439|37.4|41.8|A|||731||15||The Absent Minded Prospector
742|1456|41.4|54.2|H|||||20||The Ashenvale Hunt
743|1412|46.6|64.9|H|||||5||Dangers of the Windfury
744|1456|37.6|59.8|H|||||7||Preparation for Ceremony
745|1412|46.7|63.4|H|||||1||Sharing the Land
746|1412|46.7|63.4|H|||||6||Dwarven Digging
747|1412|44.5|77.5|H|||||1||The Hunt Begins
748|1412|47.5|63.6|H||6|||4||Poison Water
749|1412|52.4|63.6|H|||||5||The Ravaged Caravan
750|1412|44.5|77.5|H|||747||1||The Hunt Continues
751|1412|51.9|53.4|H|||749||5||The Ravaged Caravan
752|1412|43.9|76.6|H|||||1||A Humble Task
753|1412|48.7|80.8|H|||752||1||A Humble Task
754|1412|47.5|63.6|H||6|748||4||Winterhoof Cleansing
755|1412|43.9|76.7|H|||753||1||Rites of the Earthmother
756|1412|47.5|63.6|H||6|754||4||Thunderhorn Totem
757|1412|42.6|90|H|||755||1||Rite of Strength
758|1412|47.5|63.6|H||6|756||4||Thunderhorn Cleansing
759|1412|47.5|63.6|H||6|758||4||Wildmane Totem
760|1412|47.5|63.6|H||6|759||4||Wildmane Cleansing
761|1412|47.7|62.7|H|||||4||Swoop Hunting
762|1455|77.5|11.8|A|||726||35||An Ambassador of Evil
763|1412|43.9|76.7|H|||757||1||Rites of the Earthmother
764|1412|52.4|63.6|H|||751||5||The Venture Co.
765|1412|52.4|63.6|H|||751||5||Supervisor Fizsprocket
766|1412|46.2|60.7|H|||||5||Mazzranache
767|1412|46.7|63.4|H|||763||3||Rite of Vision
768|1456|44|44.6|H|||||4||Gathering Leather
769|1456|44|44.6|H|||768||4||Kodo Hide Bag
770||||H|||||6||The Demon Scarred Cloak
771|1412|46.9|61.2|H|||767||3||Rite of Vision
772|1412|46.9|61.2|H|||771||3||Rite of Vision
773|1412|34.4|43.2|H|||772||3||Rite of Wisdom
775|1412|58.3|30.7|H|||773||3||Journey into Thunder Bluff
776|1456|59.8|51.6|H|||775||3||Rites of the Earthmother
777|1418|25.8|44.4||||734||35||This Is Going to Be Hard
778|1418|25.8|45||||777||35||This Is Going to Be Hard
779|1418|81.5|49.9||||||40||Seal of the Earth
780|1412|44.5|77.5|H|||750||1||The Battleboars
781|1412|59.9|82.1|H|||||1||Attack on Camp Narache
782|1418|2.8|45.8|H|||||40||Broken Alliances
783|1429|48.1|42.9|A|||||1||A Threat Within
784|1411|52|43.4|H|||||3||Vanquish the Betrayers
786|1411|54.2|73.2|H|||785||5||Thwarting Kolkar Aggression
788|1411|42|68.4|H|||||1||Cutting Teeth
789|1411|42|68.4|H|||788||1||Sting of the Scorpid
790|1411|40.6|62.6|H|||||1||Sarkoth
791|1411|49.8|40.4|H|||||4||Carry Your Weight
792|1411|42.9|69.1|H|1 2 3 4 5 7 8 11||||2||Vile Familiars
793|1418|2.8|45.8|H|||782||40||Broken Alliances
794|1411|42.8|69|H|||792 1499||1||Burning Blade Medallion
795|1418|81.5|49.9||||||40||Seal of the Earth
804|1411|40.6|62.6|H|||790||1||Sarkoth
805|1411|42.8|69|H|||794||1||Report to Sen'jin Village
806|1411|52.2|43.2|H|||823||4||Dark Storms
808|1411|56|74.6|H|||805||4||Minshina's Skull
809|1454|49.6|50.4|H|||829||4||Ak'Zeloth
812|1411|41.5|18.6|H|||||7||Need for a Cure
813|1454|47|53.4|H|||||7||Finding the Antidote
815|1411|51.1|42.5|H|||||6||Break a Few Eggs
816|1411|43.1|30.2|H|||||8||Lost But Not Forgotten
817|1411|56|73.9|H|||||5||Practical Prey
818|1411|55.8|74.4|H|||||5||A Solvent Spirit
819|1413|37.9|16.1|H|||||11||Chen's Empty Keg
821|1413|62.3|38.4|H|||819||11||Chen's Empty Keg
822|1413|62.3|38.4|H|||821||11||Chen's Empty Keg
823|1411|56|74.6|H|||805||4||Report to Orgnil
824|1440|73.6|60|H|||1918||23||Je'neu of the Earthen Ring
825|1411|52|43.4|H|||784||3||From The Wreckage....
826|1411|56|74.6|H|||805||4||Zalazane
827|1411|56.4|20|H|||828||4||Skull Rock
828|1411|52.2|43.2|H|||806||4||Margoz
829|1411|56.4|20|H|||827||4||Neeru Fireblade
830||||H|||||1||The Admiral's Orders
831|1411|52|43.4|H|||830||1||The Admiral's Orders
832||||H|||||4||Burning Shadows
833|1412|57|34.6|H|||||7||A Sacred Burial
834|1411|46.4|23||||||7||Winds in the Desert
835|1411|46.4|23||||834||7||Securing the Lines
836|1425|49.4|37.6||||485||43||Rescue OOX-09/HL!
837|1411|52|43.4|H|||||6||Encroachment
838|1420|83.1|68.9|H|||5098||55|Scholomance|Scholomance
840|1411|50.8|43.5|H|||||10||Conscript of the Horde
841|1446|52.4|28.4|H|||379||38||Another Power Source?
842|1413|62.3|19.4|H|||||10||Crossroads Conscription
843|1413|46.1|76.4|H|||||17||Gann's Reclamation
844|1413|52.2|31|H|||||10||Plainstrider Menace
845|1413|52.2|31|H|||844||10||The Zhevra
846|1413|46.1|76.4|H|||843||17||Revenge of Gann
847|1417|72.6|34|H|||702||29||Guile of the Raptor
848|1413|51.4|30.2|H|||||10||Fungal Spores
849|1413|46.1|76.4|H|||846||17||Revenge of Gann
850|1413|45.3|28.4|H|||||11||Kolkar Leaders
851|1413|45.3|28.4|H|||850||11||Verog the Dervish
852|1413|45.3|28.4|H|||851||11||Hezrul Bloodmark
853|1413|51.4|30.1|H|||848||10||Apothecary Zamah
854|1413|44.8|58.6|H||6|||9||Journey to the Crossroads
855|1413|45.3|28.4|H|||||9||Centaur Bracers
857|1413|49|86.3|H|||||22||The Tear of the Moons
858|1413|56.5|7.5||||||13||Ignition
860|1456|61.5|80.9|H|||861||10||Sergra Darkthorn
861|1412|46.1|63.4|H|||||10||The Hunter's Way
862|1413|55.3|31.8|H|||||15||Dig Rat Stew
863|1413|56.5|7.5||||858||13||The Escape
864|1446|52.4|28.4|H|||654||38||Return to Apothecary Zinge
865|1413|62.4|37.6||||||13||Raptor Horns
866|1413|62.4|37.6||||||9||Root Samples
867|1413|51.6|30.9|H|||||12||Harpy Raiders
868|1413|51.1|29.6|H|||||17||Egg Hunt
869|1413|51.9|30.3|H|||||9||Raptor Thieves
870|1413|52.3|31.9|H|||||10||The Forgotten Pools
871|1413|51.5|30.9|H|||||9||Disrupt the Attacks
872|1413|51.5|30.9|H|||871||9||The Disruption Ends
873|1413|65.8|43.9|H|||874||10||Isha Awak
874|1413|44.9|59.1|H|||913||9||Mahren Skyseer
875|1413|51.6|30.9|H|||867||12||Harpy Lieutenants
876|1413|51.6|30.9|H|||875||12||Serena Bloodfeather
877|1413|52.3|31.9|H|||870||10||The Stagnant Oasis
878|1413|44.5|59.3|H|||||14||Tribes at War
879|1413|44.5|59.3|H|||5052||17||Betrayal from Within
880|1413|52.3|31.9|H|||877||10||Altered Beings
881|1413|52.2|31|H|||903||10||Echeyakee
882|1413|44.9|59.1|H|||3261||10||Ishamuhale
883|1413|47.6|51.6|H|||||10||Lakota'mani
884|1413|49.6|59.6|H|||||10||Owatanka
885|1413|44.8|78.8|H|||||10||Washte Pawne
886|1456|78.6|28.6|H|||||10||The Barrens Oases
887|1413|62.7|36.2||||||9||Southsea Freebooters
888|1413|62.7|36.2||||892||9||Stolen Booty
889|1413|44.5|59.3|H|||5052||14||Spirit of the Wind
890|1413|62.7|36.2||||887||9||The Missing Shipment
891|1413|62.3|39|H|||||13||The Guns of Northwatch
892|1413|63.4|38.5||||890||9||The Missing Shipment
893|1413|45.1|57.7|H|||||17||Weapons of Choice
894|1413|63|37.2||||||10||Samophlange
895|1413|62.6|37.5||||||11||WANTED: Baron Longshore
896|1413|63.4|38.5||||||13||Miner's Fortune
897||||H|||||10||The Harvester
898|1413|62|55|H|||||13||Free From the Hold
899|1413|52|31.6|H|||||14||Consumed by Hatred
900|1413|52.4|11.6||||894||10||Samophlange
901|1413|52.4|11.6||||900||10||Samophlange
902|1413|52.4|11.6||||901||10||Samophlange
903|1413|52.2|31|H|||845||10||Prowlers of the Barrens
905|1413|52.2|31|H|||881||10||The Angry Scytheclaws
906|1413|44.5|59.3|H|||879||17||Betrayal from Within
907|1413|44.9|59.1|H|||882||10||Enraged Thunder Lizards
908|1440|11.6|34.3|H|||||21|Blackfathom Deeps|Amongst the Ruins
909|||||||||||Baron Aquanis
913|1413|44.9|59.1|H|||907||10||Cry of the Thunderhawk
914|1456|75.6|31.2|H|||1490||10|Wailing Caverns|Leaders of the Fang
916|1438|57.8|41.6|A|||||3||Webwood Venom
917|1438|57.8|41.6|A|||916||1||Webwood Egg
918|1438|60.8|68.4|A|||997||4||Timberling Seeds
919|1438|60.8|68.4|A|||997||4||Timberling Sprouts
920|1438|57.8|41.6|A|||917||1||Tenaron's Summons
921|1438|59|39.4|A|||920||1||Crown of the Earth
922|1438|60.8|68.4|A|||918||4||Rellian Greenspyre
923|1457|38.2|21.6|A|||922||4||Tumors
924|1413|62.4|20|H|||809||9||The Demon Seed
926|1413|62.4|20|H|||||9||Flawed Power Stone
928|1438|59|39.4|A|||921||1||Crown of the Earth
929|1438|56.2|61.7|A|||928||1||Crown of the Earth
930|1438|42.6|76.1|A|||||4||The Glowing Fruit
931|1438|34.7|28.8|A|||||4||The Shimmering Frond
932|1438|55.4|56.8|A|||||4||Twisted Hatred
933|1438|56.2|61.7|A|||929||1||Crown of the Earth
934||||A|||933||1||Crown of the Earth
935|1438|56.2|61.7|A|||7383||1||Crown of the Earth
936|1454|54.2|68.4|H|||||47||Assisting Arch Druid Runetotem
937|1438|38.2|34.4|A|||||6||The Enchanted Glade
938|1438|31.4|31.6|A|||||7||Mist
939||||A|||4906||49||Flute of Xavaric
940|1438|38.2|34.4|A|||98398||6||Teldrassil
941|1438|60.8|68.4|A|||927||9||Planting the Heart
942|1457|31.2|84.2|A|||741||15||The Absent Minded Prospector
943|1437|10.8|60.4|A|||942||15||The Absent Minded Prospector
944|1439|43.5|76.3|A|||948||12||The Master's Glaive
945|1439|38.6|87.3|A|||||10||Therylune's Escape
947|1439|37.3|43.6|A|||||12||Cave Mushrooms
948|1439|37.3|43.7|A|||947||12||Onu
949|1439|38.6|86.2|A|||944||12||The Twilight Camp
950|1439|38.7|86.1|A|||949||12||Return to Onu
951|1439|43.5|76.3|A|||950||12||Mathystra Relics
952|1457|34.8|8.8|A|||940||6||Grove of the Ancients
953|1439|40.3|59.7|A|||||9||The Fall of Ameth'Aran
954|1439|37.4|40.2|A|||||7||Bashal'Aran
955|1439|44.2|36.3|A|||954||7||Bashal'Aran
956|1439|44.2|36.3|A|||955||7||Bashal'Aran
957|1439|44.2|36.3|A|||956||7||Bashal'Aran
958|1439|37.4|40.2|A|||||9||Tools of the Highborne
959|1413|63.1|37.6||||||14||Trouble at the Docks
962|1456|23.6|21.4|H|||||14|Wailing Caverns|Serpentbloom
963|1439|35.8|43.7|A|||||11||For Love Eternal
964|1422|26.7|56.3|H|||838||55||Skeletal Fragments
965|1439|39|43.6|A|||||13||The Tower of Althalaxx
966|1439|55|24.9|A|||965||13||The Tower of Althalaxx
967|1439|55|24.9|A|||966||13||The Tower of Althalaxx
968||||A|||||10||The Powers Below
969|1452|61.8|38.2||||||55||Luck Be With You
970|1440|26.2|38.7|A|||967||13||The Tower of Althalaxx
971|1455|50.8|5.6|A|||968||10|Blackfathom Deeps|Knowledge in the Deeps
973|1440|26.2|38.6|A|||970||13||The Tower of Althalaxx
974|1449|30.8|50.4||||||51||Finding the Source
975|1452|61.8|38.2||||969||55||Cache of Mau'ari
976|1440|26.2|38.9|A|||973||19||Supplies to Auberdine
977|1452|60.8|37.6||||3783||52||Are We There, Yeti?
978|1438|55.5|92.1|A|||3661||52||Moontouched Wildkin
979|1438|55.5|92.1|A|||978||52||Find Ranshalla
980|1449|30.8|50.4||||974||51||The New Springs
981|1439|55|24.9|A|||1143||13||The Tower of Althalaxx
982|1439|38.1|41.2|A|||||13||Deep Ocean, Vast Sea
983|1439|37|44|A|||||7||Buzzbox 827
984|1439|39.4|43.5|A|||||10||How Big a Threat?
985|1439|39.4|43.5|A|||984||10||How Big a Threat?
986|1439|39.4|43.5|A|||985||10||A Lost Master
990|1439|39.3|43.5|A|||994 995|1|15||Trek to Ashenvale
991|1440|36.6|49.6|A|||||18||Raene's Cleansing
992|1446|50.2|27.5||||||38||Gadgetzan Water Survey
993|1439|39.4|43.5|A|||986||10||A Lost Master
994|1439|45|85.4|A|||993||10||Escape Through Force
996|1448|57.5|20||||||48||Corrupted Windblossom
997|1438|56|57.8|A|||||4||Denalan's Earth
998|1448|55.8|7||||||48||Corrupted Windblossom
1000|1456|41.4|54.2|H|||||54||The New Frontier
1001|1439|36.7|46.3|A|||983||7||Buzzbox 411
1002|1439|42|28.7|A|||1001||7||Buzzbox 323
1003|1439|51.3|24.6|A|||1002||7||Buzzbox 525
1004|1458|68.8|48.4|H|||||54||The New Frontier
1007|1440|14.8|31.3|A|||||19||The Ancient Statuette
1008|1440|34.7|48.9|A|||||14||The Zoram Strand
1009|1440|14.8|31.3|A|||1007||20||Ruuzel
1010|1440|26.4|38.6|A|||||20||Bathran's Hair
1011|1440|85.3|44.7|A|||||24||Forsaken Diseases
1012|1440|85.3|44.7|A|||1011||24||Insane Druids
1013|1458|54|54.6|H|||||16|Shadowfang Keep|The Book of Ur
1014|1421|44.2|39.8|H|||||18|Shadowfang Keep|Arugal Must Die
1015|1453|62.1|72.9|A|||||54||The New Frontier
1016|1440|49.8|67.2|A|||||20||Elemental Bracers
1017|1440|49.8|67.2|A|||1016||20||Mage Summoner
1018|1454|46.6|64.6|H|||||54||The New Frontier
1019|1455|56.7|49.5|A|||||54||The New Frontier
1020|1440|26.4|38.6|A|||1010||20||Orendil's Cure
1021|1440|21.7|53.4|A|||||26||Vile Satyr! Dryads in Danger!
1022|1440|22.2|53|A|||||25||The Howling Vale
1023|1440|20.2|42.2|A|||991||18||Raene's Cleansing
1024|1440|36.6|49.6|A|||1023||18||Raene's Cleansing
1025|1440|36.6|49.6|A|||1023||18||An Aggressive Defense
1026|1440|53.5|46.3|A|||1024||18||Raene's Cleansing
1027|1440|53.5|46.3|A|||1026||18||Raene's Cleansing
1028|1440|53.5|46.3|A|||1027||18||Raene's Cleansing
1029|1440|53.5|46.3|A|||1055||18||Raene's Cleansing
1030|1440|36.6|49.6|A|||1029||18||Raene's Cleansing
1031|1440|78.3|44.8|A|||1021||26||The Branch of Cenarius
1032|1440|21.8|53.2|A|||1031||26||Satyr Slaying!
1033|1440|37.3|51.8|A|||1020||20||Elune's Tear
1034|1440|37.3|51.8|A|||1033||20||The Ruins of Stardust
1035|1440|37.3|51.8|A|||1034||20||Fallen Sky Lake
1036|1434|27.4|69.4||||||55||Avast Ye, Scallywag
1037|1440|22.2|53|A|||1022||25||Velinde Starsong
1038|1457|61.8|39.4|A|||1037||25||Velinde's Effects
1039|1457|61.8|39.4|A|||1038||25||The Barrens Port
1040|1413|63.4|38.5|A|||1039||25||Passage to Booty Bay
1041|1434|27.4|74.1|A|||1040||25||The Caravan Road
1042|1431|72.6|46.9|A|||1041||25||The Carevin Family
1043|1431|75.3|49.2|A|||1042||25||The Scythe of Elune
1044|1431|75.3|49.2|A|||1043||25||Answered Questions
1045|1440|50.8|75|A|||1030||18||Raene's Cleansing
1046|1440|50.8|75|A|||1045||18||Raene's Cleansing
1047|1457|48.9|41.5|A|||||54||The New Frontier
1048|1458|56.3|92.2|H|||||33|Scarlet Monastery|Into The Scarlet Monastery
1049|1456|34.6|47.2|||2 6 8|||28|Scarlet Monastery|Compendium of the Fallen
1050|1455|75|12.5|A|||||28|Scarlet Monastery|Mythology of the Titans
1051||||H|||||25|Scarlet Monastery|Vorrel's Revenge
1052|1443|66.5|7.9|A|||261||34||Down the Scarlet Path
1053|1424|51.5|58.4|A|||1052||34|Scarlet Monastery|In the Name of the Light
1054|1440|36.6|49.6|A|||||18||Culling the Threat
1055|1440|56.4|49.2|A|||1028||18||Raene's Cleansing
1056|1440|35.6|49.2|A|||||18||Journey to Stonetalon Peak
1057|1442|37.1|8.1|A|||||20||Reclaiming the Charred Vale
1058|1442|74.5|97.8|H|||||20||Jin'Zil's Forest Magic
1059|1442|37.1|8.1|A|||1057||20||Reclaiming the Charred Vale
1060|1413|51.6|30.9|H|||876||15||Letter to Jin'Zil
1061|1454|39|38|H|||||13||The Spirits of Stonetalon
1062|1413|35.3|27.8|H|||||13||Goblin Invaders
1063|1413|35.3|27.8|H|||1062||13||The Elder Crone
1064|1456|69.8|30.9|H|||1063||13||Forsaken Aid
1065|1456|22.9|20.9|H|||1064||13||Journey to Tarren Mill
1066|1424|61.4|19.2|H|||1065||13||Blood of Innocents
1067|1424|61.4|19.2|H|||1066||13||Return to Thunder Bluff
1068|1413|35.3|27.8|H|||1062||13||Shredding Machines
1069|1413|62.4|37.3||||||15||Deepmoss Spider Eggs
1070|1440|34.9|49.8|A|||||17||On Guard in Stonetalon
1071|1442|59.6|67|A|||1085||17||A Gnome's Respite
1072|1442|59.6|67|A|||1071||17||An Old Colleague
1073|1455|71.9|51.9|A|||1072||17||Ineptitude + Chemicals = Fun
1074|1455|71.9|51.9|A|||1073||17||Ineptitude + Chemicals = Fun
1075|1442|59.6|67|A|||1071||17||A Scroll from Mauren
1076|1453|53|86.6|A|||1075||17||Devils in Westfall
1077|1453|53|86.6|A|||1076||17||Special Delivery for Gaxim
1078|1453|53|86.6|A|||||17||Retrieval for Mauren
1079|1442|59.6|67|A|||1074 1077||17||Covert Ops - Alpha
1080|1442|59.6|67|A|||1074 1077 1079||17||Covert Ops - Beta
1081|1440|34.8|49.8|A|||1082||17||Reception from Tyrande
1082|1442|59.9|66.8|A|||1083 1084||17||Update for Sentinel Thenysil
1083|1442|59.9|66.8|A|||1091||20||Enraged Spirits
1084|1442|59.9|66.8|A|||1091||22||Wounded Ancients
1085|1442|59.9|66.8|A|||||17||On Guard in Stonetalon
1086|1456|22.9|20.9|H|||1067||13||The Flying Machine Airport
1087|1442|45.9|60.4|H|||||20||Cenarius' Legacy
1088|1442|45.9|60.4|H|||1087||20||Ordanus
1089|1442|45.9|60.4|H|||1088||20||The Den
1090|1442|71.8|60||||||17||Gerenzo's Orders
1091|1442|59.6|67|A|||1079 1080||17||Kaela's Update
1092|1442|71.8|60||||1090||17||Gerenzo's Orders
1093|1442|59|62.5||||||16||Super Reaper 6000
1094|1442|59|62.5||||1093||16||Further Instructions
1095|1413|63|37.2||||1094||16||Further Instructions
1096|1442|59|62.5||||1095||16||Gerenzo Wrenchwhistle
1097|1429|41.7|65.6|A|||||9||Elmore's Task
1098|1421|43.4|40.8|H|||||18|Shadowfang Keep|Deathstalkers in Shadowfang
1100|1441|30|24|A|||||29|Razorfen Kraul|Lonebrow's Journal
1101|1444|89.6|46.6|A|||1100||29|Razorfen Kraul|The Crone of the Kraul
1102|1456|36.2|59.8|H|||||29|Razorfen Kraul|A Vengeful Fate
1104|1441|78.1|77.1||||||28||Salt Flat Venom
1105|1441|78.1|77.1||||||28||Hardened Shells
1106|1441|78.1|77.1||||1105 1104||26||Martek the Exiled
1107|1441|78.1|77.1||||1105||28||Encrusted Tail Fins
1108|1418|42.2|52.7||||1106||28||Indurium
1109|1458|49|69.8|H|||||30|Razorfen Kraul|Going, Going, Guano!
1110|1441|77.8|77.2||||||28||Rocket Car Parts
1111|1441|77.8|77.2||||||30||Wharfmaster Dizzywig
1112|1413|63.4|38.5||||1111||30||Parts for Kravel
1113|1458|48.8|69.3|H|||1109||30|Scarlet Monastery|Hearts of Zeal
1114|1441|77.8|77.2||||1112||30||Delivery to the Gnomes
1115|1441|77.8|77.2||||1114||30||The Rumormonger
1116|1434|27|77.2||||1115||30||Dream Dust in the Swamp
1117|1434|27|77.2||||1116||30||Rumors for Kravel
1118|1441|77.8|77.2||||1117||35||Back to Booty Bay
1119|1434|27.1|77.2||||1118||35||Zanzil's Mixture and a Fool's Stout
1120|1441|77.8|77.2||||1119||35||Get the Gnomes Drunk
1121|1441|77.8|77.2||||1119||35||Get the Goblins Drunk
1122|1441|77.8|77.2||||1120 1121|1|35||Report Back to Fizzlebub
1123|1456|78.4|28.4|H|||1000 1004 1018|1|54||Rabine Saturna
1124|1450|51.7|45.1||||1123 6762||54||Wasteland
1125|1451|81.8|18.8||||1124||54||The Spirits of Southwind
1126|1451|81.8|18.8||||1125||54||Hive in the Tower
1130|1413|44.8|59|H|||||20||Melor Sends Word
1131|1456|61.5|80.9|H|||||20||Steelsnap
1132|1437|9.9|57.9|A|||||18||Fiora Longears
1133|1445|66.4|45.2|A|||||18||Journey to Astranaar
1134|1440|34.7|48.9|A|||1008||18||Pridewings of Stonetalon
1135|1445|66.5|45.2|A|||||25||Highperch Venom
1136|1456|61.5|80.9|H|||1131||26||Frostmaw
1137|1418|42.2|52.7||||1108||28||News for Fizzle
1138|1439|36.1|44.9|A|||||15||Fruit of the Sea
1139|1455|77.3|9.7|A|||762||35|Uldaman|The Lost Tablets of Will
1140|1440|26.2|38.6|A|||973||13||The Tower of Althalaxx
1141|1439|36.1|44.9|A|||||10||The Family and the Fishing Pole
1142|1413|42.9|90.2|A|||||25|Razorfen Kraul|Mortality Wanes
1143|1439|55|24.9|A|||1167||13||The Tower of Althalaxx
1144|||||||||22|Razorfen Kraul|Willix the Importer
1145|1413|51.1|29.6|H|||||29||The Swarm Grows
1146|1454|75|34.2|H|||1145||29||The Swarm Grows
1147|1441|67.6|63.9|H|||1146||29||The Swarm Grows
1148|1441|70.2|87|H|||||28||Parts of the Swarm
1149|1441|53.9|41.5|H|||||25||Test of Faith
1150|1441|53.9|41.5|H|||1149||25||Test of Endurance
1151|1441|53.9|41.5|H|||1150||25||Test of Strength
1152|1441|53.9|41.5|H|||1151||25||Test of Lore
1153|1413|45.1|57.7|H|||893||25||A New Ore Sample
1154|1442|78.8|45.7|H|||1152||25||Test of Lore
1159|1442|78.8|45.7|H|||6627||25||Test of Lore
1160|1458|57.8|65.4|H|||1159||28|Scarlet Monastery|Test of Lore
1164|1458|64.8|49.6|H|||||27||To Steal From Thieves
1166|1445|36.2|31.4|H|||||38||Overlord Mok'Morokk's Concern
1167|1440|26.2|38.6|A|||1140||13||The Tower of Althalaxx
1168|1445|37.2|31.4|H|||||38||Army of the Black Dragon
1169|1445|37|33|H|||||38||Identifying the Brood
1170|1445|37|33|H|||1169||38||The Brood of Onyxia
1171|1445|36.2|31.4|H|||1170||38||The Brood of Onyxia
1172|1445|37|33|H|||1171||38||The Brood of Onyxia
1173|1445|36.2|31.4|H|||1172||38||Challenge Overlord Mok'Morokk
1175|1441|81.6|77.9||||||28||A Bump in the Road
1176|1441|80.2|75.9||||||29||Load Lightening
1177|1445|35.2|38.3||||||32||Hungry!
1178|1441|80.2|75.9||||1176||29||Goblin Sponsorship
1179|1455|72.4|93.6|A|||||28||The Brassbolts Brothers
1180|1413|62.7|36.2||||1178||29||Goblin Sponsorship
1181|1434|26.3|73.6||||1180||29||Goblin Sponsorship
1182|1434|27.2|76.9||||1181||29||Goblin Sponsorship
1183|1434|27.2|76.9||||1182||29||Goblin Sponsorship
1184|1413|51|29.6|H|||1148||28||Parts of the Swarm
1185|1450|47.7|39.5||||6845||54||Under the Chitin Was...
1186|1441|80.2|75.9||||1183||29||The Eighteenth Pilot
1187|1441|80.3|76.1||||1186||29||Razzeric's Tweaking
1188|1441|80.3|76.1||||1187||29||Safety First
1189|1446|50.9|27||||1188||29||Safety First
1190|1441|80.2|75.9||||1137||29||Keeping Pace
1192|1441|80|75.8||||1194||29||Indurium Ore
1194|1441|77.2|77.4||||1190||29||Rizzle's Schematics
1195|1456|55|51.3|H|||||20||The Sacred Flame
1196|1456|55|51.3|H|||1195||20||The Sacred Flame
1197|1441|46.1|51.7|H|||1196||20||The Sacred Flame
1198|1457|55.4|25|A|||||18|Blackfathom Deeps|In Search of Thaelrid
1199|1457|55.2|24|A|||||20|Blackfathom Deeps|Twilight Falls
1200||||A|||||18|Blackfathom Deeps|Blackfathom Villainy
1201|1445|35.2|30.6|H|||||30||Theramore Spies
1202|1445|35.2|30.6|H|||1201||30||The Theramore Docks
1203|1445|55.4|26.2||||1206||30||Jarl Needs a Blade
1204|1445|66.4|45.4|A|||||33||Mudrock Soup and Bugs
1205|1456|61.5|80.9|H|||||35||Deadmire
1206|1445|55.4|26.2||||1218||30||Jarl Needs Eyes
1218|1445|55.4|26.2||||||30||Soothing Spices
1219|1445|55.4|26|A|||||30||The Orc Report
1220|1445|65.1|47.1|A|||1219||30||Captain Vimes
1221|1413|62.4|37.6||||||20|Razorfen Kraul|Blueleaf Tubers
1222|1445|46.9|17.5|A|||||30||Stinky's Escape
1238|1445|55.4|26|H|||||30||The Lost Report
1239|1445|55.4|26|H|||1238||30||The Severed Head
1240|1445|35.2|30.6|H|||1239||30||The Troll Witchdoctor
1241|1453|80.3|44.1|A|||1274||28||The Missing Diplomat
1242|1453|76.3|85.1|A|||1241||28||The Missing Diplomat
1243|1453|66|74.1|A|||1242||28||The Missing Diplomat
1244|1431|74.5|41|A|||1243||28||The Missing Diplomat
1245|1431|74.3|40.4|A|||1244||28||The Missing Diplomat
1246|1453|66|74.1|A|||1245||28||The Missing Diplomat
1247|1453|74.3|59.2|A|||1447||28||The Missing Diplomat
1248|1453|66|74.1|A|||1247||28||The Missing Diplomat
1249|1437|10.6|60.7|A|||1248||28||The Missing Diplomat
1250|1437|10.6|60.3|A|||1249||28||The Missing Diplomat
1251|1445|29.6|48.5|H|||||30||The Black Shield
1252|1445|29.8|48.2|A|||||30||Lieutenant Paval Reethe
1253|1445|29.6|48.5|A|||||30||The Black Shield
1258|1445|66.4|45.4|A|||1204||33||... and Bugs
1259|1445|68.2|48.6|A|||1252||30||Lieutenant Paval Reethe
1260|1453|51.8|93.7|A|||||33||Morgan Stern
1261|1434|32.2|27.7|H|||1240||30||Marg Speaks
1262|1445|35.2|30.6|H|||1261||30||Report to Zor
1264|1437|10.6|60.7|A|||1250||28||The Missing Diplomat
1265|1445|68|48.6|A|||1264||28||The Missing Diplomat
1266|1445|59.7|41.2|A|||1265||28||The Missing Diplomat
1267|1445|45.2|24.2|A|||1324||28||The Missing Diplomat
1268|1445|29.7|47.7|H|||||30||Suspicious Hoofprints
1269|1445|29.8|48.2|H|||||30||Lieutenant Paval Reethe
1270|1445|46.9|17.5|H|||||30||Stinky's Escape
1271|1453|51.8|93.7|A|||1258 1222||30||Feast at the Blue Recluse
1273|1445|40.8|36.6|H|||1269||30||Questioning Reethe
1274|1453|49.6|44.5|A|||||28||The Missing Diplomat
1275|1439|38.3|43|A|||||18|Blackfathom Deeps|Researching the Corruption
1276|1445|36.4|31.8|H|||1273||30||The Black Shield
1282|1445|66|46|A|||||30||They Call Him Smiling Jim
1284|1445|29.7|47.7|A|||||30||Suspicious Hoofprints
1285|1445|68|48.1|A|||1259||30||Daelin's Men
1286|1445|68.2|48.6|A|||1285||30||The Deserters
1287|1445|36|54.2|A|||1286||30||The Deserters
1301|1453|51.1|95.5|A|||||30||James Hyal
1302|1437|10.8|60.4|A|||||30||James Hyal
1319|1445|68.2|48.6|A|||1253||30||The Black Shield
1320|1445|64.6|50.4|A|||1319||30||The Black Shield
1321|1445|36.4|31.8|H|||1251||30||The Black Shield
1322|1445|36.4|30.8|H|||1321||30||The Black Shield
1323|1445|36.4|30.8|H|||1322||30||The Black Shield
1324|1445|45.2|24.6|A|||1266||28||The Missing Diplomat
1338|1432|24.7|18.3|A|||||9||Stormpike's Order
1339|1432|33.3|49.2|A|||||9||Mountaineer Stormpike's Task
1358|1458|50|68.4|H|||1359||10||Sample for Helbrim
1359|1421|43.4|40.8|H|||3221||10||Zinge's Delivery
1360|1455|74.2|9.4|A|||||33|Uldaman|Reclaimed Treasures
1361|1424|63.2|20.7|H|||||30||Regthar Deathgate
1362|1413|45.2|28.4|H|||||30||The Kolkar of Desolace
1363|1453|51.8|74.3|A|||||37||Mazen's Behest
1364|1453|51.4|73.8|A|||1363||37||Mazen's Behest
1365|1443|56.2|59.4|H|||1362||30||Khan Dez'hepah
1366|1443|56.2|59.4|H|||1365||30||Centaur Bounty
1367|1443|56.2|59.6|H|||||30||Magram Alliance
1368|1443|56.2|59.6|H|||||30||Gelkis Alliance
1369|1443|74.8|68||||1386 1367||30||Broken Tears
1370|1443|36.2|79.2||||1384||30||Stealing Supplies
1371|1443|74.8|68||||1369||30||Gizmo for Warug
1372|1431|87.6|35.6|H|||||37||Nothing But The Truth
1373|1443|36.2|79.2||||1370||30||Ongeku
1374|1443|36.2|79.2||||1373||30||Khan Jehn
1380|1443|36.2|79.2||||1374||30||Khan Hratha
1381|1443|75|68.2||||1375||30||Khan Hratha
1382|1443|66.7|11|A|||||30||Strange Alliance
1383|1431|87.4|35.4|H|||1372||37||Nothing But The Truth
1384|1443|36.2|79.2|A|||1382||30||Raid on the Kolkar
1385|1443|66.7|11|A|||||30||Brutal Politics
1386|1443|74.8|68|A|||1385||30||Assault on the Kolkar
1387|1443|66.7|10.9|A|||||30||Centaur Bounty
1388|1431|87.4|35.4|H|||1383||37||Nothing But The Truth
1389|1435|26|31.4||||||30||Draenethyst Crystals
1391|1431|87.6|35.6|H|||1388||37||Nothing But The Truth
1392|||||||||29||Noboru the Cudgel
1393|1435|65.4|18.1||||||30||Galen's Escape
1394|1458|57.8|65.4|H|||6628||25||Final Passage
1395|1431|75.8|46.2|A|||||40||Supplies for Nethergarde
1396|1435|26.8|59.8|A|||||30||Encroaching Wildlife
1398|1435|26.8|59.8|A|||1421||30||Driftwood
1418|1435|47.8|55.2|H|||||30||Neeka Bloodscar
1419|1418|6.4|47|H|||||30||Coyote Thieves
1420|1418|6.5|47.2|H|||||30||Report to Helgrum
1421|1435|26.8|59.8|A|||1396||30||The Lost Caravan
1422|1435|81.3|81|H|||699||35||Threat From the Sea
1423||||A|||||30||The Lost Supplies
1424|1435|48|54.8|H|||||38||Pool of Tears
1425|1435|26.8|59.8|A|||1398||30||Deliver the Shipment
1426|1435|83.8|80.4|H|||1422||35||Threat From the Sea
1427|1435|83.8|80.4|H|||1426||35||Threat From the Sea
1428|1435|83.8|80.4|H|||1427||35||Continued Threat
1429|1435|48|54.8|H|||1424||38||The Atal'ai Exile
1430|1435|44.8|57.2|H|||||35||Fresh Meat
1431|1454|49.8|47.8|H|||||30||Alliance Relations
1432|1454|22.4|52.8|H|||1431||30||Alliance Relations
1433|1443|52.6|54.2|H|||1432||30||Alliance Relations
1434|1443|52.6|54.2|H|||1432||25||Befouled by Satyr
1435|1443|52.2|53.4|H|||1433||25||The Burning of Spirits
1436|1443|52.6|54.2|H|||1434 1435||30||Alliance Relations
1437|1443|66.4|11.8|A|||||30||Vahlarriel's Search
1438|1443|66.4|11.8|A|||1465||30||Vahlarriel's Search
1439|1443|54.8|26.2|A|||1438||30||Search for Tyranis
1440|1443|54.8|26.2|A|||1439||30||Return to Vahlarriel
1442|1439|37.4|40.2|A|2|1 3|1653||20|Dungeon|Seeking the Kor Gem
1444|1425|33.6|75.2|H|||1429||38||Return to Fel'Zerul
1445|1435|48|54.8|H|||1444||38|The Temple of Atal'hakkar|The Temple of Atal'Hakkar
1446|1425|33.6|75.2||||||38|The Temple of Atal'hakkar|Jammal'an the Prophet
1447|1453|74.3|59.2|A|||1246||28||The Missing Diplomat
1448|1453|69.5|40.4|A|||||38||In Search of The Temple
1449|1453|69.5|40.4|A|||1448||38||To The Hinterlands
1450|1425|11.8|46.8|A|||1449||38||Gryphon Master Talonaxe
1451|1425|9.8|44.5|A|||1450||38||Rhapsody Shindigger
1452|1425|26.8|48.4|A|||1451||38||Rhapsody's Kalimdor Kocktail
1453|1455|68.1|17.5|A|||||30||Reclaimers' Business in Desolace
1454|1443|66.2|9.6|A|||||30||The Karnitol Shipwreck
1455|1443|36.1|30.4|A|||1454||30||The Karnitol Shipwreck
1456|1443|66.2|9.6|A|||1455||30||The Karnitol Shipwreck
1457|1443|66.2|9.6|A|||1456||30||The Karnitol Shipwreck
1458|1443|66.2|9.6|A|||||30||Reagents for Reclaimers Inc.
1459|1443|66.2|9.6|A|||1458||30||Reagents for Reclaimers Inc.
1465|1443|56.6|17.8|A|||1437||30||Vahlarriel's Search
1466|1443|66.2|9.6|A|||1459||30||Reagents for Reclaimers Inc.
1467|1443|66.2|9.6|A|||1466||30||Reagents for Reclaimers Inc.
1468|1453|56.3|54|A|||||10||Children's Week
1469|1425|26.8|48.4|A|||1452||38||Rhapsody's Tale
1470|1420|31|66.4|H|9|5|||1||Piercing the Veil
1471|1458|85|25.6|H|9|2 5|1473||10||The Binding
1472|1458|85|25.6|H|9|2 5 6 8|||20||Devourer of Souls
1473|1458|85|25.6|H|9|2 5|||10||Creature of the Void
1474|1458|85|25.6|H|9||1476||20||The Binding
1475|1453|69.4|40.5|A|||1469||38|The Temple of Atal'hakkar|Into The Temple of Atal'Hakkar
1476|1458|85|14.8|H|9|2 5 6 8|||20||Hearts of the Pure
1477|1453|48.7|87.6|A|||||40||Vital Supplies
1478|1420|61.6|52.6|H|9|2 5 6 8|||10||Halgar's Summons
1480||||H|||||25||The Corrupter
1481|1443|52.2|53.4|H|||1480||25||The Corrupter
1482|1443|52.2|53.4|H|||1481||25||The Corrupter
1483|1413|63|37.2||||||16||Ziz Fizziks
1484|1443|52.2|53.4|H|||1482||25||The Corrupter
1485|1411|42.6|69|H|9||||1||Vile Familiars
1486|1414|51.9|55.4||||||13|Wailing Caverns|Deviate Hides
1487|1414|51.9|55.5||||||15|Wailing Caverns|Deviate Eradication
1488|1443|52.6|54.2|H|||1484||25||The Corrupter
1489|1413|52.3|31.9|H|||880||10|Wailing Caverns|Hamuul Runetotem
1490|1456|78.3|28.5|H|||1489||10|Wailing Caverns|Nara Wildmane
1491|1413|62.4|37.6||||865||13|Wailing Caverns|Smart Drinks
1492|1413|51.4|30.1|H|||||9||Wharfmaster Dizzywig
1498|1413|61.4|21.1|H|1||1505||10||Path of Defense
1499|1411|42.6|69|H|9||1485||1||Vile Familiars
1501|1454|48.2|45.6|H|9|2 5 8|||10||Creature of the Void
1502|1413|61.4|21.1|H|1||1498||10||Thun'grim Firegaze
1503|1413|57.2|30.3|H|1||1502||10||Forged Steel
1504|1454|48.2|45.6|H|9|2 5 8|1501||10||The Binding
1505|1411|54.2|42.5|H|1||||10||Veteran Uzzek
1506|1411|54.2|41.2|H|9|2 5 8|||10||Gan'rul's Summons
1507|1454|48.2|45.3|H|9|2 5 6 8|||20||Devourer of Souls
1508|1454|47.2|46.6|H|9|2 5 6 8|||20||Blind Cazul
1509|1454|37|59.6|H|9|2 5 6 8|1508||20||News of Dogran
1510|1413|51.8|30.2|H|9|2 5 6 8|1509||20||News of Dogran
1511|1442|73.2|95|H|9|2 5 6 8|1510||20||Ken'zigla's Draught
1512|1413|43.2|47.8|H|9|2 5 6 8|1515||20||Love's Gift
1513|1454|48.2|45.6|H|9||1512||20||The Binding
1514|1448|55.2|23.5||||||48||Corrupted Windblossom
1515|1413|44.6|59.2|H|9|2 5 6 8|1511||20||Dogran's Captivity
1516|1411|42.4|69|H|7||||4||Call of Earth
1517|1411|42.4|69|H|7||1516||4||Call of Earth
1518|1411|44|76|H|7||1517||4||Call of Earth
1519|1412|44.4|76.8|H|7||||4||Call of Earth
1520|1412|44.4|76.8|H|7||1519||4||Call of Earth
1521|1412|51.9|80.3|H|7||1520||4||Call of Earth
1522|1454|37.8|37.4|H|7|2 6 8 96|||10||Call of Fire
1523|1456|25.2|21|H|7|2 6 8 96|||10||Call of Fire
1524|1413|55.8|20|H|7|2 6 8 96|||10||Call of Fire
1525|1411|38.6|58.8|H|7|2 6 8 96|1524||10||Call of Fire
1526|1411|38.6|58.8|H|7|2 6 8 96|1525||10||Call of Fire
1527|1411|38.9|58.2|H|7|2 6 8 96|1526||10||Call of Fire
1528|1454|38|37.7|H|7|2 6 8 96|||20||Call of Water
1529|1456|25.2|20.5|H|7|2 6 8 96|||20||Call of Water
1530|1413|65.8|43.8|H|7|2 6 8 96|||20||Call of Water
1531|1454|37.8|37.4|H|7|2 6 8 96|||30||Call of Air
1532|1456|25.2|21|H|7|2 6 8 96|||30||Call of Air
1534|1413|43.4|77.4|H|7|2 6 8 96|1536||20||Call of Water
1535|1413|43.4|77.4|H|7|2 6 8 96|1530||20||Call of Water
1536|1413|43.4|77.4|H|7|2 6 8 96|1535||20||Call of Water
1559|1418|42.4|52.9||||705||30||Flash Bomb Recipe
1560|1446|32|74.1||||||40||Tooga's Quest
1578|1455|48.5|43|A|||||1||Supplying the Front
1579|1439|37|44|A|||||10||Gaffer Jacks
1580|1439|37|44|A|||1579||10||Electropellers
1581|1438|56|57.8|A|||||4||Elixirs for the Bladeleafs
1582|1457|64.4|22.2|A|||||8||Moonglow Vest
1598|1429|49.9|42.6|A|9||||1||The Stolen Tome
1599|1426|28.6|66.1|A|9||||1||Beginnings
1618|1455|48.6|43|A|||||1||Gearing Redridge
1638|1429|41|65.8|A|1||||10||A Warrior's Training
1639|1453|77.1|53.3|A|1||1638||10||Bartleby the Drunk
1640|1453|76.8|52.5|A|1||1639||10||Beat Bartleby
1642|1453|50.5|47.5|A|2|1|1641||12||The Tome of Divinity
1643|1453|50.5|47.5|A|2|1|1642||12||The Tome of Divinity
1644|1453|63.8|72.2|A|2|1|1643||12||The Tome of Divinity
1646||||A|2|3|1645||12||The Tome of Divinity
1647|1455|27.4|12|A|2|3|1646||12||The Tome of Divinity
1648|1455|25.8|67.2|A|2|3|1647||12||The Tome of Divinity
1649|1453|50.5|47.5|A|2|1 3|1793 1794|1|20||The Tome of Valor
1650|1453|50.5|47.5|A|2|1 3|1649||20||The Tome of Valor
1651|1436|42.4|88.4|A|2|1 3|1650||20||The Tome of Valor
1652|1436|41.9|88.8|A|2|1 3|1651||20||The Tome of Valor
1653|1453|50.5|47.5|A|2|1 3|1652||20|Dungeon|The Test of Righteousness
1654|1426|52.6|36.8|A|2|1 3|1653||20|Dungeon|The Test of Righteousness
1655|1432|36|45|A|2|1 3|||20||Bailor's Ore Shipment
1656|1412|39.2|81.3|H|||||1||A Task Unfinished
1657|1420|55.6|69.9|H|||||25||Stinking Up Southshore
1658|1424|50|57.2|A|||||25||Crashing the Wickerman Festival
1661|1453|50.5|47.5|A|2|1 3|4485 4486|1|40||The Tome of Nobility
1665|1453|76.8|52.5|A|1||1640||10||Bartleby's Mug
1666|1453|77.1|53.3|A|1||1665||10||Marshal Haggard
1667|1429|84.6|69.4|A|1||1666||10||Dead-tooth Jack
1678|1455|70.6|90.4|A|1||1679||10||Vejrek
1679|1426|47.2|52.6|A|1||||10||Muren Stormpike
1680|1455|70.6|90.4|A|1||1678||10||Tormus Deepforge
1681|1455|49|42.6|A|1||||10||Ironband's Compound
1682|1455|49|42.6|A|1||1681||10||Grey Iron Weapons
1683|1457|57.3|34.6|A|1||||10||Vorlus Vilehoof
1684|1439|39|43.4|A|1||||10||Elanaria
1685|1429|44.4|66.2|A|9|1 7|||10||Gakin's Summons
1686|1457|57.8|34.4|A|1||1683||10||The Shade of Elura
1688|1453|39.2|85.2|A|9|1 7|||10||Surena Caledon
1689|1453|39.2|85.2|A|9|1 7|1688||10||The Binding
1690|1446|52.5|28.5||||||40||Wastewander Justice
1691|1446|52.5|28.5||||1690||40||More Wastewander Justice
1692|1457|57.4|34.8|A|1||1686||10||Smith Mathiel
1693|1457|59.2|45.4|A|1||1692||10||Weapons of Elunite
1698|1457|58.6|35.5|A|1||||20||Yorus Barleybrew
1699|1433|21.5|44.7|A|1||||20||The Rethban Gauntlet
1700|1453|64.6|37.2|A|1|1|1701||20||Grimand Elmore
1701|1453|64.6|37.2|A|1||1702||20||Fire Hardened Mail
1702|1433|21.5|44.7|A|1||1699||20||The Shieldsmith
1703|1453|64.6|37.2|A|1|4|1701||20||Mathiel
1704|1453|64.6|37.2|A|1|3 7|1701||20||Klockmort Spannerspan
1705|1453|59.7|33.8|A|1||||20||Burning Blood
1706|1453|59.7|33.8|A|1||1705||20||Grimand's Armor
1707|1446|52.4|28.4||||||40||Water Pouch Bounty
1708|1455|68.2|46.2|A|1||||20||Iron Coral
1709|1455|68.2|46.2|A|1||1708||20||Klockmort's Creation
1710|1457|59.2|45.4|A|1||||20||Sunscorched Shells
1711|1457|59.2|45.4|A|1||1710||20||Mathiel's Armor
1712|1416|80.4|66.8||1||||30||Cyclonian
1713|1416|80.4|66.8||1||1712||30||The Summoning
1714|1416|80.4|66.8||1||||30||Essence of the Exile
1715|1455|47.6|9.6|A|9|1 7|||10||The Slaughtered Lamb
1716|1453|39.2|85.2|A|9|1 7|||20||Devourer of Souls
1717|1455|47.6|9.6|A|9|1 7|||20||Gakin's Summons
1718|1413|26.7|45.4||1||||30||The Islander
1719|1413|68.6|49||1||1718||30||The Affray
1738|1413|49.2|57|A|9|1 7|||20||Heartswood
1739|1453|39.2|85.2|A|9|1 7|1738||20||The Binding
1740|1413|49.2|57.2||9||||20|Shadowfang Keep|The Orb of Soran'ruk
1758|1411|33.3|73.6|A|9||||30||Tome of the Cabal
1778|1455|34.8|78.7|A|2|3|1648||12||The Tome of Divinity
1779|1455|27.4|12|A|2|3|1778||12||The Tome of Divinity
1780|1453|63.8|72.2|A|2|1|1644||12||The Tome of Divinity
1781|1453|50.5|47.5|A|2|1|1780||12||The Tome of Divinity
1782|1453|64.6|37.2|A|1||1701||20||Furen's Armor
1783|1455|23.6|8.6|A|2|3|1779||12||The Tome of Divinity
1784|1426|78.2|58|A|2|3|1783||12||The Tome of Divinity
1785|1455|23.6|8.6|A|2|3|1784||12||The Tome of Divinity
1786|1453|49.5|44.9|A|2|1|1781||12||The Tome of Divinity
1787|1429|72.6|51.6|A|2|1|1786||12||The Tome of Divinity
1788|1453|49.5|44.9|A|2|1|1787||12||The Tome of Divinity
1789|1455|27.4|12|A|2|3|||12||The Symbol of Life
1790|1453|50.5|47.5|A|2|1|||12||The Symbol of Life
1791|1413|68.6|49||1||1719||30||The Windwatcher
1792|1416|80.5|66.9||1||1713||30||Whirlwind Weapon
1795|1413|62.6|35.4||9||1804 1805||30||The Binding
1796|1413|62.4|35.4||9||||31||Components for the Enchanted Gold Bloodrobe
1798|1453|39.2|85.2|A|9||||30||Seeking Strahad
1799|1413|62.4|35.4||9||||35||Fragments of the Orb of Orahil
1801|1411|33.3|73.6|H|9|2 5 6 8|||30||Tome of the Cabal
1802|1455|74.2|9.4|A|9||1758||30||Tome of the Cabal
1803|1458|75.9|37.9|H|9|2 5 6 8|1801||30||Tome of the Cabal
1804|1455|74.2|9.4|A|9||1802||30||Tome of the Cabal
1805|1458|75.9|37.9|H|9|2 5 6 8|1803||30||Tome of the Cabal
1806|1426|52.6|36.8|A|2|1 3|1654||20||The Test of Righteousness
1818|1420|61.8|52.5|H|1||||10||Speak with Dillinger
1819|1420|58.2|51.5|H|1||||10||Ulag the Cleaver
1820|1420|58.2|51.5|H|1||1819||10||Speak with Coleman
1821|1420|61.7|52.3|H|1||||10||Agamand Heirlooms
1822|1420|61.7|52.3|H|1||1821||10||Heirloom Weapon
1823|1454|80.2|32.4|H|1||||20||Speak with Ruga
1824|1413|44.7|59.4|H|1||||20||Trial at the Field of Giants
1825|1413|44.7|59.4|H|1||1824||20||Speak with Thun'grim
1838|1413|57.2|30.3|H|1||1825||20||Brutal Armor
1839|1413|57.2|30.2|H|1||1838||20||Ula'elek and the Brutal Gauntlets
1840|1413|57.2|30.2|H|1||1838||20||Orm Stonehoof and the Brutal Helm
1841|1413|57.2|30.2|H|1||1838||20||Velora Nitely and the Brutal Legguards
1842|1411|56.2|74.4|H|1||||20||Satyr Hooves
1843|1411|56.2|74.4|H|1||1842||20||Brutal Gauntlets
1844|1456|39|55.8|H|1||||20||Chimaeric Horn
1845|1456|39|55.8|H|1||1844||20||Brutal Helm
1846|1458|62.4|39.2|H|1||||20||Dragonmaw Shinbones
1847|1458|62.4|39.2|H|1||1846||20||Brutal Legguards
1848|1413|57.2|30.3|H|1||1838||20||Brutal Hauberk
1858|1454|42.7|53.5|H|4|2 8|1963||10||The Shattered Hand
1859|1411|52|43.7|H|4|2|||10||Therzok
1860|1429|43.3|66.2|A|8||||10||Speak with Jennea
1861|1453|49.5|85.8|A|8||||10||Mirror Lake
1878|1446|52.4|28.4||||1707||40||Water Pouch Bounty
1879|1426|47.4|52|A|8||||10||Speak with Bink
1880|1455|27.3|8.3|A|8||||10||Mage-tastic Gizmonitor
1881|1420|61.8|52.4|H|8|5 8|||10||Speak with Anastasia
1882|1458|85|10.2|H|8|5 8|||10||The Balnir Farmstead
1883|1454|39|86|H|8|5 8|||10||Speak with Un'thuwa
1884|1411|56.2|75|H|8|5 8|||10||Ju-Ju Heaps
1885|1420|61.6|52|H|4|5|||10||Mennet Carkad
1886|1458|83.2|69|H|4|5|||10||The Deathstalkers
1898|1458|83.2|69|H|4|5|1886||10||The Deathstalkers
1899|1458|54.6|75.6|H|4|5|1898||10||The Deathstalkers
1918|1440|50.8|71.6|H|||25||23||The Befouled Element
1919|1429|43.3|66.3|A|8|1 7|||15||Report to Jennea
1920|1453|49.5|85.8|A|8|1 7|||15||Investigate the Blue Recluse
1921|1453|49.5|85.8|A|8|1 7|1920||15||Gathering Materials
1938|1453|48.7|87.6|A|8||||26||Ur's Treatise on Shadow Magic
1939|1455|27|8.2|A|8|1 7|||26||High Sorcerer Andromath
1940|1453|48.7|87.6|A|8|1 7|1938||26||Pristine Spider Silk
1941|1453|52|83.6|A|8|1 7|1921||15||Manaweave Robe
1942|1453|52|83.6|A|8||1940||26||Astral Knot Garment
1943|1458|85|10.2|H|8|5 8|||26||Speak with Deino
1944|1454|38.6|86|H|8|5 8|||26||Waters of Xavian
1945|1454|38.6|86|H|8|5 8|1944||26||Laughing Sisters
1946|1413|52.2|31.6|H|8|5 8|1945||26||Nether-lace Garment
1947|1454|38.4|86||8||||30||Journey to the Marsh
1948|1445|46|57||8||1951||30||Items of Power
1949|1445|46|57||8||||30||Hidden Secrets
1950|1441|78.2|75.8||8||1949||30||Get the Scoop
1951|1441|78.3|75.7||8||1950||30|Scarlet Monastery|Rituals of Power
1952|1445|46|57||8||1948||30||Mage's Wand
1953|1454|38.4|86||8||||35||Return to the Marsh
1954|1445|46|57||8||||35||The Infernal Orb
1955|1445|46|57||8||1954||35||The Exorcism
1956|1445|46|57||8||1955||35|Uldaman|Power in Uldaman
1957|1445|46|57||8||1956||35||Mana Surges
1958|1445|46|57||8||1957||35||Celestial Power
1959|1454|39|86|H|8||||15||Report to Anastasia
1960|1458|85|10.2|H|8||||15||Investigate the Alchemist Shop
1961|1458|85|10.2|H|8||1960||15||Gathering Materials
1962|1458|70.2|30.2|H|8||1961||15||Spellfire Robes
1963|1454|42.7|53.5|H|4|2 8|||10||The Shattered Hand
1978|1458|83.2|69|H|4|5|1899||10||The Deathstalkers
1998|1458|83.6|67.6|H|4|5|||16||Fenwick Thatros
1999|1458|83.2|69|H|4|5|1998||16||Tools of the Trade
2038|1432|63.6|47.8|A|||||12||Bingles' Missing Supplies
2039|1455|69.4|50.6|A|||||12||Find Bingles
2040|1453|62.8|34.8|A|||||15|Deadmines|Underground Assault
2041|1455|69.4|50.8|A|||||15||Speak with Shoni
2078|1439|56.7|13.5|A|||2098||14||Gyromast's Revenge
2098|1439|56.7|13.5|A|||||14||Gyromast's Retrieval
2118|1439|38.8|43.4|A|||||10||Plagued Lands
2138|1439|38.8|43.4|A|||2118||10||Cleansing of the Infected
2139|1439|38.8|43.4|A|||2138||10||Tharnariun's Hope
2158|1429|45.6|47.8|A|||||1||Rest and Relaxation
2159|1438|61.2|47.6|A|||||1||Dolanaar Delivery
2160|1426|33.8|72.2|A|||||1||Supplies to Tannok
2161|1411|52|68.2|H|||||1||A Peon's Burden
2178|1439|37.7|40.7|A|||||9||Easy Strider Living
2198||||A|||||37|Uldaman|The Shattered Necklace
2199|1455|36.4|3.6|A|||2198||37|Uldaman|Lore for a Price
2200|1455|36.4|3.6|A|||2199||37|Uldaman|Back to Uldaman
2201||||A|||2200||37|Uldaman|Find the Gems
2202|1418|2.6|46|H|||2258||36|Uldaman|Uldaman Reagent Run
2203|1418|2.6|46|H|||2202||40||Badlands Reagent Run II
2204||||A|||2201||37|Uldaman|Restoring the Necklace
2205|1429|43.9|65.9|A|4||||10||Seek out SI: 7
2206|1453|78.3|70.7|A|4||||10||Snatch and Grab
2218|1426|47.6|52.6|A|4||||10||Road to Salvation
2238|1455|51.6|14.8|A|4||||10||Simple Subterfugin'
2239|1426|25.2|44.4|A|4||2238||10||Onin's Report
2240||||A|||||35|Uldaman|The Hidden Chamber
2241|1438|56.4|60.1|A|4||||10||The Apple Falls
2242|1457|37|21.9|A|4||||10||Destiny Calls
2258|1418|2.6|46|H|||||36||Badlands Reagent Run
2259|1438|56.4|60.1|A|4||2241||16||Erion Shadewhisper
2260|1457|34.6|25.6|A|4||||16||Erion's Behest
2278|||||||||40|Uldaman|The Platinum Discs
2279||||A|||2278||40|Uldaman|The Platinum Discs
2280||||H|||2278||40|Uldaman|The Platinum Discs
2281|1453|78.8|70.8|A|4||||16||Redridge Rendezvous
2282|1433|23|52|A|4||2281||16||Alther's Mill
2283|1454|59.4|36.8|H|||||37|Uldaman|Necklace Recovery
2284|1454|59.4|36.8|H|||2283||37|Uldaman|Necklace Recovery, Take 2
2298|1455|51.6|14.8|A|4||||16||Kingly Shakedown
2299|1426|47.6|52.6|A|4||2218||16||To Hulfdan!
2300|1429|43.8|65.8|A|4||||16||SI:7
2318||||H|||2284||37|Uldaman|Translating the Journal
2338|1418|2.6|46|H|||2318||37|Uldaman|Translating the Journal
2339|1418|2.6|46|H|||2338||37|Uldaman|Find the Gems and Power Source
2340|1418|2.6|46|H|||2339||37|Uldaman|Deliver the Gems
2341|1454|59.4|36.8|H|||2340||37|Uldaman|Necklace Recovery, Take 3
2342|1458|62.3|48.6|H|||||33|Uldaman|Reclaimed Treasures
2359|1436|68.5|70.2|A|4||2360||20||Klaven's Tower
2360|1453|78.3|70.7|A|4||||20||Mathias and the Defias
2361|1455|36.4|3.6|A|||2204||37|Uldaman|Restoring the Necklace
2378|1458|83.2|69|H|4||||16||Find the Shattered Hand
2379|1454|43|53.4|H|4||2378 2380|1|16||Zando'zan
2380|1411|52|43.7|H|4||||16||To Orgrimmar!
2381|1413|63|36.4|H|4||2382||16||Plundering the Plunderers
2382|1454|42.8|53|H|4||2379||16||Wrenix of Ratchet
2383|1411|42|68.4|H|1|2|788||1||Simple Parchment
2398|1455|74.6|11.7|A|||||35|Uldaman|The Lost Dwarves
2399|1438|60.8|68.5|A|||931||4||The Sprouted Fronds
2418|1418|42.4|52.9||||||30|Uldaman|Power Stones
2438|1438|55.4|56.8|A|||||1||The Emerald Dreamcatcher
2439|1455|69.9|18.6|A|||2279||40|Uldaman|The Platinum Discs
2440|1456|34.6|47.2|H|||2280||40|Uldaman|The Platinum Discs
2458|1454|43|53.4|H|4||2460||20||Deep Cover
2459|1438|55.4|56.8|A|||2438||1||Ferocitas the Dream Eater
2460|1454|43|53.4|H|4||2378 2380|1|20||The Shattered Salute
2478|1413|55.4|5.6|H|4||2458||20||Mission: Possible But Not Probable
2479|1454|43|53.4|H|4||2478||20||Hinott's Assistance
2480|1424|61.6|19.2|H|4||2479||20||Hinott's Assistance
2498|1457|38.4|21.6|A|||923||4||Return to Denalan
2499|1438|60.8|68.4|A|||2498||4||Oakenscowl
2500|1432|37.1|49.4|A|||||36||Badlands Reagent Run
2501|1432|37.1|49.4|A|||17||40||Badlands Reagent Run II
2518|1457|36.4|86|A|||||5||Tears of the Moon
2519|1457|29|45.4|A|||||5||The Temple of the Moon
2520|1457|36.4|86|A|||2518||5||Sathrah's Sacrifice
2523|1448|48.3|75.6||||||48||Corrupted Songflower
2541|1438|45|61.4|A|||||3||The Sleeping Druid
2561|1438|44.9|61.6|A|||2541||3||Druid of the Claw
2581|1419|50.6|14.2||||||45||Snickerfang Jowls
2582|1419|50.6|14.2||||2581||45||Rage of Ages
2583|1419|50.6|14.2||||||45||A Boar's Vitality
2584|1419|50.6|14.2||||2583||45||Spirit of the Boar
2585|1419|50.6|14.2||||||45||The Decisive Striker
2586|1419|50.6|14.2||||2585||45||Salt of the Scorpok
2601|1419|50.6|14.3||||||45||The Basilisk's Bite
2602|1419|50.6|14.3||||2601||45||Infallible Mind
2603|1419|50.6|14.3||||||45||Vulture's Vigor
2604|1419|50.6|14.3||||2603||45||Spiritual Domination
2605|1446|51.8|28.6||||||44||The Thirsty Goblin
2606|1446|51.8|28.6||||2605||44||In Good Taste
2607|1453|78.3|70.7|A|4||2359||20||The Touch of Zanzil
2608|1453|80.1|69.9|A|4||2607||20||The Touch of Zanzil
2609|1453|80.1|69.9|A|4||2608||20||The Touch of Zanzil
2621|1435|34.3|66.2|H|||2784||45||The Disgraced One
2622|1435|47.8|55|H|||2621||45||The Missing Orders
2623|1435|45|57.2|H|||2622||45||The Swamp Talker
2641|1446|51.1|26.9||||2606||44||Sprinkle's Secret Ingredient
2661|1446|51|26.8||||2641||44||Delivery for Marin
2662|1446|51.8|28.6||||2661||44||Noggenfogger Elixir
2681|1435|34.3|66.2||||2801||45||The Stones That Bind Us
2701|1435|33.5|66||||2702||45||Heroes of Old
2702|1435|34.3|66.2||||2681||45||Heroes of Old
2721|1435|34.3|66.2||||2701||45||Kirith
2742|1425|30.6|47|H|||||42||Rin'ji is Trapped!
2743|1419|68.4|31.2||||2721||45||The Cover of Darkness
2744|1435|34.3|66.2||||2743||45||The Demon Hunter
2745|1453|66|74.1|A|||350||16||Infiltrating the Castle
2746|1453|73.2|35.7|A|||2745||16||Items of Some Consequence
2747|1446|52.2|26.8||||2741||42||An Extraordinary Egg
2748|1446|52.2|26.8||||2741||42||A Fine Egg
2749|1446|52.2|26.8||||2741||42||An Ordinary Egg
2750|1446|52.2|26.8||||2741||42||A Bad Egg
2751|1454|79.4|22.4|H|||||32||Barbaric Battlements
2752|1454|79.4|22.4|H|||2751||32||On Iron Pauldrons
2753|1454|79.4|22.4|H|||2752||32||Trampled Under Foot
2754|1454|79.4|22.4|H|||2753||32||Horns of Frenzy
2755|1454|79.4|22.4|H|||2754||32||Joys of Omosh
2756|1454|80.6|23.2|H|||||40||The Old Ways
2757|1454|80.4|23.2|H|||2756||40||Booty Bay or Bust!
2758|1453|63|36.4|A|||||40||The Origins of Smithing
2759|1453|63|36.4|A|||2758||40||In Search of Galvan
2760|1434|28.8|75.4||||2757 2759||40||The Mithril Order
2761|1434|50.6|20.4||||2760||40||Smelt On, Smelt Off
2762|1434|50.6|20.4||||2760||40||The Great Silver Deceiver
2763|1434|50.6|20.4||||2760||40||The Art of the Imbue
2764|1434|50.6|20.4||||2761 2762 2763||40||Galvan's Finest Pupil
2765|1434|50.6|20.4||||2761 2762 2763||40||Expert Blacksmith!
2766|||||||||40||Find OOX-22/FE!
2767|1444|53.4|55.6||||2766||40||Rescue OOX-22/FE!
2768|1446|52.5|28.5||||||40|Zul'Farrak|Divino-matic Rod
2769|1455|68.2|46.2|A|||||40|Zul'Farrak|The Brassbolts Brothers
2770|1441|78|77||||||40|Zul'Farrak|Gahz'rilla
2771|1446|51.4|28.7||||2764||40||A Good Head On Your Shoulders
2772|1446|51.4|28.7||||2764||40||The World At Your Feet
2773|1446|51.4|28.7||||2764||40||The Mithril Kid
2781|1446|51.9|27||||||39||WANTED: Caliph Scorpidsting
2782|1425|86.3|59.1|H|||2742||42||Rin'ji's Secret
2783|1419|67.6|19.2|A|||||50||Petty Squabbles
2784|1435|34.3|66.2|H|||||45||Fall From Grace
2801|1435|34.3|66.2||||||45||A Tale of Sorrow
2821|1444|30.6|42.7|A|||||40||The Mark of Quality
2822|1444|74.4|42.8|H|||||40||The Mark of Quality
2841|1454|75.8|25.2|H|||||25|Gnomeregan|Rig Wars
2842|1454|75.6|25.2|H|||||20|Gnomeregan|Chief Engineer Scooty
2843|1434|27.6|77.4|H|||2842||20|Gnomeregan|Gnomer-gooooone!
2844|1444|42.4|22|A|||||44||The Giant Guardian
2845|1444|38.2|10.3|A|||2844||44||Wandering Shay
2846|1445|46|57||||||40|Zul'Farrak|Tiara of the Deep
2847|1444|30.6|42.7|A|||||30||Wild Leather Armor
2848|1444|30.6|42.7|A|||2847||30||Wild Leather Shoulders
2849|1444|30.6|42.7|A|||2847||30||Wild Leather Vest
2850|1444|30.6|42.7|A|||2847||30||Wild Leather Helmet
2851|1444|30.6|42.7|A|||2847||30||Wild Leather Boots
2852|1444|30.6|42.7|A|||2847||30||Wild Leather Leggings
2853|1444|30.6|42.7|A|||2848 2849 2850 2851 2852||30||Master of the Wild Leather
2854|1444|74.4|42.9|H|||||30||Wild Leather Armor
2855|1444|74.4|42.9|H|||2854||30||Wild Leather Shoulders
2856|1444|74.4|42.9|H|||2854||30||Wild Leather Vest
2857|1444|74.4|42.9|H|||2854||30||Wild Leather Helmet
2858|1444|74.4|42.9|H|||2854||30||Wild Leather Boots
2859|1444|74.4|42.9|H|||2854||30||Wild Leather Leggings
2860|1444|74.4|42.9|H|||2855 2856 2857 2858 2859||30||Master of the Wild Leather
2861|1456|25.7|14.2||||||40|Zul'Farrak|Tabetha's Task
2862|1444|74.8|42.6|H|||||39||War on the Woodpaw
2863|1444|74.8|42.6|H|||2862||39||Alpha Strike
2864|1434|27|77.2||||||40|Dungeon|Tran'rek
2865|1446|51.6|26.8||||||40|Zul'Farrak|Scarab Shells
2866|1444|30.2|46|A|||||40||The Ruins of Solarsal
2867|1444|26.3|52.3|A|||2866||40||Return to Feathermoon Stronghold
2869|1444|30.4|46.2|A|||3130||40||Against the Hatecrest
2870|1444|30.4|46.2|A|||2869||40||Against Lord Shalzaru
2871|1444|30.4|46.2|A|||2870||40||Delivering the Relic
2872|1434|27.8|77||||||40||Stoley's Debt
2873|1446|67.1|24||||||40||Stoley's Shipment
2874|1446|67.1|24||||2873||40||Deliver to MacKinley
2875|1446|51.9|27||||||40||WANTED: Andre Firebeard
2876|||||||||40||Ship Schedules
2877|1425|14.8|44.6|A|||||40||Skulk Rock Clean-up
2878|1448|63.3|22.6||||||48||Corrupted Songflower
2879|1444|31.8|45.4|A|||2943||42||The Stave of Equinex
2880|1425|14.8|44.6|A|||||40||Troll Necklace Bounty
2882|1446|55.4|92.2||||||40||Cuergo's Gold
2902|1444|74.8|42.6|H|||2863||39||Woodpaw Investigation
2903|1444|71.6|55.9|H|||2902||39||The Battle Plans
2904|||||||||20|Gnomeregan|A Fine Mess
2922|1455|70.4|49.4|A|||||20|Gnomeregan|Save Techbot's Brain!
2923|1453|51.6|48.6|A|||||20|Gnomeregan|Tinkmaster Overspark
2924|1455|68.2|46.2|A|||||24|Gnomeregan|Essential Artificials
2925|1457|59.2|45.2|A|||||24|Gnomeregan|Klockmort's Essentials
2926|1426|45.8|49.2|A|||||20|Gnomeregan|Gnogaine
2927|1455|69.6|50.6|A|||||20|Gnomeregan|The Day After
2928|1453|62.8|34.8|A|||||20|Gnomeregan|Gyrodrillmatic Excavationators
2929|1455|69.2|49.2|A|||||25|Gnomeregan|The Grand Betrayal
2930|1455|70.2|48.4|A|||||25|Gnomeregan|Data Rescue
2931|1442|59.6|67|A|||||25|Gnomeregan|Castpipe's Task
2932|1434|32.2|27.8|H|||||35||Grim Message
2933|1425|23.6|58.7|H|||||40||Venom Bottles
2934|1424|61.4|19.2|H|||2933||40||Undamaged Venom Sac
2935|1424|61.4|19.2|H|||2934||40||Consult Master Gadrin
2936|1411|56|74.6|H|||2935||40|Zul'Farrak|The Spider God
2937|1411|56|74.6|H|||2936||40||Summoning Shadra
2938|1424|61.4|19.2|H|||2937||40||Venom to the Undercity
2939|1444|31.8|45.5|A|||||42||In Search of Knowledge
2940|1438|55.2|91.4|A|||2939||42||Feralas: A History
2941|1438|55.4|92.2|A|||2940||42||The Borrower
2942|1444|38.9|13.2|A|||2879||42||The Morrow Stone
2943|1438|55.4|92.2|A|||2944||42||Return to Troyas
2944|1446|52.2|26.8|A|||2941||42||The Super Snapper FX
2945|||||||||28|Gnomeregan|Grime-Encrusted Ring
2946|1455|77.2|11.8|A|||2963||45|Uldaman|Seeing What Happens
2947||||A|||2945||28|Gnomeregan|Return of the Ring
2948|1455|36.2|3.8|A|||2947||28|Gnomeregan|Gnome Improvement
2949||||H|||2945||28|Gnomeregan|Return of the Ring
2950|1454|75.8|25.2|H|||2949||28|Gnomeregan|Nogg's Ring Redo
2951|||||||||25|Gnomeregan|The Sparklematic 5200!
2952|||||||2951||25|Gnomeregan|The Sparklematic 5200!
2953|||||||2952||25|Gnomeregan|More Sparklematic Action
2954|1446|37.7|81.5||||2946 2966||45|Uldaman|The Stone Watcher
2962|1426|45.8|49.2|A|||2926||20|Gnomeregan|The Only Cure is More Green Glow
2963|1455|69.8|18.4|A|||2439||45|Uldaman|Portents of Uldum
2964|1455|77.2|11.8|A|||2977||45|Uldaman|A Future Task
2965|1456|34.6|47.2|H|||2440||45|Uldaman|Portents of Uldum
2966|1456|75.6|31.2|H|||2965||45|Uldaman|Seeing What Happens
2967|1446|37.7|81.5|H|||2954||45|Uldaman|Return to Thunder Bluff
2968|1456|75.4|31.4|H|||2967||45|Uldaman|A Future Task
2969|1444|65.8|45.6|A|||||38||Freedom for All Creatures
2970|1444|65.8|45.6|A|||2969||38||Doling Justice
2972|1444|65.8|45.6|A|||2970||38||Doling Justice
2973|1444|76|42.8|H|||||38||A New Cloak's Sheen
2974|1444|76|42.8|H|||2973||38||A Grim Discovery
2975|1444|74.2|44.6|H|||||38||The Ogres of Feralas
2976|1444|76|42.8|H|||2974||37||A Grim Discovery
2977|1446|37.7|81.5|A|||2954||45|Uldaman|Return to Ironforge
2978|1444|75.2|28.7|H|||||38||The Gordunni Scroll
2979|1444|74.2|44.6|H|||2978||38||Dark Ceremony
2980|1444|74.2|44.6|H|||2975||38||The Ogres of Feralas
2981|1454|75|34.2|H|||||38||A Threat in Feralas
2982|1444|31.8|45.6|A|||||39||The High Wilderness
2983|1411|54.4|42.6|H|7|2 6 8 96|||10||Call of Fire
2984|1412|47.4|62.6|H|7|2 6 8 96|||10||Call of Fire
2985|1411|54.4|42.6|H|7|2 6 8 96|||20||Call of Water
2986|1412|47.4|62.6|H|7|2 6 8 96|||20||Call of Water
2987|1444|75.6|44.2|H|||||38||Gordunni Cobalt
2988|1425|9.8|44.5|A|||||40||Witherbark Cages
2989|1425|9.8|44.5|A|||2988||40||The Altar of Zul
2990|1425|9.8|44.5|A|||2989||40||Thadius Grimshade
2991|1419|67|19.4|A|||2990||40|Zul'Farrak|Nekrum's Medallion
2992|1419|67|19.4|A|||2991||40||The Divination
2993|1419|67|19.4|A|||2992||40||Return to the Hinterlands
2994|1425|9.8|44.5|A|||2993||40||Saving Sharpbeak
2995|1458|73.3|32.4|H|||||42||Lines of Communication
2996|1454|48.2|45.6|H|9|2 5 6 8|||30||Seeking Strahad
2997|1426|47.6|52|A|2|3|||12||The Tome of Divinity
2998|1429|41|66|A|2|1|||12||The Tome of Divinity
2999|1455|23.4|6.2|A|2|3|||12||The Tome of Divinity
3000|1453|48.6|50|A|2|3|||12||The Tome of Divinity
3001|1458|85|25.6|H|9|2 5 6 8|||30||Seeking Strahad
3002|1444|74.2|44.6|H|||2979||38||The Gordunni Orb
3022|1446|52.2|26.8|A|||||42||Handle With Care
3042|1446|51.4|28.8||||||40|Zul'Farrak|Troll Temper
3062|1444|76|43.8|H|||||45||Dark Heart
3063|1444|76|43.8|H|||||45||Vengeance on the Northspring
3065|1411|42|68.4|H|1|8|788||1||Simple Tablet
3082|1411|42|68.4|H|3|8|788||1||Etched Tablet
3083|1411|42|68.4|H|4|8|788||1||Encrypted Tablet
3084|1411|42|68.4|H|7|8|788||1||Rune-Inscribed Tablet
3085|1411|42|68.4|H|5|8|788||1||Hallowed Tablet
3086|1411|42|68.4|H|8|8|788||1||Glyphic Tablet
3087|1411|42|68.4|H|3|2|788||1||Etched Parchment
3088|1411|42|68.4|H|4|2|788||1||Encrypted Parchment
3089|1411|42|68.4|H|7|2|788||1||Rune-Inscribed Parchment
3090|1411|42.1|68.3|H|9|2|788||1||Tainted Parchment
3091|1412|44.5|77.5|H|1|6|747||1||Simple Note
3092|1412|44.5|77.5|H|3|6|747||1||Etched Note
3093|1412|44.5|77.5|H|7|6|747||1||Rune-Inscribed Note
3094|1412|44.5|77.5|H|11|6|747||1||Verdant Note
3095|1420|30.8|66.2|H|1|5|364||1||Simple Scroll
3096|1420|30.8|66.2|H|4|5|364||1||Encrypted Scroll
3097|1420|30.8|66.2|H|5|5|364||1||Hallowed Scroll
3098|1420|30.8|66.2|H|8|5|364||1||Glyphic Scroll
3099|1420|30.8|66.2|H|9|5|364||1||Tainted Scroll
3100|1429|48.8|41.6|A|1|1|7||1||Simple Letter
3101|1429|48.9|41.6|A|2|1|7||1||Consecrated Letter
3102|1429|48.9|41.6|A|4|1|7||1||Encrypted Letter
3103|1429|48.9|41.6|A|5|1|7||1||Hallowed Letter
3104|1429|48.9|41.6|A|8|1|7||1||Glyphic Letter
3105|1429|48.8|41.6|A|9|1|7||1||Tainted Letter
3106|1426|29.9|71.2|A|1|3|179||1||Simple Rune
3107|1426|29.9|71.2|A|2|3|179||1||Consecrated Rune
3108|1426|29.9|71.2|A|3|3|179||1||Etched Rune
3109|1426|29.9|71.2|A|4|3|179||1||Encrypted Rune
3110|1426|29.9|71.2|A|5|3|179||1||Hallowed Rune
3112|1426|29.9|71.2|A|1|7|179||1||Simple Memorandum
3113|1426|29.9|71.2|A|4|7|179||1||Encrypted Memorandum
3114|1426|29.9|71.2|A|8|7|179||1||Glyphic Memorandum
3115|1426|29.9|71.2|A|9|7|179||1||Tainted Memorandum
3116|1438|58.6|44.2|A|1|4|456||1||Simple Sigil
3117|1438|58.6|44.2|A|3|4|456||1||Etched Sigil
3118|1438|58.6|44.2|A|4|4|456||1||Encrypted Sigil
3119|1438|58.6|44.2|A|5|4|456||1||Hallowed Sigil
3120|1438|58.6|44.2|A|11|4|456||1||Verdant Sigil
3121|1444|74.4|43.4|H|||||40||A Strange Request
3122|1454|49.6|50.6|H|||3121||40||Return to Witch Doctor Uzer'i
3123|1444|74.4|43.4|H|||3122||40||Testing the Vessel
3124|1444|74.4|43.4|H|||3123||40||Hippogryph Muisek
3125|1444|74.4|43.4|H|||3124||40||Faerie Dragon Muisek
3126|1444|74.4|43.4|H|||3125||40||Treant Muisek
3127|1444|74.4|43.4|H|||3126||40||Mountain Giant Muisek
3128|1444|74.4|43.4|H|||3122||40||Natural Materials
3129|1444|74.4|43.4|H|||3127 3128||40||Weapons of Spirit
3130|1444|30.3|46.2|A|||2867||40||Against the Hatecrest
3141|1447|60.8|66.4||||2744||45||Loramus
3161|1446|52.6|45.8||||||43||Gahz'ridian
3181|1427|73|77.2|A|||||40||The Horn of the Beast
3182|1432|18.2|84|A|||3181||40||Proof of Deed
3201|1455|74|17.8|A|||3182||40||At Last!
3221|1421|43.4|40.8|H|||449||10||Speak with Renferrel
3261|1413|52.2|31|H|||905||10||Jorn Skyseer
3281|1413|51.9|30.3|H|||869||9||Stolen Silver
3301|1413|52.3|31.9|H|||880||10||Mura Runetotem
3321|1446|51.4|28.7||||2771 2773 2772||40||Did You Lose This?
3341|1458|74|32.8|H|||||37|Razorfen Downs|Bring the End
3361|1426|28.6|67.8|A|||||3||A Refugee's Quandary
3362|1446|51.6|26.8||||||45||Thistleshrub Valley
3363|1448|63.9|6.1||||||48||Corrupted Songflower
3364|1426|25|76|A|||||4||Scalding Mornbrew Delivery
3365|1426|28.8|66.4|A|||3364||4||Bring Back the Mug
3367|1427|63.8|60.8|A|||||40||Suntara Stones
3368|1427|74.5|19.3|A|||3367||40||Suntara Stones
3369|1413|48.2|32.8|H|||6981||15|Wailing Caverns|In Nightmares
3370|1413|48.2|32.8|A|||6981||15|Wailing Caverns|In Nightmares
3371|1455|71.3|11.8|A|||3368||40||Dwarven Justice
3372|1427|41.2|25.6|A|||3371||40||Release Them
3373|||||||||48|The Temple of Atal'hakkar|The Essence of Eranikus
3374|1435|13.7|71.7||||3373||48|The Temple of Atal'hakkar|The Essence of Eranikus
3376|1412|44.4|77.1|H|||||3||Break Sharptusk!
3377|1427|29.6|26.6|A|||||40||Prayer to Elune
3378|1427|29.6|26.6|A|||3377||40||Prayer to Elune
3379|1427|41|75||||||40||Shadoweaver
3380|1444|74.4|43.4|H|||||46|Dungeon|The Sunken Temple
3382|1447|53|87.8||||||48||A Crew Under Fire
3385|1427|41|75||||3379||40||The Undermarket
3402|1427|41|75||||3385||40||The Undermarket
3441|1427|39.1|39||||||40||Divine Retribution
3442|1427|39.1|39||||3441||40||The Flawless Flame
3443|1427|39.1|39||||3442||40||Forging the Shaft
3444|1446|52.6|45.8||||3445 3380||46||The Stone Circle
3445|1444|31.8|45.6|A|||||46||The Sunken Temple
3446|1446|52.6|45.8||||3444||46|The Temple of Atal'hakkar|Into the Depths
3447|1446|52.6|45.8||||3444||46|The Temple of Atal'hakkar|Secret of the Circle
3448|1455|77.2|11.8|A|||||45||Passing the Burden
3449|1455|31.2|4.6|A|||3448||45||Arcane Runes
3450|1455|31.2|4.6|A|||3448||45||An Easy Pickup
3451|1455|71|94.2|A|||3450||45||Signal for Pickup
3452|1427|39.1|39||||3443||40||The Flame's Casing
3453|1427|39.1|39||||3452||40||The Torch of Retribution
3454|1427|39.1|39||||3453||40||The Torch of Retribution
3461|1447|77.8|91.4|A|||3449||45||Return to Tymor
3462|1427|39.1|39||||3454||40||Squire Maltrake
3463|1427|39.1|39.1||||3462||40||Set Them Ablaze!
3481|1427|39|38.9||||3463||40||Trinkets...
3501|1419|51.8|35.6||||||45||Everything Counts In Large Amounts
3502|1419|51.8|35.6||||3501||45||One Draenei's Junk...
3505|1447|22.2|51.4|H|||3504||44||Betrayed
3508|1447|60.8|66.4||||3141||45||Breaking the Ward
3509|1447|60.8|66.4||||3508||45||The Name of the Beast
3510|1447|77.2|42.8||||3509||45||The Name of the Beast
3511|1447|77.2|42.8||||3510||45||The Name of the Beast
3512|1435|13.7|71.7||||3374||48|The Temple of Atal'hakkar|In Eranikus' Own Words
3513||||H|||||15||The Runed Scroll
3514|1413|48.1|5.4|H|||3513||15||Horde Presence
3517|1447|22.4|51.4|H|||||45||Stealing Knowledge
3518|1447|22.4|51.4|H|||3517||45||Delivery to Magatha
3519|1438|54.6|33|A|||4495||2||A Friend in Need
3520|1446|67|22.4||||||40||Screecher Spirits
3521|1438|60.8|42|A|||3519||2||Iverron's Antidote
3522|1438|60.8|42|A|||3521||2||Iverron's Antidote
3523|||||||||32|Razorfen Downs|Scourge of the Downs
3524|1439|36.6|45.6|A|||||11||Washed Ashore
3525|||||||3523||32|Razorfen Downs|Extinguishing the Idol
3526|1458|75.6|74.6|H|||||30||Goblin Engineering
3527|1446|67|22.4||||3520||40|Zul'Farrak|The Prophecy of Mosh'aru
3528|1446|66.8|22.4||||4787||40|The Temple of Atal'hakkar|The God Hakkar
3541|1447|22.4|51.4|H|||3517||45||Delivery to Jes'rimon
3542|1447|22.4|51.4|H|||3517||45||Delivery to Andron Gant
3561|1447|22.4|51.4|H|||3517||45||Delivery to Archmage Xylem
3562|1456|70.2|30.8|H|||3518||45||Magatha's Payment to Jediga
3563|1454|55.6|34|H|||3541||45||Jes'rimon's Payment to Jediga
3564|1458|54.6|75.6|H|||3542||45||Andron's Payment to Jediga
3565|1447|29.2|40.2|H|||3561||45||Xylem's Payment to Jediga
3566|1427|41.2|25.6|A|||3372||40||Rise, Obsidion!
3568|1458|48.8|71.7|H|||||45||Seeping Corruption
3569|1458|48.8|71.7|H|||3568||45||Seeping Corruption
3570|1458|48.8|71.7|H|||3569||45||Seeping Corruption
3601|1447|53.4|21.8||||||47||Kim'jael Indeed!
3602|1447|60.8|66.4||||3511||45||Azsharite
3621|1447|60.8|66.4||||3602||45||The Formation of Felbane
3625|1434|50.6|20.4||||3621||45||Enchanted Azsharite Fel Weaponry
3626|1434|50.6|20.4||||3625||45||Return to the Blasted Lands
3627|1435|34.3|66.2||||3626||45||Uniting the Shattered Amulet
3628|1435|34.3|66.2||||3627||45||You Are Rakh'likh, Demon
3629|1453|62.2|31.1|A|||||30||Goblin Engineering
3630|1453|62.2|31.1|A|||||30||Gnome Engineering
3631|1454|48.4|45.6|H|9||||40||Summon Felsteed
3632|1455|68.8|45.2|A|||||30||Gnome Engineering
3633|1413|62.6|36.2||||||30||Goblin Engineering
3634|1413|62.6|36.2|A|||||30||Gnome Engineering
3635|1458|75.6|74.6|H|||||30||Gnome Engineering
3636|1453|50.3|45.6|A|||||39|Razorfen Downs|Bring the Light
3637|1413|62.6|36.2|H|||||30||Gnome Engineering
3638|1446|52.5|27.3||||3526 3629 3633 4181|1|30||The Pledge of Secrecy
3639|1446|52.5|27.3||||3638||30||Show Your Work
3640|1455|69.8|50.2|A|||3630||30||The Pledge of Secrecy
3641|1455|69.8|50.2|A|||3640||30||Show Your Work
3642|1434|28.2|76.2|H|||3635 3637|1|30||The Pledge of Secrecy
3643|1434|28.2|76.2|H|||3642||30||Show Your Work
3661|1438|55.5|92.1|A|||||42||Favored of Elune?
3681|1455|23.4|6.2|A|2|1|||12||The Tome of Divinity
3701|1455|38.4|55.3|A|||3702||50|Blackrock Depths|The Smoldering Ruins of Thaurissan
3702|1455|38.4|55.3|A|||||50|Blackrock Depths|The Smoldering Ruins of Thaurissan
3721|1434|28.2|76.2||||648 836 2767||30||An OOX of Your Own
3741|1433|24.2|53.6|A|||||12||Hilary's Necklace
3761|1456|78.4|28.4|H|||||47||Un'Goro Soil
3762|1456|45.8|64.4|H|||||47||Assisting Arch Druid Runetotem
3763|1457|67.4|15.7|A|||||47||Assisting Arch Druid Staghelm
3764|1457|35.2|9|A|||3763 3790 3789|1|47||Un'Goro Soil
3765|1453|36.2|67.6|A|||||18|Blackfathom Deeps|The Corruption Abroad
3781|1457|34.8|8.8|A|||3764||47||Morrowgrain Research
3782|1456|78.4|28.4|H|||3761||47||Morrowgrain Research
3783|1452|60.8|37.6||||||52||Are We There, Yeti?
3784|1458|67.6|38.2|H|||||47||Assisting Arch Druid Runetotem
3785|1457|35.2|8|A|||3781||47||Morrowgrain Research
3786|1456|70.8|33.8|H|||3782||47||Morrowgrain Research
3787|1453|54.3|84|A|||3785||47||Jonespyre's Request
3788|1444|31|43.4|A|||3785||47||Jonespyre's Request
3789|1453|60.4|75.3|A|||||47||Assisting Arch Druid Staghelm
3790|1455|18.1|51.5|A|||||47||Assisting Arch Druid Staghelm
3791|1444|32.4|43.8|A|||||47||The Mystery of Morrowgrain
3792|1444|32.4|43.8|A|||3791||47||Morrowgrain to Feathermoon Stronghold
3801|1428|29|28.9||||||48|Blackrock Depths|Dark Iron Legacy
3802|1428|29|28.9||||3801||48|Blackrock Depths|Dark Iron Legacy
3803|1457|35.2|8|A|||3785||47||Morrowgrain to Darnassus
3804|1456|70.8|33.8|H|||3786||47||Morrowgrain to Thunder Bluff
3821|1418|3.4|48|H|||||48||Dreadmaul Rock
3822|1428|79.8|45.4|H|||3821||48||Krom'Grul
3823|1428|84.6|68.8|A|||||48||Extinguish the Firegut
3824|1428|84.6|68.6|A|||3823||48||Gor'tesh the Brute Lord
3825|1428|84.6|68.8|A|||3824||48||Ogre Head On A Stick = Party
3841|1444|65.8|45.6|A|||2972||38||An Orphan Looking For a Home
3842|1441|78.4|74.7|A|||3841||38||A Short Incubation
3843|1441|78.4|74.7|A|||3842||38||The Newest Member of the Family
3844|1449|63.1|68.5||||||47||It's a Secret to Everybody
3845|1449|63.1|68.5||||3844||47||It's a Secret to Everybody
3881|1449|43.9|7.1||||||48||Expedition Salvation
3882|1449|43.6|7.4||||||49||Roll the Bones
3883|1449|43.8|7.2||||||48||Alien Ecology
3884|||||||||48||Williden's Journal
3901|1420|30.8|66.2|H|||364||1||Rattling the Rattlecages
3902|1420|31.6|65.6|H|||376||2||Scavenging Deathknell
3903|1429|48.2|42.8|A|||18||2||Milly Osworth
3904|1429|50.7|39.3|A|||3903||2||Milly's Harvest
3905|1429|50.7|39.3|A|||3904||2||Grape Manifest
3906|1418|3.3|48.3|H|||||48|Blackrock Depths|Disharmony of Flame
3907|1418|3.3|48.3|H|||3906||48|Blackrock Depths|Disharmony of Fire
3908|1449|44.6|8.2||||3845||47||It's a Secret to Everybody
3909|1452|31.2|45.2||||3908||47||The Videre Elixir
3911|||||||||||The Last Element
3912|1452|31.2|45.2||||3909||47||Meet at the Grave
3913|1446|54|23.4||||3912||47||A Grave Situation
3914|1446|53.9|29||||3913||47||Linken's Sword
3921|1413|63|37.2|H|||902||10||Wenikee Boltbucket
3922|1413|49|11.2|H|||3921||10||Nugget Slugs
3923|1413|49|11.2|H|||3922||10||Rilli Greasygob
3924|1454|76.5|24.5|H|||3923||10||Samophlange Manual
3941|1449|44.6|8.2||||3914||47||A Gnome's Assistance
3942|1449|41.8|2.6||||3941||47||Linken's Memory
3961|1449|41.8|2.6||||4005||47||Linken's Adventure
3962|1449|44.6|8.2||||3961||47||It's Dangerous to Go Alone
3981|1418|5.8|47.6|H|||3906||48|Blackrock Depths|Commander Gor'shak
3982||||H|||3981||48|Blackrock Depths|What Is Going On?
4001||||H|||3982||48|Blackrock Depths|What Is Going On?
4002|1454|31.6|37.8|H|||4001||48|Blackrock Depths|The Eastern Kingdoms
4003|1454|31.6|37.8|H|||4002||48|Blackrock Depths|The Royal Rescue
4004||||H|||4003||48|Blackrock Depths|The Princess Saved?
4005|1448|51.2|81.6||||4084||47||Aquementas
4021|1413|45.3|28.4|H|||852||11||Counterattack!
4022|1428|95.1|31.6||||3481||52|Blackrock Depths|A Taste of Flame
4024|1428|95.1|31.6||||4022 4023|1|42|Blackrock Depths|A Taste of Flame
4041|1444|45.1|25.6||||||47||The Videre Elixir
4061|1418|3|47.8|H|||||52|Blackrock Depths|The Rise of the Machines
4062|1418|3|47.8|H|||4061||52|Blackrock Depths|The Rise of the Machines
4063|1418|25.9|44.9|H|||4062||52|Blackrock Depths|The Rise of the Machines
4081|1418|3.9|47.4|H|||||48|Blackrock Depths|KILL ON SIGHT: Dark Iron Dwarves
4082|1418|3.9|47.4|H|||4081||50|Blackrock Depths|KILL ON SIGHT: High Ranking Dark Iron Officials
4083|||||||||40|Blackrock Depths|The Spectral Chalice
4084|1448|51.2|81.6||||3942||47||Silver Heart
4101|1448|54.1|86.8|A|||||48||Cleansing Felwood
4102|1448|46.7|83.1|H|||||48||Cleansing Felwood
4103|1448|54.2|86.7|A|||5882||48||Salve via Hunting
4104|1448|54.2|86.7|A|||5883||48||Salve via Mining
4105|1448|54.2|86.7|A|||5884||48||Salve via Gathering
4106|1448|54.2|86.7|A|||5885||48||Salve via Skinning
4108|1448|46.8|83|H|||5887||48||Salve via Hunting
4109|1448|46.8|83|H|||5888||48||Salve via Mining
4110|1448|46.8|83|H|||5889||48||Salve via Gathering
4111|1448|46.8|83|H|||5890||48||Salve via Skinning
4113|1448|52.9|87.8||||||48||Corrupted Songflower
4114|1448|55.8|10.5||||||48||Corrupted Songflower
4115|1448|50|80||||||48||Corrupted Windblossom
4116|1448|50.6|13.9||||||48||Corrupted Songflower
4117|1448|40.2|85.2||||||48||Corrupted Whipper Root
4118|1448|34.4|52.2||||||48||Corrupted Songflower
4119|1448|40.7|78.3||||||48||Corrupted Night Dragon
4120|1444|76|43.8|H|||||47||The Strength of Corruption
4121|1428|40.2|34.2|H|||4122||52|Blackrock Depths|Precarious Predicament
4122|1418|5.9|47.6|H|||4082||52|Blackrock Depths|Grark Lorkrub
4123|1428|65.2|23.9||||||50|Blackrock Depths|The Heart of the Mountain
4124|1444|30.4|46.2|A|||||40||The Missing Courier
4125|1444|31.9|45.1|A|||4124||40||The Missing Courier
4126|1426|46.8|52.4|A|||||50|Blackrock Depths|Hurley Blackbreath
4127|1444|45.4|65|A|||4125||40||Boat Wreckage
4128|1419|63.6|20.6|A|||||50|Blackrock Depths|Ragnar Thunderbrew
4129|1444|31.9|45.1|A|||4127||40||The Knife Revealed
4130|1444|32.5|43.8|A|||4129||40||Psychometric Reading
4131|1444|31.9|45.1|A|||4130||40||The Woodpaw Gnolls
4132|1418|5.8|47.5|H|||4121||52|Blackrock Depths|Operation: Death to Angerforge
4133|1458|50.1|68|H|||||50|Blackrock Depths|Vivian Lagrave
4134|1418|2.9|47.8|H|||||50|Blackrock Depths|Lost Thunderbrew Recipe
4135|1444|73.3|56.3|A|||4131||40||The Writhing Deep
4136|1428|66.1|21.9||||||48|Blackrock Depths|Ribbly Screwspigot
4141|1449|42.9|9.6|A|||||47||Muigin and Larion
4142|1449|42.9|9.6|A|||4141||47||A Visit to Gregan
4143|1444|45.1|25.6|A|||4142||47|The Temple of Atal'hakkar|Haze of Evil
4144|1449|42.9|9.6|A|||4143||47||Bloodpetal Sprouts
4145|1449|45.6|8.6|H|||||47||Larion and Muigin
4146|1413|62.5|38.7|H|||4147||47|The Temple of Atal'hakkar|Zapper Fuel
4147|1449|45.6|8.6|H|||4145||47||Marvon's Workshop
4148|1449|45.6|8.6|H|||4146||47|Dungeon|Bloodpetal Zapper
4161|1438|57|61.2|A|||||1||Recipe of the Kaldorei
4181|1455|68.8|45.2|A|||||30||Goblin Engineering
4182|1428|85.8|69|A|||||48|Blackrock Depths|Dragonkin Menace
4183|1428|85.8|69|A|||4182||48|Blackrock Depths|The True Masters
4184|1433|24.9|44.4|A|||4183||48|Blackrock Depths|The True Masters
4185|1453|80.2|38.4|A|||4184||48|Blackrock Depths|The True Masters
4186|1453|80.2|38.4|A|||4185||48|Blackrock Depths|The True Masters
4201|||||||||50|Blackrock Depths|The Love Potion
4221|1448|39|59.1||||||48||Corrupted Windblossom
4222|1448|34.4|48.8||||||48||Corrupted Windblossom
4223|1433|24.9|44.4|A|||4186||48|Blackrock Depths|The True Masters
4224|1428|84.7|69|A|||4223||48|Blackrock Depths|The True Masters
4241|1428|84.7|69|A|||4224||48|Blackrock Depths|Marshal Windsor
4242||||A|||4241||42|Blackrock Depths|Abandoned Hope
4243|1449|46.4|13.5||||||48||Chasing A-Me 01
4244|1449|67.6|16.8||||4243||48||Chasing A-Me 01
4245|1449|67.6|16.8||||4244||48||Chasing A-Me 01
4261|1448|49.5|29.7|A|||4442||49||Ancient Spirit
4262|1428|85.4|70.1|A|||||48|Blackrock Depths|Overmaster Pyron
4263|1428|85.4|70.1|A|||4262||48|Blackrock Depths|Incendius!
4264||||A|||4242||50|Blackrock Depths|A Crumpled Up Note
4265|1444|72.1|63.7|A|||4135||40||Freed from the Hive
4266|1444|31.8|45.2|A|||4265||40||A Hero's Welcome
4267|1444|30.3|46.2|A|||4266||40||Rise of the Silithid
4281|1444|73.3|56.3|A|||4135||40||Thalanaar Delivery
4282||||A|||4264||50|Blackrock Depths|A Shred of Hope
4283|1428|84.6|68.8|A|||||50||FIFTY! YEP!
4284|1449|41.8|2.6||||||47||Crystals of Power
4285|1449|41.8|2.6||||4284||47||The Northern Pylon
4286|1428|84.6|68.7|A|||||50|Blackrock Depths|The Good Stuff
4287|1449|41.8|2.6||||4284||47||The Eastern Pylon
4288|1449|41.8|2.6||||4284||47||The Western Pylon
4289|1449|71.6|76||||||47||The Apes of Un'Goro
4290|1449|71.6|76||||||48||The Fare of Lar'korwi
4291|1449|71.6|76||||4290||48||The Scent of Lar'korwi
4292|1449|71.6|76||||4291||48||The Bait for Lar'korwi
4293|1458|47.6|73|H|||||48||A Sample of Slime...
4294|1458|47.6|73|H|||||48||... and a Batch of Ooze
4296|1428|65.2|23.8||||||50||Tablet of the Seven
4297|1425|14.1|43.6|A|||3843||38||Food for Baby
4298|1425|14.1|43.6|A|||4297||37||Becoming a Parent
4300|1454|55.6|34.2|H|||||48||Bone-Bladed Weapons
4301|1449|71.6|76||||4289||50||The Mighty U'cha
4321|1449|41.8|2.6||||4287 4285 4288||47||Making Sense of It
4322||||A|||4282||50|Blackrock Depths|Jail Break!
4324|1446|67|24||||||48|Blackrock Depths|Yuka Screwspigot
4341|1455|39.1|56.2|A|||3701||50|Blackrock Depths|Kharan Mighthammer
4342||||A|||4341||50|Blackrock Depths|Kharan's Tale
4343|1448|38.8|21.9||||||48||Corrupted Windblossom
4361||||A|||4342||50|Blackrock Depths|The Bearer of Bad News
4362|1455|39.1|56.2|A|||4361||50|Blackrock Depths|The Fate of the Kingdom
4363||||A|||4362||50|Blackrock Depths|The Princess's Surprise
4381|1449|56.6|12.5||||4321||47||Crystal Restore
4382|1449|77.3|50||||4321||47||Crystal Force
4383|1449|23.5|50||||4321||47||Crystal Ward
4384|1449|23.5|50||||4321||47||Crystal Yield
4385|1449|56.6|12.5||||4321||47||Crystal Charge
4386|1449|77.3|50||||4321||47||Crystal Spire
4401|1448|46|85.2||||||48||Corrupted Songflower
4402|1411|42.6|67.2|H|||788||1||Galgar's Cactus Apple Surprise
4403|1448|45.4|18.3||||||48||Corrupted Windblossom
4421|1448|51.4|81.5|A|||||49||The Corruption of the Jadefire
4441|1448|51.4|81.5|A|||939||49||Felbound Ancients
4442|1448|51.2|81.6|A|||4441||49||Purified!
4443|1448|50.6|18.2||||||48||Corrupted Whipper Root
4444|1448|49.4|12.2||||||48||Corrupted Whipper Root
4445|1448|40.7|19.2||||||48||Corrupted Whipper Root
4446|1448|43|46.9||||||48||Corrupted Whipper Root
4447|1448|50.6|30.4||||||48||Corrupted Night Dragon
4448|1448|42.5|13.9||||||48||Corrupted Night Dragon
4449|1427|65.5|62.2||||||43||Caught!
4450|1427|65.5|62.2||||4449||43||Ledger from Tanaris
4451|1427|65.6|62.5||||||43||The Key to Freedom
4461|1448|34.1|60.3||||||48||Corrupted Whipper Root
4462|1448|35.1|59||||||48||Corrupted Night Dragon
4464|1448|40.2|56.6||||||48||Corrupted Songflower
4465|1448|40.1|44.4||||||48||Corrupted Songflower
4466|1448|36.5|61.9||||||48||Corrupted Windblossom
4467|1448|44.8|41.7||||||48||Corrupted Windblossom
4485|1453|49.6|49.9|A|2|1 3|||40||The Tome of Nobility
4486|1455|23.6|6.6|A|2|1 3|||40||The Tome of Nobility
4487|1455|50.2|6|A|9||||40||Summon Felsteed
4488|1453|39.6|84.6|A|9||||40||Summon Felsteed
4489|1458|86|15.6|H|9||||40||Summon Felsteed
4490|1413|62.6|35.4||9||4487 3631 4488 4489|1|40||Summon Felsteed
4491|1449|52|50||||4492||50||A Little Help From My Friends
4492|1449|43.6|8.5||||||50||Lost!
4493|1457|42|85.8|A|||162||50||March of the Silithid
4494|1454|56.4|46.6|H|||32||50||March of the Silithid
4495|1438|60.8|42|A|||||2||A Good Friend
4496|1446|50.8|27||||4494 4493||50||Bungle in the Jungle
4501|1449|43.6|8.4||||||49||Beware of Pterrordax
4502|1413|62.4|38.6||||||49||Volcanic Activity
4503|1449|44.2|11.6||||||49||Shizzle's Flyer
4504|1446|51.6|26.8||||||48||Super Sticky
4505|1448|34.2|52.4|H|||||49||Well of Corruption
4506|1448|34.2|52.4|H|||4504||49||Corrupted Sabers
4507|1446|50.9|27||||4496||50||Pawn Captures Queen
4508|1446|50.9|27|A|||4507||50||Calm Before the Storm
4509|1446|50.9|27|H|||4507||50||Calm Before the Storm
4510|1457|42|85.8|A|||4508||50||Calm Before the Storm
4511|1454|56.4|46.6|H|||4509||50||Calm Before the Storm
4512|1455|75.4|23.4|A|||||48||A Little Slime Goes a Long Way
4513|1455|75.4|23.4|A|||4512||40||A Little Slime Goes a Long Way
4521|1448|34.6|52.6|H|||||52||Wild Guardians
4542|1441|32.2|22.2|H|||||23||Message to Freewind Post
4561|1458|47.7|73.3|H|||||48||Testing for Impurities - Un'Goro Crater
4581|1440|34.7|48.9|A|||||24||Kayneth Stillwind
4601|||||||||25|Gnomeregan|The Sparklematic 5200!
4602|||||||||25|Gnomeregan|The Sparklematic 5200!
4603|||||||4605||25|Gnomeregan|More Sparklematic Action
4604|||||||4606||25|Gnomeregan|More Sparklematic Action
4605|||||||4601||25|Gnomeregan|The Sparklematic 5200!
4606|||||||4602||25|Gnomeregan|The Sparklematic 5200!
4621|1434|30.6|90.6||||||55||Avast Ye, Admiral!
4641|1411|43.2|68.4|H|||||1||Your Place In The World
4642|1458|47.6|73|H|||4294 4293||48||Melding of Influences
4661|1458|47.7|73.3|H|||||48||Testing for Corruption - Felwood
4681|1439|36.6|45.6|A|||3524||11||Washed Ashore
4701|1428|85.6|69|A|||||55|Blackrock Spire|Put Her Down
4721|1448|34.6|52.6|H|||4741||52||Wild Guardians
4722|1439|37.2|62.2|A|||4681||11||Beached Sea Turtle
4723|1439|42|31.6|A|||4681||11||Beached Sea Creature
4724|1418|5.8|47.6|H|||||55|Blackrock Spire|The Pack Mistress
4725|1439|44.2|20.7|A|||4681||12||Beached Sea Turtle
4726|1428|65.2|23.8||||||50||Broodling Essence
4727|1439|53.1|18.1|A|||4681||12||Beached Sea Turtle
4728|1439|36|70.8|A|||4681||12||Beached Sea Creature
4729|1428|65.8|22||||||55|Blackrock Spire|Kibler's Exotic Pets
4730|1439|32.7|80.9|A|||4681||12||Beached Sea Creature
4731|1439|31.7|83.7|A|||4681||13||Beached Sea Turtle
4732|1439|31.2|85.6|A|||4681||13||Beached Sea Turtle
4733|1439|31.2|87.4|A|||4681||13||Beached Sea Creature
4734|1428|65.2|23.8||||||57|Blackrock Spire|Egg Freezing
4735|1428|65.2|23.8||||4734||57|Blackrock Spire|Egg Collection
4736|1455|50.2|6|A|9||||31||In Search of Menara Voidrender
4737|1454|48.4|45.6|H|9||||31||In Search of Menara Voidrender
4738|1453|39.6|84.6|A|9||||31||In Search of Menara Voidrender
4739|1458|86|15.6|H|9||||31||In Search of Menara Voidrender
4740|1439|37.2|44.2|A|||||15||WANTED: Murkdeep!
4741|1448|34.6|52.6|H|||4521||52||Wild Guardians
4742|||||||||57|Blackrock Spire|Seal of Ascension
4743|||||||4742||57|Blackrock Spire|Seal of Ascension
4761|1439|39.4|43.5|A|||984||11||Thundris Windweaver
4762|1439|37.4|40.2|A|||4761||11||The Cliffspring River
4763|1439|37.4|40.2|A|||4762||15||The Blackwood Corrupted
4764|1428|84.8|69|A|||4766||57|Blackrock Spire|Doomrigger's Clasp
4765|1428|84.8|69|A|||4764||57|Blackrock Spire|Delivery to Ridgewell
4766|1453|76.9|47.6|A|||||57|Blackrock Spire|Mayara Brightwing
4767|1441|44.8|49|H|||||25||Wind Rider
4768|1418|3|47.6|H|||||57|Blackrock Spire|The Darkstone Tablet
4769|1458|49.8|68.2|H|||||57|Blackrock Spire|Vivian Lagrave and the Darkstone Tablet
4770|1441|17.8|40.6|H|||||25||Homeward Bound
4771|1423|71.7|50||||5531||57|Scholomance|Dawn's Gambit
4781|1413|62.4|35.4||9||1796||31||Components for the Enchanted Gold Bloodrobe
4782|1434|28.6|76.8||9||4781||31||Components for the Enchanted Gold Bloodrobe
4783|1413|62.4|35.4||9||4782||31||Components for the Enchanted Gold Bloodrobe
4784|1413|62.4|35.4||9||4783||31||Components for the Enchanted Gold Bloodrobe
4786|1413|62.4|35.4||9||4784||31||The Completed Robe
4787|1446|67|22.4||||3527||40|Zul'Farrak|The Ancient Egg
4788|1446|66.8|24||||5065||40|Blackrock Spire|The Final Tablets
4801|1452|61.8|38.2||||975||55||Frostsaber E'ko
4802|1452|61.8|38.2||||975||55||Winterfall E'ko
4803|1452|61.8|38.2||||975||55||Shardtooth E'ko
4804|1452|61.8|38.2||||975||55||Chillwind E'ko
4805|1452|61.8|38.2||||975||55||Ice Thistle E'ko
4806|1452|61.8|38.2||||975||55||Frostmaul E'ko
4807|1452|61.8|38.2||||975||55||Wildkin E'ko
4808|1428|65.2|23.8||||4726||50||Felnok Steelspring
4809|1452|61.6|38.6||||4808||50|Blackrock Spire|Chillwind Horns
4810|1452|61.6|38.6||||4809||50||Return to Tinkee
4811|1439|37.7|43.4|A|||||12||The Red Crystal
4812|1439|37.7|43.4|A|||4811||12||As Water Cascades
4813|1439|47.3|48.7|A|||4812||12||The Fragments Within
4821|1441|44.6|50.3|H|||||24||Alien Egg
4841|1441|45.6|50.8|H|||||23||Pacify the Centaur
4842|1452|31.2|45.2||||980||51||Strange Sources
4861|1452|52|30.4|A|||||53||Enraged Wildkin
4862|1428|65.8|22||||||55|Blackrock Spire|En-Ay-Es-Tee-Why
4863|1452|59|59.7|A|||4861||53||Enraged Wildkin
4864|1452|61.4|60.6|A|||4863||53||Enraged Wildkin
4865|1441|44.6|50.3|H|||4821||24||Serpent Wild
4866|1428|65|23.6||||||55|Blackrock Spire|Mother's Milk
4867|||||||||55|Blackrock Spire|Urok Doomhowl
4881|1441|21.2|32|H|||||23||Assassination Plot
4882||||H|||4741||52||Guarding Secrets
4883|1448|34.6|52.6|H|||4882||52||Guarding Secrets
4901|1452|63|59.4|A|||979||52||Guardians of the Altar
4902|1438|55.5|92.1|A|||4901||52||Wildkin of Elune
4903|1418|5.8|47.6|H|||||55|Blackrock Spire|Warlord's Command
4904|1441|38|26.6|H|||||25||Free at Last
4906|1448|51.4|81.5|A|||4421||49||Further Corruption
4907|1452|61.6|38.6||||4810||57|Blackrock Spire|Tinkee Steamboil
4921|1413|52|31.6|H|||||14||Lost in Battle
4941|1418|5.8|47.6|H|||4903||55|Blackrock Spire|Eitrigg's Wisdom
4961|1445|46|57||9||1799||35||Cleansing of the Orb of Orahil
4962|1413|62.5|35.5||9||||35||Shard of a Felhound
4963|1413|62.6|35.2||9||||35||Shard of an Infernal
4964|1413|62.4|35.4||9||4976 4962||35||The Completed Orb of Dar'Orahil
4965|1455|50.2|6|A|9||||35||Knowledge of the Orb of Orahil
4966|1441|21.3|32|H|||4881||23||Protect Kanati Greycloud
4967|1454|48.4|45.6|H|9||||35||Knowledge of the Orb of Orahil
4968|1453|39.6|84.6|A|9||||35||Knowledge of the Orb of Orahil
4969|1458|86|15.6|H|9||||35||Knowledge of the Orb of Orahil
4970|1452|49.8|9.8|A|||||58||Frostsaber Provisions
4971|1422|39.4|66.8||||||53||A Matter of Time
4972|1422|39.4|66.8||||4971||53||Counting Out Time
4973|1422|39.4|66.8||||4972||53||Counting Out Time
4974|1454|32|37.8|H|||4941||55|Blackrock Spire|For The Horde!
4975|1413|62.4|35.4||9||4976 4963||35||The Completed Orb of Noh'Orahil
4976|1445|46|57||9||4961||35||Returning the Cleansed Orb
4981|1418|5.8|47.6|H|||||55|Blackrock Spire|Operative Bijou
4982||||H|||4981||55|Blackrock Spire|Bijou's Belongings
4983||||H|||4982||55|Blackrock Spire|Bijou's Reconnaissance Report
4984|1422|53.6|64.6||||||51||The Wildlife Suffers Too
4985|1422|53.6|64.6||||4984||51||The Wildlife Suffers Too
4986|1422|53.7|64.7|A|||4985||51||Glyphed Oaken Branch
4987|1422|53.7|64.7|H|||4985||51||Glyphed Oaken Branch
5001||||A|||||55|Blackrock Spire|Bijou's Belongings
5002||||A|||5001||55|Blackrock Spire|Message to Maxwell
5021|1422|38.4|54||||||50||Better Late Than Never
5022|1422|38.7|55.2|A|||5021||50||Better Late Than Never
5023|1422|38.7|55.2|H|||5021||50||Better Late Than Never
5041|1413|51.5|30.9|H|||871||9||Supplies for the Crossroads
5042|1413|44.5|59.3|H|||5052||14||Agamaggan's Strength
5043|1413|44.5|59.3|H|||5052||14||Agamaggan's Agility
5044|1413|44.5|59.3|H|||5052||14||Wisdom of Agamaggan
5045|1413|44.5|59.3|H|||5052||14||Rising Spirit
5046|1413|44.5|59.3|H|||5052||14||Razorhide
5047|||||||||57|Blackrock Spire|Pip Quickwit, At Your Service!
5048|1453|57.3|48.1|A|||5022||50||Good Natured Emma
5049|1458|69.6|43.6|H|||5023||50||The Jeremiah Blues
5050|1453|60.2|57||||||50||Good Luck Charm
5051|1422|38.4|54||||5050||50||Two Halves Become One
5052|1413|44.5|59.3|H|||878||14||Blood Shards of Agamaggan
5054|1452|61.8|38.4|H|||||53||Ursius of the Shardtooth
5055|1452|61.8|38.4|H|||5054||53||Brumeran of the Chillwind
5056|1452|61.8|38.4|H|||5055||53||Shy-Rotam
5057|1452|61.8|38.4|H|||5056||53||Past Endeavors
5058|1422|47.8|50.7||||||52||Mrs. Dalson's Diary
5059|1422|48.2|49.6||||||52||Locked Away
5060|1422|47.4|49.7||||||52||Locked Away
5061|1450|56.2|30.6|A|11|4|272||16||Aquatic Form
5062|1441|21.6|32.3|H|||4865||24||Sacred Fire
5063|1452|61|38.8||||5047||57|Blackrock Spire|Cap of the Scarlet Savant
5064|1441|45.6|50.8|H|||4841||24||Grimtotem Spying
5065|1446|66.8|24||||3528||40|Blackrock Spire|The Lost Tablets of Mosh'aru
5067|1452|61|38.8||||5047||57|Blackrock Spire|Leggings of Arcana
5068|1452|61|38.8||||5047||57|Blackrock Spire|Breastplate of Bloodthirst
5081|1428|84.6|68.8|A|||5002||55|Blackrock Spire|Maxwell's Mission
5082|1452|31.2|45.2||||||52||Threat of the Winterfall
5083|||||||||52||Winterfall Firewater
5084|1452|31.2|45.2||||5083||52||Falling to Corruption
5085|1448|60.2|5.9||||5084||52||Mystery Goo
5086|1452|31.2|45.2||||5085||52||Toxic Horrors
5087|1452|31.2|45.2||||5086||52||Winterfall Runners
5088|1456|69.8|30.9|H|||5062||24||Arikara
5089||||A|||||55|Blackrock Spire|General Drakkisath's Command
5090|1455|54.3|48|A|||||50||A Call to Arms: The Plaguelands!
5092|1422|42.7|84.1|A|||5066 5090 5091|1|50||Clear the Way
5093|1454|46.6|64.6|H|||||50||A Call to Arms: The Plaguelands!
5094|1458|64|44|H|||||50||A Call to Arms: The Plaguelands!
5095|1456|41.4|54.2|H|||||50||A Call to Arms: The Plaguelands!
5096|1420|83|69|H|||||50||Scarlet Diversions
5097|1422|42.7|84|A|||5092||50||All Along the Watchtowers
5098|1422|26.5|56|H|||5096||50||All Along the Watchtowers
5102|1428|84.6|68.8|A|||5089||55|Blackrock Spire|General Drakkisath's Demise
5103|||||||||55|Blackrock Spire|Hot Fiery Death
5121|1452|31.2|45.2||||5087||52||High Chief Winterfall
5122|||||||||48|Stratholme|The Medallion of Faith
5123|1452|69.6|38.2||||5087||52||The Final Piece
5124|1452|61|38.8||||5103||55|Blackrock Spire|Fiery Plate Gauntlets
5125|||||||5122||48|Stratholme|Aurius' Reckoning
5126|1452|63.8|73.8||||||55|Blackrock Spire|Lorax's Tale
5127|1452|63.8|73.8||||5126||55|Blackrock Spire|The Demon Forge
5128|1452|31.2|45.2||||5123||52||Words of the High Chief
5141|1447|37.4|65.4|A|||||40||Dragonscale Leatherworking
5142|1422|49.2|78.4||||||50||Little Pamela
5143|1444|89.4|46.5|A|||2853||40||Tribal Leatherworking
5144|1427|63.6|76|A|||||40||Elemental Leatherworking
5145|1418|62.6|57.4|H|||||40||Dragonscale Leatherworking
5146|1417|28.2|45|H|||||40||Elemental Leatherworking
5147|1441|46|50.9|H|||||25||Wanted - Arnak Grimtotem
5148|1434|36.6|34.2|H|||2860||40||Tribal Leatherworking
5149|1423|31.1|78||||5142 5601|1|50||Pamela's Doll
5150|1449|43.6|7.2||||||47||Dadanga is Hungry!
5151|1441|21.4|32.5|H|||||24||Hypercapacitor Gizmo
5152|1423|31.1|78||||5149||50||Auntie Marlene
5153|1422|49.2|78.4||||5152||50||A Strange Historian
5154|1422|39.4|66.8||||5153||50||The Annals of Darrowshire
5155|1448|51.2|82.2||||||48||Forces of Jaedenar
5156|1448|50.9|81.6||||||48||Verifying the Corruption
5157|1448|51.2|82.2||||5155||48||Collection of the Corrupt Water
5158|1448|51.2|82.2||||5157||48||Seeking Spiritual Aid
5159|1413|65.8|43.8||||5158||48||Cleansed Water Returns to Felwood
5160|||||||||57|Blackrock Spire|The Matron Protectorate
5161|1452|54.4|51.2||||5160||57|Blackrock Spire|Wrath of the Blue Flight
5162|1452|54.4|51.2||||5161||57|Blackrock Spire|Wrath of the Blue Flight
5163|1452|60.8|37.6||||977||52||Are We There, Yeti?
5164|1422|39.4|66.8||||5162||57|Blackrock Spire|Catalogue of the Wayward
5165|1448|51.2|82.2||||5159||48||Dousing the Flames of Protection
5166|1422|39.4|66.7||||5164||57|Blackrock Spire|Breastplate of the Chromatic Flight
5167|1422|39.4|66.7||||5164||57|Blackrock Spire|Legplates of the Chromatic Defier
5168|1423|71.6|50.1||||5210||50||Heroes of Darrowshire
5181|1423|71.6|50.1||||5210||50||Villains of Darrowshire
5202|||||||||49||A Strange Red Key
5203|1448|36.2|55.4||||5202||49||Rescue From Jaedenar
5204|1448|51.3|82||||5203||49||Retribution of the Light
5206|1423|71.6|50.1||||5181 5168 5154||50||Marauders of Darrowshire
5210|1422|39.4|66.8||||5154||50||Brother Carlin
5211|1423|71.6|50.1||||5241||50||Defenders of Darrowshire
5212|1423|71.6|49.9||||||55|Stratholme|The Flesh Does Not Lie
5213|1423|71.6|49.9||||5212||55|Stratholme|The Active Agent
5214|1423|71.8|48.4||||||55|Stratholme|The Great Ezra Grimm
5215|1422|42.7|84|A|||5092||50||The Scourge Cauldrons
5216|1422|43|84.5|A|||5215||50||Target: Felstone Field
5217|1422|37.2|56.8|A|||5216||50||Return to Chillwind Camp
5218|1422|37.2|56.9||||5216 5229||50||Felstone Field Cauldron
5219|1422|43|84.5|A|||5217||50||Target: Dalson's Tears
5220|1422|46.2|51.9|A|||5219||50||Return to Chillwind Camp
5221|1422|46.2|52||||5219 5231||50||Dalson's Tears Cauldron
5222|1422|43|84.5|A|||5220||50||Target: Writhing Haunt
5223|1422|53|65.6|A|||5222||50||Return to Chillwind Camp
5224|1422|53|65.7||||5222 5233||50||Writhing Haunt Cauldron
5225|1422|43|84.5|A|||5223||50||Target: Gahrron's Withering
5226|1422|62.5|58.5|A|||5225||50||Return to Chillwind Point
5227|1422|62.5|58.6||||5225 5235||50||Gahrron's Withering Cauldron
5228|1422|26.5|56|H|||5096||50||The Scourge Cauldrons
5229|1422|26.4|59.1|H|||5228||50||Target: Felstone Field
5230|1422|37.2|56.8|H|||5229||50||Return to the Bulwark
5231|1422|26.4|59.1|H|||5230||50||Target: Dalson's Tears
5232|1422|46.2|51.9|H|||5231||50||Return to the Bulwark
5233|1422|26.4|59.1|H|||5232||50||Target: Writhing Haunt
5234|1422|53|65.6||||5233||50||Return to the Bulwark
5235|1422|26.4|59.1|H|||5234||50||Target: Gahrron's Withering
5236|1422|62.5|58.5|H|||5235||50||Return to the Bulwark
5237|1422|42.7|84|A|||5226||50||Mission Accomplished!
5238|1422|26.5|56|H|||5236||50||Mission Accomplished!
5241|1423|31.1|78||||5149||50||Uncle Carlin
5242|1448|51.2|82.2||||5165||48||A Final Blow
5243|1423|71.8|48.3||||||55|Stratholme|Houses of the Holy
5244|1452|52|30.2|A|||5250 5249|1|53||The Ruins of Kel'Theril
5245|1452|52|30.4|A|||5244||49||Troubled Spirits of Kel'Theril
5246|1423|46.4|16|A|||5245||53||Fragments of the Past
5247|1423|46.4|16|A|||5246||53||Fragments of the Past
5248|1423|46.4|16|A|||5247||53||Tormented By the Past
5249|1448|50.8|81.6|A|||||53||To Winterspring!
5250|1438|55.4|92.2|A|||||53||Starfall
5251|1423|71.6|50.1||||||55|Stratholme|The Archivist
5252|1452|56.2|44.4|A|||5248||53||Remorseful Highborne
5253|1452|52|30.2|A|||5252||53||The Crystal of Zin-Malor
5261|1429|48.2|42.9|A|||783||1||Eagan Peltskinner
5262|||||||5251||55|Stratholme|The Truth Comes Crashing Down
5263|1423|71.6|50.1||||5262||55|Stratholme|Above and Beyond
5264|1423|71.6|50.1||||5263||55|Stratholme|Lord Maxwell Tyrosus
5265|1423|71.8|48.4||||5264||55|Stratholme|The Argent Hold
5281|1423|70|53.7||||||55|Stratholme|The Restless Souls
5282|1423|11.3|26.5||||5281||55|Stratholme|The Restless Souls
5301|1454|79.8|23.8|H|||||40||The Art of the Armorsmith
5302|1454|79.6|23.6|H|||||40||The Way of the Weaponsmith
5306|1452|61.2|37||||||50|Dungeon|Snakestone of the Shadow Huntress
5307|1452|61.2|37.2||||||50|Dungeon|Corruption
5321|1439|44.4|76.4|A|||||17||The Sleeper Has Awakened
5341|1422|26.4|58.8|H|||||52|Dungeon|Barov Family Fortune
5342|1420|83.1|71.6|H|||5341||52|Scholomance|The Last Barov
5343|1416|79.8|28.6|A|||||52|Dungeon|Barov Family Fortune
5344|1422|43.5|83.7|A|||5343||52|Scholomance|The Last Barov
5361|1441|45.6|50.8|H|||||32||Family Tree
5381|1443|25.8|68.2|H|||||32||Hand of Iruxos
5382|1422|70.2|73.7||||||55|Scholomance|Doctor Theolen Krastinov, the Butcher
5384|1422|70.2|73.7||||5515||55|Scholomance|Kirtonos the Herald
5385|1448|38.4|50.4||||5204||49||The Remains of Trey Lightforge
5386|1443|55.4|55.8|H|||||32||Catch of the Day
5401|1422|43|83.5||||||50||Argent Dawn Commission
5405|1422|26.6|55.5||||||50||Argent Dawn Commission
5421|1443|22.4|73|H|||||25||Fish in a Bucket
5441|1411|44.6|68.6|H|||||3||Lazy Peons
5461|1422|70.6|74.1||||5384||57|Scholomance|The Human, Ras Frostwhisper
5462|1422|70.6|74.1||||5461||57|Scholomance|The Dying, Ras Frostwhisper
5463|1423|71.9|48.3||||5462||57|Scholomance|Menethil's Gift
5464|||||||5463||57|Scholomance|Menethil's Gift
5465|1423|71.9|48.3||||5464||57|Scholomance|Soulbound Keepsake
5466|1422|70.6|74.1||||5465||57|Scholomance|The Lich, Ras Frostwhisper
5481|1420|49.6|56.6|H|||||5||Gordo's Task
5482|1420|58.2|49.8|H|||5481||5||Doom Weed
5501|1443|62.3|39||||||33||Bone Collector
5502|1454|70.8|25.6|H|||925 915||10||A Warden of the Horde
5503|1423|71.6|50.1||||||50||Argent Dawn Commission
5504|1422|26.6|55.2|H|||||55||Mantles of the Dawn
5505|1422|42.7|83.8|A|||5803||55||The Key to Scholomance
5507|1422|42.8|83.7|A|||||55||Mantles of the Dawn
5508|1423|71.6|50.1||||||50||Corruptor's Scourgestones
5509|1423|71.6|50.1||||||50||Invader's Scourgestones
5510|1423|71.6|50.1||||||50||Minion's Scourgestones
5511|1422|26.5|56|H|||5804||55||The Key to Scholomance
5513|1423|71.8|50.2||||||55||Mantles of the Dawn
5514|1422|26.7|56.3|H|||964||55||Mold Rhymes With...
5515|1422|70.2|73.7||||5382||55|Scholomance|Krastinov's Bag of Horrors
5518|||||||||56|Dire Maul|The Gordok Ogre Suit
5522|1428|65.2|23.8||||4735||57|Scholomance|Leonid Barthalomew
5525|||||||||54|Dire Maul|Free Knot!
5526|1450|51.7|45.1||||5527||56|Dire Maul|Shards of the Felvine
5528|||||||||56|Dire Maul|The Gordok Taste Test
5529|1423|71.7|50||||||55|Scholomance|Plagued Hatchlings
5531|1423|71.9|48.3||||5522||57|Scholomance|Betina Bigglezink
5533|1422|42.7|84|A|||5097||55|Scholomance|Scholomance
5534|1447|53.4|21.8||||3601||47||Kim'jael's "Missing" Equipment
5535|1447|11.4|78.2||||||45||Spiritual Unrest
5536|1447|11.4|78.2||||||45||A Land Filled with Hatred
5537|1422|42.7|83.8|A|||5533||55||Skeletal Fragments
5538|1422|42.7|83.8|A|||5537||55||Mold Rhymes With...
5541|1426|50|49.4|A|||||5||Ammo for Rumbleshot
5542|1423|5.2|35.5||||||52||Demon Dogs
5543|1423|5.2|35.5||||||52||Blood Tinged Skies
5544|1423|5.2|35.5||||||52||Carrion Grubbage
5545|1429|81.4|66.1|A|||||5||A Bundle of Trouble
5561|1443|60.8|61.8||||||30||Kodo Roundup
5581|1443|25.8|68.2|H|||5381||32||Portals of the Legion
5582|||||||5529||55|Scholomance|Healthy Dragon Scale
5601|1452|61.2|39||||||50||Sister Pamela
5621|1438|55.6|56.8|A|5|4|||5||Garments of the Moon
5622|1438|59.2|40.4|A|5|4|||5||In Favor of Elune
5623|1429|49.8|39.6|A|5|1|||5||In Favor of the Light
5624|1429|43.4|65.6|A|5|1|||5||Garments of the Light
5625|1426|47.2|52.2|A|5|3|||5||Garments of the Light
5626|1426|28.6|66.4|A|5|3|||5||In Favor of the Light
5627|1457|39.2|81|A|5|4|||10||Stars of Elune
5628|1429|43.4|65.6|A|5|4|||10||Returning Home
5629|1438|55.6|56.8|A|5|4|||10||Returning Home
5630|1426|47.2|52.2|A|5|4|||10||Returning Home
5631|1453|49.5|45.2|A|5|4|||10||Returning Home
5632|1453|35.8|63.3|A|5|4|||10||Returning Home
5633|1455|24.6|9.2|A|5|4|||10||Returning Home
5636|1438|55.6|56.8|A|5|3|||10||Desperate Prayer
5637|1426|47.2|52.2|A|5|3|||10||Desperate Prayer
5638|1453|35.8|63.3|A|5|3|||10||Desperate Prayer
5639|1455|26.4|7.6|A|5|3|||10||Desperate Prayer
5640|1457|39.6|80.8|A|5|3|||10||Desperate Prayer
5641|1455|25|8.2|A|5|3|||20||A Lack of Fear
5642|1456|26|15.8|H|5|8|||20||Shadowguard
5643|1458|49|18.3|H|5|8|||20||Shadowguard
5644|1456|26|15.8|H|5|5|||20||Dark Sacrifice
5645|1453|49.7|44.9|A|5|3|||20||A Lack of Fear
5646|1454|35.6|87.6|H|5|5|||20||Dark Sacrifice
5647|1457|39.2|81|A|5|3|||20||A Lack of Fear
5648|1411|54.2|42.8|H|5|8|5649||5||Garments of Spirituality
5649|1411|42.4|68.8|H|5|8|||5||In Favor of Spirituality
5650|1420|61.6|52.2|H|5|5|5651||5||Garments of Darkness
5651|1420|31|66|H|5|5|||5||In Favor of Darkness
5652|1454|35.6|87.6|H|5|8|||10||Hex of Weakness
5654|1411|54.2|42.8|H|5|8|||10||Hex of Weakness
5655|1412|46.2|62.2|H|5|8|||10||Hex of Weakness
5656|1456|26|15.8|H|5|8|||10||Hex of Weakness
5657|1458|49|18.3|H|5|8|||10||Hex of Weakness
5658|1458|49|18.3|H|5|5|||10||Touch of Weakness
5660|1411|54.2|42.8|H|5|5|||10||Touch of Weakness
5661|1412|46.2|62.2|H|5|5|||10||Touch of Weakness
5662|1454|35.6|87.6|H|5|5|||10||Touch of Weakness
5663|1456|26|15.8|H|5|5|||10||Touch of Weakness
5672|1457|39.2|81|A|5|4|||20||Elune's Grace
5673|1453|49.7|45|A|5|4|||20||Elune's Grace
5675|1455|25|8.2|A|5|4|||20||Elune's Grace
5676|1453|49.7|45|A|5|1|||20||Arcane Feedback
5677|1455|26.4|7.6|A|5|1|||20||Arcane Feedback
5678|1457|40|80|A|5|1|||20||Arcane Feedback
5679|1458|49|18.3|H|5|5|||20||Dark Sacrifice
5680|1454|35.6|87.6|H|5|8|||20||Shadowguard
5713|1439|45.9|90.3|A|||||10||One Shot. One Kill.
5721|1422|39.4|66.8||||5941||55|Raid|The Battle of Darrowshire
5722|1456|70.6|31.4|H|||||9|Ragefire Chasm|Searching for the Lost Satchel
5723|1456|70.6|31.4|H|||||9|Ragefire Chasm|Testing an Enemy's Strength
5724||||H|||5722||9|Ragefire Chasm|Returning the Lost Satchel
5725|1458|56.2|91.8|H|||||9|Ragefire Chasm|The Power to Destroy...
5726|1454|32|37.8|H|||||9||Hidden Enemies
5727|1454|32|37.8|H|||5726||9||Hidden Enemies
5728|1454|32|37.8|H|||5727||9|Ragefire Chasm|Hidden Enemies
5729|1454|32|37.8|H|||5728||9|Ragefire Chasm|Hidden Enemies
5730|1454|49.6|50.6|H|||5729||9|Ragefire Chasm|Hidden Enemies
5741|1443|38.8|27.2||||||30||Sceptre of Light
5742|1423|5|35.5||||5543 5544 5542||52|Stratholme|Redemption
5761|1454|49.6|50.6|H|||5727||9|Ragefire Chasm|Slaying the Beast
5762|1441|77.8|77.2||||||28||Hemet Nesingwary
5763|1443|25|72.2|H|||||28||Hunting in Stranglethorn
5781|1423|5|35.5||||5742||52|Stratholme|Of Forgotten Memories
5801|1446|51.5|28.8|A|||5538||55||Fire Plume Forged
5802|1446|51.5|28.8|H|||5514||55||Fire Plume Forged
5803|1422|42.7|83.8|A|||5801||55||Araj's Scarab
5804|1422|26.7|56.3|H|||5802||55||Araj's Scarab
5845|1423|5|35.5||||5781||52|Stratholme|Of Lost Honor
5846|1423|5|35.5||||5845||52|Stratholme|Of Love and Family
5848|1422|65.6|75.4||||5846||52|Stratholme|Of Love and Family
5861|1423|5.2|35.5||||5848||52|Stratholme|Find Myranda
5862|1422|50.8|77.8||||5861||52|Stratholme|Scarlet Subterfuge
5863|1446|52.8|27.4||||||44||The Dunemaul Compound
5881|1442|47.2|61.1|H|||||23||Calling in the Reserves
5882|1448|54.2|86.7|A|||4101||48||Salve via Hunting
5883|1448|54.2|86.7|A|||4101||48||Salve via Mining
5884|1448|54.2|86.7|A|||4101||48||Salve via Gathering
5885|1448|54.2|86.7|A|||4101||48||Salve via Skinning
5886|1448|54.2|86.7|A|||4101||48||Salve via Disenchanting
5887|1448|46.8|83|H|||4102||48||Salve via Hunting
5888|1448|46.8|83|H|||4102||48||Salve via Mining
5889|1448|46.8|83|H|||4102||48||Salve via Gathering
5890|1448|46.8|83|H|||4102||48||Salve via Skinning
5891|1448|46.8|83|H|||4102||48||Salve via Disenchanting
5892|1459|43.1|17.6|A|||||51||Irondeep Supplies
5893|1459|46.6|84.2|H|||||51||Coldtooth Supplies
5901|1420|83.3|72.3|H|||||48||A Plague Upon Thee
5902|1420|83.3|72.3|H|||5901||48||A Plague Upon Thee
5903|1422|43.4|84.8|A|||||48||A Plague Upon Thee
5904|1422|43.4|84.8|A|||5903||48||A Plague Upon Thee
5921|1457|35.2|8|A|11||5923 5924 5925|1|10||Moonglade
5922|1456|76.4|27.6|H|11||5926 5927 5928|1|10||Moonglade
5924|1453|36.2|64.2|A|11|4|||10||Heeding the Call
5925|1438|56|61.6|A|11|4|||10||Heeding the Call
5926|1456|45.8|64.4|H|11|6|||10||Heeding the Call
5927|1454|54.2|68.4|H|11|6|||10||Heeding the Call
5928|1412|47.4|62.9|H|11|6|||10||Heeding the Call
5929|1450|56.2|30.6|A|11|4|5921||10||Great Bear Spirit
5930|1450|56.2|30.6|H|11|6|5922||10||Great Bear Spirit
5931|1450|56.2|30.4|A|11||5929||10||Back to Darnassus
5932|1450|56.2|30.4|H|11||5930||10||Back to Thunder Bluff
5941|1423|71.6|50.1||||5206||50||Return to Chromie
5942|1423|31.1|78||||5721||50||Hidden Treasures
5943|1443|45.4|75.3||||||32||Gizelton Caravan
5944|1422|42|14.8||||5862||52|Stratholme|In Dreams
5961|1458|57.8|91.8|H|||||54||The Champion of the Banshee Queen
6001|1457|35.2|8|A|11||5931||10||Body and Heart
6002|1456|76.4|27.6|H|11||5932||10||Body and Heart
6004|1422|52|28||||||50||Unfinished Business
6021|1423|69.8|53.7||||||50||Zaeldarr the Outcast
6022|1423|22.3|63.6|H|||||54||To Kill With Purpose
6023|1422|52|28||||6004||50||Unfinished Business
6024|1423|22.9|73||||||54||Hameya's Plea
6025|1422|52|28||||6023||50||Unfinished Business
6026|1423|70.9|48.4||||||54||That's Asking A Lot
6027|1443|38.8|27.2||||5741||30||Book of the Ancients
6028|1452|61.3|39|A|||||50||The Everlook Report
6029|1452|61.3|39|H|||||50||The Everlook Report
6030|1452|61.2|38.8||||||50||Duke Nicholas Zverenhoff
6031|1448|65.6|2.8||||||50||Runecloth
6032|1448|65.6|2.8||||||40||Sacred Cloth
6041|1423|70.9|48.4||||6026||54||When Smokey Sings, I Get Violent
6042|1423|22.3|63.6|H|||||54||Un-Life's Little Annoyances
6061|1412|46.9|59.6|H|3|6|6065 6066 6067|1|10||Taming the Beast
6062|1411|51.8|43.4|H|3|2 5 8|6068 6069 6070|1|10||Taming the Beast
6063|1438|56.6|59.6|A|3|4|||10||Taming the Beast
6064|1426|45.8|53|A|3|3|6074 6075 6076|1|10||Taming the Beast
6065|1456|58.4|88|H|3|6|||10||The Hunter's Path
6066|1412|44|76.4|H|3|6|||10||The Hunter's Path
6067|1411|51.9|43.5|H|3|6|||10||The Hunter's Path
6068|1454|67.8|17.8|H|3|2 5 8|||10||The Hunter's Path
6069|1411|56.1|74.2|H|3|2 5 8|||10||The Hunter's Path
6070|1456|58.4|88|H|3|2 5 8|||10||The Hunter's Path
6071|1457|40.2|8.8|A|3|4|||10||The Hunter's Path
6072|1439|39.2|43.4|A|3|4|||10||The Hunter's Path
6073|1457|42.2|7.6|A|3|4|||10||The Hunter's Path
6074|1455|70|84.6|A|3|3|||10||The Hunter's Path
6075|1426|30.6|45.4|A|3|3|||10||The Hunter's Path
6076|1453|67.6|36.4|A|3|3|||10||The Hunter's Path
6081|1411|51.8|43.4|H|3|2 5 8|6082||10||Training the Beast
6082|1411|51.8|43.4|H|3|2 5 8|6083||10||Taming the Beast
6083|1411|51.8|43.4|H|3|2 5 8|6062||10||Taming the Beast
6084|1426|45.8|53|A|3|3|6064||10||Taming the Beast
6085|1426|45.8|53|A|3|3|6084||10||Taming the Beast
6086|1426|45.8|53|A|3|3|6085||10||Training the Beast
6087|1412|46.9|59.6|H|3|6|6061||10||Taming the Beast
6088|1412|46.9|59.6|H|3|6|6087||10||Taming the Beast
6089|1412|46.9|59.6|H|3|6|6088||10||Training the Beast
6101|1438|56.6|59.6|A|3|4|6063||10||Taming the Beast
6102|1438|56.6|59.6|A|3|4|6101||10||Taming the Beast
6103|1438|56.6|59.6|A|3|4|6102||10||Training the Beast
6121|1457|35.2|8|A|11||5923 5924 5925|1|14||Lessons Anew
6122|1450|56.2|30.4|A|11||6121||14||The Principal Source
6123|1439|37.6|40.6|A|11||6122||14||Gathering the Cure
6124|1439|37.6|40.6|A|11||6123||14||Curing the Sick
6125|1450|56.2|30.6|A|11|4|6124||14||Power over Poison
6126|1456|76.4|27.6|H|11||5926 5927 5928|1|14||Lessons Anew
6127|1450|56.2|30.4|H|11||6126||14||The Principal Source
6128|1413|52.2|31.8|H|11||6127||14||Gathering the Cure
6129|1413|52.2|31.8|H|11||6128||14||Curing the Sick
6130|1450|56.2|30.6|H|11|6|6129||14||Power over Poison
6132|1443|36|59.1||||||34||Get Me Out of Here!
6133|1423|22.3|63.6|H|||||54||The Ranger Lord's Behest
6134|1443|47.8|61.8||||||34||Ghost-o-plasm Round Up
6135|1423|22.3|63.6|H|||6133 6022 6042||56||Duskwing, Oh How I Hate Thee...
6136|1423|22.3|63.6|H|||6133||56||The Corpulent One
6141|1453|52.5|43.3|A|||||34||Brother Anton
6142|1443|22.6|72|H|||||31||Clam Bait
6143|1443|23.2|72.8|H|||||32||Other Fish to Fry
6144|1423|22.3|63.6|H|||6135 6136||56||The Call to Command
6145|1458|56.2|92.6|H|||6144||56||The Crimson Courier
6146|1423|22.3|63.6|H|||6145||56||Nathanos' Ruse
6147|1423|77.7|73.8|H|||6146||56||Return to Nathanos
6148|1423|22.3|63.6|H|||6147||56||The Scarlet Oracle, Demetria
6161|1443|36.1|30.4||||||30||Claim Rackmore's Treasure!
6162|1448|34.8|52.6|H|||||46||A Husband's Last Battle
6163|1423|22.3|63.6|H|||6135||56|Stratholme|Ramstein
6164|1423|11.3|26.5||||||50||Augustus' Receipt Book
6181|1436|56.9|47.2|A||1|||10||A Swift Message
6182|1453|79.8|38.6|A|||||56||The First and the Last
6183|1453|78.3|70.7|A|||6182||56||Honor the Dead
6184|1453|78.3|70.7|A|||6183||56||Flint Shadowmore
6185|1422|43.6|84.5|A|||6184||56||The Eastern Plagues
6186|1422|43.6|84.5|A|||6185||56||The Blightcaller Cometh
6187|1453|79.8|38.6|A|||6186||56|Raid|Order Must Be Restored
6261|1453|77|61.2|A||1|6281||10||Dungar Longdrink
6281|1436|56.4|52.6|A||1|6181||10||Continue to Stormwind
6282|1442|47.2|61.1|H|||||18||Harpies Threaten
6283|1442|47.2|61.1|H|||6282||18||Bloodfury Bloodline
6284|1442|59.1|75.8|H|||||15||Arachnophobia
6285|1453|71|72.5|A||1|6261||10||Return to Lewis
6301|1442|47.4|58.5|H|||||17||Cycle of Rebirth
6321|1421|43.4|41.6|H||5|||10||Supplying the Sepulcher
6322|1458|61.6|41.8|H||5|6323||10||Michael Garrett
6323|1421|45.6|42.4|H||5|6321||10||Ride to the Undercity
6324|1458|63.1|48.6|H||5|6322||10||Return to Podrig
6341|1438|56.2|92.4|A||4|||10||The Bounty of Teldrassil
6342|1438|58.4|94|A||4|6341||10||Flight to Auberdine
6343|1439|36.8|44.2|A||4|6342||10||Return to Nessa
6344|1457|70.6|45.3|A||4|||10||Nessa Shadowsong
6361|1413|51.2|29|H||6|||10||A Bundle of Hides
6362|1413|51.5|30.3|H||6|6361||10||Ride to Thunder Bluff
6363|1456|45.7|55.9|H||6|6362||10||Tal the Wind Rider Master
6364|1456|46.8|50|H||6|6363||10||Return to Jahan
6365|1413|52.6|29.8|H||2 8|||10||Meats to Orgrimmar
6381|1442|47.4|58.5|H|||6301||17||New Life
6382|1413|44.9|59.1|H|||882||20||The Ashenvale Hunt
6383|1440|73.6|61.4|H|||||20||The Ashenvale Hunt
6384|1413|51.5|30.3|H||2 8|6365||10||Ride to Orgrimmar
6385|1454|54.1|68.4|H||2 8|6384||10||Doras the Wind Rider Master
6386|1454|45.2|63.6|H||2 8|6385||10||Return to the Crossroads.
6387|1432|37|47.8|A||3 7|||10||Honor Students
6388|1455|51|26|A||3 7|6391||10||Gryth Thurden
6389|1422|48.3|32|A|||5904||48||A Plague Upon Thee
6390|1422|48.3|32|H|||5902||48||A Plague Upon Thee
6391|1432|33.9|50.9|A||3 7|6387||10||Ride to Ironforge
6392|1455|55.6|48|A||3 7|6388||10||Return to Brock
6393|1442|47.3|64.3|H|||||19||Elemental War
6394|1411|44.6|68.6|H|||5441||3||Thazz'ril's Pick
6395|1420|30.9|66.1|H|||376||3||Marla's Last Wish
6401|1413|35.2|27.8|H|||6523||12||Kaya's Alive
6402|1428|84.7|69|A|||4322||50|Blackrock Depths|Stormwind Rendezvous
6403|1453|64.7|76.8|A|||6402||50|Blackrock Depths|The Great Masquerade
6421|1442|47.2|64.1|H|||||14||Boulderslide Ravine
6441|1440|73|61.4|H|||||21||Satyr Horns
6442|1440|11.6|34.8|H|||||14||Naga at the Zoram Strand
6461|1442|71.2|95|H|||||13||Blood Feeders
6462|1440|11.6|34.8|H|||||19||Troll Charm
6481|1442|47.2|64.1|H|||6421||14||Earthen Arise
6482|1440|41.4|34.4|H|||||19||Freedom to Ruul
6501|1453|80.2|38.4|A|||6403||50|Blackrock Depths|The Dragon's Eye
6502|1452|54.5|51.2|A|||6501||50|Blackrock Spire|Drakefire Amulet
6503|1440|71|68.2|H|||||19||Ashenvale Outrunners
6504|1440|70|71|H|||||23||The Lost Pages
6521|1458|56.3|92.2|H|||6522||28|Razorfen Downs|An Unholy Alliance
6522||||H|||||28|Razorfen Kraul|An Unholy Alliance
6523|1442|73.5|85.7|H|||||12||Protect Kaya
6541|1413|51.5|30.9|H|||||17||Report to Kadrak
6542|1442|73.2|94.9|H|||||17||Report to Kadrak
6543|1413|48.1|5.4|H|||6541 6542|1|17||The Warsong Reports
6544|1440|68.2|75.2|H|||||20||Torek's Assault
6545|1440|12.2|34.2|H|||||17||Warsong Runner Update
6546|1440|83.6|51.4|H|||||17||Warsong Outrider Update
6547|1440|71|68.2|H|||||17||Warsong Scout Update
6548|1413|35.2|27.8|H|||||12||Avenge My Village
6561||||H|||||18|Blackfathom Deeps|Blackfathom Villainy
6562|1442|47.3|64.4|H|||||17|Blackfathom Deeps|Trouble in the Deeps
6563|1440|11.6|34.3|H|||||17|Blackfathom Deeps|The Essence of Aku'Mai
6564||||H|||6563||17|Blackfathom Deeps|Allegiance to the Old Gods
6565|1440|11.6|34.3|H|||6564||17|Blackfathom Deeps|Allegiance to the Old Gods
6566|1454|32|37.8|H|||4974||55|Blackrock Spire|What the Wind Carries
6567|1454|32|37.8|H|||6566||55|Blackrock Spire|The Champion of the Horde
6568|1443|54|3.2|H|||6567||55|Blackrock Spire|The Testament of Rexxar
6569|1422|50.8|77.8|H|||6568||55|Blackrock Spire|Oculus Illusions
6570|1422|50.8|77.8|H|||6569||55|Blackrock Spire|Emberstrife
6571|1440|71.4|67.6|H|||||22||Warsong Supplies
6581|1440|73|61.4|H|||||22||Warsong Saw Blades
6582|1445|56.8|87.4|H|||6570||55|Blackrock Spire|The Test of Skulls, Scryer
6583|1445|56.8|87.4|H|||6570||55|Blackrock Spire|The Test of Skulls, Somnus
6584|1445|56.8|87.4|H|||6570||55|Blackrock Spire|The Test of Skulls, Chronalis
6585|1445|56.8|87.4|H|||6584 6582 6583||55|Blackrock Spire|The Test of Skulls, Axtroz
6601|1445|56.8|87.4|H|||6585||55|Blackrock Spire|Ascension...
6602|1443|54|3.2|H|||6601||55|Blackrock Spire|Blood of the Black Dragon Champion
6603|1452|61.4|38.4||||||52||Trouble in Winterspring!
6604|1452|61|38.4|A|||||53||Enraged Wildkin
6605|1452|61|38.4|H|||||49||A Strange One
6607|1445|58.6|60||||6609 6608|1|35||Nat Pagle, Angler Extreme
6608|1454|69.6|29.2|H|||||35||You Too Good.
6609|1455|48.2|6.6|A|||||35||I Got Nothin' Left!
6610|1446|52.6|28.1||||6611 6612|1|35||Clamlette Surprise
6611|1454|57.4|53.6|H|||||35||To Gadgetzan You Go!
6621|1440|11.8|34.4|H|||216||21||King of the Foulweald
6622|1417|73.4|36.9|H|||||35||Triage
6623|1454|34|84.6|H|||||35||Horde Trauma
6624|1445|67.7|48.9|A|||||35||Triage
6626|1413|49|94||||||28|Razorfen Downs|A Host of Evil
6627|1442|78.8|45.7|H|||1154||25||Test of Lore
6628|1458|57.8|65.4|H|||1160||25||Test of Lore
6629|1413|35.2|27.8|H|||6548||12||Kill Grundig Darkcloud
6641|1440|12|34.6|H|||||20||Vorsha the Lasher
6661||||A|||||10||Deeprun Rat Roundup
6662||||A|||6661||10||Me Brother, Nipsy
6681|||||4||||24||The Manor, Ravenholdt
6701|1416|85.2|79.4||4||6681||24||Syndicate Emblems
6721|1455|69.8|83.6|A|3|4|||10||The Hunter's Path
6722|1426|45.8|53|A|3|4|||10||The Hunter's Path
6741|1459|49.5|82.7|H|||7224||51||More Booty!
6761|1457|34.8|8.8|A|||1015 1019 1047|1|54||The New Frontier
6762|1457|35.2|8|A|||6761||54||Rabine Saturna
6781|1459|43.5|15.5|A|||7223||51||More Armor Scraps
6801|1459|50.1|85.1|H|||||51||Lokholar the Ice Lord
6825|1459|50|32|H|||||51||Call of Air - Guse's Fleet
6826|1459|54.2|25.4|H|||||51||Call of Air - Jeztor's Fleet
6827|1459|45.1|14|H|||||51||Call of Air - Mulverick's Fleet
6844|1451|81.8|18.8||||1126||54||Umber, Archivist
6845|1450|47.8|39.5||||6844||54||Uncovering Past Secrets
6881|1459|43.9|12.6|A|||||51||Ivus the Forest Lord
6921|1440|11.6|34.3|H|||||21|Blackfathom Deeps|Amongst the Ruins
6922||||H|||||21|Blackfathom Deeps|Baron Aquanis
6941|1459|50.3|81.6|A|||||51||Call of Air - Vipore's Fleet
6942|1459|50.6|65.8|A|||||51||Call of Air - Slidore's Fleet
6943|1459|48.3|84.3|A|||||51||Call of Air - Ichman's Fleet
6961|1454|53.2|66.6|H|||||10||Great-father Winter is Here!
6963|1454|53.2|66.6|H|||||30||Stolen Winter Veil Treats
6964|1454|51|71.1|H|||||10||The Reason for the Season
6981|1413|63|37.2||||||15|Wailing Caverns|The Glowing Shard
6982|1459|43.1|17.6|A|||||51||Coldtooth Supplies
6983|1416|35.4|72.5|H|||6963||30||You're a Mean One...
6984|1454|53.3|66.5|H|||6983||30||A Smokywood Pastures Thank You!
6985|1459|46.6|84.2|H|||||51||Irondeep Supplies
7001|1459|57.2|82.4|H|||||51||Empty Stables
7002|1459|57|82.8|H|||||51||Ram Hide Harnesses
7003|1444|44.8|43.4||||||45||Zapped Giants
7021|1456|43.8|58.6|H|||||10||Great-father Winter is Here!
7022|1455|33.4|67|A|||||10||Greatfather Winter is Here!
7023|1453|62.8|70.2|A|||||10||Greatfather Winter is Here!
7024|1458|68|39|H|||||10||Great-father Winter is Here!
7025|1455|33.2|65.4|A|||||10||Treats for Greatfather Winter
7026|1459|42.1|17.2|A|||||51||Ram Riding Harnesses
7027|1459|42.6|16.8|A|||||51||Empty Stables
7028|1443|62.2|39.6||||||41|Maraudon|Twisted Evils
7029|1443|23.2|70.3|H|||||41|Maraudon|Vyletongue Corruption
7041|1443|68.5|8.9|A|||||41|Maraudon|Vyletongue Corruption
7042|1455|33.4|67|A|||||30||Stolen Winter Veil Treats
7043|1416|35.4|72.5|A|||7042||30||You're a Mean One...
7044|1414|38.8|58.1||||||41|Maraudon|Legends of Maraudon
7045|1455|33.7|67.2|A|||7043||30||A Smokywood Pastures Thank You!
7046|||||||7044||41|Maraudon|The Scepter of Celebras
7061|1454|38.6|36.2|H|||6964||10||The Feast of Winter Veil
7062|1455|30.2|59.8|A|||||10||The Reason for the Season
7063|1455|77.2|11.8|A|||7062||10||The Feast of Winter Veil
7064|1443|26.9|77.7|H|||||45|Maraudon|Corruption of Earth and Seed
7065|1443|63.8|10.7|A|||||45|Maraudon|Corruption of Earth and Seed
7066|||||||||39|Maraudon|Seed of Life
7067|1443|44.5|85.9||||||39|Maraudon|The Pariah's Instructions
7068|1454|39.2|86.3|H|||||38|Maraudon|Shadowshard Fragments
7070|1445|66.4|49.3|A|||||38|Maraudon|Shadowshard Fragments
7081|1416|36.8|77.2|A|||||51||Alterac Valley Graveyards
7082|1416|65.6|55.1|H|||||51||The Graveyards of Alterac
7101|1416|65.6|55.1|H|||||51||Towers and Bunkers
7102|1416|36.8|77.2|A|||||51||Towers and Bunkers
7121|1459|45.6|16.7|A|||||51||The Quartermaster
7122|1416|36.8|77.2|A|||||51||Capture a Mine
7123|1459|50.8|81.4|H|||||51||Speak with our Quartermaster
7124|1416|65.6|55.1|H|||||51||Capture a Mine
7141|1416|41|79.6|A|||||51||The Battle of Alterac
7142|1416|63.6|60.4|H|||||51||The Battle for Alterac
7161|1416|62.2|59|H|||||51||Proving Grounds
7162|1416|39.6|81|A|||||51||Proving Grounds
7163|1416|62.2|59|H|||7161||51||Rise and Be Recognized
7164|1416|62.2|59|H|||7163||51||Honored Amongst the Clan
7165|1416|62.2|59|H|||7164||51||Earned Reverence
7166|1416|62.2|59|H|||7165||51||Legendary Heroes
7167|1416|62.2|59|H|||7166||51||The Eye of Command
7168|1416|39.6|81|A|||7162||51||Rise and Be Recognized
7169|1416|39.6|81|A|||7168||51||Honored Amongst the Guard
7170|1416|39.6|81|A|||7169||51||Earned Reverence
7171|1416|39.6|81|A|||7170||51||Legendary Heroes
7172|1416|39.6|81|A|||7171||51||The Eye of Command
7201|1418|2.9|47.8|H|||3906||48|Blackrock Depths|The Last Element
7223|1459|43.5|15.5|A|||||51||Armor Scraps
7224|1459|49.5|82.7|H|||||51||Enemy Booty
7241|1454|49.8|71.2|H|||||51||In Defense of Frostwolf
7261|1455|32|63.7|A|||||51||The Sovereign Imperative
7281|1459|50.4|65.5|H|||||51||Brotherly Love
7282|1459|50.9|30.8|A|||||51||Brotherly Love
7301|1459|49|14.6|A|||||51||Fallen Sky Lords
7302|1459|49.5|88.2|H|||||51||Fallen Sky Lords
7321|1416|61.1|80.7|H|||||28||Soothing Turtle Bisque
7383|1438|56.2|61.7|A|||933||1||Crown of the Earth
7385|1459|50.1|85.1|H|||||51||A Gallon of Blood
7386|1459|43.9|12.6|A|||||51||Crystal Cluster
7441|1444|76.7|37.2||||||54|Dire Maul|Pusillin and the Elder Azj'Tordin
7461|||||||||56|Dire Maul|The Madness Within
7463|||||8||||60|Dire Maul|Arcane Refreshment
7481|1444|75.2|43.8|H|||||54|Dire Maul|Elven Legends
7482|1444|31.2|43.9|A|||||54|Dire Maul|Elven Legends
7483|||||||7481 7482||57|Dire Maul|Libram of Rapidity
7484|||||||7481 7482||57|Dire Maul|Libram of Focus
7485|||||||7481 7482||57|Dire Maul|Libram of Protection
7488|1444|30.4|46.2|A|||||54|Dire Maul|Lethtendris's Web
7489|1444|76.2|43.8|H|||||54|Dire Maul|Lethtendris's Web
7490||||H|||||60|Onyxia's Lair|Victory for the Horde
7491|1454|32|37.8|H|||7490||60|Onyxia's Lair|For All To See
7492|1454|46.6|64.6|H|||||54|Dire Maul|Camp Mojache
7493|1454|52.2|75.8|H|||7491||60|Onyxia's Lair|The Journey Has Just Begun
7494|1457|39|63.6|A|||||54|Dire Maul|Feathermoon Stronghold
7495||||A|||||60|Onyxia's Lair|Victory for the Alliance
7496|1453|67.2|85.1|A|||7495||60|Onyxia's Lair|Celebrating Good Times
7497|1453|67|85|A|||7496||60|Onyxia's Lair|The Journey Has Just Begun
7498|||||4||||54|Dire Maul|Garona: A Study on Stealth and Treachery
7499|||||1||||54|Dire Maul|Codex of Defense
7500|||||8||||54|Dire Maul|The Arcanist's Cookbook
7501|||||2||||54|Dire Maul|The Light and How To Swing It
7502|||||9||||54|Dire Maul|Harnessing Shadows
7503|||||3||||54|Dire Maul|The Greatest Race of Hunters
7504|||||5||||54|Dire Maul|Holy Bologna: What the Light Won't Tell You
7505|||||7||||54|Dire Maul|Frost Shock and You
7506|||||11||||54|Dire Maul|The Emerald Dream...
7507|||||1 2||||60|Onyxia's Lair|Nostro's Compendium
7508|||||1 2||7507||60|Onyxia's Lair|The Forging of Quel'Serrar
7509|||||1 2||7508||60|Onyxia's Lair|The Forging of Quel'Serrar
7541|1454|39|38|H|||1262||30||Service to the Horde
7562|1453|39.5|84.5||9||||60||Mor'zul Bloodbringer
7563|1428|12.6|31.6||9||||60||Rage of Blood
7564|1428|12.6|31.6||9||7563||60||Wildeyes
7581|1419|34|50.2||9||||60|Dungeon|The Prison's Bindings
7582|1419|34|50.2||9||||60||The Prison's Casing
7583|1419|34|50.2||9||7581 7582||60||Suppression
7601|1448|41.4|44.8||9||||50||What Niby Commands
7602|1448|41.6|44.8||9||7601||50||Flawless Fel Essence
7603|1448|41.6|45||9||7602||50||Kroshius' Infernal Core
7621|1423|17.1|12.8||5||||60||A Warning
7622|1423|17.1|12.8||5||7621||60||The Balance of Light and Shadow
7623|1428|12.4|31.6||9||7564||60||Lord Banehollow
7624|1448|36|44.6||9||7623||60||Ulathek the Traitor
7625|1448|36|44.6||9||7624||60||Xorothian Stardust
7626|1428|12.6|31.6||9||7564||60||Bell of Dethmoora
7627|1428|12.6|31.6||9||7564||60||Wheel of the Black March
7628|1428|12.6|31.6||9||7564||60||Doomsday Candle
7629|1428|12.4|31.6||9||7625 7630||60|Dungeon|Imp Delivery
7630|1428|12.4|31.6||9||7626 7627 7628||60||Arcanite
7631|1428|12.6|31.6||9||7629||60|Dire Maul|Dreadsteed of Xoroth
7634|1448|47|24.5||3||7633 7632||60|Onyxia's Lair|Ancient Sinew Wrapped Lamina
7635|1448|47|24.5||3||7633 7632||60|Onyxia's Lair|A Proper String
7636|1448|47|24.5||3||7633 7632||60|Onyxia's Lair|Stave of the Ancients
7637|1453|48.6|50|A|2|1 3|7670 7638|1|60||Emphasis on Sacrifice
7638|1453|50.5|47.5|A|2|1 3|||60||Lord Grayson Shadowbreaker
7639|1455|25|8.2|A|2|1 3|7637||60||To Show Due Judgment
7640|1453|48.6|50|A|2|1 3|7639||60||Exorcising Terrordale
7641|1453|48.6|50|A|2|1 3|7640||60||The Work of Grimand Elmore
7642|1453|59.7|33.8|A|2|1 3|7641||60|Dungeon|Collection of Goods
7643|1453|48.6|50|A|2|1 3|7642||60|Dungeon|Ancient Equine Spirit
7644|1453|48.6|50|A|2|1 3|7643||60||Blessed Arcanite Barding
7645|1424|52|55.6|A|2|1 3|||60||Ancient Equine Spirit
7646|1453|48.6|50|A|2|1 3|7644||60||The Divination Scryer
7647|1453|48.6|50|A|2|1 3|7646||60|Scholomance|Judgment and Redemption
7648|1453|59.7|33.8|A|2|1 3|7642||60||Grimand's Finest Work
7652|1446|51.4|28.7||||||50||A Blue Light Bargain
7653|1446|51.4|28.7||||7652||50||Imperial Plate Belt
7654|1446|51.4|28.7||||7652||50||Imperial Plate Boots
7655|1446|51.4|28.7||||7652||50||Imperial Plate Bracer
7656|1446|51.4|28.7||||7652||50||Imperial Plate Chest
7657|1446|51.4|28.7||||7652||50||Imperial Plate Helm
7658|1446|51.4|28.7||||7652||50||Imperial Plate Leggings
7659|1446|51.4|28.7||||7652||50||Imperial Plate Shoulders
7667|1454|39.2|48.4|H|7|2 5 6 8 96|||58|Scholomance|Material Assistance
7668|1454|38.7|35.9|H|7|2 6 8 96|7667||55|Scholomance|The Darkreaver Menace
7670|1455|23.4|6.2|A|2|1 3|||60||Lord Grayson Shadowbreaker
7701|1427|37.7|26.5||||||45||WANTED: Overseer Maltorius
7703|||||||||60|Dire Maul|Unfinished Gordok Business
7721|1444|44.8|43.4||||||45||Fuel for the Zapping
7722|1427|38.8|28.5||||||45||What the Flux?
7723|1427|38.6|27.8||||||45||Curse These Fat Fingers
7724|1427|38.6|27.8||||||45||Fiery Menace!
7725|1444|44.8|43.4||||7003||45||Again With the Zapped Giants
7726|1444|44.8|43.4||||7721||45||Refuel for the Zapping
7727|1427|38.6|27.8||||||45||Incendosaurs? Whateverosaur is More Like It
7728|1427|37.7|26.5||||||45||STOLEN: Smithing Tuyere and Lookout's Spyglass
7729|1427|37.7|26.5||||||45||JOB OPPORTUNITY: Culling the Competition
7730|1444|74.8|42.6|H|||2903||39||Zukk'ash Infestation
7731|1444|74.8|42.6|H|||2903||39||Stinglasher
7732|1444|74.8|42.6|H|||7731 7730||39||Zukk'ash Report
7733|1444|30.6|42.7|A|||2821||40||Improved Quality
7734|1444|74.4|42.8|H|||2822||40||Improved Quality
7735||||A|||||40||Pristine Yeti Hide
7738|1444|55.6|56.2|H|||||40||Perfect Yeti Hide
7741|1448|51|81.8||||5128||52||Praise from the Emerald Circle
7790|1422|70.1|44.1||||||53||River Ends
7791|1453|53.9|81.7|A|||||12||A Donation of Wool
7792|1457|64|23|A|||||12||A Donation of Wool
7793|1453|53.9|81.7|A|||||26||A Donation of Silk
7794|1453|53.9|81.7|A|||||40||A Donation of Mageweave
7795|1453|53.9|81.7|A|||||50||A Donation of Runecloth
7798|1457|64|23|A|||||26||A Donation of Silk
7799|1457|64|23|A|||||40||A Donation of Mageweave
7800|1457|64|23|A|||||50||A Donation of Runecloth
7802|1455|43.2|31.9|A|||||12||A Donation of Wool
7803|1455|43.2|31.9|A|||||26||A Donation of Silk
7804|1455|43.2|31.9|A|||||40||A Donation of Mageweave
7805|1455|43.2|31.9|A|||||50||A Donation of Runecloth
7807|1455|74.1|48.1|A|||||12||A Donation of Wool
7808|1455|74.1|48.1|A|||||26||A Donation of Silk
7809|1455|74.1|48.1|A|||||40||A Donation of Mageweave
7810|1434|30.5|47.8||||||1||Arena Master
7811|1455|74.1|48.1|A|||||50||A Donation of Runecloth
7813|1458|71.8|29|H|||||12||A Donation of Wool
7814|1458|71.8|29|H|||||26||A Donation of Silk
7815|1425|80.2|81.4|H|||||44||Snapjaws, Mon!
7816|1425|80.2|81.4|H|||7815||44||Gammerita, Mon!
7817|1458|71.8|29|H|||||40||A Donation of Mageweave
7818|1458|71.8|29|H|||||50||A Donation of Runecloth
7820|1456|43.2|42.8|H|||||12||A Donation of Wool
7821|1456|43.2|42.8|H|||||26||A Donation of Silk
7822|1456|43.2|42.8|H|||||40||A Donation of Mageweave
7823|1456|43.2|42.8|H|||||50||A Donation of Runecloth
7824|1454|63.4|51|H|||||50||A Donation of Runecloth
7826|1454|63.4|51|H|||||12||A Donation of Wool
7827|1454|63.4|51|H|||||26||A Donation of Silk
7828|1425|79|79.6|H|||||44||Stalking the Stalkers
7829|1425|79|79.6|H|||||44||Hunt the Savages
7830|1425|79|79.6|H|||||44||Avenging the Fallen
7831|1454|63.4|51|H|||||40||A Donation of Mageweave
7833|1454|37.8|87.6|H|||||12||A Donation of Wool
7834|1454|37.8|87.6|H|||||26||A Donation of Silk
7835|1454|37.8|87.6|H|||||40||A Donation of Mageweave
7836|1454|37.8|87.6|H|||||50||A Donation of Runecloth
7839|1425|77.6|80.2|H|||||44||Vilebranch Hooligans
7840|1425|78.2|81.2|H|||||44||Lard Lost His Lunch
7841|1425|79.2|79|H|||||44||Message to the Wildhammer
7842|1425|79.2|79|H|||7841||44||Another Message to the Wildhammer
7843|1425|79.2|79|H|||7842||44||The Final Message to the Wildhammer
7844|1425|78.8|78.4|H|||||44||Cannibalistic Cousins
7845|1425|78.2|81.2|H|||||46||Kidnapped Elder Torntusk!
7846|1425|59.6|77.8|H|||7845||46||Recover the Key!
7847|1425|59.6|77.8|H|||7846||46||Return to Primal Torntusk
7849|1425|79|79.6|H|||||46||Separation Anxiety
7850|1425|78.2|81.2|H|||||46||Dark Vessels
7861|1425|79|79|H|||||46||Wanted: Vile Priestess Hexx and Her Minions
7862|1425|79|79|H|||||46||Job Opening: Guard Captain of Revantusk Village
7863|1440|61.6|83.8|A|||||25||Sentinel Basic Care Package
7864|1440|61.6|83.8|A|||||35||Sentinel Standard Care Package
7865|1440|61.6|83.8|A|||||45||Sentinel Advanced Care Package
7866|1413|46.6|8.4|H|||||25||Outrider Basic Care Package
7867|1413|46.6|8.4|H|||||35||Outrider Standard Care Package
7868|1413|46.6|8.4|H|||||45||Outrider Advanced Care Package
7877|||||||7461||57|Dire Maul|The Treasure of the Shen'dralar
7899|1429|40.2|69.7||||||||Small Furry Paws
7900|1429|40.2|69.7||||||10||Torn Bear Pelts
7901|1429|40.2|69.7||||||20||Soft Bushy Tails
7902|1429|40.2|69.7||||||30||Vibrant Plumes
7903|1429|40.2|69.7||||||40||Evil Bat Eyes
7905|1455|26.6|62.1|A|||||6||The Darkmoon Faire
7908|||||||||||Arena Master
7926|1454|52.2|66|H|||||6||The Darkmoon Faire
7937|1429|84.7|64.4||||||10||Your Fortune Awaits You...
7938|||||||||10||Your Fortune Awaits You...
7943|1429|40.2|69.7||||7903||40||More Bat Eyes
7944|||||||||10||Your Fortune Awaits You...
7945|1412|36.2|64.5||||||10||Your Fortune Awaits You...
8105|1417|45.8|45.6|A|||||50||The Battle for Arathi Basin!
8115|1417|45.8|45.6|A|||8114||60||Control Five Bases
8120|1417|73.3|29.7|H|||||50||The Battle for Arathi Basin!
8121|1417|73.3|29.7|H|||||60||Take Four Bases
8122|1417|73.3|29.7|H|||8121||60||Take Five Bases
8149|1426|52.6|36|A|||||30||Honoring a Hero
8150|1411|46|13.6|H|||||30||Honoring a Hero
8151|1456|58.5|88.3||3||||50||The Hunter's Charm
8152|1423|2|26||||7790||53||Rapid Escape
8153|1447|42.2|42.6||3||8151||50||Courser Antlers
8166|1417|45.8|45.6|A|||||40||The Battle for Arathi Basin!
8167|1417|45.8|45.6|A|||||30||The Battle for Arathi Basin!
8168|1417|45.8|45.6|A|||||20||The Battle for Arathi Basin!
8169|1417|73.3|29.7|H|||||40||The Battle for Arathi Basin!
8170|1417|73.3|29.7|H|||||30||The Battle for Arathi Basin!
8171|1417|73.3|29.7|H|||||20||The Battle for Arathi Basin!
8181|1446|66.8|24||||4788||40|Blackrock Spire|Confront Yeh'kinya
8182|1446|66.8|24||||8181||40|Blackrock Spire|The Hand of Rastakhan
8193|1434|27.4|76.9||||||||Master Angler
8231|1447|42.2|42.6||3||8153||50||Wavethrashing
8232|1447|42.2|42.6||3||8231||50|The Temple of Atal'hakkar|The Green Drake
8233|1454|43.9|54.6||4||||50||A Simple Request
8234|1416|86|79||4||||50||Sealed Azure Bag
8235|1447|29.6|40.6||4||8234||50||Encoded Fragments
8236|1447|29.6|40.6||4||8235||50|The Temple of Atal'hakkar|The Azure Key
8249|1416|84.4|80.3||4||||50||Junkboxes Needed
8250|1456|25.2|21||8||||50||Magecraft
8251|1447|29.6|40.6||8||||50||Magic Dust
8252|1447|29.6|40.6||8||8251||50||The Siren's Coral
8253|1447|29.6|40.6||8||8252||50|The Temple of Atal'hakkar|Destroy Morphaz
8254|1453|49.5|44.6||5||||50||Cenarion Aid
8255|1447|42.2|42.6||5||8254||50||Of Coursers We Know
8256|1447|42.2|42.6||5||8255||50||The Ichor of Undeath
8257|1447|42.2|42.6||5||8256||50|The Temple of Atal'hakkar|Blood of Morphaz
8258|1454|38.7|35.9|H|7|2 6 8 96|7667||55|Scholomance|The Darkreaver Menace
8259|1454|38.7|35.9|H|7|2 6 8 96|7668||55|Scholomance|A More Fitting Reward
8262|1417|46|45.2|A|||||45||Arathor Advanced Care Package
8263|1417|73.4|29.8|H|||||25||Defiler's Basic Care Package
8264|1417|73.4|29.8|H|||||35||Defiler's Standard Care Package
8265|1417|73.4|29.8|H|||||45||Defiler's Advanced Care Package
8271|1416|41|79.6|A|||7141||51||Hero of the Stormpike
8272|1416|63.6|60.4|H|||7142||51||Hero of the Frostwolf
8273|1458|73.4|32.4|H|||2782||42||Oran's Gratitude
8275|1455|58.5|47.3|A|||||54||Taking Back Silithus
8276|1454|47.6|65.8|H|||||54||Taking Back Silithus
8277|1451|51.6|38.6||||||54||Deadly Desert Venom
8278|1451|51.6|38.6||||8277||54||Noggle's Last Hope
8279|1451|67|69.6||||8285||54||The Twilight Lexicon
8280|1451|51.2|38.3||||8275 8276|1|54||Securing the Supply Lines
8281|1451|51.2|38.3||||8280||54||Stepping Up Security
8282|1451|51.6|38.5||||8278||54||Noggle's Lost Satchel
8283|1451|51.3|38.3||||||54||Wanted - Deathclasp, Terror of the Sands
8284|1451|49.7|37.5||||||54||The Twilight Mystery
8285|1451|49.7|37.5||||8284||54||The Deserter
8287|1451|67|69.6||||8279||40||A Terrible Purpose
8304|1451|49.2|34.2||||||58||Dearest Natalia
8306|1451|49.2|34.2||||8304||58||Into The Maw of Madness
8308|||||||||58||Brann Bronzebeard's Lost Letter
8309|1451|41.2|88.4||||8304||58||Glyph Chasing
8310|1451|40.8|88.6||||8304||58||Breaking the Code
8311|1453|56.6|51.8|A|||||10||Hallow's End Treats for Jesper!
8312|1454|71.2|22.8|H|||||10||Hallow's End Treats for Spoops!
8313|1451|37.9|45.3||||8307||54||Sharing the Knowledge
8314|1451|41.2|88.4||||8310 8309||58||Unraveling the Mystery
8315|1451|49.7|37.5||||8314||58||The Calling
8316|1451|49.7|37.5||1||8315||58|Raid|Armaments of War
8317|1451|51.8|39||||8313||54||Kitchen Assistance
8318|1451|48.6|37.8||||||57||Secret Communication
8319|1451|48.6|37.8||||8318||57||Encrypted Twilight Texts
8320|1451|48.7|37.9||||||60||Twilight Geolords
8321|1451|48.7|37.9||||8320||60||Vyral the Vile
8322|1420|55.6|69.9|H|||||30||Rotten Eggs
8323|1451|67|69.6||||8279||54||True Believers
8324|1451|67|69.6||||8323||54||Still Believing
8332|1451|52|38.2||||||60||Dukes of the Council
8333|1451|52|38.2||||8332||54||Medallion of Station
8341|1451|52|38.2||||||54||Lords of the Council
8342|1451|52|38.2||||8341||54||Twilight Ring of Lordship
8343|1451|48.6|37.9||||||54||Goldleaf's Discovery
8348|1451|48.6|37.8||||||54||Signet of the Dukes
8349|1451|52|38.2||||8332||54||Bor Wildmane
8351|1451|52|38.2||||8341||54|Raid|Bor Wishes to Speak
8352|1451|48.6|37.8||||8351||60|Raid|Scepter of the Council
8353|1455|18.6|51.4|A|||||10||Chicken Clucking for a Mint
8354|1458|67.8|38.6|H|||||10||Chicken Clucking for a Mint
8355|1455|36|4|A|||||10||Incoming Gumdrop
8356|1453|60.6|75|A|||||10||Flexing for Nougat
8357|1457|67.2|15.8|A|||||10||Dancing for Marzipan
8358|1411|56.2|74.2|H|||||10||Incoming Gumdrop
8359|1454|54.2|68.4|H|||||10||Flexing for Nougat
8360|1456|45.8|64.4|H|||||10||Dancing for Marzipan
8361|1451|48.6|37.8||||||60||Abyssal Contacts
8362|1451|48.6|37.8||||8361||60||Abyssal Crests
8363|1451|48.6|37.8||||8348||54||Abyssal Signets
8364|1451|48.6|37.8||||8352||54|Raid|Abyssal Scepters
8365|1446|66.6|22.3||||||40||Pirate Hats Ahoy!
8366|1446|67.1|23.9||||||40||Southsea Shakedown
8367|1413|26.7|44.3|H|||||51||For Great Honor
8368|1413|26.7|44.3|H|||||10||Battle of Warsong Gulch
8369|1413|26.7|44.3|H|||||51||Invaders of Alterac Valley
8370|1413|26.7|44.3|H|||||20||Conquering Arathi Basin
8371|1455|69.7|89.7|A|||||51||Concerted Efforts
8372|1455|69.7|89.7|A|||||10||Fight for Warsong Gulch
8373|1424|50|57.2|A|||||25||The Power of Pine
8374|1455|69.7|89.7|A|||||20||Claiming Arathi Basin
8375|1455|69.7|89.7|A|||||51||Remember Alterac Valley!
8376|1451|49.7|37.5||2||8315||58|Raid|Armaments of War
8377|1451|49.7|37.5||3||8315||58|Raid|Armaments of War
8378|1451|49.7|37.5||4||8315||58|Raid|Armaments of War
8379|1451|49.7|37.5||5||8315||58|Raid|Armaments of War
8380|1451|49.7|37.5||7||8315||58|Raid|Armaments of War
8381|1451|49.7|37.5||8 9||8315||58|Raid|Armaments of War
8382|1451|49.7|37.5||11||8315||58|Raid|Armaments of War
8394|1417|45.7|45.7|A|||||40||Claiming Arathi Basin
8395|1417|45.7|45.7|A|||||50||Claiming Arathi Basin
8396|1417|45.7|45.7|A|||||60||Claiming Arathi Basin
8401|1440|61.9|83.8|A|||||40||Fight for Warsong Gulch
8402|1440|61.9|83.8|A|||||50||Fight for Warsong Gulch
8403|1440|61.9|83.8|A|||||60||Fight for Warsong Gulch
8409|1424|51.4|59|H|||8322||25||Ruined Kegs
8410|1454|38|37.8|H|7|2 6 8 96|||50||Elemental Mastery
8411|1416|80.5|66.9|H|7||||50||Mastering the Elements
8412|1416|80.4|66.8|H|7|2 6 8 96|8410||50||Spirit Totem
8413|1416|80.4|66.8|H|7|2 6 8 96|8412||50|The Temple of Atal'hakkar|Da Voodoo
8414|1422|42.8|84|A|2|1 3|||50||Dispelling Evil
8415|1455|23.6|6.6|A|2|1 3|||50||Chillwind Camp
8416|1422|52.2|83.6|A|2|1 3|8414||50||Inert Scourgestones
8417|1456|57.2|87.4||1||||50||A Troubled Spirit
8418|1422|42.8|84|A|2|1 3|8416||50|The Temple of Atal'hakkar|Forging the Mightstone
8419|1454|48.4|45.6||9||||50||An Imp's Request
8420|1448|41.6|45||9||||50||Hot and Itchy
8421|1448|41.6|45||9||8419 8420|1|50||The Wrong Stuff
8422|1448|41.6|45||9||8421||50|The Temple of Atal'hakkar|Trolls of a Feather
8423|1435|34.3|66.2||1||||50||Warrior Kinship
8424|1435|34.3|66.2||1||8423||50||War on the Shadowsworn
8425|1435|34.3|66.2||1||8424||50|The Temple of Atal'hakkar|Voodoo Feathers
8426|1413|26.7|44.3|H|||||20||Battle of Warsong Gulch
8427|1413|26.7|44.3|H|||||30||Battle of Warsong Gulch
8428|1413|26.7|44.3|H|||||40||Battle of Warsong Gulch
8429|1413|26.7|44.3|H|||||50||Battle of Warsong Gulch
8430|1413|26.7|44.3|H|||||60||Battle of Warsong Gulch
8436|1413|26.7|44.3|H|||||30||Conquering Arathi Basin
8437|1413|26.7|44.3|H|||||40||Conquering Arathi Basin
8438|1413|26.7|44.3|H|||||50||Conquering Arathi Basin
8439|1413|26.7|44.3|H|||||60||Conquering Arathi Basin
8458||||H|||||||Completes with The Corrupter
8460|1448|50.9|85||||||45||Timbermaw Ally
8461|1448|64.8|8.2||||||45||Deadwood of the North
8462|1448|50.9|85||||8460||45||Speak to Nafien
8464|1452|27.8|34.6||||||45||Winterfall Activity
8465|1448|64.8|8.2||||8461||45||Speak to Salfa
8466|1448|50.9|85||||8460||45||Feathers for Grazle
8467|1448|64.8|8.2||||8460||45||Feathers for Nafien
8469|1452|27.8|34.6||||8464||50||Beads for Salfa
8470|||||||||45||Deadwood Ritual Totem
8471|||||||||50||Winterfall Ritual Totem
8481|1448|65.2|2.6||||||45||The Root of All Evil
8551|1434|26.7|73.6||||||35||The Captain's Chest
8552|||||||||35||The Monogrammed Sash
8553|1434|26.6|73.6||||8552||35||The Captain's Cutlass
8554|1434|26.7|73.6||||8553||35||Facing Negolash
8619|35|39.1|18.1||||||||Morndeep the Elder
8635|1443|35.7|55.5||||||||Splitrock the Elder
8636|1428|82.2|46.5||||||||Rumblerock the Elder
8642|1432|33.3|46.5||||||||Silvervein the Elder
8643|1425|50|48||||||||Highpeak the Elder
8644|||||||||||Stonefort the Elder
8645|1421|44.9|41.1||||||||Obsidian the Elder
8646|1453|36.3|66.1||||||||Hammershout the Elder
8647|1419|58.8|51.6||||||||Bellowrage the Elder
8648|1458|66.6|38.2||||||||Darkcore the Elder
8649|1429|39.8|63.8||||||||Stormbrow the Elder
8650|1423|71.7|50.7||||||||Snowcrown the Elder
8651|1427|21.3|79||||||||Ironband the Elder
8652|1420|61.9|53.8||||||||Graveborn the Elder
8653|1426|46.8|51.6||||||||Goldwell the Elder
8654|1451|23.1|11.8||||||||Primestone the Elder
8670|1411|53.1|44.2||||||||Runetotem the Elder
8671|1446|36.3|80.5||||||||Ragetotem the Elder
8672|1452|61.4|37.8||||||||Stonespire the Elder
8673|1412|47.4|57.6||||||||Bloodhoof the Elder
8674|1434|27.6|74.2||||||||Winterhoof the Elder
8675|1436|56.7|47.1||||||||Skychaser the Elder
8676|1446|39|19||||||||Wildmane the Elder
8677|1454|40.9|33.9||||||||Darkhorn the Elder
8678|1456|73|23.4||||||||Proudhorn the Elder
8679|1444|76.7|37.9||||||||Grimtotem the Elder
8680|1413|62.7|36.7||||||||Windtotem the Elder
8681|1449|50.3|76.2||||||||Thunderhorn the Elder
8682|1441|45.4|50.1||||||||Skyseer the Elder
8683|1428|64.5|24.1||||||||Dawnstrider the Elder
8684|1446|51.5|27.8||||||||Dreamseer the Elder
8685|1444|62.5|31||||||||Mistwalker the Elder
8686|1413|45|58||||||||High Mountain the Elder
8688|1423|34.1|64.1||||||||Windrun the Elder
8713|1435|69.2|54.8||||||||Starsong the Elder
8714|1422|69|73||||||||Moonstrike the Elder
8715|1438|56.9|60.5||||||||Bladeleaf the Elder
8716|1434|53.1|18.5||||||||Starglade the Elder
8717|1413|51.4|30.7||||||||Moonwarden the Elder
8718|1457|33.5|14.3||||||||Bladeswift the Elder
8719|1451|49|37.7||||||||Bladesing the Elder
8720|1447|72.4|85.4||||||||Skygleam the Elder
8721|1439|36.8|46.7||||||||Starweave the Elder
8722|1422|66|47.8||||||||Meadowrun the Elder
8723|1448|37.7|53||||||||Nightwind the Elder
8724|1441|79.2|77.1||||||||Morningdew the Elder
8725|1440|35.5|48.9||||||||Riversong the Elder
8726|1452|55.6|43.7||||||||Brightspear the Elder
8727|1423|41.6|15.9||||||||Farwhisper the Elder
8744|1455|33.5|66.5||||||||A Carefully Wrapped Present
8746|1454|53.2|66.6|H|||||40||Metzen the Reindeer
8762|1455|33.4|67|A|||||40||Metzen the Reindeer
8763|1455|33.4|67|A|||8762||40||The Hero of the Day
8767|1455|33.5|65.6||1 3 4||||||A Gently Shaken Gift
8768|1455|33.6|66.3||||||20||A Gaily Wrapped Present
8769|1455|33.6|66.5||||||40||A Ticking Present
8788|1455|33.5|65.6||5 8 9 7 11||||||A Gently Shaken Gift
8798|1452|60.8|37.6||||5163||55||A Yeti of Your Own
8799|1454|53.2|66.6|H|||8746||40||The Hero of the Day
8803|1455|33.6|66.1||||||10||A Festive Gift
8827|1453|67.9|71.4|A|||||||Winter's Presents
8828|1453|67.9|71.4|H|||||||Winter's Presents
8861|1453|67.9|71.4|H|||||||New Year Celebrations!
8862|1450|53.6|35.3||||||10||Elune's Candle
8863|1450|53.6|35.3||||||||Festival Dumplings
8864|1450|53.6|35.3||||||||Festive Lunar Dresses
8866|1455|29.1|17||||||||Bronzebeard the Elder
8867|1429|32.5|53||||||||Lunar Fireworks
8868|1450|53.6|35.3||||||40|Raid|Elune's Blessing
8870|1453|37.1|64.7|A|||||||The Lunar Festival
8871|1453|37.1|64.7|A|||||||The Lunar Festival
8872|1453|37.1|64.7|A|||||||The Lunar Festival
8873|1454|40.8|30.5|H|||||||The Lunar Festival
8874|1454|40.8|30.5|H|||||||The Lunar Festival
8875|1454|40.8|30.5|H|||||||The Lunar Festival
8876|1450|53.8|35.3||||||25||Small Rockets
8877|1450|53.8|35.3||||||45||Firework Launcher
8878|1450|53.8|35.3||||||50||Festive Recipes
8879|1450|53.8|35.3||||||35||Large Rockets
8880|1450|53.8|35.3||||||45||Cluster Rockets
8881|1450|53.8|35.3||||||55||Large Cluster Rockets
8882|1450|53.8|35.3||||||55||Cluster Launcher
8883|1429|32.5|53||||8867||||Valadar Starsong
8893|1446|52.4|27||||2741||42||The Super Egg-O-Matic
8897|1453|63.8|70.7|A|||||||Dearest Colara,
8898|1455|32.4|66|A|||||||Dearest Colara,
8899|1457|42|42|A|||||||Dearest Colara,
8900|1454|51.2|70.2|H|||||||Dearest Elenia,
8901|1456|44.8|59.6|H|||||||Dearest Elenia,
8902|1420|60.6|59.6|H|||||||Dearest Elenia,
8903|1453|61.9|75.2|A|||||||Dangerous Love
8904|1458|66.8|44.4|H|||||||Dangerous Love
8905|1455|43.5|52.6|A|11|1 3 4 7 95|||58|Dungeon|An Earnest Proposition
8906|1455|43.5|52.6|A|3||||58|Dungeon|An Earnest Proposition
8907|1455|43.5|52.6|A|8|1 3 4 7 95|||58|Dungeon|An Earnest Proposition
8908|1455|43.5|52.6|A|2||||58|Dungeon|An Earnest Proposition
8909|1455|43.5|52.6|A|5||||58|Dungeon|An Earnest Proposition
8910|1455|43.5|52.6|A|4||||58|Dungeon|An Earnest Proposition
8911|1455|43.5|52.6|A|9||||58|Dungeon|An Earnest Proposition
8912|1455|43.5|52.6|A|1||||58|Dungeon|An Earnest Proposition
8913|1454|34.9|38.3|H|11||||58|Dungeon|An Earnest Proposition
8914|1454|34.9|38.3|H|3||||58|Dungeon|An Earnest Proposition
8915|1454|34.9|38.3|H|8|2 5 8|||58|Dungeon|An Earnest Proposition
8916|1454|34.9|38.3|H|5||||58|Dungeon|An Earnest Proposition
8917|1454|34.9|38.3|H|4||||58|Dungeon|An Earnest Proposition
8918|1454|34.9|38.3|H|7||||58|Dungeon|An Earnest Proposition
8919|1454|34.9|38.3|H|9||||58|Dungeon|An Earnest Proposition
8920|1454|34.9|38.3|H|1||||58|Dungeon|An Earnest Proposition
8921|1446|52.4|27.2||||8922 8923|1|58||The Ectoplasmic Distiller
8922|1455|43.5|52.6|A|||||58||A Supernatural Device
8923|1454|34.9|38.3|H|||||58||A Supernatural Device
8924|1446|52.4|27.2||||8921||58||Hunting for Ectoplasm
8925|1446|52.4|27.2||||8924||58||A Portable Power Source
8928|1446|52.4|27.2||||8925||58||A Shifty Merchant
8929|1455|43.5|52.6|A|||||58||In Search of Anthion
8930|1454|34.9|38.3|H|||||58||In Search of Anthion
8945|1423|26.2|11.3||||8929 8930|1|58|Dungeon|Dead Man's Plea
8946|||||||8945||58||Proof of Life
8947|1423|26.2|11.3||||8946||58||Anthion's Strange Request
8948|1423|26.2|11.3||||8947||58|Dungeon|Anthion's Old Friend
8949|||||||8948||58|Dungeon|Falrin's Vendetta
8950|||||||8949||58|Dungeon|The Instigator's Enchantment
8960|1455|43.5|52.6|A|||||58||Bodley's Unfortunate Fate
8961|1427|39.9|96.5||||8960 9032|1|58|Raid|Three Kings of Flame
8962|1427|39.9|96.5||1 8||8961||58||Components of Importance
8963|1427|39.9|96.5||9 11||8961||58||Components of Importance
8964|1427|39.9|96.5||3 4||8961||58||Components of Importance
8965|1427|39.9|96.5||2 5 7||8961||58||Components of Importance
8966|1427|39.9|96.5||1 8||8962||58|Dungeon|The Left Piece of Lord Valthalak's Amulet
8967|1427|39.9|96.5||9 11||8963||58|Dungeon|The Left Piece of Lord Valthalak's Amulet
8968|1427|39.9|96.5||3 4||8964||58|Dungeon|The Left Piece of Lord Valthalak's Amulet
8969|1427|39.9|96.5||2 5 7||8965||58|Dungeon|The Left Piece of Lord Valthalak's Amulet
8970|1427|39.9|96.5||||8966 8967 8968 8969||58||I See Alcaz Island In Your Future...
8977|1446|52.5|27.2|A|||8928||58||Return to Deliana
8979|1458|66.8|44.4|H|||8904||||Fenstad's Hunch
8980|1458|50|68.6|H|||8979||||Zinge's Assessment
8982|1458|66.8|44.4|H|||8980||||Tracing the Source
8983|1458|67.6|38.2|H|||8982||||Tracing the Source
8984|1458|70.8|28.8|H|||8983||||The Source Revealed
8985|1427|39.9|96.5||1 4||8970||58||More Components of Importance
8986|1427|39.9|96.5||11 2 7||8970||58||More Components of Importance
8987|1427|39.9|96.5||5 8||8970||58||More Components of Importance
8988|1427|39.9|96.5||3 9||8970||58||More Components of Importance
8989|1427|39.9|96.5||11 2 7||8986||58|Dungeon|The Right Piece of Lord Valthalak's Amulet
8990|1427|39.9|96.5||1 4||8985||58|Dungeon|The Right Piece of Lord Valthalak's Amulet
8991|1427|39.9|96.5||5 8||8987||58|Dungeon|The Right Piece of Lord Valthalak's Amulet
8992|1427|39.9|96.5||3 9||8988||58|Dungeon|The Right Piece of Lord Valthalak's Amulet
8994|1427|39.9|96.5||||8990 8989 8991 8992||58|Raid|Final Preparations
8995|1427|39.9|96.5||||8994||58|Raid|Mea Culpa, Lord Valthalak
8996|||||||8995||58||Return to Bodley
8997|1427|39.9|96.5|A|||8996||58||Back to the Beginning
8998|1427|39.9|96.5|H|||8996||58||Back to the Beginning
9015|||||||8950||58|Dungeon|The Challenge
9024|1453|61.9|75.2|A|||8903||||Aristan's Hunch
9025|1453|63.2|74.6|A|||9024||||Morgan's Discovery
9026|1453|61.9|75.2|A|||9025||||Tracing the Source
9027|1453|60.6|75|A|||9026||||Tracing the Source
9028|1453|50.5|60.6|A|||9027||||The Source Revealed
9029|1416|89.3|75.1||||9028 8984||||A Bubbling Cauldron
9032|1454|34.9|38.3|H|||||58||Bodley's Unfortunate Fate
9051|1449|71.6|76||11||9052||50||Toxic Test
9052|1449|71.6|76||11||9063||50||Bloodpetal Poison
9053|1449|71.6|76||11||9051||50|The Temple of Atal'hakkar|A Better Ingredient
9063|1457|34.8|8.6||11||||50||Torwa Pathfinder
9272|1434|30.6|90.6||||||49||Dressing the Part
9319|1453|49.5|71.7||||||50||A Light in Dark Places
9322|1453|49.5|71.7||||||||Wild Fires in Kalimdor
9323|1453|49.5|71.7||||||||Wild Fires in the Eastern Kingdoms
9324|1454|46.9|38.7|A|||||50||Stealing Orgrimmar's Flame
9325|1456|21.1|25.6|A|||||50||Stealing Thunder Bluff's Flame
9326|1458|62.6|66.9|A|||||50||Stealing the Undercity's Flame
9330|1453|38.9|62.3|H|||||50||Stealing Stormwind's Flame
9331|1455|64.6|24.8|H|||||50||Stealing Ironforge's Flame
9332|1438|56.6|92.3|H|||||50||Stealing Darnassus's Flame
9339|1454|46.8|38|H|||9332 9331 9330|1|50||A Thief's Reward
9362|1447|29.6|40.6||8||||60||Warlord Krellian
9364|1447|29.6|40.6||8||9362||60||Fragmented Magic
9365|1453|49.5|71.7|A|||9324 9325 9326|1|50||A Thief's Reward
9367|1453|49.5|71.7|A|||||||The Festival of Fire
9368|1454|46.8|38|H|||||||The Festival of Fire
9388|1438|56.5|92.2||||||||Flickering Flames in Kalimdor
9389|1438|56.5|92.2||||||||Flickering Flames in Eastern Kingdoms
9415|1451|50.7|34.7|A|||||53||Report to Marshal Bluewall
9416|1451|49|36.7|H|||||53||Report to General Kirika
9419|1451|33.3|51.1|A|||||53||Scouring the Desert
9422|1451|50.8|69.5|H|||||53||Scouring the Desert
9664|1423|71.5|49.7|A|||||55||Establishing New Outposts
9665|1423|70.3|47.9|H|||||55||Bolstering Our Defenses
55296|||||||||||Completed when turning in Chen's Empty Keg
65593|1458|85|25.6|H|9||||20||Hearts of the Lovers
65597|1458|85|25.6|H|9||65593||20||The Binding
65601|1454|47.2|46.6|H|9||||20||Love Hurts
65602|1453|39.2|85.2|A|9||||20||What Is Love?
65603|1453|39.2|85.2|A|9||65602||20||The Binding
65604|1454|48.2|45.6|H|9||65610||20||The Binding
65610|1454|63.6|50|H|9||65601||20||Wish You Were Here
76156|1456|39.6|65.6|H|1 7 11|2 6 8|||4||Stalk With The Earthmother
76160|1456|39.6|65.6|H|1 7 11|2 6 8|76156||4||Stalk With The Earthmother
76240|1456|39.6|65.6|H|1 7 11|2 6 8|76160||4||Stalk With The Earthmother
78088|1439|56.2|26.4|A|2|1 3|||22||A Strange Artifact
78089|1440|26.2|38.6|A|2|1 3|78088||22||Advice From Stormwind
78090|1453|48.6|49.2|A|2|1 3|78089||22||A Second Opinion
78091|1453|40|84.3|A|2|1 3|78090||22||Earning Your Salt
78092|1453|40|84.3|A|2|1 3|78091||22||It Must Be Destroyed
78093|1440|89.4|77|A|2|1 3|78092||22||Return to Delgren
78124|||||||||||Nar'thalas Almanac
78127|||||||||||The Dalaran Digest
78142|||||||||||Bewitchments and Glamours
78143|||||||||||Secrets of the Dreamers
78145|||||||||||Arcanic Systems Manual
78146|||||||||||Goaz Scrolls
78147|||||||||||Crimes Against Anatomy
78148||||A|||||||Runes of the Sorceror-Kings
78149|||||||||||Fury of the Land
78150|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|10|||Friend of the Library
78261|1421|47.1|71.1||4||||||The Horn of Xelthos
78307|1421|47.1|71.1||4||78261||||The Horn of Xelthos
78676|1421|47.1|71.1||4||78307||25||The Eye of Bhossca
78699|1421|47.1|71.1||4||78676||25||The Eye of Bhossca
78823|||||||||26||Terror of the Desert Skies
78830|1434|35.6|10.8||||78823||26||Terror of the Desert Skies
79007|1413|46.4|73.9|H|||||14||... and that note you found
79008|1436|37.5|50.7|A|||||14||... and that note you found
79091||||A|||||||Archmage Antonidas: The Unabridged Autobiography
79092||||A|||||||Archmage Theocritus's Research Journal
79093||||A|||||||Rumi of Gnomeregan: The Collected Works
79094||||H|||||||The Lessons of Ta'zo
79095||||H|||||||The Apothecary's Metaphysical Primer
79096||||H|||||||Ataeric: On Arcane Curiosities
79097|||||||||||Baxtan: On Destructive Magics
79192|1413|46.4|73.8||||79008 79007|1|14||Stepping Stones
79229|1443|47.5|54.6||||||30||Highway Robbery
79235|1443|62.3|39||||79229||30||On the Lam
79236|1434|27|77.2||||79235||30||Cherry for Your Thoughts?
79242|1434|27|77.2||||79236||30||No Honor Among Thieves
79358|1417|59.8|27.4|A|7|3|96264||30||Storm, Earth, and Fire
79360|1441|46|51.6|H|7|2 6 8 96|1531 1532 96136|1|30||Elemental Aid
79361|1441|53.6|42.8|H|7|2 6 8 96|79364||30||Storm, Earth, and Fire
79362|1431|72.6|47.6|A|||||18||Grant's Shield
79363|1431|72.6|47.6|A|||||18||Silvia's Sword
79364|1441|46|51.6|H|7|2 6 8 96|79360||30||Eyes on the Sky
79365|1416|80.4|63|H|7|2 6 8 96|||||With Wind Beneath Your Wings
79366|1441|46|51.6|H|7|2 6 8 96|79361||30||Heed My Call
79442|1441|46|51.6|H|7|2 6 8 96|79366||30||The Tempest's Weapons
79535|||||||||||Basilisks: Should Petrification be Feared?
79536|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|12|20||Greater Friend of the Library
79624|||||||||32||Anyone Can Cook
79677|1417|57.6|74.6||||79624||26||A Quick Grocery Run
79678|1417|57.6|74.6||||79677||26||Taste Testing
79939|1443|52.7|84.8|A|2|1 3|96438||35||The Broken Hammer
79940|1453|48.6|49.2|A|2|1 3|79939||35||A Lost Brother
79945||||A|2|1 3|79940||35||Orders from the Grand Crusader
79946|1453|48.6|49.2|A|2|1 3|79945||35|Scarlet Monastery|A Brother In Need
79947|||||||||||Geomancy: The Stone-Cold Truth
79948|||||||||||Defensive Magics 101
79949|||||||||||A Web of Lies: Debunking Myths and Legends
79950|||||||||||Demons and You
79951|||||||||||Mummies: A Guide to the Unsavory Undead
79952|||||||||||RwlRwlRwlRwl!
79963||||A|2|1 3|79946||35|Scarlet Monastery|By The Light's Grace
79970||||A|2|1 3|79963||35|Scarlet Monastery|Aeonas the Vindicated
79974|1442|39.6|49.9||||79980||14||Wet Job
79975|1432|49.5|12.8||||79974||14||Eagle's Fist
79976|1417|22.5|24.2||||79975||14||This Must Be The Place
79980|1442|40.8|52.5||||79192||14||Scramble
80056|||||||||||completed when accepting Returning to Port
80411|1416|84.4|80.3||4||80526||45||The Talisman of Kazdor
80453|1416|84.4|80.3||4||80411||45||Best Laid Plans
80454|1416|86|80||4||80453||45||One Last Drop
80455|1421|47.1|71.1||4||80454||45||Biding Our Time
80526|1416|84.4|80.3||4||||45||Fool Me Twice
81570|||||||||||Jarl Needs a Blade
81762|1453|37.6|31.6|A|2|1 3|79970||45||Some Good News
81764|1453|48.6|49.2|A|2|1 3|81762||45||The Mysterious Merchant
81765|1445|66.4|45.4|A|2|1 3|81764||45||Elrick, Paladin of the Silver Hand
81766||||A|2|1 3|81764||45||The Bloody Missive
81790|1448|44.6|52|A|2||||44||Materials of Significance
81879|||||||||||Aeonas: Journey to Felwood
81883|||||||||||Aeonas: Trust in a Friend
81884|||||||||||Gregory: You Can Trust Me... Probably.
81885|1448|45|52|A|2||81790||44||The Ritual
81900|1427|14.5|36.4||||||45||The Burning Beast
81917|1419|50.6|14.2||1 3 11||81900||45||Chains That Bind
81919|1419|50.6|14.2||3 11||81917||45||Brought to Heel
81924|1444|57.2|69||11||||40||Wisdom of the Guardians
81944|1424|67.4|14.8|A|2||||44||A Newly Discovered Purpose...
81947|||||||||||Sanguine Sorcery
81949|||||||||||Legends of the Tidesages
81952|||||||||||Everyday Etiquette
81953|||||||||||Stonewrought Design
81954|||||||||||Venomous Journeys
81955|||||||||||A Mind of Metal
81956|||||||||||Conjurer's Codex
82062|||||||||48|Blackrock Depths|Ever After
82084|||||8||||42||A Lesson in Literacy
82135|1448|45|52|A|2||81885||44||The Price of Hope
82208|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|12|30||Greater Friend of the Library
83934|1434|28.5|75.8||||||55||Show Me the Money!
83965|||||||||||Completed when killing Tendris Warpwood
83966|||||||||||Completed when killing Magister Kalendris
83968|||||||||||Completed when killing Illyanna Ravenoak
83969|||||||||||Completed when killing Immol'thar
83970|||||||||||Completed when killing Prince Tortheldrin
84135|1446|59.2|91.5||||||55||Beach Bot
84137|1446|59.2|91.5||||84135||55||Mechanical Romance
84138|1414|59.2|99.6||||84137||55||Frosty Favors
84146|1452|61.2|37||||84138||55||Red Bag Blues
84149|1455|43.2|52.1||||||58||An Earnest Proposition
84150|1455|43.5|52.5|A|2||||58||An Earnest Proposition
84154|1455|43.5|51.8||||||58||An Earnest Proposition
84155|1454|34.8|38.1||||||58||An Earnest Proposition
84156|1454|34.7|38.2||||||58||An Earnest Proposition
84157|1454|34.9|38||||||58||An Earnest Proposition
84159|1454|34.8|38.2||||||58||An Earnest Proposition
84160|1454|35|38|H|7||||58||An Earnest Proposition
84162|1454|34.8|38.2||||||58||An Earnest Proposition
84166|1455|43.5|52.5|A|2||8977||58||Just Compensation
84176|1454|35|38|H|7||8978||58||Just Compensation
84182|1423|26.2|11.3|A|2||9015||58||Anthion's Parting Words
84192|1423|26.2|11.3|H|7||9015||58||Anthion's Parting Words
84198|1455|43.5|52.5|A|2||8997||58||Saving the Best for Last
84208|1454|35|38|H|7||8998||58||Saving the Best for Last
84211|1428|53|24.8||||84146||58||Poacher's Den
84212|1452|61.2|37||||84211||58||Bookin' it Back
84213|1414|59.2|99.6||||84212||58||Rift Away
84318|1423|34|55.9||2||||54||Oi!
84319|1423|53.5|58.5||2||84318||54||Oh No Ye Don't!
84330|||||2||84319||54||A Wee Bit O' Necromancy
84332|1423|23|73.5||2||84414||54||A Thane's Gratitude
84377||||A|||||60|Blackrock Spire|End of the Dark Horde
84394|||||||81955 84398 79949 78145 79091 79092 79096 79535 79097 78142 81956 78147 79948 79950 81952 78149 79947 78146 84399 81949 84396 79951 78124 84402 84397 79093 78148 79952 81947 84401 78143 81953 79095 78127 84400 79094 84395 81954|35|50||Greater Friend of the Library
84395|||||||||||Undead Potatoes
84396|||||||||||Magma or Lava?
84397|||||||||||Northern Kalimdor - A Comprehensive Guide
84398|||||||||||A Study of the Light
84399|||||||||||Ka-Boom!
84400|||||||||||The Knight and the Lady
84401|||||||||||Scourge: Undead Menace or Misunderstood?
84402|||||||||||Necromancy 101
84414|1423|23|73.5||2||84330||54||Send Me On Me Way
86574|1442|48.6|39.8|A|||||20||Stonetalon Supply Run
86576|1442|47.2|61|H|||||18||Bloodfury Trinkets
86577|1448|51|81.8||||||48||A Sampling of Putrescence
86585|1432|31.8|86.2|A|||||10||Banner of the Fallen
86611|1448|42|47.4|A|||||48||Stag Lord's Bauble
86612|1448|42|47.4|H|||||48||Stag Lord's Bauble
86614|1432|50.6|53.4|A|||||13||Silver of the Waves
86615|1425|11.8|46.8|A|||||40||Treaty Obligations
86616|1425|14.4|42.6|A|||||45||Repurposed Totems
86620|1425|9.8|44.5|A|||||40||Fledgling Rescue
86667|1432|36.4|48.2|A|||||10||Snowbound
86746|1447|42|38.8|A|||||47||The Legashi Threat
86747|||||||86746||47||Legashi Horns
86752|1447|42|38.8||||||47||Report to Rageroar
86757|1440|49.4|67|A|||||27||Slowing the Orc Advance
86758|1432|81.8|61.8|A|||||12||Twisting the Knife
86777|1447|62.8|21.6||||||47||Master Feardred
86784|1420|58.3|50.4|H|||||4||Sticks and Bones
86791|1447|42.4|20.2||||86752||47||Missing Blackmaw Scouts
86792|1447|62.8|21.6||||||47||Thinning Their Forces
86796|1447|65.8|14.8||||||47||Later, Satyr
86797|1447|62.8|21.6||||86777||47||Return to Rageroar
86798|1447|42.4|20.2||||86797||47||Timbermaw Reinforcements
86799|1447|45.2|22.2||||||47||Encroaching Corruption
86804|1447|41.6|19.6||||86799||47||An Unlikely Source
86812|1447|41.6|19.6||||86927||47||Transmuted Tincture
86813|1447|41.6|19.6||||86812||47||Potential Panacea
86814|1448|65.2|2.6||||87346||47||Blackmaw Counter-Offensive
86925|1447|57.7|21||||86804||47||Toil and Trouble
86926|1447|57.7|21||||86925||47||Felfire Burn, Cauldron Bubble
86927|1447|57.7|21||||86926||47||Running Firewater
87288|1438|55.4|57.2|A|||||4||Soft Saber Pelts
87295|1419|63.4|16.8||||||46||Deflective Surface
87346|1448|65.2|2.6||||86798||47||Chieftain Bloodmaw
87451||||H|||||45||Memories of Rockard
87491|1437|45.7|16.6|A|||||27||Spark of Freedom
87492|1449|71.6|76||||||50||Uncanny Crystal
87494|||||||||||Microcrystal Contamination
87760|1439|36.6|45.6|A|||||15||Holy Diver
88756|1437|50|18.2|A|||||27||Bring Back a Bang
88807|1447|11.8|78.2|A|||||45||Slay the Spitelash
88809|1447|11.8|78.2|A|||||45||Preserving Eldarath
88812|1447|11.8|78.2|A|||||47||Reclaiming Ravencrest
88813|1447|11.8|78.2|A|||88809 88812||47||The Head of the Serpent
88821|1447|11.8|78.2|A|||||47||Making Contact
88857|1447|20.7|62|A|||||45||Saving a Sentinel
88884|1447|50.4|42.6|A|||88917||47||Highborne Tablets
88917|1447|50.4|42.6|A|||88821||47||Slithering Looters
89001|1447|12.6|77.2|A|||||45||Home on the Range
89013|1447|12.4|77.2|A|||||45||Gettin' Buzzed
89015|1447|12.6|77.2|A|||||50||Deadliest Catch
89037|1447|50.4|42.6|A|||88884||47||Murloc Thieves
89038|1447|50.4|42.6|A|||89037||47||A Monumental Task
89053|1447|50.4|42.6|A|||89038||47||Your Final Reward
89228|1447|12.6|77.2|A|||||45||Winter Frontier Fishery
89470||||A|||||47||Ill Tidings
90487|2482|73.2|81.8||||||54||Ancient Allies
90647|2482|73.2|81.8||||||54||The Staff of the Mountain
90702|2482|22.5|48.8|A|||||54||Disturbed Grave
90750|2482|15.6|54.6|A|||||54||More Work?
90789|1447|29.2|40.2||8||||60||Scalebeard
90813||||A|||||50||Pay Dirt!
90817|||||||||||Completed together with Pay Dirt!
90854|2482|14|54.8|H|||||54||Leather for Inclement Weather
90865|2482|18.8|61.8||||||54||Eyes of the Watchers
90902|1420|31|66.2|H|2|5|91282||2||Rediscovering the Light
91208|1420|31|66.2|H|2|5|||4||Coming to Terms
91209|1420|31|66.2|H|2|5|91208||4||Continue Your Training
91282|1420|60.2|52.6|H|2|5|||8||A Second Home
91285|1420|21.9|45.3|H|2|5|||7||Murlocs at the Gates
91294|1420|21.8|45.2|H|2|5|91285||8||Touring the Grounds
91316|1420|22.6|44.8|H|2|5|||8||Making Repairs
91317|1420|22.1|44.7|H|2|5|||9||The Tarnished
91488|1447|21.8|52|H|||||45||Home on the Range
91497||||H|||3505||44||Seals of the Sin'dorei
91500||||H|||91497||44||An Explosive Gambit
91531|1447|22.2|51.4|H|||91500||44||Revenge Exacted
91538||||H|||||44||Sin'dorei Tome of Summoning
91547|1447|22.4|51.4|H|||91538||44||Sin'dorei Tome of Summoning
91548|1454|48.2|45.6|H|||91547||44||Vek'zol
91564|2482|15.6|50.2|A|||||54||Itching for a Fixing
91568|1447|22.4|51.8|H|||||45||Long Walks on the Beach
91569|1447|22.4|51.8|H|||||45||Blue Gold
91607||||H|||||50||Pay Dirt!
91608|1447|21.8|52|H|||||45||Gettin' Buzzed
91610|1447|21.8|52|H|||||45||Winter Frontier Fishery
91611|1447|21.8|52|H|||||50||Deadliest Catch
91685|1447|22.4|51.8|H|||||45||Ley of the Land
91688|2482|15.6|54.6|A|||||54||To the Summit of Eternity
91696|2482|31.5|58.4||||||54||Open Season
91697|2482|21|80||||||54||Meet the Elders
91698|2482|31.6|58.6||||||54||Barkskin Breakout
91723|1429|65|69.8|A|||||7||Delicate Instruments
91724|1429|65|69.8|A|||91723||7||Delicate Instruments
91725|1429|63.2|72.6|A|||||7||Stolen Enchanting Supplies
91732|1429|82.6|63.8|A|||||7||Good Steel
91733|1429|76.6|72|A|||||7||Downstream
91734|1458|54.8|75.6|H|||||44||Remote Contact
91735|1454|55.6|34|H|||||44||Remote Contact
91737|1456|70.2|30.8|H|||||44||Remote Contact
91740||||A|||||7||Croaky's Head
91741||||A|||||1||Nibbled on Book
91743|1429|49.6|40.4|A|||92124||1||Rascally Rodents
91745|1429|49.6|40.4|A|||91743||1||Mining Consultant
91746||||A|||||7||Elmpaw's Head
91751|1429|46.2|62.2|A|||||5||Rough Wolf Pelts
91752|1429|47.2|32.2|A|||91745||1||The Big Picture
91753|1429|64.8|70.6|A|||||5||An Enchanting Lesson
91754|2482|54|84.2||||||54||Rub Some Dirt In It
91755|2482|54|84.2||||||54||Leaves to Ligatures
91758|1429|48.9|41.6|A|||91752||1||Follow That Kobold!
91770|2482|54|84.2||||||54||Bark Bite
91772|1429|51.2|40.9|A|||91758||1||Shhh! We're Hunting Kobolds
91775|1429|42.2|65.8|A|||91772||1||Book Return
91777|1429|42.2|65.8|A|||91775||1||Rare Books
91794|2482|13.6|53|H|||||54||Flags of Our Forebears
91858|1420|22.1|44.7|H|2|5|||18||Diplomatic Incident
91859|1421|43.4|41|H|2|5|91858||18||A Curious Pair
91860|1421|45.6|41.8|H|2|5|91859||18||A Grim Fate
91861|1421|65|34.2|H|2|5|91860||18||Into Fenris Keep
91862|1421|64|34|H|2|5|||18||Lumina Windsinger
91877|1447|60.8|66.4||||||55||Demon Hunter's Hunter
91881|2482|48.2|85.8|A|||||54||The Western Post
91882|1419|67.4|19.2|A|||||55||The Grand Alliance
91883|2482|54.2|63.8||||||55||Spear of the Skylord
91899|||||||||||A Sealed Crate
91900|||||||||||A Sealed Crate
91901|||||||||||A Sealed Crate
91902|||||||||||A Sealed Crate
91904|||||||||||A Sealed Crate
91905|||||||||||A Sealed Crate
91906|||||||||||A Sealed Crate
91907|||||||||||A Sealed Crate
91920|1421|53.4|12.6|H|||430||10||Wild Eyes
91921|1421|42.8|40.9|H|||91920||10||Return to Quinn
91923|2482|55.8|84.2||||||54||Celastrus the Bitter
91952|1448|51.2|82.2||||||55||The Source of the Corruption
92008|2482|60.2|61.4||||96796||54||Premiere Parts
92009|1452|61.2|37||||92008||54||Crate Expectations
92011|2482|60.2|61.4||||92009||54||Rubble Rummage
92014|2482|43.8|37.8|A|||92015||54||Fox Hole
92015|2482|43.8|37.8|A|||||54||Area Denial Skunks
92016|2482|68.4|46.6||||||56||Rootwork
92017|2482|68.4|46.6||||||56||Cleansing Winds
92020|1449|43.8|7.2||||||55||Hol'anyee's Big Book of Big Lizards
92064|2482|25.2|76|A|||92702||54||Tree Free
92065|1447|42.4|20.2||||86814||47|Blackmaw Hold|Blackmaw Reclamation
92066|1447|41.4|20||||||47|Blackmaw Hold|The Twin Bears
92067|||||||||45|Blackmaw Hold|Feeding Time!
92069|1447|42.4|42.6||||||45|Blackmaw Hold|Claws That Rend, Tusks that Gore
92070|||||||||47|Blackmaw Hold|A Lost Memento
92094||||A|||||52||Rocket Gnomes
92100|2482|22|56||||||54||Anywhere But Here
92102|1441|31.8|24.4|||2 4 6 8 96|92101||54||Praise
92109|1415|41.2|79.1|A|||||10||My First Alchemy Set
92110|1436|41|79|A|||||10||My First Real Potion
92111|2482|20.6|71.6||||||54||Of Friend and Fur
92124|1429|49.6|40.4|A|||91741||1||Book Inventory
92147|2482|54.4|63.8||||||55||Highfeather Helper
92169|2482|68.8|50.4||||90647||54||Paying Back the Pact
92171|2482|73.2|81.8||||||54||Taking to New Heights
92317|2482|27|50.2||||96939||54||Stolen Life
92328|2482|60.2|61.4||||92011||54||Siegecraft
92329|2482|60.2|61.4||||92328||54||Drum Up Trouble
92335|2482|60|49.2||||96931||54||Ashes of the Legion Ascent
92343|1456|75.6|31.2|H|||92346||45|Blackmaw Hold|Get to the Roots of It
92344|1457|35.2|8|A|||92345||45|Blackmaw Hold|Get to the Roots of It
92345|1447|11.8|78.2|A|||||45|Blackmaw Hold|Beneath Nordrassil
92346|1447|22.4|51.4|H|||||45||Beneath Nordrassil
92401|1421|44.4|43|H|||||15|Ruins of Lordaeron|A Frightened Request
92415||||A|||||15|Ruins of Lordaeron|Remember That I Love You
92421|1458|57.8|89.8|H|||||15|Ruins of Lordaeron|Light's Justice
92422|1420|65.2|60.2|H|||99156||15|Ruins of Lordaeron|The Wrath of Rath'mael
92432|1424|48.3|60.1|A|||||30|City of Dalaran|An Alarming Request
92433|2482|15.6|50.2|A|||||54||Now We're Cooking
92434|1424|61.6|20.9|H|||545 93680||30|City of Dalaran|Blood in the Streets
92446|2482|14|54.8|H|||||54||Head Scratcher
92449|2482|15.6|54.6|A|||||54||Blight No More
92456|1453|31.4|63|A|||||24|City of Dalaran|A Green Sample
92457|1421|68.6|45.2|A|||92432||24|City of Dalaran|Starving Arcane
92458|1421|68.6|45.2|A|||92432||24|City of Dalaran|Heart of Disruption
92459|1421|68.6|45.2|A|||92458||24|City of Dalaran|Friend of the Kirin Tor
92460|2521|42.8|23.4||||||1||Coming of Age
92461|2521|42.1|23.5||||92460||1||Harmony in Balance
92462|2521|43.4|24.8||||92460||1||Infestation Investigation
92463|2521|43.4|24.8||||92462||2||The Cirrusfly Queen
92464|2521|42.1|23.5||||92461||2||Elemental Unrest
92465|2521|47.3|21.9||||||2||Agitators
92466|2521|42.8|23.6|H|7||||3||Call of Earth
92467|2521|42.8|23.6|H|7||92466||3||Call of Earth
92468|2521|49.6|24|H|7||92467||3||Call of Earth
92469|2521|47.2|21.8||||92465||3||Return to Rorian
92470|2521|42.8|23.7||||92471||2||Foul Matriarch
92471|2521|42.1|23.5||||||4||Aetheen of the Gales
92472|2521|42.6|23.6||||92470||3||The Next Step
92473|2521|42.4|25.2||||92471||3||Aggressive Encroachment
92474|2521|43.6|24|||95 96|||2||Falling With Style
92479|1429|48.9|41.6|A|3|1 3 4 7 95|||||A Scribbled Letter
92481|2521|42.1|23.5|A|8||92461||2||A Student of the Arcane
92482|2521|42.1|23.5||3||92461||2||The Way of the Hunter
92483|2521|42.1|23.5||4||92461||2||At Home in the Shadows
92484|2521|42.1|23.5|H|7||92461||2||Embracing the Elements
92485|2521|42.1|23.5||11||92461||2||A Student of Nature
92489|1453|48.7|87.6|A|||||24|City of Dalaran|Power Overwhelming
92500|2482|54.2|63.8||||92171||54||A Bit of the Sky
92514|2521|45.6|45.4|H|||||4||Welcome to Shen'dar Village
92515|2521|44.6|44.4||||92514 93461|1|4||The Problem With Prideclaws
92516|2521|44.4|45||||92514 93461|1|4||Hippogryph Harassment
92517|2521|45.6|45.4||||93461 92514||4||The Criminal Element
92519|1417|73.4|36.4|H|||97539||30||Ward Restocking
92528|2521|46.8|56.2||||92529||5||Among the Faithful
92529|2521|44.8|45.4||||93036||5||Falaath Village
92532|2521|42.1|23.5||1||92461||2||The Warrior's Path
92533|2482|69|47.4||||||56||Twisted Tools
92542|||||||||||Completed after accepting quest Falaath Village
92544|2521|38.2|30.2||||||2||Al'Aketh Thugs
92550|2521|45.6|45.4||||92528||5||Havoc in the Highlands
92551|2521|45.2|45.2||||92528||5||Stolen Supplies
92553|2521|43.8|43.8||||92514 93461|1|4||Restocking the Larders
92579|2521|45.6|45.4|H|||92550 93927||6||To Valanaar
92591|2482|15.6|54.6|A|||||57||Final Death
92592|2482|14|54.8|H|||||57||Final Death
92593|2482|43.8|37.8|A|||96992||54||Avalanche of Corruption
92594|2482|60.2|61.4||||||54||Kindling, Kinda
92595|2521|43.6|44.8|H|||||4||The Windshapers
92596|2521|45|46.4|A|||92472||4||The High Order
92597|2521|43.3|24.9|A||95|92461||2||Reading the Leylines
92598|2521|42.6|24.4|H||96|||2||The Gift of Skysight
92609|2482|14|54.8|H|||||54||Feathers in Flight
92612|2482|73.2|81.8||||96131||54||Aid from Moonglade
92640|2521|66.2|76.6||||94568||6||Desperate Times
92642|2521|69.6|67||||93320||6||Disrupting Logistics
92643|2521|66.2|76.6||||92881||6||The Turncoat
92644|2521|56|58.8||||92643||6||Unfortunate News
92645|2521|69.6|67||||93320||6||Breaking the Breaker
92646|2521|65.2|50.4|H|||93958||7||Confront Lorthuna
92679|2521|62|73.2||||||5||Blood Tithe
92682|2521|46.6|81.8||||92679||5||Make Yourself Useful
92683|2521|46.6|81.8||||92679||5||Flutterfly Dust
92684|2521|46.6|81.8||||92679||5||Ornery Ornery Galestriders
92685|2521|46.6|81.8||||92682 92683 92684||5||The Hills Have Eyes
92693|2521|47.2|80||||92685||5||Standing Our Ground
92698|2521|48.6|78.2||||92679||5||What Is My Purpose?
92699|2521|66.2|76.6|A|||92701||4||The Supreme Magister
92700|2521|66.2|76.6|H|||92579||4||The Grand Skyseer
92701|2521|45.6|45.4|A|||92550 93927||6||To Valanaar
92702|2482|25.2|76|A|||92094||54||Branch Out
92703|2521|47|80.8||||92693||5||Deliver the News
92706|1413|62.6|37.5||||||15||WANTED: Bruuz
92707||||H|||||30||The Giant in the Den
92708|2521|59|79.6|H|||92700||7||A Grand Adventure
92709|2521|66.6|79.8|A|||92699||7||A Grand Adventure
92727|2521|66.2|79.8|A|||92699||4||The Missing Scholar
92741|2521|66.2|79.6|A|||92699||8||Unwelcome Visitors
92742|1436|52.5|53|A|||||9||Testing the Wells
92743|1443|74.8|68||||1369||30||A Conqueror's Crown
92744|1436|52.5|53|A|||||9||Murloc Gills
92745|1436|52.5|53|A|||92744 92742||9||The State of the Mines
92747|1436|52.5|53|A|||92745||9||Moonbrook Espionage
92748|1436|52.5|53|A|||92747||9||Explosive Consultation
92749|1453|61.8|30.8|A|||92748||9||A Dynamite Plan
92750|1453|61.8|30.8|A|||92748||9||Detonation at a Distance
92751|1453|80|70|A|||92750||9||Detonation at a Distance
92752|1453|61.8|30.8|A|||92749 92751||9||Explosive Consultation
92753|1436|52.5|53|A|||92752||9|Deadmines|Destruction in Deadmines
92754|1443|70.5|70.4||||||30||A New Need for Shadow Protection
92755|1443|35.5|92.2|A|||||30||Mysterious Mysticism
92814|1443|35.6|92||||||30||I Need a Tailor
92817|1443|34.5|87||||||30||Leather Technique
92818|1443|69.6|78||||||30||Big, No, MASSIVE Iron Axes
92819|1436|38.6|83.6|A|||92753||9|Deadmines|Destruction in Deadmines
92822|||||||||||Accepting Umarak's offer to change your centaur clan
92823|||||||||||Accepting Umarak's offer to change your centaur clan
92833|2482|68.8|50.4||||92169||54||Ve'han's Fall
92834|2521|66.6|79.8|A|||92840||6||Avenged Tenfold
92840|2521|66.6|79.8|A|||99260||5||Catching Wind
92841|1443|74.8|68||||92743||35||Valley of Bones
92842|1422|43|83.6||||||55||A Cousin Abroad
92844|2652|35.6|12||||92841||35||Mountain of Bones
92846|2652|35.6|12||||92841||35||Outcast Necromancers
92847|2652|35.6|12||||92844 92846||35||Corrupting Tears
92849|2521|53.3|72.1|A|||92727||4||The Missing Scholar
92850|2521|52|69.4|A|||92849||4||The Missing Scholar
92858|1444|31.1|43.9|A|||||39||WANTED: Ohk'zi
92859|1452|60.8|37.8||||||55||Shroud of the Winter Wilds
92860|2521|66.6|79.8|A|||92840||6||In Service of Zephras
92867|1417|27|57.2|A|||||32||Ground to Keep
92871|2521|59|79.6|H|||93746||6||In Service of Zephras
92872|1417|29.2|59.6|A|||||32||Dutiful Steps
92873|2652|35.6|12||||92847||35||Proof of Concept
92878|1444|74.8|44|H|||||36||Lost for Words
92880|2521|69.6|67||||92642 92645||6||Return to Valanaar
92881|2521|66.2|76.6||||92880||6||The High Elder's Request
92893|2652|35.6|12||||92873||35||No Mercy for the Weak
92894|2652|35.6|12||||92873||35||Bone Raising
92909|1436|51.6|32.2|A|||||8||Harvesting the Harvesters
92910||||A|||||8||Harvesting the Harvesters
92911|1436|51.6|32.2|A|||92910||8||Harvesting the Harvesters
92914|2652|43.5|34.1||||||35||Strange Pylons
92947|2521|61.2|71||||93065||7||Making Our Move
92959|2482|53.6|84.4||||||55||The Dying Ancients
92960|2482|43.8|32.2||||||54||Siphoned Ephemeral Essence
93016|2652|35|46.5||||96018||35||A Brief History Lesson
93030|1420|17.6|67.4|H|2|5|||50||The Knight of Mourning
93034|1443|36.2|79.2||||1373||35||Valley of Bones
93035|2652|20.9|22.5||||93034||35||Ravaging Ravagers
93036|2521|45.6|45.4||||92517||5||Infiltrating the Cult
93037|2652|20.8|22.7||||93034||35||Outing Outcasts
93041|2652|21|22.6||||93035 93037||35||Facing the Truth
93044|1443|36.2|79.2||||93041||35||A Cleansing Cry
93045|1443|36.2|79.2||||93044||35||Test Your Theory
93058|2652|20.8|22.3||||93045||35||Saving Our Own
93062|2652|20.9|22.6||||93045||35||Bone Burying
93065|2521|66.2|76.6||||92640||7||Prepare for Battle
93066|2652|35.6|12||||92893 92894||35||Bristleback Retreat
93072|2652|59.2|54||||93066||35||Long-Term Solutions
93089|2521|66.2|76.6|A|||94369||7||What Comes Next
93090|2521|66.2|76.6|H|||93836||7||What Comes Next
93122|2652|21|22.6||||93058 93062||35||Checking Things Out
93125|2652|34.1|78||||93058 93062||35||Going Home
93127|2482|68.8|50.4||||||54||Summit Sentries
93128|2652|20.9|22.9||||93122||35||Khan Jehn
93129|2652|59.2|54||||93066||35||Threat of Starvation
93159|2521|54|39||||||8||The Strange Hermit
93160|2521|54|39||||93159||8||The Forest's Bounty
93161|2521|58.1|24.1||||||||The Ancient Hilt
93163|||||||||40||Heart of the Obliterator
93165|2521|63.8|36||||94484||8||Mercy Falls on Deaf Ears
93172|2521|54|39||||93159||8||Free the Hollows
93175|||||||||||Reported completed in southern Zephras Isle
93176|1435|25|53.4||||||25||My Little Friends
93188|2652|59.2|54||||93072 93129||35||Return to Orgrul
93196|2652|35.6|12.8||||93188||35||Khan Jehn
93197|2482|70.8|51.4||||||56||Mending Communications
93224|1443|66.4|10.8|A|||||30||Carved Centaur Totems
93225|1443|56.2|59.4|H|||||30||Carved Centaur Totems
93226|1443|66.4|10.8|A|||||30||Buying Friendship: Magram
93227|1443|66.4|10.8|A|||||30||Buying Friendship: Gelkis
93269|1452|61.2|38.8||||93406||56||Top of the Post
93317|2521|60.6|72.6||||||4||Crab Season
93318|2521|43.4|45.9||||92514 93461|1|4||WANTED: Vulgara the Insatiable
93319|2521|44.4|45||||92514 93461|1|4||Pilfered Windstones
93320|2521|66.2|76.6||||92860 92871|1|6||Tower Defense
93341|2652|53|75.8||||93394||35||Forlorn Gardens
93362|2652|53|75.8||||93341||35||What They've Done to My Peonies
93383|2482|25.4|74.4|A|||96559||54||Contents Under Pressure
93394|2652|35|46.5||||93016||35||Meeting the Magister
93404|2652|69.4|71.8||||93594||35|Maraudon|Rot and Regret
93406|1452|61.2|38.8||||93197||56||Unfrozen Deliveries
93407|2482|68.8|50.4||||||57||A Thorn in the Paw
93422|2482|70.6|51.2||||||54||Blackthorne Blackout
93429|1435|24.8|32.4||||||30||Blood of My Blood
93430|1435|26.4|30.5||||||30||Taking the Bait Back
93443|1434|38|3|A|||||36||Lost Shipping Crate
93444|2482|68.6|44||||||56||Bait the Beast
93450|2652|42|78.8||||93394||35||Phantasmal Problems
93451|||||||||||Phantasmal Problems: completes with Phantasmal Problems
93458|||||||||||Completed by the 'Flag Tracking Quest' spell
93459|2521|63.8|36||||93165||8||More Al'Aketh Ears
93461|2521|45.6|45.4|A|||||4||Welcome to Shen'dar Village
93462|||||||||||Completed by the 'DNT Windshapers' spells
93463|||||||||||Triggered when turning in 'The High Order', likely a shared quest flag for either faction having completed their initial introduction quest.
93464|1435|26|31.4||||||30||The Visiting Mage
93465|1443|38.8|27.2||||93464||30||Notes on Draenethyst
93510|2482|8.8|46.4|||1 3 5 7 95|96550||54||Wake Memories
93521|2482|76.9|35.4||||||57||Challenger of the Gods
93546|2652|42|78.8||||93450||35||Spectral Iron Ore
93547|2482|68.8|50.4||||93407||57||A Thorny Solution
93551|1433|30.4|56.8|||1 3 5 7 95|93510||54||Praise
93552|2521|43.4|24||||92461||2||Harvesting Windstones
93567|2482|27.6|50.8||||92102 93551|1|56||Ends Meet
93568|||||||||35||Partially Digested Collar
93572|||||||||45||To Serve The Draenei
93574|||||||||35||Corpsefeeder's Carapace
93584|2482|69|49.8||||||56||Cult Closure
93585|1435|22|50.6|A|||||30||This Light of Mine
93594|2652|53|75.8||||93341||35||Word of the Woods
93601|2652|69.4|71.8||||93404||35||Passing the Blame
93604|2652|72.6|31.4||||93601||35||Agamaggan's Blood
93606|2652|72.6|31.4||||93604||35||Not on Squealing Terms
93609|||||||||35||Forlorn Necklace
93615|2482|31.4|50||||||54||Kits and Cats
93617|2482|28.6|43.2||||||54||Prey and Predator
93644|||||||||35||Tattered Journal
93653|||||||||||Barely Legible Journal Entry, Page I
93654|||||||||||Barely Legible Journal Entry, Page II
93655|||||||||||Barely Legible Journal Entry, Page III
93656|||||||||||Barely Legible Journal Entry, Page IV
93657|||||||||||Barely Legible Journal Entry, Page V
93658|||||||||||Barely Legible Journal Entry, Page VI
93659|||||||||||Barely Legible Journal Entry, Page VII
93660|||||||||||Barely Legible Journal Entry, Page VIII
93661|||||||||||Barely Legible Journal Entry, Page IX
93662|||||||||||Barely Legible Journal Entry, Page X
93663|1435|44.8|57.2|H|||||30||Lost in Transit
93678|1443|38.8|27.2||||93465||30||Abridged Notes on Draenethyst
93679|1435|26|31.4||||93678||45||Visions of Another
93680|1424|61.6|20.9|H|||||30|City of Dalaran|Key to the City
93684|1435|26|31.4||||93679||45||The Found One
93685|1419|51.8|35.4||||93684||45||To Serve Kum'isha
93686|1419|51.8|35.6||||93685||45||Kum'isha's Endeavors
93735|2521|59|79.6|H|||92700||4||The Broken Construct
93736|2521|58.2|78.2|H|||92700||4||Unwelcome Spirits
93737|2521|59|73|H|||93735||4||The Broken Construct
93738|2521|59|73|H|||93737||4||The Broken Construct
93739|1454|32|37.8|H||96|95350||7||Exploring the Horde
93740|2521|59|79.6|H|||93746||6||Blood for Blood
93746|2521|59|79.6|H|||93738||4||A Firm Response
93747|2482|73.2|81.8||||||54||Violence Into Verdure
93759|2482|73.2|81.8||||||54||The Bounty of Nature
93773|1450|56.2|30.4||||95006||54||The Pact
93786|2548|59.4|45.4|H|||||35||A Message in Blood
93787|2548|59.4|45.4|H|||||36||Food for the Taking
93788|2548|59.8|46|H|||||36||Borrowed Blades
93791|2521|62.9|77.4|A|8||||10||Speak with Belann
93797|2521|62.8|77.4|A|8||93791||10||Boughs in the Wind
93825|2482|20.8|79.8||||||54||Barkbound Blessings
93826|2482|21.6|79||||||54||Deal Dread to Deadwood
93827|2482|20.6|78.8||||||54||Windswept Wards
93831|2482|21|80||||92111||54||Sweetpaw Jam
93835|2521|65.2|50.4|A|||93958||7||Confront Lorthuna
93836|2521|59|79.6|H|||92646||7||The Fate of Zephras
93848|2482|68.8|50.4||||92833||54||Work Well Done
93926|2521|45.6|45.4||||92528||5||The Western Watch
93927|2521|42.4|62||||93926||5||A Last Request
93948|2521|45.6|45.4||||92550 93927||6||Deliver the Signet
93949|2521|66.2|76.6||||93948||6||Bugged
93951|2521|44.8|44.2||||92514 93461|1|4||A Little Beauty
93952|2482|20.6|71.6||||||54||Balance Through Strength
93958|2521|63.8|50.4||||92947||7||The Inner Sanctum
93963|1453|80.1|38.4|A||95|94947||7||Exploring the Alliance
93971||||H|||||36||Farholde Scouting Report
93976|2548|59.8|46|H|||93788||36||The Goblin Trader
94003|2521|59.8|72.8||1|95 96|||10||The Skybreaker Bulwark
94004|1416|38.4|61.2||||||||Craftsman's Writ: Elixir of Ogre's Strength
94006|2521|64|75||11|95 96|||10||The Great Ursera Spirit
94007|2521|45.2|44.2||3|95 96|||10||Taming the Beast
94013|2521|59.6|72.6||3|95 96|94979||10||Taming the Beast
94050|2521|59.6|72.6||3|95 96|94013||10||Training the Beast
94212|1417|48.8|55.8||||||||Craftsman's Writ: Elixir of Wisdom
94213|1440|60.2|72.4||||||||Craftsman's Writ: Lesser Mana Potion
94214|1431|81.4|19.8||||||||Craftsman's Writ: Shadow Protection Potion
94215|1424|62.2|69.2||||||||Craftsman's Writ: Free Action Potion
94216|1442|59|62.4||||||||Craftsman's Writ: Elixir of Lesser Agility
94217|1434|29.4|47.4||||||||Craftsman's Writ: Lesser Troll's Blood Elixir
94218|1441|77.2|77.4|H|||||||Craftsman's Writ: Elixir of Defense
94219|1437|50.2|37.8||||||||Craftsman's Writ: Draught of Water Breathing
94220|1416|30.4|61.2|H|||||||Craftsman's Writ: Pearl-Handled Dagger
94221|1417|48.8|55.8||||||||Craftsman's Writ: Golden Rod
94222|1440|78.4|68.8||||||||Craftsman's Writ: Iridescent Hammer
94223|1431|26.1|36.2||||||||Craftsman's Writ: Silver Skeleton Key
94224|1424|80|48.2||||||||Craftsman's Writ: Heavy Bronze Mace
94225|1442|59|62.4||||||||Craftsman's Writ: Rough Bronze Leggings
94226|1434|27.8|77||||||||Craftsman's Writ: Green Iron Gauntlets
94227|1441|79.4|75.6||||||||Craftsman's Writ: Big Bronze Knife
94228|1437|50.2|37.8||||||||Craftsman's Writ: Green Iron Boots
94229|1416|30.4|61.2||||||||Craftsman's Writ: Ornate Spyglass
94230|1417|34|23.2||||||||Craftsman's Writ: Explosive Sheep
94231|1440|82.2|50.8||||||||Craftsman's Writ: Moonsight Rifle
94232|1431|81.4|19.8||||||||Craftsman's Writ: Minor Recombobulator
94233|1424|80|48.2||||||||Craftsman's Writ: Practice Lock
94234|1442|59|62.4||||||||Craftsman's Writ: Shadow Goggles
94235|1434|27.4|77.4||||||||Craftsman's Writ: Gnomish Universal Remote
94236|1441|80.2|76||||||||Craftsman's Writ: Big Bronze Bomb
94237|1437|50.2|37.8||||||||Craftsman's Writ: Crafted Solid Shot
94238|1416|38.4|61.2||||||||Craftsman's Writ: Heavy Leather Ball
94239|1417|34|23.2||||||||Craftsman's Writ: Fine Leather Pants
94240|1440|64.6|80||||||||Craftsman's Writ: Herbalist's Gloves
94241|1431|81.4|19.8||||||||Craftsman's Writ: Dark Leather Tunic
94242|1424|80|39||||||||Craftsman's Writ: Pilferer's Gloves
94243|1442|59|62.4||||||||Craftsman's Writ: Heavy Quiver
94244|1434|28.2|74.4||||||||Craftsman's Writ: Dark Leather Shoulders
94245|1441|79.8|76.4||||||||Craftsman's Writ: Barbaric Gloves
94246|1437|50.2|37.8||||||||Craftsman's Writ: Red Whelp Gloves
94247|1416|30.4|61.2||||||||Craftsman's Writ: Lesser Wizard's Robe
94248|1417|34|23.2||||||||Craftsman's Writ: Blue Overalls
94249|1440|78.4|68.8||||||||Craftsman's Writ: Azure Silk Hood
94250|1431|81.4|19.8||||||||Craftsman's Writ: Small Silk Pack
94251|1416|80.2|62.6|H|||||||Craftsman's Writ: Phoenix Pants
94252|1442|59|62.4|A|||||||Craftsman's Writ: Red Woolen Boots
94253|1434|50.4|19.2|H|||||||Craftsman's Writ: Colorful Kilt
94254|1441|78.2|75.8||||||||Craftsman's Writ: Greater Adept's Robe
94255|1437|50.2|37.8|H|||||||Craftsman's Writ: Spider Silk Slippers
94256|1418|25.8|45||||||||Craftsman's Writ: Frost Protection Potion
94257|1443|50.4|86.6||||||||Craftsman's Writ: Lesser Invisibility Potion
94258|1445|35|38.2||||||||Craftsman's Writ: Lesser Stoneshield Potion
94259|1448|51.2|82.2||||||||Craftsman's Writ: Nature Protection Potion
94260|1444|72.4|52.4||||||||Craftsman's Writ: Catseye Draught
94261|1450|56.2|30.4||||||||Craftsman's Writ: Great Rage Potion
94262|2548|76.8|54.2||||||||Craftsman's Writ: Mana Potion
94263|1427|41|58.4||||||||Craftsman's Writ: Fire Protection Potion
94264|1435|62.2|52.8||||||||Craftsman's Writ: Shadow Oil
94265|1446|50.8|27||||||||Craftsman's Writ: Goblin Rocket Fuel
94266|1425|80|55.4||||||||Craftsman's Writ: Elixir of Agility
94267|1449|43.6|7.4||||||||Craftsman's Writ: Wildvine Potion
94268|1418|44.4|11.4||||||||Craftsman's Writ: Steel Plate Helm
94269|1443|62.2|38.8||||||||Craftsman's Writ: Inlaid Mithril Cylinder
94270|1445|40.8|28||||||||Craftsman's Writ: Steel Weapon Chain
94271|1448|50.8|81.6||||||||Craftsman's Writ: Ornate Mithril Shoulders
94272|1444|72.4|52.4||||||||Craftsman's Writ: Blue Glittering Axe
94273|1450|51.2|42.2||||||||Craftsman's Writ: Moonsteel Broadsword
94274|2548|76.8|54||||||||Craftsman's Writ: Golden Scale Coif
94275|1427|38.6|28.4||||||||Craftsman's Writ: Solid Sharpening Stone
94276|1435|62.2|52.8||||||||Craftsman's Writ: Wicked Mithril Blade
94277|1446|52.4|28.4||||||||Craftsman's Writ: Truesilver Rod
94278|1425|26.6|48.4||||||||Craftsman's Writ: Golden Scale Gauntlets
94279|1449|71.6|76||||||||Craftsman's Writ: Heavy Mithril Axe
94280|1418|67.6|51.4||||||||Craftsman's Writ: Mechanical Dragonling
94281|1443|62.2|38.8||||||||Craftsman's Writ: Advanced Target Dummy
94282|1445|54|56.4||||||||Craftsman's Writ: Craftsman's Monocle
94283|1448|51.2|82||||||||Craftsman's Writ: Goblin Land Mine
94284|1444|72.4|52.4||||||||Craftsman's Writ: Catseye Ultra Goggles
94285|1450|53.2|42.6||||||||Craftsman's Writ: Unstable Trigger
94286|2548|76.8|54||||||||Craftsman's Writ: Flash Bomb
94287|1427|41|58.4||||||||Craftsman's Writ: Fire Goggles
94288|1435|70|41.4||||||||Craftsman's Writ: Mithril Frag Bomb
94289|1446|52.2|26.8||||||||Craftsman's Writ: Gyromatic Micro-Adjuster
94290|1425|26.8|48.4||||||||Craftsman's Writ: Mechanical Repair Kit
94291|1449|44|7.2||||||||Craftsman's Writ: Dark Iron Bomb
94292|1418|61.8|54.2||||||||Craftsman's Writ: Comfortable Leather Hat
94293|1443|38.8|27.2||||||||Craftsman's Writ: Guardian Cloak
94294|1445|54|56.4||||||||Craftsman's Writ: Dusky Bracers
94295|1448|50.8|81.6||||||||Craftsman's Writ: Wild Leather Helmet
94296|1444|72.4|52.4||||||||Craftsman's Writ: Wild Leather Shoulders
94297|1450|53.2|42.6||||||||Craftsman's Writ: Quickdraw Quiver
94298|2548|76.8|54||||||||Craftsman's Writ: Swift Boots
94299|1427|38.4|27.8||||||||Craftsman's Writ: Nightscape Shoulders
94300|1435|62.2|52.8||||||||Craftsman's Writ: Big Voodoo Mask
94301|1446|67|22.4||||||||Craftsman's Writ: Big Voodoo Robe
94302|1425|80|55.4||||||||Craftsman's Writ: Turtle Scale Breastplate
94303|1449|43.2|7.8||||||||Craftsman's Writ: Thick Leather Ammo Pouch
94304|1418|42.4|52.8||||||||Craftsman's Writ: Mageweave Bag
94305|1443|62.2|39.6||||||||Craftsman's Writ: Shadoweave Gloves
94306|1445|46|57||||||||Craftsman's Writ: Crimson Silk Robe
94307|1448|51.2|81.6||||||||Craftsman's Writ: Shadoweave Robe
94308|1448|41.4|44.8||||||||Craftsman's Writ: Enchanted Mageweave Pouch
94309|1450|51.8|32.8||||||||Craftsman's Writ: Star Belt
94310|2548|76.8|54||||||||Craftsman's Writ: Black Mageweave Vest
94311|1427|37.6|26.6||||||||Craftsman's Writ: Red Mageweave Pants
94312|1435|70|41.4||||||||Craftsman's Writ: Orange Martial Shirt
94313|1446|51|27.4||||||||Craftsman's Writ: White Bandit Mask
94314|1425|33.6|75.2||||||||Craftsman's Writ: Cindercloth Robe
94315|1449|43.6|7.2||||||||Craftsman's Writ: Earthen Silk Belt
94316|1447|29.2|40.2||||||||Craftsman's Writ: Potion of Demonslaying
94317|1419|51.8|35.4||||||||Craftsman's Writ: Dreamless Sleep Potion
94318|1428|12.4|31.4||||||||Craftsman's Writ: Greater Fire Protection Potion
94319|1430|47.2|75||||||||Craftsman's Writ: Draught of Detect Demon
94320|1423|44.1|6.7||||||||Craftsman's Writ: Gift of Arthas
94321|||||||||||Craftsman's Writ: Flask of Chromatic Resistance
94322|1451|82|18||||||||Craftsman's Writ: Limited Invulnerability Potion
94323|1422|59.4|53.2||||||||Craftsman's Writ: Major Rejuvenation Potion
94324|1452|64.8|33||||||||Craftsman's Writ: Distilled Firewater
94325|1447|30|40.2||||||||Craftsman's Writ: Radiant Circlet
94326|1419|51.8|35.4||||||||Craftsman's Writ: Radiant Belt
94327|1428|38.2|35||||||||Craftsman's Writ: Orcish War Leggings
94328|1430|48|68.2||||||||Craftsman's Writ: Mithril Spurs
94329|||||||||||Craftsman's Writ: Imperial Plate Chest
94330|||||||||||Craftsman's Writ: Darkrune Gauntlets
94331|||||||||||Craftsman's Writ: Huge Thorium Battleaxe
94332|||||||||||Craftsman's Writ: Arcanite Skeleton Key
94333|1452|60.8|38.6||||||||Craftsman's Writ: Ebon Shiv
94334|1447|30|40.2||||||||Craftsman's Writ: Masterwork Target Dummy
94335|1419|51.8|35.4||||||||Craftsman's Writ: Green Lens
94336|1428|38.2|35||||||||Craftsman's Writ: Lifelike Mechanical Toad
94337|1430|47.2|75||||||||Craftsman's Writ: Gnomish Alarm-O-Bot
94338|1423|69.8|53.7||||||||Craftsman's Writ: Goblin Jumper Cables XL
94339|2482|59.9|62.7||||||||Craftsman's Writ: Field Repair Bot 74A
94340|1451|48.8|37||||||||Craftsman's Writ: Truesilver Transformer
94341|1422|65.4|76||||||||Craftsman's Writ: Sniper Scope
94342|||||||||||Craftsman's Writ: Tranquil Mechanical Yeti
94343|||||||||||Craftsman's Writ: Wicked Leather Pants
94344|||||||||||Craftsman's Writ: Gordok Ogre Suit
94345|||||||||||Craftsman's Writ: Volcanic Breastplate
94346|1430|47|75.2||||||||Craftsman's Writ: Runic Leather Headband
94347|1423|71.6|50.2||||||||Craftsman's Writ: Wicked Leather Bracers
94348|1452|53.8|90.2||||||||Craftsman's Writ: Chimeric Vest
94349|||||||||||Craftsman's Writ: Heavy Scorpid Helm
94350|1422|38|72.6||||||||Craftsman's Writ: Runic Leather Bracers
94351|1452|61.6|37.8||||||||Craftsman's Writ: Frostsaber Boots
94352|1447|30|40.2||||||||Craftsman's Writ: Wizardweave Turban
94353|1419|51.8|35.4||||||||Craftsman's Writ: Runecloth Bag
94354|1428|12.4|31.4||||||||Craftsman's Writ: Runecloth Boots
94355|1430|47|75.2||||||||Craftsman's Writ: Tuxedo Jacket
94356|1423|8.6|20||||||||Craftsman's Writ: Felcloth Boots
94357|||||||||||Craftsman's Writ: Cenarion Herb Bag
94358|1451|67|69.6||||||||Craftsman's Writ: Shadoweave Mask
94359|1422|49.8|77.6||||||||Craftsman's Writ: Ghostweave Vest
94360|1452|57.6|88.2||||||||Craftsman's Writ: Soul Pouch
94369|2521|66.6|79.8|A|||93835||7||The Fate of Zephras
94373|1426|28.8|66.2|A|7|3|98581||4||Call of Earth
94374|1426|28.8|66.2|A|7|3|94373||4||Call of Earth
94375|1426|24.9|61.9|A|7|3|94374||4||Call of Earth
94411|2521|43.6|44.8|H|||92595||4||Meddlesome Mages
94413|2521|45|46.4|A|||92596||4||A Magical Affront
94414|2521|43.8|24||||||2||The Anchors of Zephras
94427|1420|22.1|44.7|H|2|5|||12||A Lesson in Divinity
94434|1458|65.6|37.8|H|2|5|||12||A Lesson in Divinity
94435|1458|65.6|37.8|H|2|5|||12||A Lesson in Divinity
94436|1420|22.1|44.7|H|2|5|94435||12||A Lesson in Divinity
94438|1420|22|44.6|H|2|5|94436||12||A Lesson in Divinity
94440|1420|86.6|47.6|H|2|5|94438||12||A Lesson in Divinity
94441|1420|21.9|44.5|H|2|5|94440||12||A Lesson in Divinity
94449|1455|47.1|13.5|A|7|3|||10||Call of Fire
94465|1426|87.9|44.8|A|7|3|94449||10||Call of Fire
94466|1432|32.2|66|A|7|3|94465||10||Call of Fire
94467|1432|32.2|66|A|7|3|94466||10||Call of Fire
94468|1432|31.8|64.5|A|7|3|94467||10||Call of Fire
94479|2482|75.3|77.4||||||54||One Person's Trash
94480|2548|59.4|45.4|H|||||36||A Gift From Our Enemies
94481|2548|58.6|44.5|H|||94480||36||A Serving of Strength
94483|2548|59.4|45.4|H|||||36||Show Them How It's Done
94484|2521|64|75||||||8||Unnerving Silence
94485|2521|61.6|39.2||||94484||8||Tears of the Lady
94486|2521|61.6|39.2||||94484||8||Feathers for Binding
94487|2521|61.6|39.2||||94484||8||Unwanted and Unworthy
94488|2521|61.6|39.2||||94485 94486 94487||8||The Ties That Bind
94489|2521|61.6|39.2||||94485 94486 94487||8||The Wounds of Betrayal
94490|2521|65.4|36.2||||94485 94486 94487||9||Ripped Missive
94491|2521|61.6|39.2||||94490||8||The Fate of the Den
94494|1455|47.2|12.2|A|7|3|||20||Call of Water
94495|1432|41.8|18.9|A|7|3|||20||Call of Water
94497|1437|65.7|76.4|A|7|3|94495||20||Call of Water
94499|1437|65.7|76.4|A|7|3|94497||20||Call of Water
94500|1437|65.7|76.4|A|7|3|94499||20||Call of Water
94501|1437|65.7|76.4|A|7|3|94500||20||Call of Water
94502|1432|41.8|18.9|A|7|3|94501||20||Call of Water
94503|1436|45.6|59.9|A|7|3|94502||20||Call of Water
94504|2482|21.6|79||||||54||Barkskin Beginnings
94505|1436|46.3|59.3|A|7|3|||20||Call of Water
94532|2548|60.4|47.8|H|||96109||36||Gnoll Infestation
94533|2548|60.4|47.8|H|||96109||36||Snargl's Snout
94535|2548|59.8|46|H|||96109 96105||36||Bristle Hills Bandits
94556|2548|73.5|24.7|H|||||36||Jom-jom's Escape
94568|2521|66.2|76.6||||92644||6||The Cult's True Plans
94613|2548|66.6|81|A|||||36||My Kingdom for a Horse
94614|2548|54.6|72.8|A|||||36||Freshwater Fiends
94615|2548|54.6|72.8|A|||94613||36||Foal Play
94617|2548|54.6|72.8|A|||94615||36||Coyote Huntin'
94618|2548|54.6|72.8|A|||||36||Wheeler's Fleeing Steeds
94638|2521|69.8|61.6||11|95 96|92840||10||Strength and Mercy
94668|2548|64.5|14.8|H|||95424 95425||36||Bloodmaster's Ring
94669|2548|65.6|21.4|H|||94668||36||Pay to Play
94670|2548|65.6|21.4|H|||94669||36||Bloodmaster's Ring
94672|2548|59.4|44|H|||||36||Encroaching Twilight
94678|2548|39.5|74.6|A|||||36||Gnoll Infestation
94679|2548|39.5|74.6|A|||||36||Snargl's Snout
94680|2548|59.4|44|H|||||36||Twilight Missives
94727|2548|59.4|44|H|||94680||36||Digging for Answers
94733|2548|65.6|21.4|H|||94964||36||Our Ogre Friend
94734|2548|66.8|17.2|H|||94733||36||A Boar's Delight
94737|2548|66.8|17.2|H|||94734||36||A Treat for a Friend
94739|2548|65.6|21.4|H|||94670||36||Bloodmaster's Ring
94744|2548|59.4|45.4|H|||95428||38||The Wayward Warrior
94745|2548|33.4|38|H|||94744||38||Carving a Path
94748|2548|33.4|38|H|||94744||38||Break Their Chains
94768|2548|33.4|38|H|||94748 94745||38||Bring Me His Head
94773|1453|49.7|44.9|A|5|1|||10||Divine Grace
94774|1429|43.3|65.7|A|5|1|||10||Divine Grace
94775|1438|55.4|56.8|A|5|1|||10||Divine Grace
94776||||A|5|1|||||Divine Grace
94777|1453|35.5|63.4|A|5|1|||10||Divine Grace
94778|1455|23.6|7|A|5|1|||10||Divine Grace
94779||||A|5|1|||||Divine Grace
94782|2482|48.2|85.8|H|||||54||The Western Post
94789|1455|47.2|12.2|A|7|3|||30||Call of Air
94792|1429|41.1|66.3|A|3|1|||10||Taming the Beast
94793|1429|41.1|66.3|A|3|1|94864||10||Training the Beast
94817|1455|24.8|9.4|A|5|7|||10||Confounding Flash
94818|1455|24.8|9.4|A|5|7|||20||Contingency Plan
94819|1453|49.7|44.9|A|5|7|||20||Contingency Plan
94821|1453|49.7|44.9|A|5|7|||10||Confounding Flash
94822|1429|43.4|65.6|A|5|7|||10||Confounding Flash
94823|1438|55.4|56.8|A|5|7|||10||Confounding Flash
94824|1426|47.3|52.2|A|5|7|||10||Confounding Flash
94829|2548|52.8|42.4|A|||||36||What We Lost
94832|2482|15.6|54.6|A|||||54||Belle's Ring
94841|1443|64.6|10.3|A|||||36||Lost Shipping Crate
94842|2548|41|62.8|A|||||36||Unsavory Plant Food
94843|2548|41|62.8|A|||||36||From Seed to Sprout
94857|2548|46.1|71|A|||||36||If a Tree Falls, and No One Hears...
94858|2548|52.8|42.4|A|||94829||36||All That's Left
94861|2548|41.4|64.5|A|||||36||Helping Hands
94863|1429|41.1|66.3|A|3|1|94792||10||Taming the Beast
94864|1429|41.1|66.3|A|3|1|94863||10||Taming the Beast
94872|1443|56.2|59.4|H|||||30||Buying Friendship: Magram
94873|1443|56.2|59.4|H|||||30||Buying Friendship: Gelkis
94877|2548|66.6|81|A|||||36||Saving Sunnyglade
94879|2548|66.6|81|A|||||36||Scraps of Knowledge
94881|2548|66.6|81|A|||||36||Curious Trinkets
94884|2548|47.6|47.2|A|||||36||An Unsettling Discovery
94885||||A|||||36||Field Marshal's Log
94886|2548|66.6|81|A|||||38||The Western Front
94887|2548|66.6|81|A|||94885||36||Saving Marshal Ryan
94888|2548|30.7|49.1|A|||||38||No Soldier Left Behind
94889|2548|30.7|49.1|A|||||38||Carving a Path
94890|2548|30.7|49.1|A|||||38||Bring Me His Head
94891|2548|30.7|49.1|A|||94890||38||News to Farholde
94892|2548|26.2|40.8|A|||94887||36||Dying Wish
94893|2548|66.6|81|A|||94892||36||Delivering Closure
94894|2548|66.6|81|A|||||38||The Twilight Threat
94895|1443|23.4|72.6|H|||||36||Lost Shipping Crate
94896|2521|65.8|74.4||||||8||Aid For The Refugees
94897|2521|65.8|74.4||||||8||The Fate of a Loved One
94907|2548|66.6|81|A|||||36||A Small Favor
94911|1412|33.4|22.5|H|11|96|||10||Child of Nature
94912|1416|11.8|56.6|A|11|95|||10||Child of Nature
94913|1456|76.4|27.4|H|11|96|||10||Moonglade
94914|1453|35.9|67.3|A|11|95|||10||Moonglade
94923|2548|43.4|82.6|A|||||36||Hats Off
94924|2548|59.3|63.8|A|||||36||Hunting the Hunters
94925|2548|59.5|63.9|A|||||36||A Fur Trade
94926||||A|||||38||Drop the Hammer
94927||||A|||||38||Dunston Checks Out
94928|2548|59.5|63.9|A|||94925||36||A Few Furs for Friz
94930|1441|45|49.2|H|||||36||Lost Shipping Crate
94931|2548|41|62.8|A|||||36||Stolen Saws
94946|2521|66.6|79.9|A|||93089||7||The Magical City of Dalaran
94947|1416|12.3|56.4|A||95|94946||7||Welcome to Azeroth
94961|2548|47.4|51.2||||||36||Biting the Hand
94962|2548|65.6|21.4|H|||94739||36||Bloodmaster's Ring
94963|2548|47.3|51.3||||94961||36||Biting the Hand
94964|2548|65.6|21.4|H|||94962||36||Bloodmaster's Ring
94965|2548|65.6|21.4|H|||94737||36||Bloodmaster's Ring
94968|2548|59.4|45.4|H|||95278||40|Krol'dok Stronghold|Eye of Mugg
94971|1420|22|44.6|H|2|5|97022||40||A Paladin's Steed
94972|2548|59.4|44|H|||95278||39|Krol'dok Stronghold|Tome of Twilight
94973||||H|||||38|Krol'dok Stronghold|Krol'dok Moulding
94974|2548|59.8|46|H|||94973||38|Krol'dok Stronghold|Key Ingredients
94975|2548|33.4|38|H|||94768||38|Krol'dok Stronghold|A Token of Vengeance
94978|2521|59.6|72.6||3|95 96|||10||Taming the Beast
94979|2521|59.6|72.6||3|95 96|94978||10||Taming the Beast
94980||||A|||||38|Krol'dok Stronghold|Krol'dok Moulding
94981|2548|64.4|82|A|||94980||38|Krol'dok Stronghold|Key Ingredients
94982|2548|66.6|81|A|||||40|Krol'dok Stronghold|Eye of Mugg
94983|2548|30.7|49.1|A|||||38|Krol'dok Stronghold|Twilight Mementos
94984|2548|66.6|81|A|||94907||39|Krol'dok Stronghold|Tome of Twilight
94992|2548|53.4|66.4|A|||||36||Rescue Roundup
94997|2548|30.7|49.1|A|||94983||38|Krol'dok Stronghold|Lingering Essence
94998|2548|66.6|81|A|||94997||38|Krol'dok Stronghold|Curios of Curiosity
94999|2548|43.5|82.5|A|||||36||Eyes for the Watchman
95006|1450|41|43.6||||96209||54||Stolen Power
95026|2482|14|54.8|H|||||54||Blight No More
95027|2482|15.6|50.2|A|||||54||Feathers in Flight
95033|2548|58.2|45.2|H|||||40||On the Other Side
95034|1421|43.2|41|H|2|5|||18||The Debt
95036|1421|43.2|41|H|2|5|95034||20||A Moon-Kissed Blade
95041|1455|67.7|44.2|A|||||7||Data Hoaders
95042|1440|11.8|34.4|H|2|5|||20||Seeking the Kor Gem
95059|2548|77|52.8|A|||||36||Frazzlespark's Crate
95062|2548|77|52.8|H|||||36||Frazzlespark's Crate
95063|2548|65.6|21.4|H|||94965||36||Bloodmaster's Ring
95064|2548|59.5|63.9|A|||||36||Preventative Measures
95065|1453|26.2|47|A|||||7||Fishin' Time
95066|2548|59.5|63.9|A|||||36||The Rog'mar Situation
95111|1421|43.4|41|H|2|5|95036||20||An Underrated Talent
95118|2548|79.4|52.6||||||36||Saltwater Savages
95119|2548|79.4|52.6||||||38||Unfriendly Competition
95120|2548|78.5|53.9||||||36||WANTED: Old Rot-Chum
95121|2548|78.8|54.2||||||36||A Taste of the Sea
95122|2548|79.4|52.6||||95119||38||Unchecked Expansion
95123|2548|79.4|52.6||||95119||38||A Blast Ye Scurvy Dogs!
95124|2548|79.4|52.6||||95122 95123||38||Admiral Lamora
95125|1424|60.4|26|H|2|5|95111||20||Ott's Masterwork
95126|1424|60.4|26|H|2|5|95125||20||The Moonsilver Blade
95140|1421|43.2|41|H|2|5|95126||20||Old Fire-Eye
95141|1434|32.2|28.8|H|||||36||Report to Rog'mar
95143|1417|74.6|36.4|H|||||36||Finding Tan'jani
95144|1446|52.4|27.8||||||36||Overseas Delivery
95147|2548|23.6|67.9|A|||||36||The Lost Scout
95148|2548|39.5|74.6|A|||95147||36||Southern Watch Gnoll Report
95156|2548|66|79.6|A|||||36||Stuff 'Em and Stick 'Em
95161|1453|56.2|54.2|A|||92415||15|Ruins of Lordaeron|Remember That I Love You
95162|2548|70.6|28|H|||||38||Paletusk Harvesting
95163|2548|70.6|28|H|||||38||Drive Them Back
95165|2548|79.4|52.6||||95122 95123||38||See Ya, Scallywags!
95183|2548|67.2|21.6|H|||95424 95425||38||Step One: Rock
95184|2548|66|79.6|A|||||36||The Sharpest of Blades
95189||||A|||||15|Ruins of Lordaeron|Crest of Lordaeron
95194|1453|78.4|70.6|A|||||48|Alcaz Prison|Our Man in Theramore
95195||||A|||||16|Ruins of Lordaeron|Bloodied Insignia
95196|1445|66.2|45.2|A|||95194||48|Alcaz Prison|Watch Yer Back
95198|1445|63.4|42.4|A|||95196||48|Alcaz Prison|The Return of the King?
95204||||H|||||15|Ruins of Lordaeron|Crest of Lordaeron
95212|1426|63.1|49.9|A|||||7||Never Saddle on Quality
95213||||A|||||7||Stolen Blasting Powder
95214|1426|69|54.8|A|||||7||Stolen Blasting Powder
95216|1458|46.6|72|H|||451||16|Ruins of Lordaeron|The New Plague
95217|1426|68.8|55.8|A|1 2 7|3 7 95|||7||The Quarry's Smith
95218|2482|15.4|52|A|||||54||More of the Same
95219|2548|77|52.8|A|||||40||From Port to Port
95248|2482|14|54.8|H|||||54||To the Summit of Eternity
95250||||A|||||16|Ruins of Lordaeron|Abominable Creatures
95254|2548|78.5|53.9||||||36||WANTED: Trapclaw
95260|2548|72.3|61.8||||||38||Terrors From the Deep
95261|2548|79.9|52.4||||||38||It Takes Guts
95262|1445|63.4|42.4|A|||95198||48|Alcaz Prison|The Secret Prison
95263||||A|||95262||48|Alcaz Prison|Somber News
95264|1445|63.4|42.4|A|||95263||48|Alcaz Prison|Shaw Needs To Know
95267|2548|79.8|52.4||||||38||The Monster Surfaces
95278|2548|33.4|38|H|||94768||38||It Is Time, Brother...
95283|1454|34.2|39|H|||||48||The Missing Kor'kron
95284|1445|35.2|30.6|H|||95283||48|Alcaz Prison|The Elite of the Elite
95285|1445|70.3|19.1|H|||95284||48|Alcaz Prison|Right Place, Wrong Time
95288|2548|77|52.8||||93976 94928||38||Smuggler's Paradise
95293|2548|77|52.8||||95288||38||Smuggler's Special
95294|2548|91.2|39.6||||95293||38||Smuggler's Bargain
95295|2548|77|52.8||||95294||36||I Know a Guy
95296|2548|77|52.8||||95294||36||Shipping and Handling
95309|1445|70.3|19.1|H|||95285||48|Alcaz Prison|No Orc Left Behind
95312|1446|67.3|23.9||||95383||36||Coming to Collect
95314|1420|59.4|52.3|H|||||7||That Shadowvale Green Elixir
95315|1417|45.8|47.4|A|||||36||The Riverglades Report
95316|2482|48.2|85.8||||||54||The Experimental Method
95317|2482|48.2|85.8||||||54||Notation, Notation, Notation
95318|2482|49.4|77.2||||||54||Taste of Ash
95319|2482|49.4|77.2||||95318||54||Crystalline Collection
95320|2482|48.2|85.8||||||54||A Curious Question
95321|1446|51.6|27.5||||95312||36||Tazzik's Dues
95322|1434|27.4|74.1||||95295||36||Get the Goods
95325|1434|27.4|74.1||||95322||36||We've Been Robbed!
95326|1434|42.7|18.5||||||36||The Big Payback
95327|1434|27.4|74.1||||||36||All's Well That Ends Well
95328|1420|8.6|60.2|H|||||7||Whispering Horror Residue
95329|2548|66.6|81|A|||||36||Out in the Field
95330|2548|64.7|82.9|A|||||36||Love Thy Neighbor
95349|2521|59|79.6|H|||93090||7||The Earthen Ring
95350|1412|33.4|22.4|H||96|95349||7||Welcome to Azeroth
95378|2482|49.4|77.2||||||54||The Hydra's Head
95379|2482|49.4|77.2||||||54||A Revenge So Sweet
95380|2482|48.2|85.8||||||54||A Prolific Source
95383|1446|67.5|23||||95296||36||Shipping and Handling
95384|||||||||32||Partial Mystical Notes
95385|||||||||35||Torn Mystical Scroll
95417|2548|49.8|47|H|||94727||36||The Purple Ones
95418|2548|49.8|47|H|||95427||36||Spread the Word
95420|2548|59.4|44|H|||95418||36||Land of Giants
95424|2548|64.5|14.8|H|||95420||36||Might Makes Right
95425|2548|64.5|14.8|H|||95420||36||Unworthy Champion
95426|2548|59.5|63.9|A|||||36||Rog'mar Supplies
95427|2548|49.8|47|H|||95601||36||Twilight No More!
95428|2548|64.5|14.8|H|||95424 95425||36||Clugfist's Decree
95431|2548|33.4|38|H|||94744||38||Rumblings of Discontent
95432|2548|27.4|37|H|||95431||36||Rise Up!
95433|2548|27.4|37|H|||95432||36||Death to the Executioner
95454||||H|||||48|Alcaz Prison|The Honor of the Kor'kron
95472|1446|67.3|23.9||||95321||36||Consolation Prize
95483||||H|||96369||48|Alcaz Prison|Thrall Needs to Know
95494|1413|43.8|12.2|H|||||14||Bruised Pride and Lion Hides
95495|1413|43.8|12.2|H|||||14||The Hermit Tanner
95507|1413|43.8|12.2|H|||||14||Vrang's Game
95508|1413|42|11.4|H|||||14||Unwelcome Guests
95511|1457|38.4|15.6|A||4|||40||Your First Feline Friend
95534|1416|59.4|46.4||||||25||Strahnbrad Mystery
95555|||||||||40||Corrupted Nature
95561|2548|63.8|82.2|A|||||36||Apple of My Eye
95562|2548|47.6|47.2|A|||||36||Cut Off the Heads
95568|2482|73.2|81.8||||||54||Seeds for a New Season
95569|2482|73.2|81.8||||||54||Hope for Hatchlings
95599|||||||||35||The Old Key
95600|||||||||||completed when opening the Old Chest after The Old Key
95601|2548|49.2|46.8|H|||95417||36||The Purple Ones
95602|2548|49.8|47|H|||94727||36||Sickening Lights
95603|2548|61.8|83.2|A|||||36||Bats in the Belfry
95611|2482|73.2|81.8||||||54||Rites of Respect
95613|2548|61.8|83.2|A|||||36||Keeping the Light On
95615|2548|61.8|83.2|A|||||36||In Memoriam
95621|1413|42|11.4|H|||||14||Trouble in the Valley
95642|2548|47.6|47.2|A|||||36||Abominable Magics
95643|2548|47.6|47.2|A|||||36||Indiscriminate Purge
95646|1437|56.2|40.5|A|||||24|Excavation Site: Wetlands|Horrors in the Highland
95647|1437|11.8|58.6|A|||||24|Excavation Site: Wetlands|Lost in the Thicket Things
95663|1417|74.4|35.6|H|||||24|Excavation Site: Wetlands|Dragonmaw Rumors
95664||||H|||||24|Excavation Site: Wetlands|Elder Knowledge
95682|1437|51.4|59.2|H|||95663||24|Excavation Site: Wetlands|Open the Maw
95697|1454|57.4|53.4|H|||||24|Excavation Site: Wetlands|Changing Tastes
95737|1440|35|48.4|A|||||24||Seeking Caitlin
95748|1434|32.2|27.8|H|||629||30||The Gurubashi Legends of Old
95751|||||7||||45||Odd Totems
95753|1446|43|41.2|A|7|3|95751||37||Challenge of the Desert Wolf
95766|2482|53.6|84.4||||||54||Fine Feathered Friend
95769|2482|13.6|53|H|||||54||Threading a Solution
95770|1434|32.2|27.8|H|||95748||30||Locating the Lost City
95771|1431|4.4|28.4|A|||||6||A Taste of Darkness
95772|1433|25.8|46.5|A|||||24|Excavation Site: Wetlands|Songblade Search
95773|1434|32.2|28.8|H|||||30||Enemies in the Water
95774|1413|52|31.6|H|||4921||14||Her Name Is Olgra
95775|1434|32.2|27.8|H|||95770||30|The Drowned City|The Drowned City
95776|1434|32.2|28.8|H|||||30|The Drowned City|The Only Good Brinescale...
95786|1434|37.8|3.6|A|||205||30||An Acquaintance in Southshore
95787|1424|50.6|57.1|A|||95786||30|The Drowned City|Take Two With Water
95788|1424|50.6|57.1|A|||95786||30|The Drowned City|Magics of the Drowned City
95789|1434|27|77.2||||||34|The Drowned City|Shady Saltseers
95790||||A|||||55|The Shaper's Terrace|Digestible Research
95791|1434|27|77.2||||||34|The Drowned City|The Saltseer Captain
95792|2548|30.2|69.1||||||36||Clear 'em Out
95793|2482|43.8|32||||||54||Stemming the Demon Tide
95795||||A|||95772||24|Excavation Site: Wetlands|Fallen in the Fen
95798|1424|50.6|57.1|A|||||30|The Drowned City|The Web of Magic
95799|1424|50.6|57.1|A|||||30|The Drowned City|Findings for the Explorer's League
95803|1420|22.1|44.7|H|2|5|||9||A Token of Good Faith
95805|1412|42.5|90.1|H|||755||1||Grace of An'she and Mu'sha
95809||||A|||95647||24|Excavation Site: Wetlands|Heartwoven
95810||||A|||||24|Excavation Site: Wetlands|Lost Relic Carry
95817|1433|10.2|71.2|A|||95816||||Rotgath Stonebeard
95818|1455|51.2|42.4|A|||95817||||A Quick Craft
95819|1413|49.8|29.4|H|||||||Sign Me Up!
95820|1413|49.8|29.4|H|||95819||||Karolek
95821|1454|62.8|44.6|H|||95820||||A Quick Craft
95882|2548|59.6|46.9|H|||||38||WANTED: Scoutmaster Vargas
95883|1421|58.1|69.8|H|||95884||20||The Tortured Soul
95884|1421|57.1|71|H|||||20||The Offering Stone
95885|1421|58.1|69.8|H|||95883||20||The Offering of Blood
95912|2548|65.9|81.1|A|||||38||WANTED: Blademaster Kaijo
95913|2548|63.8|82.2|A|||95561||36||Fit for a Princess
95924|1455|70.4|10.6|A|||||55|The Shaper's Terrace|Panic at the Digsite
95925|1455|68.9|9.4|A|||||55|The Shaper's Terrace|Mapping the Way Forward
95926|1458|48.4|69.4|H|||||55|The Shaper's Terrace|The Dark Crystal
95928|1412|34.8|22|H|||||55|The Shaper's Terrace|Crystalline Elements
95934|2548|30.2|69||||||36||Proof of Profit
95935||||A|||||36||Hail the Dragonslayer
95936||||H|||||36||Hail the Dragonslayer
95943|2548|63.2|80.6|A|||||36||Foreman's Plight
95951|2548|58.2|45.2|H|||||36||Fetch 'n' Fletch
95955|2548|58.2|45.2|H|||95951||36||Stick 'Em
95957|2548|78.8|54|A|||95988||36||Drink Up!
95961|2548|63.8|82.2|A|||95913||36||Stepped Out
95975|2548|78.8|54.1|A|||95957||36||Her World
95981|1421|44|40.9|H|||||10||Watching the Roads
95982|2548|75.8|52.6||||||36||Not My Circus
95983|2548|61.6|58.8|A|||||36||A Feast for Buzzards
95984|2548|59.5|63.9|A|||95983||36||Song of the Strider
95986|2548|59.5|63.9|A|||95984||36||King of the Wild Plains
95988|2548|78.8|54|A|||||36||Goes Down Smooth
95991|2548|65.6|80.8|A|||||38||WANTED: Ghostmaw
95992|2548|59.5|47|H|||||38||WANTED: Ghostmaw
95998|1429|44.9|63.3|A|||||4||The Great Outdoors
95999|1433|24.3|46.2|A|||||16||Wanted: Insinerator Gar'im
96003|2482|43.8|32.2||||92960||54||Drawing Down the Malevolent
96009|2548|63.4|80.4|A|||||36||High Stakes
96010|2652|35|46.5||||||35||Fragments of the Pylons
96015|2548|30.7|49.1|A|||||38||A Miner Problem
96016|1417|59.8|27.4|A|7|3|96135||30||The Tempest's Weapons
96018|2652|35|46.5||||96010||35||Powering the Pylons
96025|2482|43.8|32.2||||||54||As the Crow Flies
96026|2548|67.2|21.6|H|||95183 96027 96028|1|38||Step Two: More Rock
96044|1426|46.7|53.9|A|||96608||4||Camping 101: Blacksmithing
96045|1455|66.5|55.1|A|||96608||4||Camping 101: Alchemy
96046|1426|46.7|53.9|A|||96608||4||Camping 101: Mining
96047|1426|46.7|53.9|A|||96608||4||Camping 101: First Aid
96050|1426|46.7|53.9|A|||96608||4||Camping 101: Fishing
96055|1426|46.7|53.9|A|||96608||4||Camping 101: Herbalism
96056|1426|46.7|53.9|A|||96608||4||Camping 101: Skinning
96057|1426|46.7|53.9|A|||96608||4||Camping 101: Tailoring
96058|1426|46.7|53.9|A|||96608||4||Camping 101: Engineering
96060|2652|42|78.8||||93546||35||Tempered Expectations
96063|2548|68.2|48.7||||||36||Gaseous Gold
96067|2548|68.1|48.7||||96063||36||Rock 'em and Sock 'em
96075|1434|28.4|75.8|A|||||60||In Demand - Blackrock Legal Records
96077|2482|15.4|52|A|||||54||Belle's Ring
96078|1434|32.2|27.8|H|||95775||30|The Drowned City|A Tale Spun Around the Fire
96081|2548|65.5|79|A|||||36||Wound Dressings
96082|2548|65.5|79|A|||||36||Doctor's Orderly
96083|2548|65.5|79|A|||||36||Clerical Quarantine
96084|2548|61.8|83.2|A|||||36||Something's in the Water
96085|2548|61.8|83.2|A|||||36||Upstream Contamination
96088|1434|28.4|75.8||||||60||In Demand - Titan Relics
96101|2521|41.6|44.8||||||4||The Great Outdoors
96102|1411|52|47.4|H|||96604||4||Camping 101: Tailoring
96103|2548|61.5|58.7|H|||||36||A Feast for Buzzards
96104|2548|60.4|47.8|H|||96103||36||Song of the Strider
96105|2548|60.4|47.8|H|||96104||36||King of the Wild Plains
96107|2548|60.4|47.8|H|||||36||Feathers for Fletching
96108|2548|60.4|47.8|H|||96107||36||Poison Tips
96109|2548|60.4|47.8|H|||96108||36||A Hunter's Quiver
96125|2548|59.5|63.9|A|||||38||In Need of Relief
96126|2548|68.7|12.6|A|||||38||An Ogre's Captive
96130|1412|46.9|59.6|H|||||5||Chakuyak
96131|2482|48.2|85.8||||96321||54||An Oldstone But An Old Friend
96135|1417|59.8|27.4|A|7|3|||30||Heed My Call
96136|1412|33.4|22.4|H|7|96|||30||Call of Air
96137|1431|72.6|47.6|A|||||18||Ira's Dagger
96138|1431|72.6|47.6|A|||||18||Merrick's Bow
96139|1431|72.6|47.6|A|||||18||The Valor Family
96145|2482|42|52||||||55||Past Wing and Claw
96204|1421|65.4|32.8|H|2|5|91862||18||The Windshaper's Wrath
96209|1450|56.2|30.4||||92612||54||The Ancient, Orokai
96222|1443|43.4|78.6||||||35||Khan Hratha
96241|1412|32.4|20.6||||||23||Talkin' bout Toxins, Mon
96243|1455|47.2|12.2|A|7|3|||4||Call of Earth
96246|1447|42|38.8||||||55|Blackmaw Hold|Blackmaw Pouches
96252|2482|54.4|63.8||||||55||Tarnished Treasures
96255|2482|40.7|80.3||||96435||54||Amalgamated Marrow
96259|1412|33.4|22.4||||||23||Defending the Dead
96260|1412|32.4|20||||||23||Stronger than Steel
96261|1412|33.4|22.4|H|||||23||The Broodmother
96262|2482|48.2|85.8||||||54||Prickly Pinecones
96264|1417|59.8|27.4|A|7|3|94789||30||Elemental Aid
96265|||||||||60||Secret of the Barrow Deeps
96294|1412|33.4|22.4||||||23||A Darker Truth
96296|2482|48.5|56.3||||||55||Fetid Corruption
96301|2482|68.4|46.6||||||54||Power Wash
96302|2482|68.4|46.6||||||56||Arch Absolution
96303|2482|69|49.8||||||54||Memory Mist
96321|2482|36.6|78.2||||||54||The Dying God
96322|2482|49.4|77.2||||96255||54||A Revenge Now Bitter
96332|1445|70.3|19.1|H|||||48|Alcaz Prison|A Little Payback
96334|1445|70.3|19.1|H|||||48|Alcaz Prison|Blood Red Bandanas
96335|||||||||48|Alcaz Prison|The Man in the Iron Chains
96337|||||||96335||48|Alcaz Prison|More Valuable Than Gold
96369||||H|||95454||48|Alcaz Prison|Bad News for Folkar
96376|1454|32.4|36|H|||96337||48|Alcaz Prison|State Secrets
96377|1453|78.4|71|A|||96337||48|Alcaz Prison|State Secrets
96379|1434|28.4|75.8||||96337||48|Alcaz Prison|State Secrets
96381|1445|63.4|42.4|A|||95198||48|Alcaz Prison|A Bit of Wet Work
96390|1426|64.8|58.4|A|||96392||9||Nip 'Em in the Bud
96391|1426|77.4|61.4|A|||||9||Underground Map
96392|1426|64.8|58.4|A|||||9||Farsen's Watch
96393|1426|64.8|58.4|A|||96391||9|Hall of Thanes|Old Ironforge Incursion
96394|1455|33.2|47.8|A|||||10|Hall of Thanes|The Restless Dead
96395|||||||||10|Hall of Thanes|An Ancient Grudge
96403|1455|32.4|44.8||||||10|Hall of Thanes|Important Heirlooms
96408|1426|50.4|49.1|A|||||9||A Visitor to Dun Morogh
96435|2482|49.4|77.2||||||54||A Fitting End
96449|1437|8|58.4|A|2|1 3|||35||Aeonas's Secret Refuge
96452|||||||||||TODO: unknown trigger; completed at 21.7, 56.9 in Mount Hyjal
96476|1453|48.6|49.2|A|2|1 3|81766||45||In Search of Aeonas
96494|2482|43.8|37.8|A|||92593||54||Gathering Storm
96529|2482|43.8|37.8|A|||96494||54||A Shaw Deal
96550|2482|8.8|46.5||||||54||Battle Recall
96558|2482|27.6|50.8||||93567||56||Soldier's Solace
96559|2482|25.2|76|A|||92064||54||Supply Drop
96561|||||||||56||Last Wishes
96601|2482|12.4|49.2||||||54||CLUCK! CLUCK!
96602|1416|14.2|60|A|||96603||48||More Unstable Magic
96603|1416|14.2|60|A|||||48||Unstable Magic
96604|1411|52|47.4|H|||||4||The Great Outdoors
96605|1412|46.2|67.2|H|||||4||The Great Outdoors
96606|1438|57.6|56.6|A|||||4||The Great Outdoors
96607|1420|57.3|55.5|H|||||4||The Great Outdoors
96608|1426|46.7|53.9|A|||||4||The Great Outdoors
96609|1416|18.4|65.8|A|||||44||A Taste of Home
96616|2482|13|52.8|H|||||54||Herbs for the Bruised and Weary
96622|2482|13|52.8|H|||||54||A Rest Without Pain
96626|1429|44.9|63.3|A|||95998||4||Camping 101: Cooking
96627|1429|48.9|41.6|A|||21||4||The Adventurer
96628|1426|33.4|71.8|A|||218||4||The Adventurer
96629|1426|46.7|53.9|A|||96608||4||Camping 101: Cooking
96630|1438|59.1|39.5|A|||921||4||The Adventurer
96634|1438|57.6|56.6|A|||96606||4||Camping 101: Cooking
96638|2521|42.6|23.6||||92470||4||The Adventurer
96646|2521|41.6|44.8||||96101||4||Camping 101: Cooking
96652|1411|42.8|69.1|H|||794||4||The Adventurer
96655|1411|52|47.4|H|||96604||4||Camping 101: Cooking
96656|1420|32|66|H|||||4||The Adventurer
96658|1420|57.3|55.5|H|||96607||4||Camping 101: Cooking
96659|1412|43.9|76.6|H|||||4||The Adventurer
96661|1412|46.2|67.2|H|||96605||4||Camping 101: Cooking
96674|2482|15.8|52.6|A|||||54||Ewe Wandered Off
96676|1453|78.3|70.7|A|||96529||54||Unsealing Blackthorne Pact
96770|1416|15.4|73.8|A|||||39|Zul'Farrak|The Witch Doctor's Head
96771|1416|17.9|66|A|||||37|Krol'dok Stronghold|Vengeance of the Highborne
96772|1416|15.4|73.8|A|||||46|Alcaz Prison|The Dragon's Journal
96773|1416|15.4|73.8|A|||||34|Razorfen Downs|The Coldbringer's Eye
96774|1412|32.4|20.6|H|||||30|The Drowned City|Ancient Gurubashi Idol
96775|1412|32.4|20.6|H|||||42|Zul'Farrak|Zum'rah's Head
96776|1412|32.6|24|H|||||43|Maraudon|An'she's Radiance
96779|1416|85|80.4||4||||24||Syndicate Sabotage
96781|1416|85|80.4||4||||24||What's the Big Idea?
96782|1416|85|80.4||4||96781||24||Covert Extraction
96783|1416|85|80.4||4||||24||A Way In
96784|1417|32.2|26.4||4||96783||24||Master of Disguise
96785|1417|26.8|64.4||4||||24||Ain't No Telling
96786|1417|26.8|64.4||4||||24||The Syndicate Sting
96796|2482|73.2|81.8||||94479||54||Woods Workshop
96797|1416|21.5|72.6|A|||||45||The Orphan
96798|1419|66|19.4|A|||96797||45||Into the Darkness
96799|1419|66|19.4|A|||96811||45||A Heavy Responsibility
96800|1416|9.4|62.6|A|||||30||Past Due
96811|1419|63.4|19.3|A|||||45||Escaping the Shadows
96812|1419|65.2|15.4|A|||96799||45||Thicker Than Water
96821|1411|56|73.9|H|||||||Legging It
96822|1411|54|42.6|H|||||3||For Honor
96825|1411|51.1|42.5|H|||||3||This Fruit Could Bite Back
96830|2482|80|70.6|H|||||54||Farsight Guided
96833|2482|79.8|70.8||||||54||Venom Maws
96873|1411|56.6|73.6|H|||||5||A Pain in the Neck
96874|1454|80.6|23.4|H|||||6||This Is Spinal Axe
96875|1454|63.2|44.4|H|||||6||Beasts of Thunder Ridge
96876||||H|||||5||Ukor's Lost Pack
96877|1411|40.3|30|H|||||6||Halikor's Hoof
96895|1420|61.4|53.4|H|||||10||The Argent Emissary
96896|1420|22|44.8|H|||96899||10||A Righteous Cause
96897|1420|65.8|61|H|||||10||The Cult of the Damned
96898|1420|65.8|61|H|||||10||Remnants of War
96899|1420|65.8|61|H|||||10||Bandarion Keep
96912|1446|51.8|27||||||60||Field of Honor: Week 1
96913|1446|51.8|27.2||||||60||Field of Honor: Week 2
96914|1446|51.8|27.2||||||60||Field of Honor: Week 3
96915|1446|51.8|27.2||||||60||Field of Honor: Week 4
96916|1446|51.8|27.2||||||60||Field of Honor: Week 5
96917|1446|51.9|27.2||||||60||Field of Honor: Week 6
96918|1446|51.8|27.2||||||1||PvP Season Journey
96930|2482|73.2|81.8||||93773||54||The Capricious Corvid
96931|2482|48.2|85.8||||96930||54||Heading Up the Mountain
96939|2482|41.4|45||||||54||The Balance of Life and Death
96957|2482|27|50.2||||||54||Bone Sweet Bone
96959|2482|49.3|32.6||||||56||Blademaster's Bonfires
96964|2482|41.4|45||||||54||A Clever Creature
96971|2482|60|49.2||||||54||To Outfox a Demon
96978|2482|41.4|45||||||54||Violent Venison
96979|2482|32.8|54.2||||||56||Sacred Refreshment
96982|1412|46.6|61.9|H||6|||40||Your First Riding Kodo
96983|2482|49.3|32.6||||96959||56||Yashiro's Windwalk
96984|1421|68.6|45.2|H|||92434||24|City of Dalaran|Heart of Disruption
96986|1424|62.6|20.6|H|||||24|City of Dalaran|The Grave Knight
96987||||H|||||24|City of Dalaran|Opportunistic Education
96988|1458|46.6|74.4|H|||||24|City of Dalaran|Source of Power
96989|1411|55.2|75.6|H||8|||40||Your First Riding Raptor
96991|2482|32.8|54.2||||||56||Trail Assist
96992|2482|43.8|37.8|A|||92014||54||Resupply
96994|1454|69.2|12.6|H||2|||40||Your First Riding Wolf
96996|2521|53.8|81.2|H||96|||40||Your First Riding Galestrider
96997|1420|59.8|52.6|H||5|||40||A Steed in Death as They Were in Life
96998|2482|61.5|41.5|H|||||54||Tribal Colors
96999|2482|14|54.8|H|||96998||54||Wrap Return
97000|1458|54.8|38|H|||||54||Grain of Memory
97001|2482|33.3|41|H|||||54||Sawyer's Legacy
97003|1413|52.6|29|H|||||15||Chol'aruk the Ravener
97005|1413|61.8|39.4|A|||||15||Chol'aruk the Ravener
97006|1458|54.8|38|H|||||54||Notarized Claim
97007|1458|69.4|43.4|H|||||54||Wood Remains
97009|2482|63.3|25.9||||||56||Maerion's Misery
97010|2482|63.3|25.9||||97009||56||Blind Vengeance
97017|1426|63.4|50.6|A||3|||40||Your First Riding Ram
97018|1426|63.8|50.2|A||3|||40||Learning to Ride
97022|1458|47.6|14.8|H|2|5|||40||Report to Danitha
97029|2521|65.8|74.4|H|||||||Eluvi'ana
97045|1429|84|65.4|A||1|97170||40||Your First Horse
97046|1426|49.2|48|A||7|||40||Your First Mechanostrider
97047|1434|44.2|8||||||30||The Cook in the Cage
97048|1434|44.2|8||||97047||30||Returning to Port
97049|1458|47.6|73|H|||||55|The Shaper's Terrace|Essence of Seeping Slimes
97074|1457|38.6|16|A||4|||40||Learning to Ride
97119|2482|13|52.8|H|||||54||Now We're Cooking
97130|1416|15.4|74|A|||||34|The Drowned City|Ancient Gurubashi Secrets
97168|1455|47.4|13.6|A|7|3|||58||Material Assistance
97169|1455|47.4|13.4|A|7|3|97168||58|Scholomance|The Darkreaver Menace
97170|1429|84.2|65|A||1|||40||Learning to Ride
97173|1416|15.4|73.8|A|||||52|Blackmaw Hold|Blackmaw Magic
97174|1420|21.8|45.2|H|2|5|||60||A Worthy Endeavor
97175|1420|22|44.6|H|2|5|97174||60||Due Sacrifice
97176|1420|22|44.6|H|2|5|97177||60||Exorcising Terrordale
97177|1454|35.2|87.6|H|2|5|97175||60||Acts of Mercy
97178|1420|22|44.6||2||||60||Ott of Tarren Mill
97179|1424|60.4|26|H|2|5|97178||60||Collection of Goods
97180|1424|60.4|26|H|2|5|97179||60||Ott's Finest Work
97182|1420|22|44.6|H|2|5|97176||60||An Offering of Vengeance
97183||||H|2|5|||60||Blessed Arcanite Barding
97184|1420|22|44.6|H|2|5|97183||60||The Divination Scryer
97185|1420|22|44.6|H|2|5|97184||60|Scholomance|Justice and Retribution
97186|1423|18.3|53.3|H|2|5|||60||Manna-Enriched Horse Feed
97188|1426|49.2|48|A||7|||40||Learning to Ride
97194|1454|69.2|13.2|H||2|||40||Learning to Ride
97196|1412|34.4|22.8|H|||||34|Razorfen Downs|The Coldbringer's Eye
97197|1412|33.4|22.4|H|||||46|Blackrock Depths|Fragment of the Firelands
97198|1412|33.4|22.4|H|||||52|Blackmaw Hold|Blackmaw Magic
97200|1411|55.2|75.4|H||8|||40||Learning to Ride
97203|1420|60|52.4|H||5|||40||Learning to Ride
97204|1412|46.7|61.9|H||6|||40||Learning to Ride
97205|2521|53.8|81.2|||95 96|||40||Learning to Ride
97220|1453|30.4|29|A|||||9||Philmor's Favor
97222|1453|66.4|73.6|A|||97220||9||Gatehouse Goods
97223|1411|55.2|75.4|H|||||5||Bloodtalon Matriarch
97225|1411|55.8|74.4|H|||||4||Forgotten Loa Idols
97234|1453|38.6|62|A|||||13||Reading Room
97235|1452|52.9|40.4||||||1||A Ring of Gems
97236|1438|56.6|26|A|||||||Fang of Githyiss
97237|1453|75.2|30.2|A|||97234||13||Shelf Picked
97242|1454|56.2|34.2|H|||97246||9||Yelmak's Medley
97243|2521|58.2|78.4|H|7|96|||10||Call of Fire
97244|2521|51.2|86|H|7|96|97243||10||Call of Fire
97245|2521|51.2|86|H|7|96|97244||10||Call of Fire
97246|1454|55.6|72|H|||||5||Meal Appeal
97249|1454|57.4|53.4|H|||97246||5||Favorite Food
97250|1413|44.6|59.3|H|||||18||Wrongly Blamed, Justly Corrected
97253|1413|63|36.4||||||9||Parts and Pieces
97257|2521|51.2|86|H|7|96|97245||10||Call of Fire
97263|1455|72.6|48.5|A|||||||Your Package Has Arrived
97264|1452|58.2|12.8|H|||||55||Shardtooth Pulling
97265|1443|25.2|67.2|H|||||28||Hate the Hatefury
97267|||||||||60||Unsullied Owl Statuette
97270|||||||||55||Brawl at the Maul
97275|1454|56.4|33.2|H|||||9||Whuut's the Rush
97277|1426|28.7|67.5|A|||||4||Grund and Gozwin
97279|1411|42|68.4|H|||||||Wayward Weapons
97281|||||||||7||A Simmering Storm
97282|1411|46.4|23||||97281||7||Stormy Potential
97284|1443|66.4|11.4|A|||||30||Vahlarriel's Vengeance
97287|1424|61.6|20.9|H|||96984||24|City of Dalaran|Shrewd Negotiations
97288||||H|||||16|Ruins of Lordaeron|Unending Torment
97289|1458|48.4|69.4|H|||97288||16|Ruins of Lordaeron|Unending Torment
97290|1458|46.2|63|H|||97289||16|Ruins of Lordaeron|Unending Torment
97291|1458|48.4|69.4|H|||97290||16|Ruins of Lordaeron|Unending Torment
97292|1458|48.4|69.4|H|||97291||16|Ruins of Lordaeron|Unending Torment
97319|1420|83.2|68.4|H|||||55||A Cousin Abroad
97326|1454|36|28.2|H|||||5||Rocks to Rests
97327|1447|42|38.8||||||55|Blackmaw Hold|Blackmaw Pouches
97328|1434|31.4|12.8||||||30||Anything of Value
97329|1434|23.4|12.6||||||30||Where's the Key?
97331|1434|23.4|12.6||||97329||30||Zimmix's Great Escape
97332|1434|26.2|73.4||||||36||Twice Misplaced Trust
97378|1456|61.4|80.6|H|||||45||Mirrorscale
97386|1434|32.2|28.8|H|||||38||The Offense of Grom'gol
97403|1452|58.2|12.8|H|||||55||Two-Headed Ravagers
97404|1452|58.2|12.8|H|||||55||Too Bad to Bear
97405|1434|51|35.2|A|||||38||Noise Complaints
97411|1454|35|38|H|||||58||An Earnest Proposition
97412|1454|35|38|H|||||58||Just Compensation
97413|1454|35|38|H|||||58||Anthion's Parting Words
97414|1454|35|38|H|||||58||Saving the Best for Last
97420|1434|51|35.2|A|||||31||Reduce, Reuse, Reconcile
97446||||H||6|||40||Your First Riding Kodo
97453|1434|32.8|28.4|H|||||33||Weed Whacked
97485|1456|38.2|56.2|H|||||3||Traditions of the Bluff
97490|1452|61.8|38.2||||||56||Halt the Hail
97530|1446|67|23.8||||||40||Dunemaul Dues
97534|1446|51.2|27.8||||||40||Gritty Business
97536|1446|52.2|26.8|A|||||40||Gnomish Garbage
97538|1456|54.1|47|H|||||20||Pigments for Paints
97539|1417|73.4|36.4|H|||||30||Silky Sutures
97540|1446|66.5|25.8||||||40||Oasis
97558|1420|65.4|60|H|||||6||Hides for the Forsaken
97617|1418|54.5|12.8|A|||||35||Safety Checks
97663|1418|4.2|46.2|H|||||34||Supplies and Studies
97821|||||||||37||Mirage Mirror
97883|1453|78.4|70.6|A|||84377||60|Blackrock Spire|End of the Dark Horde
97884|1458|61.6|28.4|H|||||36||Armory of Sunnyglade
97891|1458|58.2|55.2|H|||||9||Prompt Potion Runner
97894|1453|59.6|34.2|A|||||13||Business in Auberdine
97899|1411|52|47.4|H|||96604||4||Camping 101: Alchemy
97900|1411|52|47.4|H|||96604||4||Camping 101: Blacksmithing
97901|1411|52|47.4|H|||96604||4||Camping 101: Enchanting
97902|1411|52|47.4|H|||96604||4||Camping 101: Engineering
97903|1411|52|47.4|H|||96604||4||Camping 101: First Aid
97904|1411|52|47.4|H|||96604||4||Camping 101: Fishing
97905|1411|52|47.4|H|||96604||4||Camping 101: Herbalism
97906|1411|52|47.4|H|||96604||4||Camping 101: Leatherworking
97907|1411|52|47.4|H|||96604||4||Camping 101: Mining
97908|1411|52|47.4|H|||96604||4||Camping 101: Skinning
97914|1439|37.4|40.2|A|||||13||Expanding Horizons
97915|1429|44.9|63.3|A|||95998||4||Camping 101: Alchemy
97916|1429|44.9|63.3|A|||95998||4||Camping 101: Blacksmithing
97917|1429|44.9|63.3|A|||95998||4||Camping 101: Enchanting
97918|1429|44.9|63.3|A|||95998||4||Camping 101: Engineering
97919|1429|44.9|63.3|A|||95998||4||Camping 101: First Aid
97920|1429|44.9|63.3|A|||95998||4||Camping 101: Fishing
97921|1429|44.9|63.3|A|||95998||4||Camping 101: Herbalism
97922|1429|44.9|63.3|A|||95998||4||Camping 101: Leatherworking
97923|1429|44.9|63.3|A|||95998||4||Camping 101: Mining
97924|1429|44.9|63.3|A|||95998||4||Camping 101: Skinning
97925|1429|44.9|63.3|A|||95998||4||Camping 101: Tailoring
97926|1453|57.7|47.9|A|||97914||13||Making Do
97927|1412|46.2|67.2|H|||96605||4||Camping 101: Alchemy
97928|1412|46.2|67.2|H|||96605||4||Camping 101: Blacksmithing
97929|1412|46.2|67.2|H|||96605||4||Camping 101: Enchanting
97930|1412|46.2|67.2|H|||96605||4||Camping 101: Engineering
97931|1412|46.2|67.2|H|||96605||4||Camping 101: First Aid
97932|1412|46.2|67.2|H|||96605||4||Camping 101: Fishing
97933|1412|46.2|67.2|H|||96605||4||Camping 101: Herbalism
97934|1412|46.2|67.2|H|||96605||4||Camping 101: Leatherworking
97935|1412|46.2|67.2|H|||96605||4||Camping 101: Mining
97936|1412|46.2|67.2|H|||96605||4||Camping 101: Skinning
97937|1412|46.2|67.2|H|||96605||4||Camping 101: Tailoring
97938|1438|57.6|56.6|A|||96606||4||Camping 101: Alchemy
97939|1438|57.6|56.6|A|||96606||4||Camping 101: Blacksmithing
97940|1438|57.6|56.6|A|||96606||4||Camping 101: Enchanting
97941|1438|57.6|56.6|A|||96606||4||Camping 101: Engineering
97942|1438|57.6|56.6|A|||96606||4||Camping 101: First Aid
97943|1438|57.6|56.6|A|||96606||4||Camping 101: Fishing
97944|1438|57.6|56.6|A|||96606||4||Camping 101: Herbalism
97948|1438|57.6|56.6|A|||96606||4||Camping 101: Mining
97949|1438|57.6|56.6|A|||96606||4||Camping 101: Skinning
97950|1438|57.6|56.6|A|||96606||4||Camping 101: Tailoring
97951|1420|57.2|55.6|H|||96607||4||Camping 101: Alchemy
97952|1420|57.2|55.6|H|||96607||4||Camping 101: Blacksmithing
97953|1420|57.2|55.6|H|||96607||4||Camping 101: Enchanting
97954|1420|57.2|55.6|H|||96607||4||Camping 101: Engineering
97955|1420|57.2|55.6|H|||96607||4||Camping 101: First Aid
97956|1420|57.2|55.6|H|||96607||4||Camping 101: Fishing
97957|1420|57.2|55.6|H|||96607||4||Camping 101: Herbalism
97958|1420|57.2|55.6|H|||96607||4||Camping 101: Leatherworking
97959|1420|57.2|55.6|H|||96607||4||Camping 101: Mining
97960|1420|57.2|55.6|H|||96607||4||Camping 101: Skinning
97961|1420|57.2|55.6|H|||96607||4||Camping 101: Tailoring
97963|2521|41.6|44.8||||96101||4||Camping 101: Alchemy
97965|2521|41.6|44.8||||96101||4||Camping 101: First Aid
97967|2521|41.6|44.8||||96101||4||Camping 101: Fishing
97968|2521|41.6|44.8||||96101||4||Camping 101: Herbalism
97970|2521|41.6|44.8||||96101||4||Camping 101: Mining
97972|2521|41.6|44.8|H|||96101||4||Camping 101: Tailoring
97973|2521|41.6|44.8|A|||96101||4||Camping 101: Tailoring
97977|1438|57.8|45|A|||458||1||Nature's Call
97979|1438|59.2|40.4|A||4|456||1||The Goddess Provides
97985|1458|49.2|70.4|H|||||25||Thundering Hearts
97986|1423|70.9|48.3||||8152||53||Argent Arbiter
97987|1423|50.9|11.7|A|||98109||53||Stormwind's High Order
97988|1423|50.9|11.7|H|||||53||Orgrimmar's Windshapers
98013|1439|43.7|76.5|A||3 4 7 95|||12||Swelling Forces
98021|1453|80.1|38.4|A||95|94947||7||Journey to Sentinel Hill
98024|1454|31.7|37.8|H||96|95350||7||Journey to the Crossroads
98025|1439|37.2|44.2|A|||||15||WANTED: Jai'vhanel
98027|1440|63|71.6|A|||||22||Gleaming Crescent Necklace
98042|1439|38.5|86|A|||||12||It's All Fun and Games Until...
98046|1457|34.8|8.8|A|||935||||Crown of the Earth
98059|1424|46.4|50.2|A|||||23||Hillsbrad's Hoard
98065|1457|40.2|88.2|A|||98046||||Crown of the Earth
98067|1457|39.8|89.3|A|||||||Eyes of the Sentinels
98069|1441|46|51.4|H|||||25||Stolen Freewind Supplies
98070|1441|46|51.4|H|||||25||Stop the Screeching
98071|1424|52|58.4|A|||||23||Brewer's Trade
98072|1437|8.5|55.7|A|||471||19||Crocs of the Sky
98093|1413|47.9|77.6|H|||||18||Field to Clear
98094|1424|62.3|20.4|H|||528||19||Scout Support
98095|1424|64|53.8|H|||98094||19||Valuable Vantages
98096|1457|39.6|88.9|A|||||45||Sisters In Duty
98109|1423|34.9|28.1||||97986||53||Bleeding Edge
98155|1444|89.4|46.2|A|||||24||Pristine Pesterhide Pelts
98156|1444|89.4|46.2|A|||98155||27||Packaged Pristine Pelts
98166||||A||1|97170||40||Your First Horse
98189|1437|8.4|58.6|A|||286||20||Return the Statuette
98190|1437|9.8|57.4|A|||98189||20||A Friend of the Family
98191|1453|80|38.6|A|||98190||20||A Friend of the Family
98192|1445|36.4|30.8|H|||||38||Skin Careful, Skin Sharp
98197|1437|10.1|56.8|A|||||18||Spoils of War
98203|1425|77.8|78|H|||||45||Witch Doctor Ti'ik
98205|1445|41|75.8||||||39||Whelps are the Worst!
98208|1437|8|55.9|A|||||22||Bloom of the Heavens
98209|1437|8|55.9|A|||98208||22||Bloom of the Heavens
98215|1445|41|75.8||||||39||Dragon Scales, Post Burnt Tails
98216|1437|38.8|52.2|A|||299||23||Understanding Our Present
98219|1453|48.6|50|A|||98191||20||The Shamed Lieutenant
98221|1437|9.9|57.4|A|||||23||From the Ashes
98223|1437|53.5|54.5|A|||||23||Old Habits
98224|||||||||||Completed at 59.9, 39.0 in the Wetlands
98230|1437|9.8|57.4|A|||474||22||This Land Was Their Land
98231|1445|41|75.6||||||39||Active Ingredient
98233|1445|65.6|45.4|A|||||36||Sword in the Slime
98240|1437|8.6|55.6|A|||98072||19||Crimson Crate Delivery
98245|1437|49.3|42.1|A|||||21||Razormaw Needling
98246|1437|49.3|42.1|A|||||21||Trying Times
98248|1413|50|29.2|H|||||10||Shipping Label
98251|1440|40.4|61.4|H|||||18||Never Coming Back
98252|1440|40.4|61.4|H|||98251||18||A Void Path
98282|1437|11.9|58.8|A|||||20||Alchemical Hazards
98283|1437|56.2|40.4|A|||275||22||Carnage
98284|2521|41.6|44.8|H|||96101||4||Camping 101: Enchanting
98285|2521|54|38.9||||96101||4||Camping 101: Engineering
98286|2521|41.6|44.8|A|||96101||4||Camping 101: Enchanting
98287||||A|||95998||4||Camping 101: Engineering
98289|||||||||||The Great Outdoors
98291|1437|49.3|42.1|A|||||22||Death to the Dragonmaw
98293|1437|58.8|45.1|A|||||22||Forced Disarmament
98294|||||||||||Forced Disarmament?
98297|1437|49.3|42.1|A|||98291||24||Stopping the Cycle
98298|1421|44.2|39.8|H|||99||9||Arugal's Folly
98299|1421|44.2|39.8|H|||99||9||Stop the Spread
98300|1437|49.3|42.1|A|||98297||24||Word to Ironforge
98310|1437|38.8|52.2|A|||98216||24||Gleaning Our Future
98313|1437|38.8|52.2|A|||98310||24||For Further Study
98319|1426|44.1|57.1|A|||98322||4||Secure the Mountain
98321|1426|45.3|51.9|A|||||4||Flintfire's Shipment
98322|1426|46.8|53.8|A|||||4||Secure the Mountain
98323|1426|44.1|57.1|A|||98319||4||Secure the Mountain
98325|1418|5.8|47.4|H|||||55|Blackrock Spire|Blood and Thunder
98326|1426|31.5|44.6|A|||||5||Frosthowl
98338|||||||||||REUSE ME
98340|1456|76.4|27.6|H|11|6|||20||The Great Cat Spirit
98341|1450|56.2|30.4|A|11|95|98340||20||The Great Windborne Cat Spirit
98342|1450|58.4|73.5|H|11|6|||20||The Great Cat Spirit
98362|1450|56.2|30.6|H|11|6 96|||20||To Thunder Bluff
98372|1431|23.6|33.2||||||||An Unfortunate End
98386|1433|27|48.6|A|||89||15||Alther's Mill
98387|1433|28.4|49|A|||||18||Blackrock Blockade
98389|1420|31|66.2|H|||||2||A Light in the Darkness
98391|1438|55.6|56.8|A|||||5||The Sisterhood of Elune
98392|1438|38.2|34.4|A|||937||6||Darkness in the Glade
98393|1457|35.2|8|A|11|4 95|||20||The Great Cat Spirit
98394|1450|56.2|30.6|A|11|4|||20||The Great Cat Spirit
98396|1450|54.4|74.9|A|11|4|98394||20||The Great Cat Spirit
98397|1450|56.2|30.6|A|11|4 95|||20||To Darnassus
98398|1438|38.2|34.4|A|||98392||6||The Oracle Tree
98403|1438|55.4|56.8|A|||932||4||Twisted Hatred
98404|1450|44|73.4|||95 96|||20||The Great Windborne Cat Spirit
98405|1450|56.2|30.6|H|11|6|||20||The Great Cat Spirit
98407|1433|25.6|60|A|||||11||Show of Force
98417|1440|86.2|45.8|A|||||23||Vengeful Trail
98418|1440|86.2|45.8|A|||98417||23||Shared Fury
98423||||A|||||9|Hall of Thanes|The Treaty of Understanding
98424|1412|64.4|43.6|H|||||5||Fizsprocket's Notes
98427|1412|52.4|63.6|H||5 6|98424||5||Ceasing Operations
98430|1412|33|65.8|H||5 6|||||The Longwalkers
98435|1412|47.5|63.6|H||6|760||4||Thunderhorn's Report
98447|1431|72.6|47.6|A|||79362 96137 96138 79363||18||The Valor Family
98459|1424|51.2|66.5|A|||||18||A Lack of Virtue
98461|1439|37.4|41.8|A|||||18||Unrequited Love
98462|1452|60.8|37.8||||92859||55||Shroud of the Winter Wilds
98463|1424|51.4|58.4|A|||||28||Talk of the Town
98476|1412|33.4|22.6|H|||98477||48||More Unstable Magic
98477|1412|33.4|22.6|H|||||48||Unstable Magic
98512|2521|56.8|61||||||6||Al'Aketh Assassins
98517|1456|22.8|19.4|H|7|96|||10||Call of Fire
98545|1420|22|44.8|H|||96896||10||Leonid's Letter
98574|1426|29.9|71.2|A|5|7|179||||Hallowed Memorandum
98575|1411|42.1|68.3|H|9|8|||||Tainted Tablet
98576|1411|42.1|68.3|H|8|2|788||2||Glyphic Parchment
98581|1426|29.9|71.2|A|7|3|179||||Archaic Rune
98601|1420|30.8|66.2|H|2|5|||||A Difficult Path
98642|||||||||||Narassin's Tome handed to Mordent Evenshade
98731|1450|54.5|74.8|A|11|4|||20||Blessings of the Great Cat Spirit
98738|1450|44|73.4|A|11|95|98404||20||Blessings of the Great Windborne Cat Spirit
98739|1450|58.4|73.5|H|11|6|||20||Blessings of the Great Cat Spirit
98815|1437|8.6|55.6|A|||484||24|Excavation Site: Wetlands|Highland Hides
98823|1456|70.8|33.8|H|||95664||24|Excavation Site: Wetlands|Earthen Echo
98824|1437|38.8|52.2|A|||95810||24|Excavation Site: Wetlands|Prehistoric Prism
98830|||||||||52|Dire Maul|The Broken Glaive
98887||||H|||||30||Conflict at Darkspear Islands
98889||||H|||||40||Conflict at Darkspear Islands
98891||||H|||||50||Conflict at Darkspear Islands
98893||||H|||||60||Conflict at Darkspear Islands
98895|1417|45.7|45.9|A|||||30||Darkspear Islands Clash
98897||||A|||||40||Darkspear Islands Clash
98899||||A|||||50||Darkspear Islands Clash
98901||||A|||||60||Darkspear Islands Clash
98903|1413|63.4|58.8|A|||||30||The Battle for Darkspear Islands!
98904|1413|63.4|58.8|A|||||40||The Battle for Darkspear Islands!
98905|1413|63.4|58.8|A|||||50||The Battle for Darkspear Islands!
98906|1413|65|34.8|H|||||30||The Battle for Darkspear Islands!
98907|1413|65|34.8|H|||||40||The Battle for Darkspear Islands!
98908|1413|65|34.8|H|||||50||The Battle for Darkspear Islands!
98910|1413|65|34.4|H|||||30||Darkspear's Basic Care Package
98912|1413|65|34.4|H|||||50||Darkspear's Advanced Care Package
98919|||||||||50||Conquering the Island
99046|1438|56|59.4|A|||||4||The Lost Runner
99047|1438|37.6|36.8|A|||||4||Not Dead Yet
99048|1411|52.2|43.2|H|||||9||A Missing Hand
99049|1411|58.6|45.6|H|||99048||9||Threat from Below
99050|1438|55.2|56.8|A|||99047||4||The Great Tree Provides
99051|1411|52.2|43.2|H|||99049||9||Threat from Below
99052|1411|52.2|43.2|H|||99051||10||Threat from Below
99053|1438|44.6|58.9|A|||||4||Escaping Ban'ethil
99073|1438|55.2|56.8|A|||99050||4||Easing Suffering
99079|1412|46.6|63|H|||||4||Longwalker Malah
99080|1412|46.6|63.4|H|||99101||4||Drive Them Out
99081|1412|57.6|63.2|H|||99079||4||Grim Tidings
99082|1412|46.6|63.4|H|||99080||4||The High Chieftain
99101|1412|46.6|63|H|||99081||4||Our Ancient Enemy
99108|1412|48.2|63.6|H|||||4||Sparring Match
99123|1411|46.2|78.6|H|||||4||Lost in the Shadows
99127|1429|47.4|62.2|A|||||4||A Net Disaster
99128|1429|47.4|62.2|A|||99127||4||Slimy Menace
99129|1429|47.4|62.2|A|||99128||4||A Man About a Murloc
99130|1429|42.2|67.2|A|||99129||4||An Enticing Offer
99131|1429|42.2|67.2|A|||99130||4||Baited for Success
99134|1420|60.6|51.7|H|||||4||Discipline
99141|1420|60.6|51.7|H|||||4||Patience
99142|1420|58.2|49.8|H|||5482||5||Tomb Weed
99143|1429|47.6|62.2|A|||||4||Bottles and Baubles
99144|1420|32|46.2|H||5|||5||Seeking Refuge
99152|1420|22|47.2|H||2 5|96896||10||As Above, So Below
99153|1420|20.2|46.4|H||2 5|96896||10||The One That Got Away
99156|1420|65.4|60.2|H|||356||6||Rear Guard Patrol
99158|1426|47.3|52.2|A|||||5||Dawn in the Mountains
99159|1426|57.7|44.9|A|||||5||Finding Warmth
99160|1426|57.7|44.9|A|||99159||5||Rime's Wrath
99161|1426|57.7|44.9|A|||99160||5||Rime's Wrath
99162|1426|57.7|44.9|A|||99159||5||Treacherous Cold
99187|1420|17.6|67.4|H|2|5|93030||50||The Reliquary of Tyr
99191|1416|11.6|57.9|A|||||12||A Donation of Wool
99192|1416|11.6|57.8|A|||||26||A Donation of Silk
99193|1416|11.6|57.8|A|||||40||A Donation of Mageweave
99194|1416|11.6|57.8|A|||||50||A Donation of Runecloth
99196|1412|34.2|22.4|H|||||12||A Donation of Wool
99197|1412|34.2|22.4|H|||||26||A Donation of Silk
99198|1412|34.2|22.4|H|||||40||A Donation of Mageweave
99199|1412|34.2|22.4|H|||||50||A Donation of Runecloth
99201|1411|55.2|75.4|H||8|||60||Swift as the Wind
99202|1412|46.8|61.8|H||6|||60||Swift as the Wind
99203|2521|53.8|81.2|H||96|||60||Swift as the Wind
99204|1454|69|13.8|H||2|||60||Swift as the Wind
99205|1457|38.4|15.8|A||4|||60||Swift as the Wind
99206|1429|84.2|65|A||1|||60||Swift as the Wind
99207|1426|49.2|48|A||7|||60||Swift as the Wind
99208|1420|60|52.4|H||5|||60||Swift as the Wind
99209|1426|63.8|50.2|A||3|||60||Swift as the Wind
99210|1426|63.4|50.4|A||3|||60||An Epic Ride
99211|1420|59.8|52.6|H||5|||60||An Epic Ride
99212|1426|49.2|48|A||7|||60||An Epic Ride
99213|1429|84|65.4|A||1|||60||An Epic Ride
99214|1457|38.2|15.4|A||4|||60||An Epic Ride
99215|1454|69.2|12.6|H||2|||60||An Epic Ride
99216|2521|53.8|81.2|||95 96|||60||An Epic Ride
99217|1412|46.6|62|H||6|||60||An Epic Ride
99218|1411|55.2|75.6|H||8|||60||An Epic Ride
99233|||||||||55||Brawl at the Maul
99257|2652|45.8|78.2||||93394||35||A Heart of Crystal
99258|2652|45.8|78.2||||99257||35||Mana Mania
99260|2521|66.2|79.9|A|||92850||5||Fillion's Mission
99326||||A||1|97170||40||Your First Horse
99366|||||||||||Completed when turning in An Epic Ride
99367|||||||||||Completed when turning in An Epic Ride
99411|1412|47.2|57.6|H|||||5||Kyle's Gone Missing!
99435|1453|74|90.4|A|||||50||The Great Masquerade
99582|||||||||||Triggered around levels 5-7 in every starting zone
99670|2482|68.8|50.4||||||54||Return to Jereman
100360|1433|9.7|71||||||1||You're Hired!
100361|1413|50.1|29.3||||||1||You're Hired!
100362|1433|9.7|71||||||1||Special Deliveries
100363|1413|50.2|29.3||||||1||Special Deliveries
]==]

-- The quests each item is for: item|quests
ns.QuestItems = [==[
159|99050
182|6
725|102
732|38
735|71
737|48 573
738|49
739|49
740|49
742|51
743|53
745|54
748|59
750|33 179
752|18
769|86 317
772|60
773|47
780|46
782|11
829|153
841|64
884|133
889|68
910|70
915|214
916|74
921|75 78
938|79
939|80
957|61
962|84
981|87
1006|88
1013|89
1019|83
1075|91
1083|94 248
1129|101
1130|101
1208|106
1221|122
1252|107
1256|112
1257|114
1260|19
1261|115
1274|117
1283|118
1284|119
1293|120
1294|121
1307|123
1309|125
1325|131
1327|132 135
1349|134
1353|141
1357|136
1358|138
1361|139
1362|140
1381|142
1407|143
1408|144
1409|145
1410|146
1451|159
1453|149
1467|127
1518|154
1519|189
1524|209
1528|151
1532|582
1596|157
1598|156
1637|160 251
1656|252
1875|167
1894|168
1922|164
1931|176
1939|116
1941|116
1942|116
1946|177
1956|178
1962|178
1968|181
1971|184
1972|184
1987|622
2004|218
2005|207
2006|207
2007|207 95748
2008|207
2113|223
2161|230 262 265 266 453
2162|231
2187|233
2188|234
2223|123
2239|147
2250|240
2252|198
2378|101
2382|254
2466|205
2476|212
2536|267
2548|310
2560|268 269
2561|256
2563|161 199
2606|278
2607|278
2609|274
2610|280
2611|277
2619|282 420
2625|286
2628|291
2629|290
2634|204
2636|297
2637|298 301
2639|306
2640|307
2658|299
2659|299
2660|299
2661|299
2666|311
2667|312
2671|313
2676|315
2696|320
2702|324 526
2712|322
2713|271 531
2719|328
2720|329
2722|332
2724|333
2725|339
2728|339
2730|339
2732|339
2734|340
2735|340
2738|340
2740|340
2742|341
2744|341
2745|341
2748|341
2749|342
2750|342
2751|342
2756|338
2757|338
2758|338
2759|338
2760|334
2779|335
2784|335
2788|336
2794|337
2795|346
2797|349
2798|347
2799|349
2806|353
2828|354
2829|354
2830|354
2831|362
2832|36
2833|357
2834|358
2837|361
2839|361
2840|95217
2843|500
2846|365
2855|404
2856|89
2858|367
2859|368
2872|369
2874|373
2875|374
2876|375
2885|382 383
2886|384
2894|384
2909|388
2925|385
2926|391
2939|278
2956|396
2998|399
2999|400
3014|20
3016|366
3017|405
3035|407
3080|410
3081|411
3082|408
3083|412
3084|412
3085|413
3086|414
3110|416
3117|417
3155|422
3156|423
3157|423
3162|426
3163|426
3164|429
3165|430
3183|417
3218|99
3234|439 440 441
3236|443
3237|444
3238|445
3250|446
3252|449
3253|447
3254|447
3255|450
3256|451
3257|451
3258|451
3264|376
3265|376
3266|381
3297|459
3317|460
3318|461
3337|464
3339|465
3340|466
3347|469
3348|471
3349|470
3353|478 481
3354|479
3371|99050
3397|484
3405|483
3406|483
3407|483
3408|483
3409|488
3411|488
3412|488
3418|489
3421|2609
3425|491
3460|492
3467|498
3468|493
3470|96874
3476|496
3477|496
3495|499
3496|501
3497|502
3498|508
3499|498
3502|509
3505|512
3506|513
3508|515
3509|515
3510|515
3514|228
3515|480
3517|517
3518|525
3520|524
3521|511 514
3550|519
3551|519
3552|519
3553|520
3554|520 521
3564|529
3575|94974 94981
3601|533
3613|530
3614|126
3615|202
3616|206 591
3617|249
3618|279
3619|289
3621|425
3622|437
3623|442
3625|474
3626|523 566
3627|314
3628|377
3629|98
3630|386
3631|34
3632|180
3633|169
3634|424
3635|398
3636|104
3637|166
3638|296
3639|304
3640|378
3657|532
3658|540
3659|540
3660|542
3668|522
3672|537
3684|543
3688|544
3689|544
3690|544
3691|544
3692|546
3693|547
3701|550
3704|503
3706|551 554
3708|552
3710|553
3714|556
3715|557
3716|559
3717|560
3718|510
3720|565
3721|563
3838|570
3839|570
3862|571
3863|572
3876|193
3877|197
3879|188
3880|208
3897|576
3898|578 579
3900|580
3901|581 1712
3904|584
3905|584
3906|585
3907|585
3908|585
3909|586
3910|587
3911|589
3912|593
3913|593
3915|596
3916|598
3917|600
3918|605
3919|606
3920|604
3921|604
3922|607
3923|601
3924|609
3925|609
3926|609
3930|613
3932|8551
3935|619
3960|602
3985|8552
4016|621
4027|610 611
4028|623
4029|617
4034|611
4053|575
4056|624
4085|210
4094|629
4098|594
4103|630
4104|577
4105|628
4106|213
4278|627
4304|94974 94981
4338|96081
4429|632
4432|637
4433|637
4435|642
4440|639
4441|647
4450|640
4453|641
4458|643
4466|644
4467|645
4468|646
4469|652
4472|656
4473|656
4482|658
4483|651
4484|651
4485|651
4487|662
4488|662
4489|662
4490|662
4492|666
4493|668
4494|670
4495|671
4502|669
4503|691
4506|682
4510|673
4512|672
4513|701
4514|683
4515|684
4516|685
4517|685
4518|692
4519|692
4520|692
4521|689
4522|691
4525|693
4526|674
4527|694
4528|702
4529|695
4530|696
4531|696
4532|696
4533|697
4551|680
4582|7901
4600|79236
4610|704
4612|706
4614|635
4615|717 793
4616|719
4621|762
4622|725
4626|710
4627|711
4628|712
4629|718
4630|733
4631|709
4635|722 723 724
4639|735 736
4640|732 782
4641|735 736
4644|735 736
4645|717 793
4646|735 736
4648|727 728
4649|735
4650|736
4654|741
4702|746
4703|746
4739|747
4740|747
4742|750
4751|743
4752|744
4753|744
4755|753
4758|748
4759|748
4769|761
4770|757
4783|763
4801|756
4802|756
4803|759
4804|766 4804
4805|766
4806|766
4807|766
4808|771
4809|771
4819|765
4823|772
4834|751
4841|776
4843|779 795
4844|779 795
4845|779 795
4846|777
4847|778
4848|780
4849|780
4850|781
4851|781
4854|770
4859|794
4862|789
4863|825
4864|808
4866|826
4869|806
4870|791
4871|827
4881|830
4883|831
4886|813
4887|818
4888|818
4890|815
4891|816
4892|817
4893|821
4894|821
4895|821
4896|822
4897|822
4898|822
4903|832
4904|813
4905|790
4918|834
4926|819
4986|926
4992|840
4995|842
5006|843
5012|848
5017|846
5018|846
5019|846
5021|849
5022|850
5023|851
5025|852
5026|1525 94466
5027|853
5030|855
5038|857
5040|691
5050|858
5051|862
5054|902
5055|865
5056|866
5058|868
5059|868
5060|2282
5061|3281
5062|869
5063|872
5064|867
5065|875
5067|876
5068|877
5072|879 906
5073|879
5074|879
5075|889 5042 5043 5044 5045 5046 5052
5076|888
5077|888
5078|891
5080|890 892
5084|895
5085|899
5086|845
5087|844
5088|894
5089|901
5092|893
5093|893
5094|893
5096|903
5097|896
5098|880
5099|883
5100|881
5101|882
5102|884
5103|885
5104|873
5117|7902
5134|7899
5138|897
5143|907
5164|913
5165|905
5166|916
5167|917
5168|918 922
5169|919
5170|923
5184|921
5185|921
5186|928
5188|935
5189|930
5190|931
5203|861
5204|937
5217|941
5219|940
5220|490
5221|932
5233|943
5234|943
5251|944 949
5270|947
5271|947
5272|950
5273|951
5334|959
5336|955
5338|956 957
5339|962
5348|966
5352|968
5354|967
5359|971
5360|958
5366|970
5382|963
5383|1143
5385|983
5386|986
5387|993
5388|1045 1046
5390|952
5391|997
5411|754
5412|1001
5413|1002
5414|1003
5415|758
5416|760
5424|1007
5437|1010
5440|1011
5442|1014
5445|1009
5455|1016
5456|1016
5460|1020
5461|1031
5462|1029 1030 1045 1046
5463|1023 1024
5464|1026
5481|1032 6441
5490|1008 6442
5493|1033
5494|1034
5505|1023
5508|1035
5519|1027
5520|1038
5521|1038
5533|973
5534|129
5535|1049
5536|1050
5537|1017
5538|1051
5539|1052
5544|1054
5547|1028
5570|1069
5582|1058
5583|1058
5584|1058
5585|1058
5594|1060
5619|929
5620|1066
5621|933
5628|1065
5638|1086
5639|929
5645|933
5646|4441
5659|1083
5664|1084
5669|1076
5675|1078
5686|1088
5687|1089
5689|1089
5690|1089
5691|1089
5717|1080 1091
5718|1079
5731|1077
5732|1074
5733|1092
5734|1093
5735|1094
5736|1096
5738|1079 1080
5790|1100
5791|1100
5792|1101
5793|1102
5794|1104
5795|1105
5796|1107
5797|1108
5798|1110
5799|1111
5800|1112
5801|1109
5802|1114
5803|1116
5804|1117
5805|1113
5806|1119 1120 1121
5807|1122
5808|1134
5809|1135
5810|1136
5811|1136
5824|1139
5825|1142
5826|1118
5827|1106
5830|1164
5831|1164
5832|1164
5833|1192
5834|1166
5835|1166
5836|1166
5837|1131
5838|1136
5840|1169
5841|1169
5842|1153
5843|1150
5844|1151
5845|1150
5846|1145
5847|1177
5848|1176
5849|1179
5850|1146
5852|1182 1183
5853|1148
5854|1148
5855|1148
5860|1154
5861|1160
5862|1187 1188
5865|1189
5866|1194
5867|1195
5868|1195 1196 1197
5869|1197
5876|1221
5877|1148
5879|1199
5880|1221
5881|1200 6561
5882|1202
5883|1204
5884|1206
5897|1221
5917|1219 1220 1238
5918|1239 1240
5919|1251 1253 1276 1319 1321
5938|1258
5942|1261 1262
5945|1205
5946|1242
5947|1244 1245
5948|1241
5950|1252 1269
5952|1275
5959|1322
5960|1243
5998|1338
6016|1358 1359
6064|2279 2280 2946 2966 2967 2977
6065|1364
6066|1365
6067|1366 1387
6069|1370
6071|1389
6077|96222
6079|1384
6080|1383
6081|1383
6082|1383
6083|1369
6086|1388
6089|1391
6091|1395
6145|264
6146|1398
6166|1419
6167|1420
6168|699
6169|698
6170|1421
6172|1423
6175|1424
6178|1425
6181|1445
6184|1430
6190|1373
6193|1429
6196|1392
6212|1446
6245|1456 1457
6246|1458
6247|1458
6248|1459
6249|1459
6250|1466
6251|1466
6252|1466
6253|1467
6257|1452
6258|1452
6259|1452
6281|1470
6283|1013
6284|1471
6285|1473
6286|1474
6287|1469
6288|1475
6312|1476
6313|1476
6435|1435
6436|1435
6441|1481
6442|1482
6443|1486
6462|1492
6464|1491
6479|1465
6486|1498
6487|1485
6488|3065
6534|1503
6535|1501
6624|1511 1515
6625|1512
6626|1513
6634|1519
6635|1517 1520 94374
6636|1526
6640|1516
6652|1525 94466
6653|1526 94465 94467 98517
6654|94468
6655|1526 94467
6656|1518 1521 94375
6658|829
6684|1221
6717|1579
6718|1580
6753|1599
6767|1439
6775|1642
6776|1649
6781|1665
6782|1667
6783|1667
6785|1598
6799|1678
6800|1681
6805|1683
6808|1686
6809|1686
6810|1688
6812|942 1692
6838|1701
6839|1701
6840|1701 1844
6841|1701 1838
6842|1701
6843|1702
6844|1705
6845|1705
6846|1787
6847|1784
6848|1708
6849|1710
6851|1714
6866|1779 1781 1789 1790
6894|1713
6895|1654
6912|1738
6913|1739
6914|1740
6915|1740
6916|1646
6926|1700 1703 1704
6928|1689
6929|1712
6952|317
6989|4783
6990|4783
6991|4784
6992|1655
6993|1655
6994|1654 95036
6995|1442 95042
6996|1654
6999|1795
7083|1442
7119|1824
7126|1838
7127|1838
7128|1842
7131|1846
7134|1846
7206|1861
7207|1861
7208|1858
7209|1858 1963
7226|1880
7227|1882
7231|1886 1898
7247|1920 1960
7249|1921
7266|1938
7267|1940
7268|1944
7269|1944
7270|1945
7272|1948
7273|1948
7274|1951
7291|1799 1954
7292|1920 1960
7293|1961
7294|1899 1978
7295|1858
7297|55
7306|1998
7308|1920 1960
7309|1999
7343|2038
7345|2038
7346|2038
7365|2040
7376|2038
7442|2078
7464|1504
7498|2098
7499|2098
7500|2098
7516|1948
7566|1821
7567|1821
7568|1821
7569|1821
7586|2118
7587|1838
7626|1656
7627|2159
7628|8
7629|2161
7646|2160
7666|2198 2283
7667|2204
7668|2201 2339
7669|2201 2339
7670|2201 2339
7671|2201 2339
7672|2204 2339
7674|2205
7675|2206
7715|2239
7735|2241
7737|2242
7766|1535
7767|1534
7768|1536
7770|1534
7771|1536
7810|220 94501
7811|63 94502
7812|63 94502
7813|96 94505
7846|2258 2500
7847|2258 2500
7848|2258 2500
7866|2203 2501
7867|2203 2501
7871|2282
7886|2318 2338
7887|2340
7908|2359
7923|2359
7964|95184
7968|2381
8009|2418
8026|2342
8027|1360
8046|2359
8047|17 2202
8048|2438
8049|2459
8050|2459
8051|2458
8052|2418
8053|1956
8070|2439 2440
8072|2478
8073|2478
8074|2478
8087|2479
8136|2499
8149|2561
8155|2520
8244|93685 93686
8344|2518
8363|2541
8391|2581 2582 2603 2604
8392|2581 2582 2583 2584 2585 2586
8393|2581 2582 2583 2584 2585 2586
8394|2583 2584 2601 2602
8396|2585 2586 2601 2602 2603 2604
8428|2605
8431|2609
8443|3161
8463|2623
8483|379 841 1707 1878
8523|238 243 654
8524|654
8525|232
8526|2641
8527|864
8528|2661
8548|2768
8564|8893
8584|992
8585|992
8587|82
8593|10
8594|113
8603|2606
8623|351
8643|2747
8644|2748
8645|2749
8646|2750
8663|2757 2759
8683|2746
8684|77
8685|81
8686|2760
8687|392 393
8704|485
8705|2766
8707|2770
8723|2781
8724|2782
8836|97179
8846|4201
8923|97291
8973|2821 2822
9153|2841
9189|2845
9234|2846
9237|2862
9238|2865
9244|2873
9245|2874
9246|2875
9247|2869
9248|2870 2871
9250|2876
9251|2882
9252|2882
9253|2882
9254|2882
9255|2879
9256|2879
9257|2879
9258|2879
9263|2879
9266|2903
9275|2882
9277|2922
9278|2924
9283|2926
9284|2926
9299|2841
9306|2879 2942
9307|2942
9308|2951 2952 2953 4601 4602 4603 4604 4605 4606
9309|2928
9316|2930
9319|2932
9320|2932
9321|2933
9322|2934
9323|2937
9324|2937
9326|2945
9328|2944
9329|2941
9330|2944
9331|2943
9364|2962
9365|2962
9368|2972
9369|2973
9370|2978
9371|2979 3002
9436|2938
9437|654
9438|654
9439|654
9440|654
9441|654
9442|654
9460|2974
9462|2976
9463|2987
9466|2987
9468|2990
9471|2991
9472|2994
9507|3022
9523|3042
9528|3062
9530|3062
9542|3100
9543|3106
9544|3112
9545|3116
9546|3095
9547|3091
9548|3103
9550|3109
9551|3118
9552|3093
9553|3087
9554|3083
9555|3102
9556|3110
9557|3119
9558|3113
9559|3096
9560|3088
9561|3085
9562|3084
9563|3107
9564|3082
9565|3092
9566|3108
9567|3117
9568|3089
9569|3097
9570|3101
9571|3104
9573|3114
9574|3098
9575|3086
9576|3105
9577|3115
9578|3099
9579|3090
9580|3120
9581|3094
9589|3128
9590|3128
9591|3128
9592|3128
9593|3126
9594|3123
9595|3124
9596|3125
9597|3127
9606|3126
9618|3123
9619|3124
9620|3125
9621|3127
9628|3122
9629|3121
9738|914
9739|914
9740|914
9741|914
10000|3181
10005|3181 3182
10022|3201
10327|881
10338|882
10414|1489
10420|3341
10438|3361
10439|3364
10440|3365
10441|6981
10442|3372
10443|3368
10444|3451
10445|3449 3461
10446|3566
10447|3566
10454|3373
10458|3378
10459|3376
10465|3528
10466|3446
10467|3385
10509|3442
10511|3442
10515|3454 3463
10538|3517 3518
10539|3517 3541
10540|3517 3542
10541|3517 3561
10551|3443
10552|3452
10556|3444
10561|91564
10563|3449
10564|3449
10565|3449
10566|3449
10569|3481
10589|3374
10593|3501 3502
10597|91500 91531
10598|3510
10599|3510
10600|3510
10610|3511
10621|3513
10622|3514
10639|3521
10640|3521
10641|3521
10642|3522
10649|3369 3370
10660|3527
10661|3527
10662|3528
10678|3562
10679|3564
10680|3563
10681|3565
10682|3523
10691|3568
10692|3568
10693|3568
10694|3568
10699|3520
10712|3569
10714|3602
10715|3601
10717|3601
10718|3601
10722|3601
10738|3621
10753|3627
10754|3627
10755|3627
10757|3628
10759|3628
10789|3526 3629 3630 3632 3633 3634 3635 3637 4181
10792|3638
10793|3640
10794|3642
10819|3661
10958|3741
10999|3802
11018|3761 3764 4496
11040|3785 3786 3791 3792 3803 3804
11058|3822
11079|3825
11080|3824
11102|3841
11103|3781 3782
11104|3845
11105|3845
11106|3845
11107|3845
11112|3881
11113|3881
11114|3882
11116|3884
11119|3904
11125|3905
11126|3907
11127|3902
11129|7201
11131|3883
11132|3883
11133|3908
11136|3912 3913
11142|3921
11143|3922
11146|3923
11147|3924
11149|3924
11162|3914
11172|4084
11173|4084
11179|3962
11184|4284 4382 4384 4386
11185|4284 4381 4382 4383
11186|4284 4383 4384 4385
11188|4284 4381 4385 4386
11227|4021
11230|4024
11231|4024
11242|4041
11243|3912 4041
11266|4061
11267|4062
11268|4063
11269|4063
11270|3638
11282|3642
11283|3640
11286|4121 4122
11309|4123
11312|4126 4134
11313|4136
11315|4144 4148 5150
11316|4141 4142
11318|4143 4146
11319|4146
11366|4183
11367|4184
11368|4186
11404|7903 7943
11405|4201
11407|7900
11412|4201
11413|4201
11445|4261
11446|4264
11462|4127 4129
11463|4135 4281
11464|4282
11465|4282
11466|4267
11467|4283
11468|4286
11470|4296
11471|3843
11472|4297
11476|4301
11477|4300
11478|4289
11479|4289
11480|4289
11504|4290
11509|4291
11510|4292
11512|4106 4111 5885 5890
11513|4104 4109 5883 5888
11514|4105 4110 5884 5889
11515|4103 4108 5882 5887
11516|996 998 1514 2523 2878 3363 4113 4114 4115 4116 4117 4118 4119 4221 4222 4343 4401 4403 4443 4444 4445 4446 4447 4448 4461 4462 4464 4465 4466 4467
11522|3961 3962 4005
11562|5247
11568|4292
11569|4292
11570|4292
11583|4402
11590|91564
11668|939
11674|939
11682|4441
11723|4450
11724|4450
11725|4450
11727|4450
11818|4451
11829|4502
11830|4503
11831|4503
11833|4507
11834|4504
11835|4507
11837|4496
11843|4510
11886|4542
11947|4512
11949|4512
11954|4513
12060|4581
12191|982
12192|982
12219|4742
12220|1016
12230|4661
12234|4661
12235|4561
12236|4561
12237|1138
12241|4735
12242|3524 4723 4728 4730 4733
12262|4729
12263|4729
12283|4726
12284|4726
12286|4734
12287|4735
12288|4642
12289|4681 4722 4727 4732
12291|4642
12292|4725 4731
12293|4784
12300|4743
12323|4743
12324|4743
12334|969
12335|4742
12336|4742
12337|4742
12341|4763
12342|4763
12343|4763
12347|4763
12349|4762
12350|4762
12352|4764
12355|4763
12356|4767
12358|4768
12360|97179
12366|3783
12367|977
12368|4771
12383|978
12402|4787
12411|5065
12412|5065
12430|4801
12431|4802
12432|4803
12433|4807
12435|4805
12436|4806
12437|4765
12438|4808
12444|4809
12445|4810
12467|4821
12472|974
12524|4864
12525|4864
12530|4862
12558|4882 4883
12562|4903
12563|4903
12564|4881
12565|4506
12566|4505
12567|4505
12622|4970
12623|4970
12627|4971
12630|4974
12635|2383
12638|4972 4973
12642|4976
12646|4963
12647|4962
12648|4962
12649|4963
12652|4983
12708|5041
12710|5047
12712|4867
12721|5051
12722|5051
12723|5051
12724|5048 5049
12730|4867
12732|5062
12733|5056
12734|5063
12735|5063 5067 5068 5166 7485
12736|5067
12737|5481
12738|5059
12739|5060
12740|4788
12741|4788
12753|5068 5167 7484
12765|5064
12766|5064
12768|5064
12770|5002
12771|5083
12780|5089
12785|5088
12800|97168
12806|5126 5127
12807|5096
12812|5124
12813|5085
12814|5096
12822|5086
12829|5087
12840|5510 8414
12841|5509
12842|5123
12843|5508
12844|5513
12845|5122 5125
12847|5127
12848|5127
12884|5147
12885|5149
12887|5149
12888|5149
12891|5245
12894|5153
12896|5245
12897|5245
12898|5245
12899|5245
12900|5154
12906|5159 5165
12907|5157 5158
12922|5157
12923|5160
12925|5088
12928|5163
12938|5166 5167 7483
12946|5151
12954|5168
12955|5168
12956|5181
12957|5181
13140|5202
13155|5206
13156|5206
13157|5206
13172|5214
13174|5212
13176|5213
13180|5243 7642 97179
13202|5210
13207|5242
13250|5262
13251|5263
13289|5282
13313|5246
13320|5218 5221 5224 5227
13347|5248 5252 5253
13350|5307
13352|5306
13354|5227
13356|5221 5224
13357|5218
13469|5342
13470|5344
13507|5361
13536|5321
13542|5381
13544|5461 5462 5466
13545|5421
13562|5385
13585|5461 5462 5463
13624|5464 5465
13626|5466
13702|5482
13703|5501
13725|5515
13755|89228 91610
13761|5522 5531
13815|5534
13850|5541
13852|6146
13853|5544
13872|5545
13892|5561
13920|5582
14047|97179
14048|95769
14338|4812
14339|4812
14381|5724
14395|5725
14396|5725
14523|5381
14540|5761
14542|5762
14544|5726 5727
14546|5763
14547|5581
14613|5781
14625|5845
14679|5848
14872|5861 5862
15002|2932
15208|6001
15209|5721
15314|5941
15328|5942
15407|90854
15448|6022
15564|90854
15699|5150
15710|6002
15722|4492
15736|6041
15750|5741
15766|6027
15767|6024
15785|6021
15790|6030
15803|6027
15826|6124 6129
15842|6127
15843|6127
15844|6122
15845|6122
15847|6133
15848|6134
15849|6134
15850|6135
15851|6123
15852|6128
15868|6145
15874|6142
15878|6161
15879|6162
15880|6163
15881|6161
15884|6164
15908|6085
15911|6064
15913|6084
15914|6061
15915|6087
15916|6088
15917|6062
15919|6083
15920|6082
15921|6063
15922|6101
15923|6102
15924|6142
15998|6181 6281
16001|6185
16002|6185
16003|6185
16114|5441
16115|6261 6285
16189|5881
16190|6283
16192|6284
16205|6301
16208|6381
16209|6321 6323
16210|6322 6324
16262|6341 6342
16263|6343
16282|6361 6362
16283|6363 6364
16303|23
16304|24
16305|2
16306|6365 6384
16307|6385 6386
16310|6387 6391
16311|6388 6392
16312|6393
16313|3361
16314|3361
16332|6394
16333|6395
16408|824 1918
16581|6421
16602|6462
16603|6481
16642|6504
16643|6504
16644|6504
16645|6504
16646|6504
16647|6504
16648|6504
16649|6504
16650|6504
16651|6504
16652|6504
16653|6504
16654|6504
16655|6504
16656|6504
16662|6501
16663|6502 6602
16722|97411
16723|97412
16724|97412
16725|97413
16726|97414
16727|97414
16728|97413
16729|97413
16742|6581
16743|6571
16744|6571
16745|6571
16746|6545 6546 6547
16762|908 6921
16763|6545
16764|6547
16765|6546
16782|6922
16783|6543
16784|6563
16785|6568
16786|6569
16787|6570
16790|6564
16869|6582
16870|6583
16871|6584
16872|6585
16888|6601
16967|6607
16968|6607
16969|6607
16970|6607
16972|6621
16973|5247
16974|5247
16976|6621
16991|6622 6624
17008|6522
17009|6521
17028|95613
17117|6661
17118|6662
17124|6701
17125|6681
17126|6681
17306|6801 7385
17326|6825
17327|6826
17328|6827
17345|1126
17346|1126 6844
17355|1124
17422|6741 6781 7223 7224
17423|6881 7386
17502|6942
17503|6941
17504|6943
17522|5892 6985
17542|5893 6982
17626|7001
17642|7002
17643|7026
17684|7028
17689|7027
17690|7163
17691|7168
17702|7044
17703|7044
17735|7061 7063
17757|7067
17758|7067
17760|7066
17761|7067
17762|7067
17763|7067
17764|7067
17765|7067
17781|7067
17849|7162
17850|7161
17900|7169
17901|7170
17902|7171
17903|7172
17905|7164
17906|7165
17907|7166
17908|7167
18036|1011
18151|7383
18152|7383
18258|94344
18261|7441
18299|7463
18335|7483 7484 7485 7646 7667 97168 97184
18336|7703
18356|7498
18357|7499
18358|7500
18359|7501
18360|7502
18361|7503
18362|7504
18363|7505
18364|7506
18401|7507
18422|7490
18423|7495
18426|7488 7489
18488|7509
18492|7509
18501|5526
18513|7508
18539|5526
18540|5526
18590|7563
18591|7564
18597|5502
18598|171
18601|7583
18603|7581
18604|7582
18605|7583
18622|7602
18623|7602
18624|7602
18625|7603
18626|7603
18659|7622
18687|7625
18688|7629
18704|7634
18705|7635
18706|7810
18708|7636
18719|7624
18746|97185
18749|7647
18752|7640 97176
18753|7643 7648 97180 97182
18775|7645 97182
18792|7644 7647 97183 97185
18799|7647
18802|7623 7624 7625
18804|7647
18818|7631
18819|7639
18880|7668 8258 97169
18904|7003 7725
18922|7722
18946|7701
18947|7733 7734
18952|7636
18953|7636
18954|7636
18955|7636
18956|7003 7725
18958|7721 7726
18959|7728
18960|7728
18961|7730
18962|7731
18969|7735
18972|7738
19020|7732
19023|7816
19025|7830
19033|7839
19034|7840
19036|7843
19064|7846
19069|7849
19070|7849
19071|7850
19338|7905 7926
19423|7937
19424|7938
19443|7944
19452|7945
19775|8234
19850|8149
19851|8150
20017|8153
20019|8232
20022|8236
20023|8235
20025|8257
20027|8255
20028|8251
20029|8252
20085|8253
20087|8231
20310|1480
20373|8277
20374|8278
20375|8278
20376|8277
20377|8278
20378|8284
20379|8282
20385|8283
20387|1657
20394|8279
20395|8279
20396|8279
20401|8285
20404|8318 8319 8323 8324
20405|8287
20453|8309
20454|8309
20455|8309
20456|8309
20457|8310
20458|8310
20459|8310
20460|8308
20461|8308
20463|8314
20464|8315
20465|8315
20466|8321
20467|8313
20490|8353
20491|8354
20492|8356
20493|8359
20494|8355
20495|8358
20496|8357
20497|8360
20513|8332 8333 8361 8362
20514|8341 8342 8348 8363
20515|8352 8364
20519|8365
20604|8373
20605|8322
20606|8413 8418 8422 8425
20607|8413 8418 8422 8425
20608|8413 8418 8422 8425
20610|8412
20611|8412
20612|8416
20613|8421
20614|8421
20741|8470
20742|8471
21100|8862 8863 8864 8876 8877 8878 8879 8880 8881 8882
21144|8481
21145|8481
21191|8744
21211|8746 8762
21270|8767
21271|8788
21310|8768
21327|8769
21363|8803
21377|8466 8467
21383|8469
21545|8861
21829|8979 9024
21833|8979 9024
21920|8898
21921|8897
21925|8899
21926|8900
21928|84150
21935|8924
21936|8924
21937|8924
21938|8925
21939|8928
21946|8924
21982|8949
21983|8948
21984|8966 8967 8968 8969 8989 8990 8991 8992
21986|9015
21987|8961
21988|8961
21989|8961
22014|8961
22046|8989 8990 8991 8992
22047|8989 8990 8991 8992 9015 84182 84192 97413
22048|8989 8990 8991 8992 8994 8995
22049|8966 8989
22050|8967 8990
22051|8968 8991
22052|8969 8992
22056|8995 8996
22094|8970
22115|8961 8962 8963 8964 8965 8966 8967 8968 8969 8985 8986 8987 8988 8989 8990 8991 8992
22138|8994
22139|8946
22143|8903
22145|8904
22224|8950
22226|8962 8986
22227|8963 8985
22228|8964 8987
22229|8965 8988
22264|8901
22265|8902
22338|8921
22381|84160 97411
22432|9051
22434|9052
22435|9052
22444|9053
23179|9324
23180|9325
23181|9326
23182|9330
23183|9331
23184|9332
23250|9362 9364 90789
49094|8256
49204|8255
190179|65593
190180|65593
190181|65597
190186|65603
190187|65604
190232|65610
190308|65602
190309|65602
203754|79091
203755|79092
206157|76156
206159|76156
206175|76160
206176|76160
206344|76240
206345|76240
207972|79094
208185|79095
208800|79097
208860|79093
209748|78088 78089 78090 78092
209778|78091
209779|78092
209800|78093
209843|78124
209844|78127
209845|78142
209846|78143
209847|78145
209848|78146
209849|78147
209850|78148
209851|78149
210177|79096
210183|78261
210713|95885
210953|78676
211269|78823
211272|78830
211273|78830
211293|78830
212347|79242
212792|79366 79442 96016 96135
212982|79365
213127|95384
213165|79535
213421|95534
213422|79624
213526|79677
213527|79677
213562|93176
213563|93176
213565|93176
213566|93176
213567|93176
213568|93176
215441|79939
215683|79947
215815|79948
215816|79949
215817|79950
215820|79951
215822|79952
216610|79945
216616|97047
216617|97047
216956|79939
217161|95385
217609|80411 80453
217737|80454
219929|81766
219930|81766
220166|81790
220167|81790
220168|81790
220169|81944
220213|81919
220214|81917
220216|81919
220345|81947
220346|81949
220348|81952
220349|81953
220350|81954
220352|81955
220353|81956
221359|82084
221360|82084
221361|82084
221519|82135
221976|95555
226698|84211
226699|84211
226856|84137
227285|84212
227686|84318
227687|84318
227689|84319
227690|84330
227911|84377
228132|84395
228133|84396
228134|84397
228135|84398
228136|84399
228138|84400
228140|84401
228141|84402
235256|86747
235334|86777
235470|86926
235471|86926
235472|86927
235509|86812
235510|86813
235518|86814
235645|86925
236631|87346
238057|88813
238244|88884
238245|88884
238246|88884
238345|88917
238347|88917
238385|89037
238449|88812
238463|89001 91488
238501|89013 91608
238503|89013 91608
238507|89015 91611
238517|89038
239609|89470
243203|90813
246213|91316
246680|91569
246683|91568
246684|91568
246721|91497
246722|91497
246725|91497
246770|91538 91547
246778|91548
246780|91548
246888|91607
246938|91685
247238|91685
247805|91725
247813|91733
247816|91732
247817|91733
247818|91733
247826|91740
247834|91741
247839|91743
247857|91741
247862|91746
247877|91751
247884|91753 96873
247886|91752
247889|91754
247892|91755
247963|91770
247970|91772
248001|91775
248002|91775
248003|91777
248004|91777
248765|91899
248766|91900
248767|91901
248768|91902
248770|91904
248771|91905
248772|91906
248773|91907
248930|91921
248975|92959
249390|91500
249692|92065
249693|92066
249694|92066
249695|92067
249696|92069
249697|92069
249698|92070
250065|92433 97119
250725|92009
250773|92343 92344
250775|92011
251522|92415 95161
251641|93759
251780|92446
251781|92446
251918|92473
251941|92479
251961|92458 92459 96984 97287
251983|92456
252661|92550
252665|92470
252670|92515
253152|92579 92701
253239|92335
253247|86585
253249|91794
253341|92609 95027
253591|92682
253595|92683
253596|92685
253597|92684
253666|92683
253710|92706
253711|92707
254378|92741
254392|92743
254432|93224 93225
254545|92742
254546|92742
254547|92742
254548|92744
254552|92751
254553|92752 92753
254584|92840
254663|92844
254676|92747
254692|92858
254840|92847
254841|92847
254842|92873
254870|92873
254877|92878
255007|92909
255010|92909
255155|92910
255403|92894
255656|96010
255657|96010
255658|92834
255662|96018
255667|96018
255875|93037
255878|93044
255941|93041
255945|93041
256057|93045
256892|93129
257107|92850
257126|93163
257517|93196
257685|93226 93227 94872 94873
257808|93197
257809|93269
257941|93317
257942|93318
257945|93319
258296|93404
258323|93406
258530|93430
258661|93062
258734|93450
258735|93450
258771|93165 93459
258772|93552
258774|93465
259226|93546
259229|93546
259268|93547
259461|93568
259893|93574
260176|95568
260237|93604 93606
260244|93606
260245|93606
260247|93609
260347|93644
260452|93663
260518|93678
262640|93787
262802|93825
262818|93831
263028|93827
263227|93407
263491|93948
263930|93971
263931|95147
263972|93788
263973|93976
263993|94003
264011|94004
264012|94212
264013|94213
264014|94214
264015|94215
264016|94216
264017|94217
264018|94218
264019|94219
264020|94220
264021|94221
264022|94222
264023|94223
264024|94224
264025|94225
264026|94226
264027|94227
264028|94228
264029|94229
264030|94230
264031|94231
264032|94232
264033|94233
264034|94234
264035|94235
264036|94236
264037|94237
264038|94238
264039|94239
264040|94240
264041|94241
264042|94242
264043|94243
264044|94244
264045|94245
264046|94246
264047|94247
264048|94248
264049|94249
264050|94250
264051|94251
264052|94252
264053|94253
264054|94254
264055|94255
264056|94256
264057|94257
264058|94258
264059|94259
264060|94260
264061|94261
264062|94262
264063|94263
264064|94264
264065|94265
264066|94266
264067|94267
264068|94268
264069|94269
264070|94270
264071|94271
264072|94272
264073|94273
264074|94274
264075|94275
264076|94276
264077|94277
264078|94278
264079|94279
264080|94280
264081|94281
264082|94282
264083|94283
264084|94284
264085|94285
264086|94286
264087|94287
264088|94288
264089|94289
264090|94290
264091|94291
264092|94292
264093|94293
264094|94294
264095|94295
264096|94296
264097|94297
264098|94298
264099|94299
264100|94300
264101|94301
264102|94302
264103|94303
264104|94304
264105|94305
264106|94306
264107|94307
264108|94308
264109|94309
264110|94310
264111|94311
264112|94312
264113|94313
264114|94314
264115|94315
264116|94316
264117|94317
264118|94318
264119|94319
264120|94320
264121|94321
264122|94322
264123|94323
264124|94324
264125|94325
264126|94326
264127|94327
264128|94328
264129|94329
264130|94330
264131|94331
264132|94332
264133|94333
264134|94334
264135|94335
264136|94336
264137|94337
264138|94338
264139|94339
264140|94340
264141|94341
264142|94342
264143|94343
264144|94344
264145|94345
264146|94346
264147|94347
264148|94348
264149|94349
264150|94350
264151|94351
264152|94352
264153|94353
264154|94354
264155|94355
264156|94356
264157|94357
264158|94358
264159|94359
264160|94360
264163|94013
264356|94373
264501|97029
264693|94440
265065|94480
265066|94481
265140|94486
265141|94487
265357|94533 94679
265358|94535
265475|94488
265476|94490
265732|94497
265734|94497
265738|94617
265745|94680
265747|94499
265748|94499
265750|95418 95420 95427 95562
265751|95427 95562
265772|94500
265773|94500
265782|94491
265806|94734
265808|94734
265810|94737
265821|94748 94888
265837|94768 94890 94891 94894
266148|94829
266156|94842
266157|94842
266158|94792
266161|94843
266251|94858
266252|94858
266253|94863
266254|94864
266424|94879
266425|94881
266426|94884
266427|94885
266428|94892 94893
266433|94896
266434|94897
266884|94923
266888|94925 96109
266889|94926
266897|94931
267073|94961
267079|90647 92169 92833
267086|94968 94982
267091|94975
267104|94972 94984
267137|94973
267138|94980
267178|94618
267223|94615
267234|94983
267244|94999
267256|94887
267263|94928
267266|94842
267272|94978
267289|93759
267298|94979
267361|95036
267412|91862
267413|95041
267414|95212
267415|95214
267416|95217
267454|95036
268035|94997
268036|94998
268192|95111
268298|95006
268341|95120
268344|95121
268345|95121
268346|95123
268359|95126
268421|95148
268484|95140
268505|95165
268506|95124
268518|95250 97289
268520|95124
268521|95163
268535|95195
268536|95156
268540|95195
268548|95213
268573|92591 92592
268579|95189
268580|92421
268581|95882
268582|79366 96135
268586|95254
268632|95261
268633|95267
268646|94907
268647|95267
268664|95261
268705|95278
268796|95288
268801|95314
268805|95472
268810|95326 95327
268811|95296 95383
268812|95328
268816|95330
268824|95293
268990|95319
268997|92147
268998|91883
269000|95198
269244|92011
269246|92011
269257|95425
269351|95433
269715|95494
269718|95495
269719|95507
269920|95569
269944|93747
269990|95642
269997|95615
269998|95611
270151|95621
270180|95646
270301|93521
270302|96130
270305|95773
270308|95775 95787
270309|95775 95787
270310|95775 95787
270311|95775 95787
270333|95789
270339|95798
270340|95786
270343|95788
270435|91317
270436|95803
270865|95810
270866|95664
270887|95819
270896|95819
270897|95819
270901|95809
271100|95697
271220|92960
271343|95884
271350|95883
271425|95912
271431|95561
271432|95913
271611|95934
271612|95935
271613|95936
271620|95943
271629|95951
271630|95951
271639|95955
271650|95988
271653|95988
271654|95988
271657|95988
271770|95925
271771|95926
271776|96108
271777|95983 96103
271778|95984 96104
271779|95986 96105
271793|96107
271822|95957
271823|95975
271828|95991 95992
271872|95999
271877|96009
271879|96003
271882|96018
271892|95183
271894|95928
271898|95928
271902|95928
271912|95928
271972|95790
271992|96060
272004|96063
272017|96075
272018|96075
272019|96075
272026|96088
272027|96088
272028|96088
272126|96082
272190|96126
272313|93161
272448|95042
272925|92612 95006
272936|91698
272973|92317
272974|92500
272977|94479 96796
273001|96241
273008|95380
273015|96241
273050|96246 97327
273164|96252
273169|96800
273181|96260
273290|95378
273291|95378
273292|95378
273296|96435
273304|96262
273322|90865
273323|95316
273642|90702
273658|96294
273659|96294
273772|93422
273798|94832
273800|96077
273801|96302
273828|92533
273832|92533
273845|96131 96321
273852|92644
273857|96303
273883|96332 96381
274028|96334
274029|96335
274041|96376 96377 96379
274044|79358 79361
274045|79358 79361
274046|79358 79361
274047|79358 79361
274077|96337
274151|93444
274162|93444 96301
274163|96301
274268|96391
274286|96393
274287|92017
274288|92017
274289|96403
274396|95317
274411|92591 92592
274412|95319
274414|95379
274463|79360 96264
274483|79358 79361
274586|92014
274617|92702
274725|96529
274795|92102 93510 93551 93567 96550 96561
274800|96561
274949|91794
274958|96601
274964|96602 96603 98476 98477
274966|96609
274971|95982
274975|95426
274979|96616
274981|95066
275019|96628 96659
275022|96630 96652
275443|95216
275482|96781
275521|95204
275635|96782
275636|96782
275646|96676
275706|96784 96785 96786
275709|96785
275713|96822
275716|96822
275717|96822
275718|96825
275719|96874
275720|96875
275722|96876
275723|96877
275730|96603
275851|96898
275882|96786
275903|92020
275927|96957
275957|96971
275958|96971
275991|96979
275994|95315
275996|96987
275997|96988
275998|96991
276064|96998 96999
276065|95144
276066|95059 95062
276067|93443 94841 94895 94930
276068|95219
276070|97003 97005
276087|96992
276088|96992
276099|97001 97006 97007
276100|97009
276101|95988
276145|97010
276235|97049
276614|97177
276782|84213
276783|97185
276784|97185
276785|97185
276890|96772
276893|97173 97198
276894|96774 97130
276916|96773 97196
277112|96770 96775
277119|97220
277128|97223
277129|97197
277135|97225
277140|96776
277154|96265
277158|97234
277190|97236
277194|97237
277195|97237
277196|97237
277197|97237
277198|97222
277199|95805
277277|95774
277278|97242
277279|97242
277284|97249
277329|97257
277331|97253
277505|97263
277507|92458 96984
277556|97270
277557|99233
277566|97275
277653|97279
277661|97281
277665|97282
277915|86574
277917|86574
277936|86576
277952|97326
277953|97328
277957|97329
277958|86577
277959|86577
277972|97378
277973|86611 86612
277974|97332
277976|97277
277986|97420
278051|86614
278078|97485
278079|97485
278080|97485
278081|97485
278083|97485
278091|97490
278097|97404
278098|97404
278186|97530
278191|97534
278194|97536
278201|97538
278225|97539
278242|97558
278243|97558
278244|97558
278402|97617
278403|97617
278404|97617
278462|92519
278515|97663
278543|92872
278744|97821
278836|97883
278868|97884
279020|97891
279045|97914
279048|97926
279082|97977
279171|86615
279186|97985
279225|86616
279229|86620
279274|98027
279279|98042
279291|98046
279331|98065
279378|98067
279379|86667
279380|86667
279383|98069
279385|98072
279386|98059
279389|98071
279390|98071
279394|98094
279395|98095
279469|92434 93680
279472|98155
279481|98156
279505|86757
279507|86757
279589|98189
279591|86758
279595|98190
279598|98191
279601|98192
279821|98197
279822|98197
279913|98203
279915|98208
279924|98209
279934|98215
279935|91775
279937|86784
279991|86784
279993|98216
279996|98216
280042|98223
280087|87288
280092|98231
280099|98240
280103|98245
280132|98246
280180|98248
280181|87295
280203|98233
280319|98282
280330|98283
280331|98283
280369|98293
280375|98298
280390|87451
280392|98300
280394|98310
280395|98310
280396|98310
280397|98310
280398|98310
280403|98313
280413|98321
280417|87492
280426|98326
280438|97288
280459|87494
280502|98342 98396 98404
280504|8152
280608|88809
280610|88809
280679|98342 98396 98404
280680|98342 98396 98404
280686|87760
280806|88756
280831|98392
280832|98392
280834|98392
280839|98387
280841|98387
280911|98407
281014|98417
281023|98403
281030|98423
281031|98424
281035|98424
281036|98424
281037|98424
281038|98025
281046|96139
281048|98427
281052|95986 96105
281139|98435
281142|96138
281143|96137
281145|79363
281146|79362
281147|79362
281228|96084
281229|96084
281240|98459
281241|92859 98462
281242|92859 98462
281243|98461
281246|97291
281300|97291
281327|97292
281371|98477
282028|91923
282065|98545
282338|98574
282346|98575
282380|98576
282400|98581
282418|92484
282419|92532
282420|92485
282421|92482
282422|92483
282423|98601
283389|79677
284660|98830
284844|95682
284845|98815
285356|93963
285357|93739
286008|99051
286009|99052
286010|99049
286011|99049
286012|99049
286017|99050
286069|99073
286075|99080
286104|99081 99101
286176|99134
286200|99141
286201|99141
286202|99141
286204|99142
286205|99127
286209|99143
286214|99130
286215|99130
286259|99152
286269|99153
286325|99161
286326|99156
286339|99159
286355|99158
286358|99162
286359|99162
286360|99162
286415|99187
286647|99257
286648|99258
287505|99411
287958|98823
287959|98824
287992|95599
]==]

-- Quests you can do again, and ones only there during an event.
ns.QuestRepeats = "16 117 254 308 311 349 403 410 431 579 593 619 779 795 813 822 841 889 926 960 961 972 996 998 1103 1191 1192 1193 1423 1442 1462 1463 1464 1514 1655 1714 1789 1790 1793 1794 1878 2523 2582 2584 2586 2602 2604 2747 2748 2749 2750 2878 2881 2882 2953 3363 3375 3382 3421 3483 3502 3503 3567 3644 3645 3646 3647 3792 3803 3804 3861 4041 4103 4104 4105 4106 4107 4108 4109 4110 4111 4112 4113 4114 4115 4116 4117 4118 4119 4221 4222 4295 4343 4381 4382 4383 4384 4385 4386 4401 4403 4443 4444 4445 4446 4447 4448 4461 4462 4463 4464 4465 4466 4467 4481 4482 4483 4484 4561 4603 4604 4661 4785 4801 4802 4803 4804 4805 4806 4807 4970 4973 5042 5043 5044 5045 5046 5059 5063 5067 5068 5122 5150 5201 5218 5221 5224 5227 5421 5508 5509 5510 5519 5582 5892 5893 5981 6545 6546 6547 6581 6701 6741 6781 6801 6825 6826 6827 6881 6941 6942 6943 6982 6985 7001 7002 7026 7027 7341 7342 7385 7386 7429 7483 7484 7485 7645 7666 7669 7725 7726 7735 7738 7796 7801 7806 7812 7819 7825 7832 7837 7838 7881 7882 7883 7884 7885 7889 7890 7891 7892 7893 7894 7895 7896 7897 7898 7899 7900 7901 7902 7903 7937 7938 7939 7941 7942 7943 7944 7945 8194 8221 8222 8223 8224 8225 8228 8229 8319 8324 8333 8342 8353 8354 8355 8356 8357 8358 8359 8360 8362 8363 8364 8383 8384 8385 8386 8387 8388 8389 8390 8391 8392 8397 8398 8404 8405 8406 8407 8408 8431 8432 8433 8434 8435 8440 8441 8442 8443 8466 8467 8469 8863 8864 8876 8877 8878 8879 8880 8881 8882 8893 9259 9266 9267 9268 27118 80001 86747 91736 91899 91900 91901 91902 91904 91905 91906 91907 92067 92811 92812 93459 93686 94004 94212 94213 94214 94215 94216 94217 94218 94219 94220 94221 94222 94223 94224 94225 94226 94227 94228 94229 94230 94231 94232 94233 94234 94235 94236 94237 94238 94239 94240 94241 94242 94243 94244 94245 94246 94247 94248 94249 94250 94251 94252 94253 94254 94255 94256 94257 94258 94259 94260 94261 94262 94263 94264 94265 94266 94267 94268 94269 94270 94271 94272 94273 94274 94275 94276 94277 94278 94279 94280 94281 94282 94283 94284 94285 94286 94287 94288 94289 94290 94291 94292 94293 94294 94295 94296 94297 94298 94299 94300 94301 94302 94303 94304 94305 94306 94307 94308 94309 94310 94311 94312 94313 94314 94315 94316 94317 94318 94319 94320 94321 94322 94323 94324 94325 94326 94327 94328 94329 94330 94331 94332 94333 94334 94335 94336 94337 94338 94339 94340 94341 94342 94343 94344 94345 94346 94347 94348 94349 94350 94351 94352 94353 94354 94355 94356 94357 94358 94359 94360 94472 94473 94616 95042 96246 96601 96602 97583 98462 98476 98529 98896 99200 99267"
ns.QuestEvents = "171 172 558 910 911 915 925 1468 1479 1558 1657 1658 1687 1800 4822 5502 6961 6963 6964 7021 7022 7023 7024 7042 7061 7062 7063 7881 7882 7883 7884 7885 7889 7890 7891 7892 7893 7894 7895 7896 7897 7898 7899 7900 7901 7902 7903 7905 7926 7937 7938 7939 7941 7942 7943 7944 7945 7946 8149 8150 8193 8194 8221 8222 8223 8224 8225 8228 8229 8311 8312 8322 8353 8354 8355 8356 8357 8358 8359 8360 8373 8409 8619 8635 8636 8642 8643 8644 8645 8646 8647 8648 8649 8650 8651 8652 8653 8654 8670 8671 8672 8673 8674 8675 8676 8677 8678 8679 8680 8681 8682 8683 8684 8685 8686 8688 8713 8714 8715 8716 8717 8718 8719 8720 8721 8722 8723 8724 8725 8726 8727 8744 8746 8762 8763 8767 8768 8769 8788 8799 8803 8827 8828 8860 8861 8862 8863 8864 8865 8866 8867 8868 8870 8871 8872 8873 8874 8875 8876 8877 8878 8879 8880 8881 8882 8883 8897 8898 8899 8900 8901 8902 8903 8904 8979 8980 8981 8982 8983 8984 8993 9024 9025 9026 9027 9028 9029 9319 9322 9323 9324 9325 9326 9330 9331 9332 9339 9365 9367 9368 9386 9388 9389 97065 97066 97067"
