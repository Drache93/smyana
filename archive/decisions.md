# Decision log

Append-only. Each entry: date, decision, who, why, and what it replaced. To change a decision,
add a new entry that supersedes the old one rather than editing it.

---

**D-001, 2026-11-10: Make an atmospheric survival game about villagers working away from home through the seasons.** (Dominic)
About twenty men from a village in 1800s Bulgaria travel out through the forest into the
mountains, gather resources, skills and knowledge, and race the seasons to bring them home.
Why: the competition theme is "Shift", and the shifting seasons are both the art and the main
mechanic. Source: the voice memos ([transcripts](notes/2026-11-10-voice-memo-transcripts.md)).

**D-002, 2026-11-10: Build it on Creel, the Age of Anything engine, with the same camera.** (Dominic)
Expanded and adapted, not a new engine. The trees are much bigger, so the men move between and
under them.

**D-003, 2026-11-10: Extend the engine in parallel with the game, and record engine work in this archive.** (Dominic)
Why: the game will keep needing things the engine doesn't do yet, starting with the lighting
moods. Engine entries go in [`engine/`](engine/).

**D-004, 2026-11-10: It's a demo: one run from summer to spring, in real time.** (Dominic)
Pause is worth trying. Several years in one game is for a later version.

**D-005, 2026-11-10: The focus is the men's hardship for the families at home, not growing a village.** (Dominic)
The village is only seen when they leave and when they come home. The homecoming is the big
emotional moment.

**D-006, 2026-11-10: The story is inspired by the builders of Kovachevitsa, in a fictional village.** (Dominic)
About 200 men with hammers and swallow-tailed rifles left Kovachevitsa for seasonal work and
came back with new skills, like building Roman drains. We use the story, not the name.

**D-007, 2026-11-10: The threats are the season, wolves, bears and the Ottomans.** (Dominic)
The men fight Ottoman patrols the way they fight bears: as a danger in the forest. Replaced:
bandits as a main threat (from the memos).

**D-008, 2026-11-10: A survival RPG built as an RTS, with no work sites or jobs.** (Dominic)
The game is travel through the forest: gathering, cutting, sleeping, fighting, surviving, and
coming across places like Roman ruins where the men learn something. Why: "jobs" felt dull.
Replaced: Claude's first design, which had the men working at sites.

**D-009, 2026-11-10: Fire is needed to feed the men, and it draws danger.** (Dominic)
Every night is a choice between eating and being found.

**D-010, 2026-11-10: Needs, crafts, undergrowth and the homecoming go in.** (Proposed by Claude, approved by Dominic)
Needs: hunger, warmth, rest. Crafts: men get better at what they do and learn techniques from
what they find. Undergrowth: low cover that lasts longer than the canopy.

**D-011, 2026-11-10: What the men learn is shown in a closing cutscene of the village, upgraded.** (Dominic)
After the homecoming. Each piece of knowledge brought home shows up as a visible change.

**D-012, 2026-11-10: The trees are Rhodope species, and the camera sits under the canopy.** (Dominic, from Claude's suggestion)
Beech, Scots and black pine, fir and spruce. The camera keeps Creel's angle but the canopy only
shows as a fringe and dappled light, so you can see the men. The forest mixes a few old giants
with young trees and saplings the men can actually fell, lots of undergrowth, and slightly
bigger men. Why: the first under-canopy mock-up had trunks far too wide to cut down.

**D-013, 2026-11-10: Deep woods are one mood among several, not the whole map.** (Claude's suggestion, Dominic: "let's try it out")
The route runs through beech clearings, deep fir, high ridges and gorges with ruins, and the
seasons change the same woods. Why: Dominic worried a whole game in deep forest would get
samey, while still wanting the feeling of deep woods.

**D-014, 2026-11-10: The title is Смяна (Smyana).** (Dominic)
Bulgarian for "shift": the change of the seasons, and a shift of work. Written "Smyana" in Latin
letters for the repo and the competition submission; the Cyrillic Смяна can go on the game's
imagery. Replaced: the working title "Shift". Also considered: Гурбет (Gurbet, the word for
going away for seasonal work), Листопад (Listopad), Преход (Prehod), Кръговрат (Kragovrat).
Dominic wanted a word for "shift" rather than gurbet.

**D-015, 2026-11-10: Keep the work in a public repo with an archive, the same way as Age of Anything.** (Dominic)

**D-016, 2026-11-10: Aim for a game of about an hour.** (Dominic)
Why: enough to cover the journey, the Roman ruins and the Ottomans in the pass properly.

**D-017, 2026-11-10: Keep every voice note and message from Dominic in the archive, in his own words.** (Dominic)
Why: so much of the game is made with AI that it matters to show where the direction, feel and
mood come from: the human behind it. Audio goes in `audio/`, text in `notes/`, and summaries
sit alongside, never instead. See [the statement in the archive README](README.md#why-this-archive-matters).

**D-018, 2026-11-10: Almost all of Smyana's art is made new in November.** (Dominic)
The trees, the forest and the foliage are all replaced, and very little art, if any, comes from
Age of Anything. The engine work (the lighting moods first) has already started. The Bulgarian
man was the first art test made for Smyana, even if Age of Anything may reuse him.

**D-019, 2026-11-10: The men get looks mixed at random, and carry the swallow-tail rifle and masons' hammers.** (Dominic)
Hats and cloaks change from man to man. The rifles have the traditional swallow-tail butt,
which matters most. The particular hats, coats, cloaks and tools (in [`art/men/`](../art/men/README.md))
are Claude's first pass and still need Dominic's sign-off.

**D-020, 2026-11-10: Each place on the route is its own map, loaded whole.** (Proposed by Claude, approved by Dominic)
No single giant map and no streaming in chunks. A place loads when the men reach it, behind the
letter home read between places, and is swapped at its edge. The men, their loads, the carts and
the season clock carry across, and each place remembers what was done to it for the way home.
Why: the one-hour run is already a chain of places, each used twice, and Creel keeps a map as
full-size grids (terrain, walking, fog, whole-map flow fields, ground textures, generated save
code), so streaming would mean rewriting most of the sim. See issue #4.

**D-021, 2026-11-10: The UI is extremely minimal, if not none.** (Dominic)
So the focus is on the environment. Where we can, the world shows the state of things instead
of meters and panels.

**D-022, 2026-11-10: The Steam Deck is set aside for now.** (Dominic)
No Steam Deck testing or budgets in the plans until Dominic brings it back.

**D-023, 2026-11-10: Fixing a bridge, fording a river and a landslide are among the environmental obstacles.** (Dominic)
For now the landslide is found after it has happened, not a live event. See issue #20.
**D-024, 2026-11-10: Smyana is its own program on Creel, with Creel as a pinned submodule.** (Claude)
Creel sits in `creel/` at a fixed commit, and Smyana has its own main program, data pack and
reset code beside it. What Creel lacks is worked around in the game first and noted in
`archive/engine/`, then moved into Creel by its own issue there. For Dominic to confirm.

**D-025, 2026-11-10: The route is a file of legs, and the men leave a place together.** (Claude)
`data/route.json` lists each leg: the place, the season, the edge the men walk in by and where
each exit leads. A place is left when every living man stands in an exit gate, and a gate only
counts once the men have walked clear of it after arriving. The letter home shows while the
next place loads (D-020). Nobody is left behind by accident; whether a man can be left behind
on purpose is open.

**D-026, 2026-11-10: What the run carries and what a place remembers, for now.** (Claude)
Carried: who is alive, each man's health and load, the hour, the day and the season. A place
remembers its ground: stumps, wood left in a part-cut tree, wear. Needs, skills, carts, caches
and dead animals join as those systems are made.

**D-027, 2026-11-10: A place is at most 128 by 96 cells and 700 old trees.** (Claude, Proposal)
The check fails a place over this budget. The two grey boxes are 96 by 64 with 171 and 261 old
trees, and load in about 3 seconds at worst. The numbers are a first guess until the frame rate
is measured on a real graphics card (#18).

**D-028, 2026-11-10: Old trees can't be felled, young ones can, and crowns fade over the men.** (Claude)
The giants are scenery and cover: a small trunk that blocks, a wide crown that doesn't, drawn
faint wherever a man stands beneath it (a first answer to #7). Young trees are the wood: one
felled tree is one man's load and leaves a stump. For Dominic to confirm.

**D-029, 2026-11-10: A place says how big its trees are.** (Dominic; Claude worked out how)
The mock-ups have places with normal RTS-sized trees and places where the trees fade off to the
sky. So each map names its wood: whole trees about five or six men tall, or a deep wood whose
trunks run up out of sight with only understorey at full height. This supersedes the giant
size in D-028; crowns still fade over the men. Old trees still can't be felled.

**D-030, 2026-11-10: The tree kinds come from Dominic's list of the Rhodopes' trees.** (Dominic)
Conifers of the high woods: Norway spruce, Scots and black pine, silver fir, dwarf mountain
pine on the summits. Broadleaves of the valleys: oaks, beech, hornbeam, ash, and by the rivers
plane, alder and willow, with maple, lime, wild pear and elm. The full list is in his words in
the notes. Made so far: beech, oak, hornbeam, Scots pine, spruce and fir.

**D-031, 2026-11-10: Autumn is the game's poster season.** (Dominic)
"Autumn the red, oranges and yellows are Soooo rich. Huge part of the games mood." Autumn gets
the richest colour in the leaves and on the ground, and is what the game is shown with.

**D-032, 2026-11-10: The rock is the region's building stone, shown as flat slabs.** (Dominic: the rocks are key to house building; Claude: gneiss, Proposal)
Outcrops stand as stacked flat beds, and loose slabs lie beside them, because this is the stone
the walls and roofs at home are made of. That it is warm grey gneiss is Claude's reading and
needs Dominic's check.

**D-033, 2026-11-10: The rock is gneiss, used with wood for roofs and walls.** (Dominic)
Confirms the Proposal in D-032.

**D-034, 2026-11-10: The look comes first, and the archive's pictures are the target.** (Dominic)
The route pictures are the design to match, in style as well as layout. What's in the engine so
far is a grey-box stand-in. Work on the look until those pictures can be made in the engine with
our men, before more systems.

**D-035, 2026-11-10: Trees are designed in 2D from real photos first, then made as vox.** (Dominic)
The same order as the men: a design sheet, his sign-off, then the voxel model.

**D-036, 2026-11-10: Trees are sized in men from the mock-ups, and every frame is checked beside the target before it is shown.** (Dominic's correction, Claude's rule)
Dominic: "Those are still much bigger than mockup and you've gone for very soft style." Measured against the beech
clearing mock-up, an old tree is about six men tall with a trunk a quarter to a third of a man wide; the first vox
beech was about nine men tall with a trunk wider than a man is tall, because it was sized in metres with the wrong man.
The vox tool now takes its sizes in men (a man stands 40 voxels at 112 voxels a tile). The beech is a slim bole,
boughs, branches and twigs that show, and leaves as dabs in clusters at the twigs' ends; after leaf-fall the old trees
keep only some clusters. The target is picture 23 (Dominic: "This is our target", with the caveat that it is also a
mock-up, "just closest we have to rich and deep environment that draws a player in"). Engine changes are allowed where
the engine limits the look (Dominic). Lighting and mood are worked in their own thread.

**D-037, 2026-11-10: The light is a low afternoon sun, and its shadows join into one deep shade.** (Dominic: picture 23 is the target; Claude: how, Proposal)
The art is baked under a sun 26 degrees up, so everything casts long shadows the same way. The
shadows are drawn into one shade that whatever stands in it shares, and the lit ground takes a
warm sun colour; places with a lot of shade round them go darker and greyer, so a lit clearing
stands out of dark woods. Rays run through the gaps and mist lies in the shade. All of it is in
`data/atmosphere.json`, per mood.

**D-038, 2026-11-10: The campfire is only for a look until fire is part of the game.** (Claude)
`camp:<x>,<y>` puts the men round a fire to check its light. Fire as a system (feeding the men,
drawing danger) is still to come and will use the same fire and glow.

**D-039, 2026-11-10: No 2D sheet before a tree's model any more.** (Dominic: "Skip 2D")
Supersedes the sheet-first step of D-035. The beech's sheet showed the design held; the fault was in the model. The
other kinds go straight to models, each checked beside the mock-ups (D-036) before it is shown.

**D-040, 2026-11-10: Shadows are a normal, soft shade, not long dark ones.** (Dominic)
"Design the shadows at much less dark. Normal show shade basically." Supersedes D-037's low sun
and deep shade: the sun stands at 40 degrees and the shade is a light multiply in every mood.
The shadows still join into one shade where they overlap.

**D-041, 2026-11-10: Everything crisp and sharp.** (Dominic)
"Biggest difference with the design is evryhting crisp and sharp." Shadows have hard pixel
edges; the rays, mist in the shade and darker-woods layers are off (they smudged); haze and bloom
are light; the voxel baker's per-voxel light jitter is turned down and leaves get four hard bands.
D-040's "soft" meant light, not blurred.

**D-036, 2026-11-10: The music follows the game.** (Dominic)
It changes with season and time of day. When a battle or a danger comes it changes to match,
tenser or faster, and when it's over it ends as fast as it began. A fight with bandits or
Ottomans, or hiding the men and carts, each has its pace carried by the music. How (states,
an intensity dial, separate loops) is a proposal in `docs/music-and-sound.md`.

**D-042, 2026-11-10: The game swaps whole music tracks.** (Dominic)
Calm music plays, then a sudden swap to fight music, and back again. One recording does not
blend from one mood into another. This sets aside the layered "intensity dial" Claude proposed
under D-036 unless swapping proves too blunt. A proposed list of 24 tracks is in
`docs/music-tracks.md`.

**D-043, 2026-11-10: A landslide is small and blocks a tight pass.** (Dominic)
"I think better if landslides are smaller and more focuses. Like on a pass above a cliff face, so we o ly have a very
tight space to go, and its blocked." The fir woods' slide lies across a ledge between a crag and a ravine, using Creel's
high ground for the first time (Claude: how). Until the men can clear a slide, one tile of the ledge's lip stays open.

**D-044, 2026-11-10: Our Lobster is formatted and warning-free.** (Dominic)
For quality and fewer bugs, every Lobster file of ours is in `lobsterfmt`'s layout (Lobster's style guide) and compiles
with no warnings, as in Age of Anything. `src/lint.sh` checks both and `./check.sh` runs it, before every commit.

**D-045, 2026-11-10: The camp's props keep their own colours, at the mock-up's sizes.** (Claude, awaiting Dominic)
The tents, fireplace, woodpile, horses and mules are `.vox` models one voxel a pixel, like the men, baked with their
palette's colours under the props' light rather than Creel's per-material ramps (a rug's stripes and a horse's coat
need real colours). Sizes are taken from the camp mock-up, a little bigger than real ponies and tents.

**D-046, 2026-11-10: A closed wood is in shade, and a clearing is the lit room in it.** (Dominic's
direction, Claude's how) Dominic: "Our pic still looks like big bright omni light on everything." The
ground under a closed canopy lies in shade, and it goes darker and misty there, while clearings and
open woods keep the sun. This is crisp, pixel for pixel, as D-041 asks. It replaces the blurred
darker-woods ring that D-041 switched off.

**D-047, 2026-11-11: The light turns through the day, each season has its own, and the men stay readable.**
(Dominic's direction to keep going, Claude's how) Moods blend into each other over 1.5 hours rather than
switching. Summer, spring and winter get their own day light, matched to the mock-ups. The men are kept
readable by the light itself, not by UI markers (as #7 asks): a little less shade, mist and dark on
them, stronger at dusk and night.

**D-048, 2026-11-11: A landslide is dug away like a tree is felled.** (Claude's how, to Dominic's obstacle in #20:
"to be cleared, climbed or walked round") A heap of the slide is ground the men can work: order them onto it and they
dig, eight spells of work a heap, and it is left as bare ground they can walk. What they dig they throw aside: nobody
is loaded with it, and it is worth nothing. It costs only time, against squeezing by the lip one man at a time. It is
data (the `rubble` ground carries a resource, `spoil`), so the same works for any heap on any place.

**D-049, 2026-11-11: A broken bridge is mended with the wood on the men's backs.** (Claude's how, to Dominic's
obstacle in #20: "The men can repair it with wood they've cut (slow, and it costs wood), or go another way.") Mending
costs eight wood, two full loads, and it is taken off the loads of the men sent to mend it: no store, no pile, in
keeping with "carrying is people". With too little wood between them nothing happens. Two men take about twenty
seconds; more are quicker. The other way is a ford a way downstream, reached by a side path from each bank. A place
remembers whether its bridge was left mended or down.

**D-050, 2026-11-11: The gorge is on the route, and the men turn round beyond it.** (Claude, following the route in
`docs/design.md`) The run is now beech valley, fir woods, gorge on the way out, and the same three back: the gorge and
the firs in winter, the beeches in spring. The season's work lies beyond the gorge's east gate and isn't played: the
men leave by that gate in autumn and come back in by it in winter. So the landslide and the bridge are each met
twice, and are found the second time as they were left. The new letters are placeholders, as the others are.

**D-051, 2026-11-11: The camera looks down at 22 degrees, and the angle is the game's setting.** (Dominic) "let's try
lowering camera angle", after seeing 30 and 22 side by side with the mock-up, and then: "Camera angle should be game
setting not engine enforced". Creel keeps 30 degrees as its own and gains the settings; Smyana asks for 22 in
`data/route.json` (`camera_elev`). Everything baked is baked again for the angle. It is a try: `elev:30` on the command
line shows the old view.

**D-052, 2026-11-11: After leaf-fall the trees keep their colours and about half their leaves.** (Dominic) "Trees are a
bit naked there ... the rhodope autumn trees are rich with shades. Some tree yellowz some red, some orange. Like our
pallette that was designed for the trees". The "late" stage had been thinned to a few clinging leaves, all rust and
brown, after a review against the mock-up (Claude, earlier the same day). Now each tree keeps its own yellow, orange or
red and about half its crown, over the fine twigs. How bare the trees go on the way to winter is still open ("Depends
how we end up showing the change to winter").

**D-053, 2026-11-11: The work goes in phases: the world map, then threats and the fight, then resources, and the frame
last.** (Dominic) First: "20 men walking around the entire game world with obviously nothing to do". He first put
resources second and threats last, then on reading the plan: "i want to focus on the feel of the game first, actually
wonder now if the \"risks\" should be done before resources to get the sounds and music and flintlock fighting - sound
and smoke is soooooo important there for the right feel". Claude swapped them and he went on from there. The village,
intro, homecoming and ending come "at the end basically". Issues #48 to #51.

**D-054, 2026-11-11: The world is one line of seven maps, out and back, with the turn on the high ridge.** (Claude's
plan, agreed by Dominic: "this is good. Because we coem back through different season/weather", and of the seven maps,
"sounds good, we'll adjust after we play if needed") Village edge, beech valley, deep fir woods, gorge, Roman ruins,
the pass, the high ridge: 13 legs. The ruins are their own map and the pass comes before the ridge. The village is in
the west and the climb goes east ("yes"). This supersedes D-050's turn-round beyond the gorge: the gorge's east gate
leads to the ruins. The design is `docs/world.md`.

**D-055, 2026-11-11: The run is two hours, not one.** (Dominic) "all of this suggets a 2 hour first game is more
realistic. 2mins at the roman ruins wont ever happen". Supersedes the one-hour run of the design doc. The maps keep
their sizes until the men have walked them.

**D-056, 2026-11-11: Bandits are merged with the Ottoman patrol for now.** (Dominic) "All that matters is some
fighting vs people that also have guns". One armed human enemy, who shoot back.

**D-057, 2026-11-11: The load time is brought down at the end of development.** (Dominic) "we'll need to ensure at the
end of development we get the load time down". Every load is measured from phase 1 on, so there are numbers to beat
(#57, #82).

**D-058, 2026-11-11: An old-fashioned map in the loader is a stretch goal.** (Dominic) "could be fun if stretch goal we
have a old fashioned looking map we show in the loader". Behind the letter home, drawn from the world picture (#84).

**D-059, 2026-11-11: The game opens on a live menu, not a loading screen.** (Dominic, #86) "we want very minimal
loader. The game menu should show the village (once ready - just the men in forest for now is fine) alive in real time
-> when you "start" , the menu should just fade away". The loader is the name, Смяна, on the dark; the menu is the same
name over the men going about the wood, with Start and Quit. Under the menu the men move but the run's clock and gates
wait. The name is set in Old Standard TT (SIL Open Font License), a 19th-century book face with Cyrillic (Claude).

**D-060, 2026-11-11: Where anything touches the ground is the darkest point.** (Dominic, #86) "Darkest point should be
where anything touches the ground". Every trunk, young tree, stump and man has a small dark oval at its foot, drawn on
the ground, which the shade darkens further. Shade under a closed canopy is never lighter than one lone tree's: Creel's
`mist` keeps the haze's hue but no longer lightens ("Lone trees its dark, overlapping its grey").

**D-061, 2026-11-11: The zoom and the camera's speed follow the window, not its pixels.** (Claude, for Dominic's #86)
The zoom is in steps of the window's height, so the wheel always returns to the default and a Retina screen sees what
a small one does; it starts one step further out than before. The camera moves 1.6 window heights a second. The mouse
has the game's own cursors: a pointer, a pointer with an order's ring, and an axe over a young tree.

**D-062, 2026-11-11: The season is a clock, and each leg of the route gives it two ends.** (Claude; a Proposal until
Dominic has seen it move.) The year is counted in thousandths of a season (0 high summer, 1000 full autumn, 2000
midwinter, 3000 spring). It moves while the men are in a place, between the two ends that leg gives it, and the walk
to the next place brings it at least to that leg's first end. Higher ground runs ahead in autumn and behind in spring.
Each tree turns on its own day, up to 200 thousandths either side. The ground, the light, the length of the day and
the leaves' cover all read the one clock. Why two ends and not a free-running clock: the pictures per season are made
for a place, and a player who waits in the first valley must not find winter there. A leg that names a season stands
still in it (the looks). Closes #10.

**D-063, 2026-11-11: Weather comes in spells, counted from the clock.** (Claude; a Proposal until Dominic has seen
it.) A spell of three hours is clear, mist, rain or snow by the season's chances, and which one is worked out from the
spell's number, so it is the same in every run and the sim stays repeatable. Rain falls as snow where snow lies. Lying
snow slows the men by up to a quarter. Weather moves the light on top of the hour's and the season's mood instead of
having moods of its own, so there are three small sets of numbers and not three more moods for each hour and season.
A leg can name its weather; a leg that stands still in its season stays clear, so the comparison scene is unchanged.
For #15.

**D-064, 2026-11-11: Cover is worked out from the trees and the clock, and is never shown as a number.** (Claude; a
Proposal until the threats use it.) A tile hides a man by the old trees within two tiles (by the leaves each still
wears; conifers all year), young trees beside him and bracken under him. A watcher's range is cut by up to seven
tenths at full cover, and further by night and weather. There is no stored cover map: it is read from the map and the
season clock when asked, so felling and leaf-fall change it with nothing to keep in step. The player reads it from the
leaves (design doc, "Leaves as a signal"). For #9.

**D-065, 2026-11-11: A ford costs time, more with a load and more in high water.** (Claude; a Proposal.) A man wades
at six tenths of his pace, four tenths loaded, and up to a fifth less when the water is high (the thaw, or hard rain).
The risk of a ford is time and cold, not drowning: nobody is lost to a stream by a roll of dice. How cold the water is
is given to the needs (#65) to use. For #20.

**D-066, 2026-11-11: Raised ground is rough near every drop, and proper cliffs are Creel's work.** (Dominic asked for
the cliffs issue; Claude chose the rough relief.) Near a change of height the ground rises and falls by up to 0.9 of a
level, so no rim is ruled along the tiles (Creel `relief_rough`). This is a step, not the cure. Natural cliffs, with
curved footprints, broken faces and ledges, are Casaide/creel#25. Until then, rock outcrops over the walls stay. For
#16.

**D-067, 2026-11-11: The Roman ruins are worked limestone with brick bands, laid out by the map.** (Claude; a
Proposal.) The ruins' stone is a pale limestone cut square, so it reads as a different stone from the local gneiss.
Their walls have a band of red brick, and the road is paved with big fitted stones and has kerbs. There is a drain
beside the road, because the drain is what the men bring home. A map places each piece (`"ruins"`); the ground under them
stays grass so the undergrowth grows up among them and turns with the year. For #17; the ruins' own map is #53.

**D-068, 2026-11-11: A felled tree leaves its stump, its lopped top and a sawn round.** (Claude; a Proposal.) Until the
mechanics give felling stages of their own, a stump the men made always has the tree's top, boughs and a round of its
trunk lying beside it, so a cut wood looks worked. The fir and the black pine are their own shapes; a pine among the
beeches is half Scots, half black. For #6.

**D-069, 2026-11-11: Summer's crowns are cooler and deeper than the meadow, and the summer light is clear.** (Dominic
asked; Claude chose how.) Dominic found the summer scene washed out, too green and samey, with light trees lost on the
grass. The summer light no longer lays a yellow highlight and a pale yellow-green haze over everything; its shade is
cool. The crowns are deeper and bluer greens, each kind its own and each tree of a kind fresher or darker, while the
meadow under them is warmer and olive, with one tuft in three gone straw. Last year's leaves under the beeches are dull
and mossy, and the floor under the conifers is thin needles on moss, not a dark brown pool round every tree.

**D-070, 2026-11-11: The Roman road is one long road, cut into tiles, that changes as it goes.** (Dominic asked for
it to be less samey, #97; Claude chose how.) Every stone and kerb is laid once along the whole road, stones of many
sizes, so no tile repeats. It bows a little off straight and runs whole, heaved by roots, with its stones gone, buried
with only the kerbs showing, and fades into the trail at both ends (`ROAD_PLAN`). Its drain comes and goes and runs
under it once in a culvert (`ROAD_DRAIN`). Grass and undergrowth grow where its stones are gone or buried, and a young
tree has come up through its kerb. The road's pieces cast no baked shadow (a long flat piece's shadow drew stray lines).

**D-071, 2026-11-11: Every art pixel is drawn the same size at any zoom.** (Dominic chose it from three options; Claude
built it.) Smyana zooms in quarter steps, so with nearest sampling one art pixel was two screen pixels wide and the next
three, which made the men's edges jagged. Creel's `sprite_even` samples sprites sharp bilinear: every art pixel is
solid and only the screen pixel where two meet is a mix, so the art stays crisp (D-041) and reads evenly. The ground is
not changed. Rejected: zooming only in whole-number steps (fewer, bigger zoom jumps), and remaking the men at twice the
detail (a much bigger job that changes their look).

**D-072, 2026-11-11: Which calm track plays when is data, by season and the light's mood of the hour.** (Claude's
how, to Dominic's D-036 and D-042; open to him) The nine calm tracks are shared over four seasons and four moods of
the day (dawn, day, dusk, night) in `data/music.json`: dawn has the day's track except in spring, which has a morning
of its own. A track plays once and the forest is then left alone for 90 seconds, a short gap so the first demo is not
mostly silence; the plan's "a few minutes" waits for the sounds of the world. At night with a fire lit, the men's song
takes turns with the season's night track. The main theme the frame tracks share is a first version, a proposal like
every track of the first draft.

**D-073, 2026-11-11: Each song has a design stage before it is made.** (Dominic) "each song needs a clear design
stage. Like we did for 2D before 3D", after hearing the first draft of the score: "worry we're just churning out songs
with not much thoughts". How (Claude's, for him to agree): a sheet in plain words with a picture of the tune's shape,
then a "pencil" sketch of the tune alone, and only then the track (`docs/music-design.md`). The first draft's tracks
stay in the game as placeholders until each is replaced by a designed one.

(D-072 and D-073 were written as D-059 and D-060 on the music branch, pull request #63, and renumbered on
2026-11-11 at 22:05 UTC when it was merged up to main, where those numbers had gone to the start-up thread.)

**D-074, 2026-11-11: The demo's one song is autumn dusk: one kaba gaida, as slow as it can go.** (Dominic asked for
"one good song for that demo"; the choice of song and everything in it is Claude's, made while he was away, and open
to him.) It is the track the camp plays at dusk in autumn. Its sheet (`docs/music-design.md`) held, with one addition:
a fourth phrase with the piece's one leap, up a fifth to the pipe's top note, answered at the end by the far kaval's
leap down a fifth. The pipe is a new, rounder kaba gaida whose bag pressure wanders, so held notes are never still;
the mist is the pipe's own long dark echo, not a separate haze of high notes; the drone is low in the mix and grows
only for the leap. Every later song goes through the same written checklist, one at a time.

**D-075, 2026-11-11: Cliffs are drawn off the grid, and the sim's levels stay as they are.** (Dominic asked for proper
cliffs, Creel #25; Claude chose how.) Creel's `relief_cliffs` draws each level's drop as a curve inside the unwalkable
tile below it, with ledges where two drops drift apart, scree at the foot, ramps as straight slopes and snow on the
ledges in winter. Walkable ground keeps its level, so pathing, the bridge and the ford are unchanged. The gorge's walls
are laid plainly, from a sheer four-level face to a five-tile stair of ledges, with rock on a fifth of the ledges
instead of nearly every cell. Rejected: overhangs (a different store than a height field, much more work), and a rim
that rolls over (it left seams at the ramps). Supersedes the rock cover of the gorge's walls (picture 82).

**D-076, 2026-11-11: The far-below set piece is built from real height first.** (Claude; a Proposal.) For Dominic's
men on a mountain road with the Ottomans following far below on the same path, the pass or ridge map (#52 to #55) gets
a road on a shelf seven or eight levels above the valley path, with proper cliffs between. At the 22-degree camera
that is about 250 art pixels of drop, half the screen at zoom 2. A perspective trick (a far valley drawn smaller and
hazier beyond the map) is a Creel feature to make only if that is not deep enough. The road should run east-west so
the cliff faces south and is lit.

**D-077, 2026-11-11: The four new places are grey-boxed to the world plan, each with a shape of its own.** (Claude,
while Dominic was away; he had agreed the plan, D-053 to D-058.) The village edge has the village as raised blocks
beyond the lane, and terraces north of the trail. The Roman ruins stand on a shelf four levels above the river. The
pass carries the trail on a shelf eight levels above a valley path, which a ramp near the east gate joins to the shelf
(D-076, now built: the cliff faces south and the patrol can come up behind the men). The high ridge has one gate, a
lookout at the trail's end, and the far valley and its road eight levels below, seen and not walked. The gorge's east
gate now leads to the ruins and the men turn round on the ridge (supersedes the turn-round in D-050). The old small
ruins map is kept for the close look. Rejected: putting the far-below road on the ridge only (the pass is where the
patrol follows the men, leg 8), and joining the valley path to the trail at the west end (the men would meet the
patrol head-on instead of being followed).

**D-078, 2026-11-11: Two stand-in woods until the new species come.** (Claude.) A map's "wood" can now be `oak` (the
village edge: oak and hornbeam, with a beech for the lime and the wild pear) or `high` (the pass and the ridge: Scots
pine and spruce, with a black pine or a fir now and then). `oak` counts as broadleaved, so it has the beeches' leaf
litter and young trees that lose their leaves. `high` has the conifers' floor. #56 replaces the stand-ins.

**D-079, 2026-11-11: The run starts at the top of the lane at 6 in the morning, and the last walk has no letter.**
(Claude.) The 13 legs follow the world plan's seasons (`"year"` spans in `data/route.json`). The high legs run ahead of
the valleys (`"altitude"`), but the pass is kept in autumn on the way out. Leaving the village takes the run's first
10 thousandths of a season, so the beech valley still starts in late summer, as the run check expects. Walking down
the lane at the end goes straight to the end screen, with no blank letter between.

**D-080, 2026-11-12: A shot is two sounds and a gap, and the place answers it.**
(Claude.) The lock and pan are one sound, the charge another, and the game puts the hang (0.06 to 0.18 s, one shot in
twelve up to 0.9 s) between them, so no two shots sound alike. Each map is one of four kinds of place for the echo
(close wood, valley, gorge, open ridge, `data/guns.json`), its echo made into the bang's own file. A shot far from the
view is the low far boom. All the sounds are made by `sound/flintlock.py` from noise and sine waves, none recorded.

**D-081, 2026-11-12: The rifle's smoke hangs where it was fired and hides the man.**
(Claude.) 26 s in the wood, 18 in a valley, 20 in the gorge, 10 on the ridge, drifting slowly east. It is drawn over
the men, on purpose: a line that has fired a few times stands in its own smoke and is hard to see, from the player's
side as much as the enemy's.

**D-082, 2026-11-12: The reload is 18 to 23 seconds, and each man aims in his own time.**
(Claude.) A Balkan long gun was loaded by hand with horn and rod; 18 s is quick for it. Each man takes 1 to 4.5 s to
bring his rifle up when told to fire, and 0 to 5 s more over each reload, so twenty rifles go off in ones and twos
and never as one volley (#58). Picked by a hash of his id and the tick, so a run is the same each time.

**D-083, 2026-11-12: The men carry the rifle on the shoulder, muzzle up and back.**
(Claude.) As the builders in old pictures carry long guns; it shows the swallow-tail butt in front of him. Aimed, the
butt is in the shoulder and the left hand under the barrel; reloading, the rifle stands upright. Dominic's to judge
(D-019 left the rifle's look to him).

**D-084, 2026-11-12: The ridge is a view across, not down: laid on the diagonal, the valley in low fog, a patrol on
the far road.** (Dominic asked for map, fog and camera together and agreed it is "important for the atmosphere";
Claude chose how.) The trail and rim run across the picture, the drop is cliffs, the valley's fog lies by height so
the ridge stays crisp, and the riders are left unmarked so the fog takes them, with a red banner as the one accent.
The camera stays the game's 22 degrees (D-051); nothing new was needed there. Low fog is an option in Creel, off by
default.

**D-085, 2026-11-12: Threats find the men only by their cover, and a shot gives the shooter away.** (Claude; a
Proposal, `docs/threats.md`.) Every threat looks with the cover check (D-064). A shot is heard across the place (22
tiles in a wood, up to 40 on the open ridge), and a man who has fired is seen through his cover for 12 seconds, while
his smoke hangs over him. So to hide is to hold fire. Each threat has a small mind: on its way, wary (it heard
something and comes to look), hunting (it has seen a man), gone. The music follows that state, never a timer.

**D-086, 2026-11-12: A flintlock misses a lot; the first ball wounds and the second kills.** (Claude; a Proposal.) A
ball hits nine times in ten at two tiles or closer, falling to one in four at the rifle's full range, and good cover
halves that. A hit takes 25 of a man's 40: he is wounded and walks at 55 in a hundred; the second hit kills him, and
one fired from a tile away kills outright. What the player sees: the ball's spray of earth (or snow) by a man it
missed, a puff off the coat of one it hit, and the dead lying where they fell, on their backs, away from who shot
them. No health is shown. In the first test fight about one ball in four hit.

**D-087, 2026-11-12: The first threat built is the Ottoman patrol, on foot.** (Claude, following Dominic's "All that
matters is some fighting vs people that also have guns", 2026-11-11.) Zaptiye in red fezzes, some with a turban's
white cloth wound round it, dark blue coats with brass, a green sash where the men wear red: the men's own voxel rig
with new looks. They walk a road, come to look at a shot they hear, fire at the men they see in their own time and
reload as slowly, close in on the last man seen, and fall back the way they came when half are down. They only kill:
prisoners stay open (#62). The ridge's far-off patrol is mounted (D-084); whether some of the patrol ride is open.

**D-088, 2026-11-12: The men fire only when told, then keep at it.** (Claude; a Proposal.) Men told to fire go on
firing, each at the nearest enemy he can see, until they are told to walk somewhere; a man shot at does not fire back
by himself, so hiding is always the player's choice. When the danger ends, the end stroke plays as before (D-042),
or, if a man fell in the fight, the short lament (track 18) in its place, once.

**D-089, 2026-11-12: In the pass the patrol follows the men, and only catches men who stop.** (Claude, building D-076
and D-077.) On leg 8, eight patrolmen set out on the valley path 30 seconds after the men come in, climb the ramp by
the east gate and walk the trail behind them, a little slower than the men walk. So the pressure is behind you: keep
going and they never close, stop to rest, to fell or to fight and they are on you. Fighting them from the rocks or
the last trees is the player's choice.

**D-090, 2026-11-12: The wolves are heard more than seen, and only winter's go for a man.** (Claude, from the threats
plan, docs/threats.md; a Proposal.) A pack of five or six, a voxel wolf on Creel's rig with two pairs of legs. In
autumn on the way out (leg 3) they follow the men at about fifteen tiles, never closing, and a shot within fourteen
tiles scatters them for a minute; the music stays "wary" while they follow. In winter on the way home (leg 11) they
follow closer, and at night they rush a man more than four tiles from any other, all at once, and draw off if he gets
back to the others. Two wolves down and the pack runs. A bite wounds a man like a ball. While they follow one howls
now and then and the others join in (every 25 to 60 seconds); a bite snarls, a ball yelps. The sounds are made from
sine waves and noise like the flintlock's (sound/wolves.py). A lit fire keeping them off comes with the fire (#68).

**D-091, 2026-11-12: The bear bluffs before it fights, and only fights when shot at.** (Claude, from the threats plan,
docs/threats.md; Dominic chose to build it next.) One brown bear in the beech valley at the thaw (leg 12), wandering
round where it lives. A man it sees within nine tiles (by the same cover check, so bare woods make it worse) makes it
rear up and huff for a moment, then charge him and stop two tiles short, and amble off; it leaves them be for forty
seconds after. A ball fired at it, hit or miss, makes it charge the one who fired, for real: its swipe wounds a man
like a ball does. A ball does it a fixed wound (no one-shot kill close up), so it takes four hits before it runs and
a fifth kills it. The music is the beasts' loop while it rears, bluffs or charges. So the right answer to a bear is to
hold fire and back off; to shoot is to fight it. Signs of it on the way out (a scratched trunk, tracks by the stream)
are left for later.

**D-092, 2026-11-12: Each man is fed, warm and rested, and a need run out costs his health.** (Claude, from the
survival plan, docs/survival.md; a Proposal.) Three needs per man, 100 to 0, kept on him between places: hunger falls
about 60 a day (faster working or loaded), warmth goes toward the air's (season, height of the place, night, wind,
rain, snow, a ford's water) and climbs fast by a lit fire, rest falls about 5 an hour awake and comes back asleep in a
camp. Below 30 each need takes up to a ninth of his pace; at 0 cold takes 3 health an hour and hunger 1.5, so a
winter night in the open without a fire can kill a man. Fed, warm and asleep he heals slowly. The walks between places
cost food and rest (no meal, no sleep on the way). Numbers in data/survival.json.

**D-093, 2026-11-12: Camp is one key, and the fire is the night's choice.** (Claude, building D-009; a Proposal.) With
men chosen, C makes camp: they pick the most open ground near them, stand round its far side and flanks (never
between the fire and the camera) and lay a fire, which costs two bundles of wood off their backs, or nearly a minute
of finding dead wood if nobody carries any. C again puts it out, or lights it again. At night men in a camp sleep, lying
feet to the fire, and wake at first light or at a shot. The day's meal is eaten at the first camp after five in the
evening, one portion each from what they carry (shared out if a man has none): hot at a lit fire, half as good cold.
They leave the village with four days' food each. A lit fire warms everyone within four tiles; wolves will not come
within seven tiles of it; a patrol sees it at night from 34 tiles through any cover (its smoke by day from 18) and
comes to look as for a shot; the bear smells a camp with food in it from 16 tiles and wanders round it.

**D-094, 2026-11-12: A man's state is read off him, with one line of words for one man.** (Claude, from #73 and
D-021; a Proposal.) Cold air shows the men's breath, a little pale cloud now and then, the colder the more often; a
cold man shivers when he stands; men in camp face the fire; a hungry or tired man is slower, so he falls behind. The
only words: with one man chosen, his name and under it how he is ("cold and hungry", "worn out", "well"). Nothing for
a group, no meters.

**D-095, 2026-11-12: The wood's food lies in patches you send men to, by the wood and the season.** (Claude, from the
survival plan; a Proposal.) Open ground off the bracken has patches of what its kind of wood gives in the season
(data/survival.json "forage"): bilberries and herbs in summer, beechnuts, mushrooms, wild pears and lingonberries in
autumn, nearly nothing in winter, nettles and wild garlic in spring; none on the fir woods' floor in winter or spring.
Each is worked out from the cell's number, as the bracken is. Right-click one with men chosen and each goes to the
nearest patch within nine tiles of it and gathers it in six seconds: one or two portions into his pack (at most
twelve), or goods to take home (herbs, mountain tea). What is taken stays taken, on the way home too. The patches are
a few pixels of art on the ground (pale caps, husks, fruiting tufts, flowering sprigs) with no marker; a first pass
that needs Dominic's eye.

**D-096, 2026-11-12: A man's pack is food and goods together, and a pile of packs is a cache.** (Claude, from the
survival plan; a Proposal.) A pack holds twelve, food portions and goods alike; a bundle of wood on top weighs two. A
full pack takes about a fifth off a man's pace. X drops the chosen men's packs in one pile where they stand, each
keeping a day's food, so they can run or fight light; right-clicking the pile shares it back out as far as their packs
have room. A pile left anywhere is a cache: a patrolman who would see a man lying there (the same cover check, so the
falling leaves and a felled tree give it away) takes it, and the bear smells food in one from ten tiles, wanders to it
and eats it. Each place keeps its piles for the way home. A man who falls drops his pack where he falls. This merges
the plan's "drop the packs to run" and "caches" into one thing, with no separate cache order.

**D-097, 2026-11-12: The Roman drain is studied with men's time, and lives in the men who learned it.** (Claude, from
#70 and D-011; a Proposal.) Right-click the ruins off the road (a column, its drums, the walls) with men chosen: they
stand along the old road, whose drain runs beside it, and study. It takes 24 hours of men's time on the clock (eight
men about three hours), kept between the two visits to the ruins; those men work (they get hungrier) and aren't
gathering or keeping watch. Every man who gave at least an hour of it knows it, and it is lost if they all die. The one
panel says "knows the Roman drain". It is the only piece of knowledge for the demo.

**D-098, 2026-11-12: Until the homecoming is made, the end screen says the tally.** (Claude, from #72; a Proposal.)
Kept as the run goes: who came back, each man who didn't by name and the place he lies in, what they carry home, and
how many know the Roman drain (or that those who learned it did not come home). For now it is the end screen's lines;
the homecoming and the ending (#51) will show it instead of saying it.

**D-099, 2026-11-12: The fire is a light in the world, not a glow on the picture.** (Dominic, "should be over the men,
creating shadow and light on them"; built by Claude.) A lit fire lights the ground round it, out to 5.5 tiles. It
lights each man and the foot of each trunk, tent or beast near it on their side toward it, and each standing man casts
a shadow on the ground away from it, longer the further he stands. Its strength follows the mood's glow, so it rules
the night and is faint by day. Creel's screen glow stays, smaller, as the lit air round the flames. All of it is in
Smyana, and Creel is unchanged.

**D-100, 2026-11-12: The woods are grown from the maps' trees by rules, not dotted by hand.** (Dominic, "It should feel
dense and rich and alive"; Claude's plan `docs/woods.md`, a Proposal.) When a place loads, its drawn trees say where
the wood is. The wood is grown out from them (`src/smyana/woods.lobster`, numbers in `data/woods.json`):
- About half the tiles of a wood hold an old tree, in clumps from a smooth field, thinner in some places and with
  gaps in others, and a tenth hold young trees.
- A mantle of young trees grows at the edge toward the open, and small groups of trees stand out in the meadows.
- The rim beyond play is wooded.
- The trail, a ford, the gates, a patrol's road, the camp, the ruins, a bridge, the start and a cliff's edge are left
  clear.
- No pocket of open ground is closed off from the gates.
The same place grows the same wood every time. The camp clearing (already dense, the mock-up) is left as drawn. The
size budget is now 6400 old trees a place, and the frame rate is to be watched.

**D-101, 2026-11-12: Open ground is green and the trail is dark earth.** (From Dominic and a Bulgarian's eye: "the
dried out part is too dry looking", "a yellow trail, which just isn't something that would make sense"; Claude,
`tools/ground_atlas.py`, the soft grass in `src/smyana/trees.lobster`.)
- The summer grass is a fresh green, not olive and straw. The soft grass tufts are green with lighter tips, not straw
  (this supersedes their straw-tipped look from 2026-11-11).
- In autumn the meadow is green going gold, with only a few blown leaves on it. The carpet of leaves lies under the
  trees, on a browner bed.
- The trail is dark brown earth with stones in every season, not a pale sand stripe.

**D-102, 2026-11-12: Crowns are full domes, and the trees grow in stands of one kind.** (From Dominic: "the trees
right now, they look really good and the density's better. I'm just wondering if they look like the right kind of
tree or not"; Claude, `tools/tree_vox.py`, `species_pick` in `src/smyana/route.lobster`.)
- Beech, oak and hornbeam crowns get a full leafy shell round their branch tips, so they read as domes and not as
  flat umbrellas (the acacia outline).
- Which tree grows where follows a smooth field over the map, so trees of one kind stand together, as they do in the
  western Rhodopes: beech mostly, with patches of oak and hornbeam, and stands of silver fir and spruce, and pine on
  the far side. Before, each tile picked its kind at random.
- The trail (supersedes D-101's dark trail, which Dominic found "much too hard"): lighter worn earth broken up by
  patches of grass, pebbles and tufts, "more of a gap in all the growth" than a solid stripe.

**D-103, 2026-11-12: A soft watercolour filter over the picture, on trial.** (From Dominic: "Try making this a bit
more watercolour… a filter over the top to make things smoother, less pixelated"; Claude, Creel PR 30.)
Creel's atmosphere pass gains a `paint` setting: a Kuwahara filter that flattens busy areas into patches of colour and
keeps edges, leaving the men sharp. Smyana sets it to 0.5 in `data/atmosphere.json`; `paint:<v>` on the command line
tries another strength (0 off, 1 is blotchy). Dominic to say whether it stays.

**D-104, 2026-11-12: The palm-like fern is retired: bracken in the light, male ferns in the shade.** (From Dominic and
a Bulgarian's eye: the ferns "read as small palm trees", "all these little ferns everywhere that just look really out
of place"; Claude, from docs/woods.md.)
- Bracken is a patch over a whole tile, many fronds arching up out of the ground with broad triangular blades, in
  drifts out in the light (clearings and the wood's edges, never under closed wood). It turns orange-brown in autumn.
- The male fern is a shuttlecock with no stem, in groups of a few, only in the shade under the wood or in the damp by
  water and at a rock's foot.
- Dominic, 17:32: his wife suggests rose hip bushes in place of ferns. He wants to see the new ferns first; rose hips
  come next.

**D-105, 2026-11-12: Every shadow falls one way.** (From Dominic: "the shadows aren't all going the same direction";
Claude.) The men's (and the horses') shadows went down and right while the trees' went left. Two mistakes: the way was
taken from the sun's light with its fall from the sky in it, not along the ground as the trees' baker lays it, and the
men's ground was squashed by the old 30 degree camera's half, not by the 22 degree camera's sine. Both fixed, and the
sheets are now keyed by the shadows' way, so they bake again when it changes.

**D-106, 2026-11-12: Dog roses at the wood's edge.** (Dominic's wife's idea, through Dominic: "instead of ferns, we
should try rose hip bushes"; "Looks great, let's try rose hip too"; Claude.) Rosa canina: long arching canes a man high
or more, small leaves, and red hips in twos and threes at the canes' ends. They grow in the wood's mantle where a tree
or two gives half shade, a few together, and now and then out in the meadow. The hips are orange in high summer and
scarlet in autumn, and they hang on the bare canes through the winter.

**D-107, 2026-11-12: In autumn nothing is green but the evergreens.** (From Dominic: "Why would anything be green if
it's autumn?"; Claude.) The meadow grass, the low herbs, the grass tufts, the bushes, the brambles and the male ferns
all turn tawny gold, rust or red in autumn. This supersedes D-101's "green going gold" meadow. Summer and spring stay
green. The firs, spruces and pines stay green, and where they grow is the next question (Dominic asked).

**D-108, 2026-11-12: Evergreens by height and ground.** (Dominic asked: "Do we expect evergreens mixed in with the
other ones? What's their general rules of placement in regards to each other?"; Claude, from the Rhodope zonation in
docs/woods.md.) The low broadleaf woods (the gorge, the ruins and their road: `"firs": 0` in the map) have no fir or
spruce, and their few pines stand only on rock and by drops. The beech-fir belt (the beech valley) keeps its firs and
spruces in groups among the beeches, with pines only on rocky ground. The high and deep woods are unchanged: spruce,
fir and pine. Not yet done: firs drawn to shaded north slopes and damp hollows, and alder and willow by the water.

**D-109, 2026-11-12: The men walk slowly, under load.** (From Dominic: they moved "very fast and very small steps", and
"let's really consider the weight and the effort and the age and how difficult everything is for them"; Claude.) The
men's speed is 6 (about 0.6 tiles a second; it was 12). Their stride is longer and heavier: a slower heel and toe,
more hip bob and sway, the chest leaning into the walk and the head forward (tools/men_bodies.py). The rifle barrel
and stock are half as thick (data/voxel/gear.json), no longer a "hand cannon". Wolves, bears and their charge were
slowed to match (12, 6, 14); the Ottoman patrol stays at 4, slower than the men, as before. Creel's block pace now
rounds and never stops a slow walker (creel PR 31). Not yet done: pistols in the sash and packs on their backs.

**D-110, 2026-11-12: A right click gives the order; the camera pans flat over cliffs.** (From Dominic's playtest: "I
can select everyone, but I don't seem to have to move anyone", and the camera "starts to get all jittery" over cliffs;
Claude.) Orders listened to SDL's middle button ("mouse2"); the right button is "mouse3", as in Creel's own controls.
Either now gives the order. The camera's edge clamp went through a ground pick and back, so on raised ground each
frame nudged it; it now clamps in flat map space and never moves the camera when it's inside the map.

**D-111, 2026-11-12: The men carry their load.** (From Dominic: "they might have a few pistols on their body... they
might have their packs"; Claude.) Every man has two flintlock pistols through the front of his sash, long grips with
big silver ball pommels (they had two stubs there before, too small to see). Each carries a grey felt bedroll tied
across his shoulder blades, a red-striped woven bag (torba) at his left hip, or both, by turn
(art/men/tools/men.py, write_vox.py). The patrol has the pistols but no packs. Not dynamic: the load shows in the look
and the slower walk (D-109), not in the numbers.

**D-112, 2026-11-12: Beeches leafy to the ground; some fork low; a deep leaf floor all year.** (From Dominic, with a
photo of a beech wood: "the trees have foliage all the way up the branch, or we've got the ones where the tree splits
early at the bottom", and "everywhere off the path will just be covered in really deep leaf cover"; Claude.) The beech
and hornbeam models grow short leafy shoots from low on the trunk up into the crown, longer the higher they are, so the
green runs down the tree instead of sitting on a bare pole; their low shoots keep more dead leaves through winter, as
young beech does. One of each young, mature and old beech, and one old hornbeam, fork low into two or three stems
(tools/tree_vox.py; TREE_BAKE "trees 63"). Under a broadleaf tree the fallen leaves now lie in every season and reach
2.6 tiles, deep, so in a closed wood they meet; the trail keeps only a thin scatter; grass gives out sooner under
broadleaves. This supersedes the summer part of D-101's green floor in closed broadleaf wood; glades stay turf.

**D-113, 2026-11-12: A fast playthrough checks the whole game, and finds what breaks it.** (From Dominic: "very fast
playthroughs where we speed it up loads and shoot through everything really quickly"; Claude.) `script:play fast:<n>`
plays the real game, window and all, with the sim n times as fast: the men walk every leg, fire at any beast or
patrolman within eight tiles, camp at night and walk on at first light, and every event is logged on a "play:" line; a
leg not left in three game days is called stuck, with where every man is. Its first runs found: the game never ended
when every man was dead (now "Nobody came home", with where each lies); two men wedged for good where rock pinched the
gorge's ford to one tile on its west bank (the rock there is now grass); food runs out after four nights of about ten
(not changed: gameplay, for Dominic); the Ottoman patrol, slower than the men, never catches men who keep walking (not
changed). A man walking with the others who comes no nearer for half a minute is sent on by himself (a safety net for
Creel's block steering, which once held a man the bear had mauled in a night camp). With the men fed (`fresh`) the
whole route plays from the village to the homecoming: 13 legs, 8 fights, 20 of 20 home.

**D-114, 2026-11-12: Nothing bakes at load: the pictures ship in baked/.** (From Dominic: "we shouldnt be baking at
load. no point right?"; Claude.) Every sheet (men, beasts, trees in every season, snow, camp) is baked by
`tools/prebake.sh` into `baked/`, which is committed; a start only reads it. A changed key still bakes that sheet and
writes it there, to be committed with the change. The start also stopped re-reading the men's voxel models (2 s: they
are read only when something must be baked; the walk cycles are kept beside the sheets) and re-hashing the 28 MB of
tree models for each of seven sheets (the key is now each model's length and tail). A start with everything baked: 8 s
to about 1.5 s, here.

**D-115, 2026-11-13: A beech's crown is one egg from low on the tree to the top.** (From Dominic: "It should be
rounder... covering the top part of the tree rather than the whole of the tree", and his photographs; Claude.) Made
from the photos of an open-grown beech and of old Balkan beeches, not guessed: the trunk runs up through the crown as
a leader; limbs leave it all the way up, low ones long, near level and drooping at their ends, high ones short and
steep; the leaves lie in flat layered sprays along every limb out to an egg-shaped, lobed shell, widest a little below
its middle, leafy underneath and at the sides as on top, with gaps where the limbs and the sky show. Supersedes the
domed beech crown of D-102 (other broadleaves keep it).

**D-116, 2026-11-13: The old forest has giants of every kind, which the men can't fell.** (From Dominic: "The forest
is old, likely they've be some really big/thick ones. We had planned some that can't be cut down because of size", and
"Not just beech right?"; sizes from field sources, Claude.) One old tree in six is a giant: a beech forking low into
great limbs, an oak with dead limbs in its crown, a silver fir, a spruce, a Scots pine and a black pine, each taller
and about twice as thick as an old tree of its kind, with buttresses, burrs and old wounds. Like every old tree
(D-028), a giant blocks the way and can't be felled. Not the hornbeam (a smaller tree), and no plane trees yet (new
kinds are on hold).

**D-117, 2026-11-13: The giants show what they have lived through.** (From Dominic: "a little more character with old
ones than just bigger... They've maybe survived a lightning strike or two"; the features from the Woodland Trust and a
lightning damage guide, Claude.) Each kind's giant carries some of: lightning scars of bare wood spiralling down the
bole, a hollow open at the foot and holes where limbs broke away, dead antler-like limbs out of the crown, and for the
fir and the spruce a top snapped off and grown again as several. The beech giant forks low into three crooked great
limbs, shown below a higher crown. The bark is drawn in its tones (bare wood, dead wood, wounds).


**D-118, 2026-11-13: The men are baked at a little over one of their art's voxels a pixel, their shading smoothed.**
(From Dominic: "the men look a bit low-res almost, like they look a bit spotty... it kind of ends up reading as a bit
low-res, a bit fuzzy"; the cause and the fix, Claude.) The men's `.vox` art has a voxel half a body unit, and a man is
0.73 of a body, so Creel's usual bake (2 voxels a body unit) squeezed each art voxel into 0.73 of a pixel: one row in
four was lost, the thin cloaks broke up into flecks of the coat under them, and the voxels' stairs lit in flecks. They
are now baked at 1.15 pixels an art voxel (`MEN_RES`; exactly 1 put rows on the half pixel and opened holes) and drawn
smaller to stay the same size. Two new Creel settings even out the shading: normals and occlusion averaged over each
surface (`vx_smooth_normals` 2) and a pass softening each material's pixels (`vx_despeckle` 1), which keeps lines and
seams sharp. Rejected: baking them at one art pixel a pixel (stash, Claude: crisp but blocky, the detail lost). The
wolf and the bear are unchanged.

**D-119, 2026-11-13: The patrol rides; the men meet it on their trail or by chance.** (From Dominic: "Patrol have
horses... if you are too slow for a day or 2 they catch up and fight. Equally you might come across them somewhere
camping or resting (dismounted) or guarding ruins. Real goal is random.encounters"; the rules, Claude, a first pass
open to him, in `docs/threats.md`.) From the ridge, riders follow the men home, starting 36 hours behind. Every place
has a brisk time, and daylight spent in it past that brings them nearer. When they are no hours behind, they ride in
by the men's own edge. Beaten, the trail goes cold. In any place but the village edge, a patrol may already be there
by a chance fixed for the run (`seed:<n>`): camped, resting, or guarding the ruins, on foot, horses tied near. Patrols
get down off their horses to fight. The riders are baked like the men (D-118).

**D-120, 2026-11-13: Our men always show, whatever stands in front of them.** (From Dominic: "need to ensure we can
always see our guys"; how, Claude.) After everything is drawn, each of our men is drawn once more, faintly (42%), on
top. Where he is in plain sight his ghost lands on himself and changes nothing; behind a crown or a trunk he shows
through it. An old tree over a man also thins out its trunk and limbs (to 45%), not only its crown as before. Not done:
cutting whole trees away, which would leave holes in the wood.

**D-121, 2026-11-13: The pointer says what is under it and what a right-click will do.** (From Dominic: "i cant click
on trees to see what they have or right click them"; Claude.) By the mouse, a name ("Old beech", "Mushrooms", "Roe
deer", "Your packs", "Roman ruins", a man's name) and, with men chosen, the order ("right click: gather", "shoot it for
meat (the shot is heard)", "too big to fell: young trees give the wood"). The only writing in the world, and only where
the mouse is. Felling stays with young trees: the old trees and the giants can't be felled.

**D-122, 2026-11-13: Game to hunt: roe deer, wild boar and Balkan chamois, where the sources put them.** (From
Dominic: "Foraging and hunting needed yeh", keeping the four days' food; the kinds and their ways, Claude, from Animal
Diversity Web on the roe deer, Acta Zoologica Bulgarica suppl. 15 on the Rhodopes' game, and wilddocu.de on the Balkan
chamois, a forest dweller in the Western Rhodopes above about 1,000 m.) Roe deer in the beech, oak and fir woods (red
in summer, grey with a white rump in winter), wild boar in the beech and fir woods (the beechnut months most), chamois
in the gorge, the pass and on the ridge (brown in summer, near black in winter). Herds are set down by the trail. They
graze, look up at a man they can see (cover hides him, as from the patrol), run if he comes close or moves while they
watch, and run from any shot they hear. A ball kills a deer or a chamois; a boar takes two and charges whoever hit it.
A carcass is butchered by right-clicking it: a day's meat for twelve men from a deer, thirty from a boar, fifteen from a chamois (about a kilo a man a day, from their weights), and a hide
to take home. The shot is heard by any patrol, as every shot is (D-085). What is shot stays shot. Numbers in
`data/hunting.json`. Not done: red deer (the same paper has them once near extinction in Bulgaria; left for later) and hares.

**D-123, 2026-11-13: A long march is a column two abreast.** (From Dominic: "long march they should walk in a column
not wide"; Claude.) Sent more than 14 tiles, the men set off one pair after another, the man nearest the goal first,
each to his place in a column; when the head is nearly there the column is given one move together and stands round
the spot as before. A short move is still a group's.

**D-124, 2026-11-13: The letter between places stays as long as it takes to read; the music plays on.** (From Dominic:
"how come loading next map is slower than game start?" and "music should play in a loop for now"; Claude.) The next
place loads in about a second behind the letter; the letter itself held the screen twenty seconds. Now it is up for its
reading time (at most twenty seconds), and "click to go on" shows as soon as the place is ready. The calm music's gap
between tracks is 1 second instead of 90, until the music work.

**D-125, 2026-11-13: One goal for the run, none per place.** (Dominic: "each place shouldnt have fixed goals. The goal
is getting bak home with enough resources, knowledge and men to improve your village".) Supersedes the per-place goal
lines proposed in `docs/clarity.md`. The goal is said once and counted at the homecoming.

**D-126, 2026-11-13: A few words at the foot of the screen for orders, not keys to learn.** (Dominic: "teaching them to
press C is pretty bad. This is where we need a minimal level of UI somehow"; Claude built it.) Narrows D-021: with men
chosen, a row of words in the letter's hand (make camp or put the fire out, put the packs down, halt) and the bread
left in days; nothing when no one is chosen. The keys still work. The men's own lines stay ("but i love your men
saying \"i cant feel my hands\"").

**D-127, 2026-11-13: The men are seen through the wood by a wider cut-away, not by thinning the trees.** (Dominic:
"seeing through the tree we either do more, or reduce trees a tiny bit around the path"; Claude chose more, since the
men are meant to leave the path and D-100's dense woods stand.) Crowns near a man clear over a wider ring, trunks thin
further, and the men's ghost is stronger.

**D-128, 2026-11-13: Side paths into the wood, and patrols that use them.** (Dominic: "there might be some other paths
to the woods - again the bigger the path, more likely the patrols go there, or look there... So hiding down a path is
less good"; Claude built it.) Each wooded place cuts a cart track, shepherd's paths and a deer track from the trail,
each ending in a small clearing. A patrol on its road looks down each path it passes and sees a man on it at twice
its sight; it turns down a cart track about half the time, a shepherd's path one time in five, a deer track one in
twenty (`data/woods.json`). The plan for reasons to leave the trail: `docs/off-the-path.md`.

**D-129, 2026-11-13: There is no work and no pay; the season itself carries the men home.** (Dominic: "we always
agreed it's more of an adventure thing. They're not going somewhere to work and coming back. They're going out to
collect things and then coming back.") Claude had proposed four days' bread paid at the ridge; it was turned down and
taken out. Winter food comes from what the autumn gives and is carried or cached, what is found, and what is hunted.

**D-130, 2026-11-13: A richer autumn, rose hips in winter, and game a still man can shoot.** (Claude, from
playthroughs, within D-129.) Autumn's food finds stand twice as thick and give more (mushrooms and ceps four portions a
patch, wild pears three, beechnuts and lingonberries two); the dog rose's hips, which hang on into the winter, are the
winter beech and oak woods' one find. Game runs from a man coming on only within two tiles of its flee distance, so a
man who stops at a rifle's six tiles gets his shot.

**D-131, 2026-11-13: Finds at the ends of the side paths: an empty shepherds' hut, another band's cache, wild honey.**
(Dominic said "Yes" to Claude's next step: "more to find on the way home (an old hut, another gatherers' cache, wild
bees' honey) and make the winter walk faster"; Claude built it.) Each place has up to two finds by the run's seed, no
two alike, each at the end of a side path with no game at it. A hut is dry-stacked gneiss with a slab roof and one door:
a camp made at it has its fire on the hearth inside, seen from four tiles instead of thirty-four at night, and the men
sleep out of the wind (18 warmer). A cache is twelve to twenty-two portions another band put by under stones, not seen
from the trail. Wild bees' honey, six to ten portions, is in the beech and oak woods only; the bear smells it. The
path's mouth names a hut ("sheep droppings, a hut") and, outside winter, the bees. Sources: summer-pasture huts of the
Balkan mountains (parksdinarides.org), the Sarakatsani leaving the mountains on St Demetrius' day (Wikipedia), wild bees
in hollow oaks and walnuts (BNR). The hut's look is a reasoned guess from these and the village's own slab roofs, not a
Rhodope photograph: to check.

**D-132, 2026-11-13: In the snow the trail is the quick way.** (Claude, for Dominic's "make the winter walk faster",
within D-125's "the trail is the dangerous way".) Lying snow takes up to a quarter off the men's pace; on the trail,
trodden down by the riders, only 35 hundredths of that. Leaving the trail in winter is slower as well as safer.

**D-133, 2026-11-13: A camp shows its fireplace at once.** (Dominic, playing: "telling them to make camp, i got no
fire"; Claude fixed it.) The fire was being laid, fifty seconds with no wood carried, and nothing was drawn until it
caught. Now the ring of stones, the logs and the tripod show as soon as camp is made, the flames come when it catches,
laying it with no wood takes twelve seconds, and the order given again while it is laid no longer puts it out (the
sign reads "Laying the fire"). Men who camp so late that the fire has not caught by midnight eat cold.

**D-134, 2026-11-13: No words under the mouse, and no felling.** (Dominic agreed Claude's gathering proposal: "go
ahead".) The cursor turns into a small drawn picture over what a right-click will use (a basket, a hand, a knife, a
sight, a fire, a book, a spade) and stays plain over anything else; only a man's name shows when you point at him.
Felling goes: making camp sends two men a few tiles out for dead wood while the fire is laid, and axes only clear what
is in the way. Narrows D-126.

**D-135, 2026-11-13: Gathering is a few big stands the men call out.** (Dominic agreed; Claude built it.) Two to five
stands a place instead of dozens of patches, each holding ten to twenty, drawn bigger than life over a few tiles of
ground: light finds at the side paths' clearings and glades, ceps deep under the old trees, mountain tea on open stony
ground. The first man to come within eight tiles by day says so once ("Ceps. Look."). Up to four men gather a stand.
What is taken stays taken.

**D-136, 2026-11-13: The goods for home are kinds, named at home.** (Dominic agreed; Claude chose the kinds.) A pack's
goods are herbs (from herbs and mountain tea), wax (with wild bees' honey), hides (from game) and wool (in another
band's cache). The tally at home names each kind. The ending will show them in the village.

**D-137, 2026-11-13: The order signs are drawn, with a row of loaves.** (Dominic: the word signs "just looks like
placholder"; he agreed the proposal.) With men chosen, a fire, a pack and an open hand sit under their feet in the
game's own pixel hand, and beside them a loaf for each day the bread will last. No words. Supersedes the word row of
D-126.

**D-138, 2026-11-22: The last nine days go to sound and music first, and a first entry is submitted two days early.**
(Dominic set the weights: "I think biggest gap is music and sounds", "guiding player through first 5-10mins probably
needed", "Village is stretch goal so something to see leaving and returning to", macOS the only build, "only one we can
test"; Claude wrote the plan from a playthrough, and Dominic: "Once plan ready go ahead".) The order: food balance,
two days of sound, two of music, the first ten minutes, leaving and coming home, a full played pass and the macOS build
on 29 November, his notes on the 30th, the final entry by 18:00 on 1 December. The full village set, the years-later
ending, the long intro, the loader's map, voices and other platforms are cut unless time is left. The plan:
`docs/final-push.md`. Narrows the frame of #51 and D-136's "the ending will show them in the village".

**D-139, 2026-11-22: An agent plays the game as a first-time player after each major change.** (Dominic: "Possible as
we go to have agent play the game as normal user? Test the pace, fun factor, clear how to play and why etc? Including
if it holds attention until the end...", and, when Claude said it could not hear or feel the clock: "surely we can
tell it X happens at Y, how would that fit/feel?") It sees screenshots only and uses a player's mouse and keys, knowing
nothing of the code. With each picture the game gives it a timed log: real minutes passed, the track playing, each
sound, how long each march and night lasts. It does not replace the test bot (`script:play`), which measures the
balance, or Dominic's own play.

**D-140, 2026-11-22: A volley takes more than one beast from a herd.** (Claude, within Dominic's "foraging + hunting
make up the rest".) Men told to shoot one of a herd share out the herd they can see, two men to a beast, nearest to the
one pointed at first. Before, every man fired at the one beast and the rest ran at the shot, so a hunt was one deer
however many rifles went. `hunt_order` in `src/smyana/hunting.lobster`.

**D-141, 2026-11-22: A kill gives twice the portions.** (Claude; Dominic asked for the food balanced against the
winter on 2026-11-13, and D-129 rules out pay.) A roe deer 24, a boar 60, a chamois 30: a portion counted as half a
kilo of meat with what else a man finds to eat beside it, not a kilo. Twenty men eat twenty portions a day over about
twenty days; at the old numbers that was more than thirty deer. Supersedes the meat numbers of D-122.

**D-142, 2026-11-22: A camp is made where a man stands, on his own level.** (Claude, from a playthrough.) The fire
was laid at the middle of the chosen men, which on the pass's shelf road, with men out gathering, was ground none of
them could walk to: a night with no meal and no sleep, and seventeen men dead on the ridge the next day. Now it is laid
by the man nearest their middle, on open ground at his own height.

**D-143, 2026-11-22: Hunger kills in about two days, not one.** (Claude, from the playthroughs; within D-129, no pay.)
A man with nothing to eat loses 0.8 health an hour, not 1.5: he is slow and weak for about two days and mends when he
is fed. At the old rate a band that reached the pass with no bread was dead before it could hunt or reach a cache.

## D-144: what a first-time player is told (2026-11-22)

Two agent playtests (archive/playtests/) quit before ten minutes: no goal, a pause with no sign, orders that failed
without a word, the men lost off the screen, hunger unseen, three signs never understood. Dominic, on the card: "Clarity
fixes first, then sound". Claude's choices, kept as small as the game's look asks: the men say it (data/survival.json
"says": where the lane goes and what the year is for at the start, camp at dusk on the first evenings, the last of the
bread, hungry, starving, "No way through there." when an order can't be followed); one faint line at the foot of the
screen until the first order is given; the word Paused; a word under a sign the mouse is on; a small ring at the
screen's edge toward the men when none is in view (a click on it, Tab or F goes to them). The men's words are bigger and
nearer their heads. All the words are Claude's placeholders and Dominic's to change.

## D-145: the calm music turns with the light (2026-11-22)

Claude, after two agent playtests: a calm track no longer always plays through. When the light's mood or the season
turns, or a fire is lit at night, a track that has played half a minute fades over four seconds and the track for now
begins (data/music.json "turn_min_s", "turn_fade_s", "turn_gap_s"). Still a swap of whole tracks, never a blend
(D-042). Before, the dusk track came after dark and the fire's song an hour before dawn.

## D-146: a man who has given up walking is helped on (2026-11-22)

Claude: a man standing far from where he was sent, with Creel's stuck count at its limit three looks running, is stood
on the walkable tile beside him nearest his goal and sent again (src/smyana/route.lobster, unstick_men). A safety net
for a wedge on the gorge's ford that held a whole band for five days; the cause, in Creel's steering, is not found.

## D-147: the forest has a sound (2026-11-23)

Dominic, 2026-11-22: "I think biggest gap is music and sounds". Claude: six beds made from noise and sine waves like
the guns (sound/forest.py: wind, small birds, crickets, rain, a stream, a fire), each a loop faded up and down by the
season, the hour, the weather and what is in view, and five calls heard now and then (cuckoo in spring, woodpecker in
summer, jay in autumn, raven in winter, an owl at night). Levels and timings in data/audio.json "forest". Made without
being heard (a cloud session has no ears): measured and looked at as spectrograms only, so Dominic's ear is the test.

## D-148: the men have a sound (2026-11-23)

Claude: the men's feet are a bed like the forest's (leaves, snow where it lies, wading in a ford), as loud as the
number walking in view, so twenty men are one sound. Single sounds as they happen: a low "hm" in answer to an order
(not a word: the men's voices are not written yet), gathering, the knife, packs set down, a fire lit (sound/men.py;
data/audio.json bus "Men"). And a volley is thinned in `hear` (src/smyana/heard.lobster): of one sound many times in a
third of a second, the first three play and then one a tenth of a second, quieter. The third agent playtest counted
seventeen booms in one second. Made unheard, like the forest's: Dominic's ear is the test.

## D-149: water is bubbles, birds wander, a fire is its wood (2026-11-23)

Dominic's ear on the first reels (2026-11-23): birds "robotic, like data"; the stream "sounds pretty weird"; the fire
"super windy"; footsteps "cut a bit at high or low band"; wading "like pushing sand around". Claude's rules for the
synthesised sounds from now on: water is made of bubbles and drops, with noise only as a faint spray; a bird's note
never holds a clean pitch and birds are mostly far off with silences; a camp fire is cracks with almost no flame
roar; a filtered noise never has a hard band edge or a hole in the middle. Wind, leaves and rain stay as they were.

## D-150: the night runs on once every man is asleep (2026-11-23)

The third agent playtest (2026-11-22) sat through about two minutes of dark at each camp with nothing to do and asked
for a way to skip the night. Claude's call, with no button added (the UI stays minimal): once every living man in
the place is asleep, the night's hours run at `asleep_speed` (route.json, 800: about twenty seconds for the rest of
the night) in place of the night's usual 250. One man still up, on the road or lost in the dark holds it at 250, so
bringing everyone in to the fire is what ends the night. The needs run on the clock, so a night costs and gives what
it did. The day's length is left alone for now: the same playtest found the days too short for the walk, but that
player's men were frozen or scattered for much of it; to be judged again from the fourth play.

## D-151: a man leaves his block before a new order (2026-11-23)

Two agent playtests (2026-11-22, 23) had most of the band answer an order ("hm") and stand still for a minute or two
until Halt. Found by Claude in Creel's `commands.lobster`: a move to within five tiles of where a block of men was
last sent is taken as the same order again and dropped (`block_same_order`), and that holds for a block that has
arrived, or stands stopped in thick wood. Halt clears a man's block, which is why it freed them. Creel's rule suits a
wide RTS map; here five tiles is most of the screen. Every walk order of ours now goes through `send_men`
(route.lobster): a man who is standing, or whose block has arrived, or who is sent more than a tile and a half from
its goal, leaves the block first. Creel itself is not changed. Not yet seen to cure it in a played run: the cause is
read from the code, and the next agent play is the test.

## D-152: quiet between the calm tracks again; the menu's own track; small honesty fixes (2026-11-23)

From the fourth agent playtest, Claude's calls:

- `gap_s` 1 to 70: Dominic said on 2026-11-13 "music should play in a loop for now", when the game had no other
  sound. The forest has its own now (D-147), and the player heard the summer day's tune nine times in 22 minutes. A
  turn of the light or a fire lit at night ends the quiet early. His to overturn.
- The menu plays `24_menu`, which had never been played; it fades as the game starts.
- The bread count takes in the men's own packs set down: setting them down brought "That is the last of the bread".
- A dog rose that is only a bush answers a right click with a man's line (unripe in summer, stripped later): both
  first-time players went to the red hips first and got nothing, nine clicks in the fourth play. The lines are
  Claude's placeholders, with the rest of `says`.
- A later morning still at the village edge, a man says which way again.

## D-153: the sleeping night is the whole game run faster, not the clock (2026-11-23)

Supersedes how D-150 does it, not what it is for. With only the clock run faster while the men slept, the test bot
lost every man on seed 1 (twice) and brought 9 home on seed 2; three runs side by side on seed 1 found it: fast clock
alone, nobody home; the new walk orders alone, 12 home; neither, 16. The game and what the wood gives come back by
the sim's ticks, so a night with fewer ticks in it is a poorer country. Now, when every man is asleep at night, the
whole sim runs at `asleep_speed` (400: four times) till one wakes or day comes: every night has the ticks it had,
and the player waits a quarter of the time. The bot's own runs do not use it (they are already run fast). Claude.

## D-154: summer day is a walking lute (2026-11-23)

The second song through the design stage (D-073), and Claude's call throughout, since Dominic had said not to wait
for him: the summer day track is a tambura tune at walking pace on G, with a kaval answering twice from far off, in
place of the first draft's kaval running over a rocking lute. Chosen first for music draft 2 because it is the track
a player hears first and most. Sheet: docs/music-design.md "Sheet: summer day". Unheard by anyone yet.

## D-155: summer dusk is a fiddle that asks and is not answered (2026-11-23)

The third song through the design stage, Claude's call, unheard: a gadulka alone on G, four slow phrases with long
quiet after each, three of them ending away from home; no drone. In place of the first draft's fiddle running by
steps over a bagpipe's drone. Sheet: docs/music-design.md "Sheet: summer dusk".

## D-156: strawberries in sight of the start (2026-11-23)

The stands of what the wood gives keep sixteen tiles from a place's gates, so at the village edge the nearest was
thirty tiles on, and neither first-time player found one in twenty minutes or learned that gathering exists. The
first place now grows one more stand of its first light-loving find (wild strawberries in summer) nine to fourteen
tiles from where the men set out, just off the lane: it is on the opening screen, a man calls it out, and the pointer
turns to the basket over it. Claude. Picture: `archive/images/2026-11-23/01-strawberries-on-the-opening-screen.png`.

## D-157: autumn day is a call and its echo (2026-11-23)

Dominic on the remade summer day and summer dusk, 2026-11-23 21:34: "Songs are good". So draft 2 goes on in that
way, one song at a time, each Claude's call until he hears it. The fourth through the design stage: autumn day is a
kaval calling across the valley and the men humming the call back, on E, with no drone. Sheet: docs/music-design.md
"Sheet: autumn day".

## D-158: autumn night is a fiddle that sinks (2026-11-23)

The fifth song through the design stage, Claude's call, unheard: a low gadulka whose one line goes down a stair from
B3 to E2 over the whole piece, a drone rising only under the last note. Sheet: docs/music-design.md "Sheet: autumn
night".

## D-159: winter day slows to nothing; on winter nights a man hums the song of home and cannot finish it (2026-11-23)

The sixth and seventh songs through the design stage, Claude's calls, unheard. Winter day: a lute's single notes on
D and A, the wait between them growing from 3.5 to 8.5 seconds, one far kaval phrase. Winter night: one man humming
the main theme in three tries, each further, never reaching its last line, which is kept for the spring and the
homecoming. The open sung voice is not used. Sheets: docs/music-design.md.

## D-160: spring day is the summer's walk come back, with the song finished (2026-11-23)

The eighth song through the design stage, Claude's call, unheard. The summer day's lute tune returns a fourth higher
and quicker, and a low kaval plays the home song's third and fourth lines: the last line, which the winter night
withheld (D-159), is heard here for the first time. Spring morning stays as it is: it is the tune Dominic himself
heard as "spring or morning time" (2026-11-10). Sheet: docs/music-design.md "Sheet: spring day".

## D-161: the fire song is made from its sheet: one man starts, the others answer (2026-11-23)

The ninth song through the design stage, Claude's call, unheard. Made as the sheet of 2026-11-11 asked: four lines,
each hummed by one man and then by all, a stick knocked on a log every four beats, no instrument. Added in the making:
the last two lines once more by all the men together, slowing to a held low D. The first draft (the main theme hummed
with no beat) is replaced. It is still the bench's hum, not men: real voices remain the wish for this track.

## D-162: the Ottomans are a drum close by and a pipe far off (2026-11-23)

The first danger track through the design stage, Claude's call, unheard. Dominic, 2026-11-11: "ottomans sounds too
synth". The bench's zurna is a bare buzz and was in front; now their drum is close and dry and the pipe is only two
far calls of long notes, darkened and mostly echo. The wide step of their scale is kept. A knock was added to the
drum so that small speakers carry it. The other danger tracks (wary, hiding, beasts, bandits, chase) are not remade.

## D-163: the first place has roe deer in sight of the trail (2026-11-23)

Claude's call, from the fifth first-time play ("In 21 minutes nothing happened to me except walking and sleeping. No
animal, no stranger, no choice"). The village edge's one herd was set at the end of a side path nobody took. Now a
herd in data/hunting.json may have 'by_trail': it stands six to eight tiles off the trail, 24 to 34 tiles from where
the men come in, and the village edge's herd (two or three roe, was one or two) is such a one. When the first game is
both seen by the men and on the screen, one man names it and says how it is come at (Claude's placeholder words). On
the first night, with a fire lit, wolves howl twice far off and a man says the fire keeps them away: nothing comes.
The side paths' herds elsewhere are unchanged. This is a first answer only; Friday's work on the opening goes on.

## D-164: the trailside deer are a second herd; the side path keeps its own (2026-11-23)

Corrects D-163 the same night (Claude). With the village edge's only herd moved to the trail, the test bot, which
looks for the first deer down the side path, found none and lost its early meat: 8 of 20 home on seed 1 and nobody on
seed 2, twice. The herd down the side path is back as it was (one or two roe) and the deer by the trail are a second
herd of two. With that the bot brings 14 and 15 of 20 home (seeds 1 and 2). The same seed with the old data gave 5
home in one run and 17 in another: the bot's runs vary widely, more so when two run at once.

## D-165: the first meeting with a patrol is certain (2026-11-24)

Claude's call, after Dominic's "Just keep working. Just go until everything's done." (2026-11-24). The fifth first-time
play met "no stranger, no choice" in 21 minutes; chance meetings were one place in four and never the first two. Now,
if no patrol has been met, three zaptiye rest on the trail of the beech valley on the way out, fourteen to twenty
tiles short of the gate the men leave by (data/threats.json meet.first). When the men come within sixteen tiles one of
them says so (Claude's placeholder: "Zaptiye on the road ahead, resting. They have not seen us. Round through the
trees, or wait till they ride on."), and the patrol rests three hours more and rides on ahead. So the first hour holds
the game's own choice (Dominic, 2026-11-13: avoid a patrol, camp and wait them out): go round, wait, or fight three.

## D-166: a click on ground the men cannot reach sends them to the nearest they can (2026-11-24)

Claude's call. The fifth play was told "No way through there" five times at the village edge for rock ledges that did
not read as walls. A walk order onto unwalkable ground now goes to the nearest ground the men can walk to, and the
order's ring is drawn there. The ledges' look is unchanged.

## D-167: the village is six stone houses by the lane, and the title screen looks back at them (2026-11-24)

Claude's call, for Dominic's "Village is stretch goal so something to see leaving and returning to" (2026-11-22). Three
house models (tools/camp_vox.py, house) from what the sources say of the old houses of the Western Rhodope villages:
two and three storeys of stone and wood, the animals below and the family above, bow windows over the street, roofs
of stone slabs (Radio Bulgaria, 30 Oct 2024; bulgarianproperties.com, 2007; quoted in the code). The white plaster of
the bay and its depth are from photographs, not from those texts. Six houses stand on the village edge map west of
the gate, two of them either side of the lane where the men set out, each on three tiles by three nobody walks
through. The title screen's view sits four tiles back up the lane from the men so the houses are behind them. The
village is not named and not entered. Found on the way: the view's "middle of the men" counted the deer and any patrol
as men, so the title screen and the Tab key sat between the men and the deer; it counts the men only now.
Also, to D-165: the first patrol does not put off the chance of a meeting in the next place.

## D-168: the run ends over the village edge, not on a dark screen (2026-11-24)

Claude's call, the other half of "something to see leaving and returning to". The last walk, down the lane, no longer
unloads the place: the end's words ("Home.", who came back, what they carry) come up over the village edge as the men
left it, the houses either side of them, the view going slowly to the gate, under a half veil. With nobody left alive
the words stand on the dark as before. The years-later ending that shows what the knowledge built stays cut (plan,
"What is cut first").

## D-169: the macOS download is a zip built on GitHub, unsigned; credits and the AI disclosure written (2026-11-24)

Claude's call, within Dominic's "macOS only ... Readme shows how easy it is to run" (2026-11-22). A workflow builds
the Lobster fork at Creel's commit on a GitHub Mac, runs the route check, and zips the game with the binary and a
Smyana.command to double-click (tools/package-macos.sh; the folder was run from a clean place on Linux first). It is
not signed or notarised: the first start needs right-click, Open. CREDITS.md says who made what and is the AI
disclosure. The letters and the end's words are set in the title's typeface (Old Standard), not Droid Sans. Not
decided, and Dominic's: the repo's licence (there is none, so normal copyright applies for now).

## D-170 (2026-11-24, Claude): the loaves and the walk between places say what they are

Two things first-time players asked that the screen did not answer. The loaves beside the signs now show "Food for 4
days" under them when the mouse is on them. And the letter between places has a line under it, "Three hours on the
road. They come in after dark.", from the exit's hours and the hour of leaving: the fifth play (2026-11-23) lost an
afternoon to the crossing and was told to make camp four seconds after arriving, with nothing to say the hours had
been walked. The hours themselves are unchanged (they are part of the food and warmth balance). The macOS build runs
on `macos-latest`: a `macos-14` job was cancelled the moment it started, three times, while a Linux job in the same
run went through. Its first green run built Lobster, ran the route check on the Mac and uploaded `Smyana-macos`.

## D-171 (2026-11-24, Claude): the wolves' and bear's track is the men's dance drum that keeps stopping

Of the six danger tracks the game calls for only three (wary, the Ottomans, the beasts), so the beasts' track was the
next to go through the design stage. Its first draft was nearly inaudible on small speakers (0.2% of its sound between
600 and 1300 Hz), clicked at its seam, and used uneven groups of two and three, which the style research says belong
to Thrace and the Shope country and not the Rhodopes. The new one (`music/pieces/song_12_beasts.py`, sheet in
`docs/music-design.md`) is a plain hard 2/4 on the tapan at 152, six bars at a run and two of silence, with one low
gadulka string scraped under three of the six eights. Claude's call throughout: Dominic has not heard it. Hiding,
bandits and the chase are left as first drafts, since nothing in the game plays them.

## D-172 (2026-11-24, Claude): smoke from the village's chimneys

Each of the six houses at the village edge has a thread of pale smoke from its chimney, drawn in the lit world so the
hour's light falls on it, leaning east with the wind. It is the cheapest sign that somebody is at home, on the title
screen and behind the end's words. The chimney tops are worked out from the house models' own measures
(`tools/camp_vox.py`), turned as each house is turned. There are still no people in the village.

## D-173 (2026-11-24, Claude): the way on, and what else the sixth first-time play could not find

The sixth agent play (`archive/playtests/2026-11-24-06-first-time-player.md`) never left the second place: it walked
to the right of the screen, which is north-east on the map, met the rocks and spent twenty minutes lost. It met no
deer and no patrol, because both are along the track it had left. So:

- **The way on.** Coming into each place after the first, a man says the track goes on "that way", and for twenty
  seconds a pale ring with the words "The way on" sits at the gate out, or at the screen's edge toward it. When the
  men have been more than ten tiles off the track for a minute and a half of daylight (not camped), a man says they
  have lost it and the ring comes back; not again for four minutes, since going off the track is what the wood is for
  (Dominic, 2026-11-13). This is a mark on the screen, against "ideally no UI"; it is there twenty seconds at a time.
- **The hut over the cliff.** A hut order now only sends men to ground they can walk to; with none, it is an ordinary
  walk, which goes as near as it can, and no more "No way through there" under a flame pointer.
- **The signs hold still** while the mouse is on or near them (under walking men they slid from under the click), and
  the loaves' word and the men's words stay inside the screen.
- **The seasons are said** by one of the men when they turn, and after the first order a line says that Tab brings
  the view back to the men.
- **The grunt at an order** comes at most every eight seconds ("I heard it about sixty times").

The men's new lines are Claude's placeholders, like the rest. Not done from that report: the strawberries it could not
find, the view following the men, rain and birdsong swapping within seconds, the fire song missing on some nights.

## D-174 (2026-11-24, Claude): more meat on an animal and more in a cache

Six runs of the test player on new seeds ended with 0, 1, 0 and 0 men home and two more starving on the way (the 14
and 15 of D-164 were two lucky seeds). They ran out of food from the pass homeward every time. A day costs the band
about 25 portions; a roe gave 24, a chamois 30, a boar 60, a cache 12 to 22. Now a roe gives 36, a chamois 44, a boar
84 and a cache 20 to 32. The premise holds (food from hunting, caches and finds, never a wage). Four runs on the new
numbers are going as this is written; the numbers stand or move by what they bring home.

D-174, what it brought home (2026-11-24, later): on seeds 1, 2, 3 and 6 the test player came home with 12, 15, 13 and
16 of 20 men, where seeds 1, 2, 3 and 6 had brought 0, 1, 0 and 0 before. The numbers stand.

## D-175 (2026-11-24, Claude): out of the first place, and three things said

The seventh first-time play (`archive/playtests/2026-11-24-07-first-time-player.md`, cut short at 8:45) walked the
men through the first gate to the very edge of the map, where they stood in a row and nothing happened: a gate was a
box of four tiles by eight, and they had gone past it. So:

- **Past the gate is out.** The men leave a place when all of them are in its gate or beyond it toward the map's edge
  (within eight tiles either side of it).
- **The way on shows in the first place too**, for thirty seconds with "The lane runs east" and with each morning's
  reminder there: east is down and to the right, and three players have now gone right.
- **"No way up there from here. This is as near as we get."** when an order is moved more than three tiles to ground
  the men can reach (D-166 moved it silently, and men at a cliff's foot looked like men who had stopped obeying).
- **The hunt's end is said**: "One down. Send men to it with the knife, and the meat is ours." or "They are away. We
  came on them too fast."

Not done from that report: the view following the men, the deer that reads as a post, the hard-edged black shade
under the trees by the cliff, men sitting at the fire, the hips line said twice, why the men go (the letters are
Dominic's to write).

## D-176 (2026-11-24, Claude): the view goes with the men

Both of today's first-time players lost the men off the screen at every long order and had to find Tab. Now, after an
order or Tab, the view eases after the men as they near its edge and keeps them in its middle part. Moving the view by
hand (keys or the screen's edge) lets go of them until the next order or Tab, so looking around still works. The men's
mark at the screen's edge stays for when they are out of sight.

## D-177 (2026-11-24, Claude): Creel is pinned

A fresh clone took Creel at its main (`git submodule update --init --remote` in the README and `play.sh`), and
Creel's main has since gained a global `road` that clashes with names in Smyana, so a fresh clone did not build (found
by the browser spike thread). Both now take the commit this repo pins (bc10f1c), which builds; the macOS workflow
already did. Moving to a newer Creel is a deliberate step, with the names fixed in the same change.

## D-178 (2026-11-24, Dominic's note, Claude's fix): the signs leave the screen's edge

Dominic, playing: "the pointer showing where your guys are (off screen) is great. But their controls also follow you,
so end up at the edge of the screen". The signs stay under the chosen men while that is well inside the screen;
otherwise they sit at the foot of the screen in the middle. The men's mark at the edge is kept as it is.

## D-179 (2026-11-24, Dominic's note, Claude's fix): no pointer for what is already done

Dominic, playing: "i can right clich a hut to search it -> but after ive taken things from it, i can still right click
it". A hut the men are camped in no longer shows the camp's pointer or takes the order again, and the ruins no longer
show the scholar's pointer once the drain is learned. Which of the game's things he meant is not certain (asked).

## D-180 (2026-11-24, Dominic's direction, Claude's build): the pack's sign opens the packs; hiding is done at a tree

Dominic: "I feel "put the packs down" should open a modal so you see whats in it? ... so opening the pack to see what
you have", and hiding "should be done via interaction menu with the place you're hiding it, not dumping it randomly".
The sign and X open a small board: food and the days it lasts, the goods for home in the tally's own words, who knows
the drain. It supersedes D-096's X that dropped the packs where the men stood. With the board open, a right click on an
old tree sends the chosen men to its foot, where they put the packs down together, each keeping a day's food. It works
only with the board open because old trees are everywhere and a right click by one must stay a walk order. The sign is
always there now. The test player's own caches are unchanged.

## D-181 (2026-11-24, Dominic's notes, Claude's build): the first ten minutes say what to do next

Dominic, playing: "the guys say they're tired and hungry . What do i do next? is our final push planning little
tutorial at the start?" No tutorial screen (the UI stays minimal): the men say it and one line at the foot of the
screen names the sign or key, each once. The pointer (40 s in), the zoom (100 s), making camp when a third of the men
are tired or hungry or the light goes, what the fire does once it is lit. One man's panel adds "Make camp: a fire, a
meal and sleep will mend it." while he is worn and not in a camp. Also from the same note: + and - zoom as the wheel
does and the view comes two steps closer; crowns thin over a camp's fire; the order's ring shows where a new camp is.
The lines are placeholders by Claude until Dominic rewrites them.

## D-182 (2026-11-24, Claude): what the eighth first-time play found

It reached the third place in 32 minutes with all twenty men, the first play to do so
(`archive/playtests/2026-11-24-08-first-time-player.md`). Fixed from its list: a camp is made in a hut only if the men
can walk to it (the fire sign did nothing twice by the beech valley's hut over the cliff); the way on shows again each
morning and when Tab finds the men; "They are away" is said only of game on the screen; a man says when a day's bread
is left; the night is a little lighter and the men lifted more in it (exposure -0.62 to -0.5, unit_lift 0.7 to 1.0),
which is a change to the look and is Dominic's to overrule. Not done: arriving at night, the patrol unseen, the wary
music in the fir woods with nothing in sight, the place's name on arrival.

## D-183 (2026-11-24, Claude): the score's tracks sit at one loudness for each kind

Measured with ffmpeg's ebur128, the calm tracks were made between -23.2 and -26.6 LUFS, the wary track quieter than
the calm ones it interrupts, and the end strokes up to -14.9. `data/music.json` "trim" now adds a few dB to each track
when it plays: calm and the fire's song to -24.5, wary and hiding -23, the hunts -20, the strokes -17.5, the menu -25,
the moments -21 (the homecoming only 2 dB down, left the loudest thing in the game). The files are as made. Nobody
has heard this mix; it is by the meter, and Dominic's ear overrules it.

## D-184 (2026-11-24, Dominic's direction, Claude's build): players run ./play.sh; no signed macOS app

Dominic: "installing lobster should be automatic in our script", and of a macOS build, "or not, if it means signing,
let them just run `./play.sh` ?" It does mean signing (an Apple Developer ID and notarisation, or every player is
stopped by Gatekeeper), so the way to play is a clone and `./play.sh`. `tools/lobster.sh` finds a Lobster or fetches
the fork at the commit in `creel/LOBSTER_VERSION` and builds it into `.lobster/`, and says what to install when git,
cmake or a compiler is missing; `play.sh`, `check.sh`, the lint and the tools all use it. Tried from nothing on Linux
here; the macOS workflow now gets its Lobster the same way, so the Mac path is tried on every change. The unsigned zip
(D-169) stays as it costs nothing. The README's mock-up gives way to pictures from the game (`docs/pictures/`).

## D-185 (2026-11-24, Dominic): Smyana is under the GPL, version 3

Dominic, asked which licence: "GPL yes". The `LICENSE` file is the GNU General Public License version 3, as Age of
Anything has. Creel and Lobster stay Apache 2.0 and the typeface OFL, which the GPL allows alongside it.

## D-186 (2026-11-24, Dominic's direction, Claude's design): the open pack is a woven bag

Dominic: "i think we need to design a pack looking UI, not a plane box". The board of D-180 becomes a torba, the woven
wool shoulder bag, drawn in the signs' own pixels: its strap over the top, its flap thrown back, stripes of red, black
and cream at mouth and foot, tassels at the corners. On a cloth laid in it, a row for each thing carried: a small
picture (a loaf, a bundle of herbs, a cake of wax, a rolled hide, wool, a stone arch for the Roman drain) and a few
words. The bag's look is from Claude's memory of such bags, not from a source checked today.

## D-187 (2026-11-24, Claude): what the ninth first-time play found

It reached the fourth place, the gorge, in 29 minutes with all twenty men
(`archive/playtests/2026-11-24-09-first-time-player.md`). Its worst moment was D-180's own: with the packs open, a
right click anywhere near an old tree hid them, three times by accident. Hiding now needs the pointer on the tree's
own foot, and the pointer says "Hide the packs here". Also: the way on shows whenever the men have stood still six
seconds by day; "They are away" is said only of game the men were sent after in the last minute; the men stay chosen
on arriving in a new place. Not done: who the men are and why they go (the letters are Dominic's), food in the beech
valley, the place's name on arrival, the music gaps after the day's track.

## D-188 (2026-11-24, Claude): shorter quiet between the calm tracks

Three first-time plays (the sixth, eighth and ninth) each listed stretches of about two minutes with no music in
every day, about a third of the game. The quiet between two calm tracks goes from 70 seconds to 40 (D-152 had it at
70), and a new track is held back only when the light turns within 45 seconds, not 90. By the numbers the longest
quiet in a day falls from about 110 seconds to about 85, and most are 40.

## D-189 (2026-11-24, Dominic's question, Claude's answer and build): hunger bites, and what is called out can be found

Dominic: "feels too easy to just walk forward on the first map, that said i then came across a deer which meant things
started to get interesting. is our gameplay loop strong enough?" Claude's answer: not yet; walking on is safe and
enough (`archive/notes/2026-11-24-dominic-is-the-loop-strong-enough.md`). Two changes, his to overrule:
- A night in camp with nothing to eat takes 30 off a man's hunger at once ('missed_meal'), so he is hungry the next
  morning and not a day later; hunger slows a man by up to 22 hundredths from 40 down (it was 12 from 30). A man says
  so and one line names the cure. Whether the test player still gets home on this is being run.
- What a man calls out gets a small warm ring for sixteen seconds, at the screen's edge if it is out of view: a stand
  of fruit, the first game, a hut, a cache, wild bees (the last three are newly called out at all).

## D-190 (2026-11-24, Dominic's direction, Claude's numbers and build): the path alone does not carry the men home

Dominic: "if players can finish the game by just following the path. And the game doesnt suggest anything other than
that - then yes we need to rethink a bit right? agree on your fixes for now". The test player was given a `pathonly`
mode that walks the road, camps and eats, and never hunts, gathers, or fetches a cache. Four playthroughs on D-189's
hunger:
- The path alone (seed 1): the bread is gone on the fifth night, in the gorge, and all 20 men are dead by the high
  ridge, half way. "Nobody came home."
- Hunting and gathering, seed 1: 11 of 20 home with 78 portions left; seven fell to the zaptiye in the Roman ruins in
  winter, cold and unrested. Seed 3: nobody home; three of seven hunts brought meat and the winter starved them.
  Seed 2: 16 men, fed, with 123 portions, stopped for five days in the gorge by one man walking on the spot 41 tiles
  behind (Creel's steering, D-146).
So the path alone is not enough any more, which is what was asked. What a careful player gets is too much a matter of
luck still, and before D-189 this player brought 14 or 15 home. Changes, Dominic's to overrule:
- One supper missed takes 20 off a man's hunger, not 30: at 30 a band went from fed to starving in a single night.
- A man sent on by himself twice for nothing is stood on the next tile towards where he was going (`unstick_nudge`),
  the same net the standing man had.
- A right click on the ring round a thing called out, while the thing is off the edge of the view, is a right click
  on the thing. Checked by eye: the cache in the first place is taken that way
  (`archive/images/2026-11-24/09-a-cache-taken-by-its-ring-and-the-pack-shows-it.png`).
A second round of four playthroughs on these numbers is running.

## D-191 (2026-11-24, Claude's numbers): D-190's hunger stands

The second round, four playthroughs on D-190's numbers (a missed supper takes 20). Hunting and gathering: seed 2 brought
18 of 20 home with 106 portions left, seed 4 brought 16 with 32 left, seed 5 brought 8 with 45 left. The path alone
(seed 2): bread gone in the gorge, 19 men reached the high ridge in winter with nothing, 3 came down from it, nobody
came home. No run stopped: the man walking on the spot was moved on each time (`unstick_nudge`, 83 to 150 times a run,
which says how often Creel's steering leaves a man behind, D-146). So a band that hunts and gathers comes home, most
of it; a band that only walks does not. Kept as it is, Dominic's to overrule.

## D-192 (2026-11-24, Claude, from the tenth first-time play): the way on stays, and a camp answers when shot at

The tenth first-time play (`archive/playtests/2026-11-24-10-first-time-player.md`) said the first place now pulls a
player off the road: the line about four days' bread, then a cache, a deer, strawberries and a hut within four
minutes, each with a ring. After that it found these, and each is changed, Dominic's to overrule:
- "The way on" was gone when it was wanted, the fifth play running to lose the track. It now stays on screen all day
  while the men are out of camp. This is more on the screen than the rule of almost no interface likes; two words and
  a ring at the edge.
- A camp was shot into for a minute and nobody stirred. Now at the first shot one man says "They are shooting into
  the camp! Up, and to the rifles!", a ring goes on whoever fired, the men are chosen and they fire back
  (`archive/images/2026-11-24/10-a-camp-shot-into-wakes-and-fires-back.png`).
- The men said "We should make camp", and nine seconds after the fire was lit they said there were zaptiye ahead.
  Asked to make a new camp with zaptiye within 22 tiles, the men now say no and why, once, with a ring on the
  zaptiye; asked again within half a minute they light it.
- Two huts were walked to and neither took the camp: the men were given a minute to reach a hut. Now four.
- A right click on the ring over game is a hunt, as a click on the deer is (it was a walk, and the herd ran).
Not done, and noted: the fir woods' trunks hide the track and the men; the later places are quiet for minutes at a
time; several lines repeat word for word; the clock jumps between places so a day can be two minutes' walk.

## D-193 (2026-11-24, Claude, from the tenth first-time play): the tall firs' trunks thin over the men

In the deep fir woods the crowns are out of sight overhead and only the trunks cross the picture, so nothing thinned
over a man as a crown does (D-103's fade is measured from the crown), and the trunks stood black across the men, the
game and the track. A tall trunk now thins to about a fifth where a man, game the men can see, or a camp's fire is
behind it (`trunk_fade`; `archive/images/2026-11-24/11-the-fir-trunks-thin-over-the-men.png`). And two men's lines
that would lie across each other are set one under the other.

## D-194 (2026-11-24, Dominic's direction, Claude's build): each morning a man points off the track

Dominic: "if players can finish the game by just following the path. And the game doesnt suggest anything other than
that - then yes we need to rethink a bit right?" The tenth first-time play left the road for everything called out in
the first place, then walked twelve minutes through the beech valley with nothing called: the stands and the deer were
past where the men see from the track. Now, each morning out of camp and on coming into a place by day, one man says
where the nearest ground off the track is that holds something (a stand not yet picked, or game), from nine to 45
tiles off, and a ring goes on it for half a minute, "Right click to go and look"
(`archive/images/2026-11-24/12-a-man-points-off-the-track-in-the-morning.png`). He does not know of caches or huts:
those are still found by going. The picture shows the ring's words lying on the foot's line of words; the ring is kept
higher since. Dominic's to overrule, the words most of all.

## D-195 (2026-11-24, Claude, from the tenth first-time play): a line said again is worded another way

Six of the men's lines were heard twice or more, word for word. A line's key may now have other wordings beside it in
`data/survival.json` ("<key>_more"); the first time it is said as written, and after that the others take turns. Given
to seven lines: the light going, game down, game away, wolves following, the unripe and the bare rose bush, a hut
seen. The words are Claude's, Dominic's to change.

## D-196 (2026-11-24, Dominic's ask, Claude's build): the village has yards, a fountain and animals

Dominic: "Flesh out the village a bit more also" (`archive/notes/2026-11-24-dominic-flesh-out-the-village.md`). What
was read first, as the evidence rule asks, though nothing here is planted: Kovachevitsa's houses "are perched close to
one another in an attempt to take up as little space as the sparse mountain terrain allows" (Radio Bulgaria, "A tale
hewn in stone"); "authentic cobblestone streets, lining one after the other charming yards", "stacked unhewn stones
cemented with a mixture of clay and water" (bg-guide.org, Kovachevitsa); Leshten's "stone walls" and "picturesque
yards" (Radio Bulgaria, "An autumn walk along the cobblestone streets of the village of Leshten"); Dolen's named
fountain, the "Nikolovskata Cheshma", and its people's "livestock breeding" (visitbulgaria.com); the animals kept on
the houses' ground floors (D-167's sources). None of the pages gives a wall's height or a fountain's shape: those are
from photographs of the villages, and are said so in `tools/camp_vox.py`.
Built: five more houses (eleven, the same three models), walls of coursed gneiss with slabs along the top either side
of the lane and between the yards, a wall fountain with its trough on the lane, three woodpiles, two mules and a horse
in the yards (`archive/images/2026-11-24/13-the-village-with-yard-walls-and-a-fountain.png`). A wall has no shadow of
its own: a stretch's shadow ran past its end and lay on the next.
Not done: the lane is still earth, not cobbles; there are no people; no church.

## D-197 (2026-11-24, Claude's build, the words stand-ins for Dominic's): the homecoming and the morning after

Until now the run ended with the men stood at the village's gate and the end's words over them (D-168). Now:
- In the last place, coming home, a house has smoke only if its man came back: with half the men lost, half the
  chimneys are cold, spread through the village. The player sees it walking in.
- At the gate the men walk on by themselves up the lane between the yard walls, the view going with them, for
  fourteen seconds. Then the end's words as before ("Home.", who came back, what they carry).
- When those are read, or at a click, it is the next morning, clear: the village in morning light, and at the foot of
  the picture a line at a time for each thing that came home, from `data/survival.json`'s "after": the hearths, the
  herbs, the wax, the hides, the wool, the Romans' drain if a man who learned it is home, and a last line, "In late
  summer the men took down their rifles again." The last line stays.
The frame set on 2026-11-22 stands: this is not the full village in three states or the years-later ending that shows
each thing built. Nothing in the village changes with what was brought but the smoke. The lines are Claude's and are
there to be rewritten by Dominic.
Found playing it by hand: one man missed by the drag stood at the far gate, the other nineteen stood in the gate home,
and nothing happened or was said. With three quarters of the band in a gate out for six seconds, a man standing
elsewhere is now called on to them (`gate_wait`, route.lobster).

## D-198 (2026-11-24, Claude's build): the women of the village

Dominic asked for more of the village (D-196), and D-196 left it with no people. The men leave and come home to
somebody, so the first people are the women, stood at their gates and by the fountain.
Read first (the evidence rule, used for dress as for plants): for "the Rhodopes and parts of Pirin (Blagoevgrad)" a
long-sleeved saya to the calf or ankle (eliznik.org.uk, women's open tunic, saya); in the Blagoevgrad region "quite
dark" and of wool even in summer, with "the black or red woollen belt" and an apron "most often woollen - red,
striped" (Radio Bulgaria, the history of the black saya); married women in "square headscarves made of white home-made
cloth" with the ends loose at the back (eliznik.org.uk, women's headwear); "knitted patterned socks and leather
sandals (tsarvuli)" (eliznik.org.uk, aprons and tunics).
Built: two women (`woman(kind)` in `tools/camp_vox.py`), one with a red apron and a red belt, one with a striped apron
and a black belt, stood seven times about the lane and the yards, turned two ways
(`archive/images/2026-11-24/16-the-women-of-the-village.png`). They stand still.
Inferred, not read: the white of the chemise at the saya's open front is from photographs; the pages name the chemise
and not its colour.
Not done: no children and no old men, because nothing was read on how they dressed; the women do not move, turn to the
men or go in at night.

## D-199 (2026-11-24, Claude's build): the lane through the village is cobbled

D-196 left the lane earth. The sources read for D-196 say cobbles: "authentic cobblestone streets, lining one after the
other charming yards" (bg-guide.org, Kovachevitsa); "the cobblestone streets of the village of Leshten" (Radio
Bulgaria). The stones' size and the earth between them are from photographs of those lanes, not from the texts.
Built: a tile of cobbles as a model (`cobbles(seed, fade)` in `tools/camp_vox.py`), two of them laid turn about along
the lane between the yard walls and a third whose stones thin out where the lane leaves the village
(`archive/images/2026-11-24/17-the-lane-is-cobbled.png`). They are drawn flat, under every shadow and everything that
stands, as the shadows themselves are. The ground's own shader is Creel's, so the cobbles are laid on it and not
painted into it. A first try clipped the stones at the tile's edge and every tile's seam showed as a dark line: the
stones now run whole a little past the edge.

## D-200 (2026-11-24, Claude's build): "They are away" waits, and is not said of a chase that killed

The tenth first-time play was told "They are away. We came on them too fast." and then a deer dropped: the herd had
settled while a shot was still to land. And after "One down" the same chase could still end in "They are away", which
read as the kill undone. Now the line waits six seconds after the game settles and is dropped if one falls in them,
and a kill ends what is said of that chase (`hunt_away_at`, smyana.lobster).

## D-201 (2026-11-24, Claude): the open pack's look, checked against a source

D-186 said the torba's look was from memory, not from a source. Read now: a torba from Shiroka Laka in the Rhodopes,
about 1950, wool, 42 by 42 cm: "Red, black, yellow plaid sewn together on two sides to make a bag", "Braided strands
of red, green and gold have attached tassles of different colors" (Museum of International Folk Art, Santa Fe, object
A.2012.84.16). So the square shape, the wool, the red and black and the tassels stand. Ours is striped where that one
is plaid, and cream where that one is yellow; the record says nothing of a strap or a flap, so ours are still from
memory. It is a century later than the game. Left as drawn.

## D-202 (2026-11-24, Claude): what the eleventh first-time play and two bots' runs found at the end

An agent played the last place by hand to the end
(`archive/playtests/2026-11-24-11-first-time-player-the-homecoming.md`). It got all twenty home, and then: "It played
five lines of text over a frozen village and then stopped dead ... no end screen, no menu, and nothing I pressed did
anything." Done about it:
- The game ends. When the morning after's last line has been read the picture darkens, the game's name comes up over
  the village, and "Click to leave" under it; a click or a key closes the game (in a browser the name stands). Pictures: `archive/images/2026-11-24/18-the-morning-after-on-a-band-of-shade.png`, `19-the-game-ends-on-its-name.png`, and the bug as the agent saw it, `20-bug-dark-squares-on-the-lane-and-the-maps-edge.png`.
- The ending's music (23_ending) had never been played anywhere. It now follows the homecoming's when that is over,
  and no track of the forest's begins over the village after it.
- "Three or four big square patches of darker, bluish cobbles": a tile of cobbles was shaded as a man is, whole, by
  the shade at its middle, so a man's shadow on a tile's middle darkened the tile. The cobbles now take shade as the
  ground does.
- "The top-left corner of the screen is a flat black void": the view at the end looked past the map's edge. The men
  walk two tiles less far up the lane and the views of the end and of the morning after are three tiles further in.
- The morning after's words stand on a soft band of shade ("thin pale serif with no backing ... over grass, wall and
  tree leaves").
- "A woman with a log through her": she stood on a fallen log. Moved to the lane's side.
Not done: the men still stand on the lane with their rifles and the women do not come to them; the houses, the yard's
bare ground and the menu's words are as they were. The agent did not see the screen that says how many came back: the
harness counts the run's clock, which stands still there.
Two bots played the whole run on this build. One brought 14 of 20 home through the new village. The other lost all
twenty: in the pass one man was held up in the map's corner, the band stood at the gate in the winter cold for him for
four and a half minutes of the run's clock, went on with no strength left and was cut down by the patrol. A man held
up is now stood up to three tiles nearer where he was sent at a time, not one (`unstick_nudge`, route.lobster).

## D-203 (2026-11-24, Claude): by the morning after, the men are indoors

The eleventh first-time play: "The men stand scattered on the lane like statues with rifles still on their shoulders
... The line 'took down their rifles again' plays over men who never put them away." The morning after is the next
day, so the men are no longer on the lane: they are taken out of the picture behind the dark between the end's words
and the morning, and the village is the women, the animals and the smoke
(`archive/images/2026-11-24/21-the-morning-after-the-men-indoors.png`). The evening's walk up the lane is as it was.
Also checked by playing the end again: when the homecoming's music is over the ending's begins, and the run's clock
goes on after it (the agent's game had stopped there).

## D-204 (2026-11-24, Claude): a right click on "The way on" sends the men to the gate itself

The eleventh first-time play crossed the last place by right clicking the ring at the picture's edge "over and over.
Each click moved the men about a quarter of a screen, then they stood ... It took about 15 clicks to cross the map."
The ring at the edge stands for the gate, as the ring on a find stands for the find (D-190), so a right click on it is
now an order to the gate, the whole way. Played by hand: one click took the band across the last place to the lane.
The view does not follow them; Tab brings it back, as before.

## D-205 (2026-11-24, Claude's stand-in for Dominic's words): a man sees the village's smoke

The eleventh first-time play: "Arrival is abrupt. Control is taken with no word. A line as the lane comes into view
would help." Coming home, when the band is within thirty tiles of the village's end of the map, one man says once:
"Smoke over the trees. Those are our own chimneys." (`home_seen`, data/survival.json). The words are Claude's and are
Dominic's to rewrite.

## D-206 (2026-11-24, Claude): the menu's words on a band of shade

The eleventh first-time play: "'Start' and 'Quit' are small, pale, and drawn over the men; 'Start' sits on top of a
man." The menu's words now stand on the same soft band of shade as the morning after's
(`archive/images/2026-11-24/22-the-title-over-the-village.jpg`, also the README's title picture).

## D-207 (2026-11-24, Claude): three bots play the finished build

After D-202 to D-206, three bots played the whole run (`script:play fast:40`, seeds 1 to 3): 14, 17 and 6 of 20 men
came home, with 5, 5 and 3 animals shot. All three reached the village and its end; none stuck. Seed 1, which lost
every man on the build before (D-202), brought 14 home. The spread (6 to 17) is the patrol's and the winter's doing
and is left as it is.

## D-208 (2026-11-25, Dominic's direction and photograph, Claude's build): the village's houses rebuilt

Dominic, with a photograph: "Village looksnwuote wrong." (`archive/notes/2026-11-25-dominic-the-village-looks-wrong.md`;
the photograph is a watermarked stock picture and is described there, not kept.) He was right: the houses of D-166 and
D-196 were bare grey stone to the eaves with small windows and gabled roofs, and stood apart on lawns. The texts read
for them say only "stone and wood", storeys and slab roofs; the look had been guessed.
From the photograph, the houses now have: a ground storey of rough stone; one or two storeys above it plastered
white, a little out over the stone, with rows of tall windows in dark frames, dark timber belts and corner posts; a
wooden gallery with a plank railing, or a bay of red-brown planks, or both; a low hipped roof of slabs with eaves
nearly a metre wide and dark boards under them; two white chimneys with slab caps (`house` and `hip_roof`,
tools/camp_vox.py). And they stand as the photograph's do: twenty-nine of them, two tiles apart, in three rows either
side of the lane, the rows set off from each other so the roofs stack up behind one another
(`archive/images/2026-11-25/01-the-village-rebuilt-from-dominics-photo.png`; `02` is the new houses still standing
apart). A house is now lit by its own bake as the ruins are: stood close, each one's ground shadow was laid over its
neighbour's roof.
Not from the photograph, still to do or to be told: the ground is flat where the photograph's village climbs a
slope; the walls along the lane are bare stone, without the photograph's wooden fences and little roofs on top; the
yard walls between the houses of D-196 are gone, there being no room for them.

## D-209 (2026-11-25, Claude, from Dominic's photograph): a fence on the lane's wall

The photograph's walls along the lane are low stone with a fence of dark boards on top and a narrow roof of slabs
along the fence. The wall on the houses' side of the lane is now that (`fenced_wall`, tools/camp_vox.py;
`archive/images/2026-11-25/03-the-lanes-wall-with-its-fence.png`). The wall on the near side stays low and bare, so
it does not hide the men on the lane. The homecoming and the end were played again through the new village
(`04-the-end-over-the-new-village.png`).

## D-210 (2026-11-25, Dominic's direction, Claude's build): streets between the houses, and rooms over them

Dominic: "Village is missing streets. In between the houses, normally there'll be streets with maybe the houses
connecting to each other over the top of them." (`archive/notes/2026-11-25-dominic-the-village-is-missing-streets.md`)
D-208's rows of houses stood on grass with nothing between them. Now cobbled streets a tile wide run between the
rows either side of the lane and up from the lane between the houses (two each side), the men can walk them, and at
six places a room is built across a street from one house to the next: the upper storey on beams, plastered, with its
own windows and slab roof (`street_room`, tools/camp_vox.py; frames span0 and span1). Twenty-four houses, where D-208
had twenty-nine: the streets took the room. Picture: `archive/images/2026-11-25/05-streets-between-the-houses.png`.
The room over the street is built from Dominic's words and the houses' own look; no picture or text of one has been
read, so its shape is a guess to be checked. The chimneys' smoke is moved to where the new houses' chimneys are.

## D-211 (2026-11-25, Claude, from the twelfth first-time play): a right click on a hut makes camp in it

The twelfth first-time play (`archive/playtests/2026-11-25-12-first-time-player.md`) right-clicked a shepherds' hut
twice under the flame pointer: "The men walked there and no camp was made", and the second time "The men stood beside
it in the dark for a whole night". `hut_near` gave a hut's place in the list of huts, and three of its five callers
took what it gave for the hut's cell on the map; so the order to a hut was only ever a walk, and no camp was ever made
in a hut, by a click or by the men choosing one for the night on the cold way home. It has been so since the huts went
in (D-131's finds). `hut_near` now gives the cell. Played by hand in the fir woods in winter: the men go to the hut,
the fire is laid inside, "There, it has caught."

## D-212 (2026-11-25, Claude, from the twelfth first-time play): what the game did not say or show

- A man missed by the drag and left standing far off comes too when most of the band is sent on (three quarters of
  them or more, and he idle, awake, not in a camp, more than ten tiles away). The play left one man in the village,
  walked the other nineteen to the way on, and stood there "and nothing happened" till dark.
- When the band stands in the gate out and a man is called on to them, one of them says so: "We are not all here. We
  go on when the last of us has come up." (Claude's stand-in words.)
- "No way up there from here" is not said of ground out past a gate.
- A fresh kill has a ring on it for half a minute, "Right click to butcher": "Carcasses cannot be seen; the second
  was never found."
- Taking from a cache or the honey, a man says what it was ("Food under the stones, put by for the road. Into the
  packs with it."; "Honey, and the wax with it. Into the packs." Claude's stand-ins).
- A house and a room over a street have no ground shadow sprite: drawn clearing the shade off themselves, all that
  was left of each house's shadow was a dark bar out on the meadow, which the play took for "shadows of things that
  are not there". Pictures: `archive/images/2026-11-25/06-shadow-bars-on-the-meadow.png` (the bug) and `07`.

## D-213 (2026-11-25, Claude, from the twelfth first-time play): the evening by the fire runs faster

"Once the fire is lit there is nothing to do for 60-90 seconds of clock ... Five nights is a long time to watch a dark
screen." D-150 runs the night faster once every man sleeps, but they do not sleep till nine. From six in the evening,
with every man at a fire that has caught and no danger, the game now runs at three times its pace till then
(`evening_speed` in data/route.json).

Left from that play, deliberately or for want of time: the first half hour has no threat that bites (it is the
gentle part by design, D-189 made hunger the first cost); the fir woods' tall trunks and long shadows cover much of
the screen; the houses are three models; lines repeat ("Game keeps to the quiet ground", three times).

## D-214 (2026-11-25, Claude): women come down the lane at the homecoming

D-198's women stood still while the men walked in. As the men come up the lane (phase "home") five women now come
down it from the far end to meet them, one after another, each stopping at her own place among them, and they are
still standing on the lane the morning after. They are the village's own figures moved along the lane with a small
step, not walking figures. Seen only in its end state so far (the morning after); the walk itself is unchecked.

## D-215 (2026-11-26, Claude, from the twelfth first-time play): a tall trunk rooted below the picture thins

"In the fir woods the bare trunks and their long stripe shadows cover the whole screen, the men and the icon row. It
is the hardest place to read." A tall fir whose foot is at the picture's lower edge or below it shows only as a dark
bar up the whole picture. It now thins as its foot nears the edge, to a third where the foot is out of sight (D-193
already thins a trunk a man stands behind). The trunks whose feet are in the picture are as they were: the wood is
still a wood of tall trunks. Picture: `archive/images/2026-11-26/01-fir-trunks-rooted-below-the-picture-thinned.png`.

## D-216 (2026-11-29, Dominic's direction, Claude's build): work in hand shows, and shows when it is done

Dominic, playing: "There's just no progress. There's no way of knowing that it's actually working on it or when it's
finished." (`archive/notes/2026-11-29-dominic-no-progress-when-doing-things.md`) Over each place the men are at
work there is now a small pale ring, and an arc goes round it as the work goes on: a stand being gathered (by what
is left of it), a carcass under the knife, a fire being laid (also at a hut, where no fire shows), the drain being
studied. When the work is done the ring closes, widens and is gone, with the sound of a pack set down; taking from a
cache does the same. It is the same pale ring as the way on's, and nothing else is added to the screen.
Picture: `archive/images/2026-11-29/01-the-fire-laid-under-its-ring-then-sleep.png`.

## D-217 (2026-11-29, Dominic's direction, Claude's build): five more of his notes from the same sitting

- "anything pickable like strawberies, need to ensure not hidden by trees": tree crowns (and the tall firs' trunks)
  thin over a stand, a cache or pile, and a carcass within a short walk of the men, as they do over the men.
- "right click to walk, makes a weird noise ... maybe just remove": the men's grunt at an order is gone. It was not
  from the old game; Claude made it on 2026-11-22 (D-155's sounds). He would like them to say things one day.
- "people are on top of it ... not behind it, they're floating over" (dictated, garbled; Claude's reading): pickers
  were all sent to one spot on the near side of a stand, on top of the fruit, because their spots were worked out in
  radians with a cosine that takes degrees. They now stand in a row along its far side. If he meant something else
  (the rings at the men's feet, say), this is not it.
- "I split second, i see them all lie down to sleep. And then they get up and go make the fire, then they lie down
  again": a man does not sleep while his camp's fire is being laid. Seen in the game at ten at night.
- "i picked up strawberries twice, and my pack doesnt show them. just bread": the pack has a row for what was
  gathered and a row for meat, in portions. The game keeps one number for food; what is fresh is taken to be eaten
  first (gathered, then meat, then bread). Seen in the game: "5 portions gathered on the mountain".

## D-218 (2026-11-29, Dominic): the pack's count is food, not bread

"was it previously showing as bread? because fine if generic food thing, just dont call it bread". It was: "Bread for
4 days". The pack's first row now reads "Food for 4 days", and the two lines the men say when it runs low say food.
The opening line still says bread, which is what they set out with. D-217's rows for what was gathered and for meat
stay under it.

## D-219 (2026-11-29, Dominic's direction, Claude's build): the ring over the fire counts the evening and the night

Dominic: "when they make a fire to rest, would be great to see a timer until they start sleeping, and then wake up".
D-216's ring stays over a fire that burns with men at it. From four in the afternoon it goes round once from when
the fire was laid till nine, when they sleep; through the night it goes round once more till five, when they wake,
in the moon's pale blue. Seen in the game in the evening
(`archive/images/2026-11-29/02-the-evening-ring-over-the-fire.png`); the night's ring is not yet seen.

## D-220 (2026-11-29, Dominic): the game goes out as a browser build and a Mac download

Dominic: "whats the best way to distribute? just via the browser build? unclear from the competition how expected to
play", then "mac works for creel always, our main test. Could do mac + browser?"
(`archive/notes/2026-11-29-dominic-how-to-distribute.md`). On itch.io the game is played in the browser, with the
unsigned Mac zip as a download beside it. No Windows or Linux builds. This goes on from D-169 (the unsigned Mac zip) and D-184 (players run
./play.sh): the source and `./play.sh` stay for anyone who wants them. A new workflow,
`.github/workflows/web-build.yml`, builds the browser zip on GitHub on every merge to main as the run's artifact
"Smyana-web", as `macos-build.yml` builds "Smyana-macos". It uses the Lobster fork at 3b1f968c (the commit Creel
names plus the browser's fixes) and Emscripten 7.0.1.

## D-221: no tree is felled; the bridge is mended with what lies about (2026-11-29)

Dominic, playing: "i thought we were getting rid of cutting wood, no real value im seeing", then "unless we can make
acart". Claude's call, two days from the deadline: a cart is new art, and a thing that must follow the men through
fords, ledges and gates, and there is no time to make that safe; so cutting goes. Felling was already only for the
gorge's broken bridge (2026-11-13). Now a right click on the broken bridge sends the chosen men to mend it, with no
wood to cut and carry first; the axe pointer shows over the bridge, not over young trees. The ford is still the other
way. A camp's fire never needed cut wood (two men fetch dead wood).

## D-222: one camp, and every man comes to it (2026-11-29)

Dominic, playing: "making camp, evertyone should be forced to it", "1 camp". The camp order is made where the chosen
men stand, and every living man walks to it, chosen or not. A new camp puts the old one out. The order given again
by men in a camp calls in whoever is not there yet; with all of them there it puts the fire out, as before. (Claude.)

## D-223: about three times as many things to find, and a glint on them (2026-11-29)

Dominic, playing: "there's not enough things in the map too find. testing with AI its easier to find them i guess, but
for a human, easy to miss. ITs not about difficulty, but about boredom". This turns D-134's "fewer, bigger finds"
part of the way back. Claude's numbers: each kind of stand grows 3 to 6 or 5 to 8 a place where it grew 1 to 2 or 2
to 3, each holding about half as much; they may grow two tiles from the trail (four in the shade), nine tiles apart.
Three finds at the side paths' ends, not two. Three to five small caches (3 to 6 portions, now and then wool) lie off
the trail anywhere a man can walk. The men call a stand out from eleven tiles, not eight. A stand not yet touched, a
cache and the honey glint now and then: a small pale star for a second, every three or four seconds. No new kinds of
find: there was no time to make and source them properly.

## D-224: the gate says how many men are in it, and does not hold the band for ever (2026-11-29)

Dominic, playing: "going to next place, does it require all men? unsure if im missing one or not. But i think 5th
map, the one with destroyed bridge, im stuck and cant leave it". The rule stays: every living man in the far edge.
Claude could not reproduce his stall, so three changes for the likely causes. The way-on mark reads "17 of 20 men
here" while some are in the gate and not all. A fire left burning elsewhere no longer holds the gate shut through the
evening and night, and no longer stops the men left behind being called on; only men at a camp's fire do. And with
three in four of the band a minute in the gate, they go on, and the rest come with them.

## D-225: small things asked for in play (2026-11-29)

Dominic, playing. "clicking away from pack should close it": a left click off the open pack closes it and does
nothing else. "clicking on 'the men' icon, should select them all for free, not just look at them": it does.
"'esc' doesnt open menu to quit the game": Escape closes the pack if it is open, else it pauses, and the pause has
two words to click, Resume and Quit (Resume only in the browser). Escape no longer lets the chosen men go. (Claude.)

## D-226: the music is decoded ahead of its first sound (2026-11-29)

Dominic, playing: "please do a general perf review, i was getting some lag spikes sometimes - maybe you testing while
i was. Or weather, time, tree etc changes". (Claude's tests run in the cloud, not on his machine.) What Claude found
by reading: Lobster's `play_music` reads a track's file and decodes all of it before its first sound, a fifth of a
second and more with the picture stopped, and the score begins a new track whenever the light or the season turns, a
fire is lit at night or a danger begins; the forest's beds (rain, wind, the stream) were read the same way at their
first sound. Now they are decoded where the picture is stopped anyway: the dangers, the strokes, the death, the
fire's song, the menu's and the beds at the start, and each season's calm tracks behind the letter into a place, with
the next season's. Not measured on his machine: no sound device here. A `perf` argument logs every frame slower than
40 ms and which part of it was slow, for hunting the rest.

## D-227: played with a finger: a tap is the order (2026-11-29)

Dominic, on his phone with the browser build: "Seems were extremely close to mobile support since browser their works
almost perfectly. Some artifacts on ground textures. Only real issue though is controls. What's best option?"
Claude's answer, which he was told and which is built: on a phone or a tablet every man stays chosen and a tap is
the order a right click gives (walk, gather, shoot, camp in a hut, mend); a finger dragged moves the view; two
fingers pinch to zoom; the signs are tapped. No new buttons on the picture. The page (`tools/web/shell.html`) sees a
touch screen and starts the game with `touch` (`?touch` and `?mouse` force it either way); the pinch is turned into
the wheel there. The words on the screen say "Tap" where they said "Right click". Not built: choosing only some of
the men with a finger. (A pause was added the same night: two faint bars in the top left corner, and any tap goes on.) The desktop is unchanged.
The dotted ground: Claude's guess is the dither's table, an array made inside the shader and read by a worked-out
index, which phone graphics chips' compilers are known to get wrong; the game now gives Creel's terrain shaders the
same sixteen numbers worked out by sums (`terrain_shaders` in `src/smyana/cliff.lobster`). Not seen on a phone yet.

## D-228: a mark where each group of men is heading (2026-12-01)

Dominic, 2026-11-30: "Need a simple marker for where people are heading to - one for a group. If I select 4 people
and send somewhere else I see one for them." Every order leaves a small ring and a staff with a pennant where it
pointed, one for the men of that order. A man sent elsewhere leaves his old group's mark; a mark goes when its men
have stopped or are gone, and on leaving a place. It is drawn with the rings under the men, so a crown can cover it.
Built by Claude. Picture: `archive/images/2026-12-01/01-group-heading-marks.png`.

## D-229: the dotted ground on phones was 16-bit whole numbers, not the dither (2026-12-01)

Dominic, 2026-11-30, after D-227's guess: "we still have the texture issue". Claude looked at his picture again: the
dots stand one to every 5 art px, which is the cell of a ground stone in Creel's terrain shader, not the dither's 4
(and the terrain's ground does not use the dither at all, only the cliffs do). The shader scatters stones and tufts
by a whole-number hash (`hs`) that needs 32 bits; a pixel shader's whole numbers are only promised 16 on a phone's
chip unless it asks for more, and Lobster's shader head asks for full-width fractions only. With 16 bits every cell's
number comes out near 0, so every cell gets a stone. The game now adds `precision highp int;` to the terrain shaders
it gives Creel (`terrain_shaders`, `src/smyana/cliff.lobster`). Still not seen on a phone: there is no phone chip
here, only the reasoning. D-227's change to the dither stays, harmless. This belongs in Creel after the jam.

## D-230: out on itch.io by a pushed tag (2026-12-01)

Dominic, 2026-11-30: "We should setup this https://itch.io/docs/butler/. Looks great. We need ci, where we manually
push a tag and it goes out". `.github/workflows/itch-release.yml`: a pushed tag `v*` builds the browser version and
the macOS download from that commit (the two build workflows, now callable) and pushes them with butler, the browser
zip on the channel `html5` and the Mac zip on `mac`, the tag as the version. It needs a secret `BUTLER_API_KEY` and a
variable `ITCH_GAME` (user/game) in the repository's settings, which only Dominic can set. Written by Claude; not run
yet, there being no key.

## D-231: a carcass is spent once it has been cut and left (2026-12-01)

Dominic, 2026-12-01: "after butchering a dear, it still shows the dagger icon over it, so looks like i can do more
with it". There was more on it: each man takes what his pack has room for, and what was left stayed for men with
room. But nothing said so, and a second order to men with full packs did nothing, so the knife was a false promise.
Now a carcass that has been cut, with nobody at it or on his way to it, is gone, with whatever was left on it. All
the chosen men go to a carcass on one order, so little is lost. Claude's reading of his note, built by Claude.

## D-232: the men kneel at their work (2026-12-01)

Dominic, 2026-12-01: "Lets get a quick animation in also, nothing complex - maybe just kneeling, that we use for all
the interactions that make sense?" One more baked pose for every man (`POSE_KNEEL`, `vx_kneeling` in
`src/smyana/men_view.lobster`): what is below the knee laid back along the ground, the rest let down onto it, bent a
little forward. A pose, not a movement. A man is drawn in it while he stands still at a carcass he is butchering, a
stand he is picking, the bridge or the slide he is working on, or the Romans' drain (`at_work`). His shadow is still
the standing one. The men's sheets in `baked/` are baked again. Built by Claude. Picture:
`archive/images/2026-12-01/02-a-man-kneels-at-a-stand.png`.

## D-233: the wheel in the browser is made whole steps (2026-12-01)

Dominic, 2026-12-01, in the browser: "If you zoom out too far, it seems to be stuck there." The intro was not the
cause. SDL turns a wheel event into deltaY / 100 steps, Lobster keeps only the whole part, and in the browser build it
counts a part that rounds to nothing as a step out (`y > 0 ? 1 : -1` in `sdlsystem.cpp`). A Mac trackpad sends many
small events for one scroll, a pinch or a sideways swipe, so each of them zoomed out, whichever way the fingers went,
and the view stayed at its farthest. Now `tools/web/shell.html` catches the page's wheel events before SDL does and
passes on whole steps only: the first event of a turn or a swipe is a step at once, each further 100 px of it another
(a pinch, which comes as the wheel with Ctrl held, counts ten times over), and a sideways swipe is no zoom at all. The
game and the Mac build are unchanged. Lobster's own rounding is for the fork after the jam. Found and built by Claude.

## D-234: the view goes with the men given the order (2026-12-01)

Dominic, 2026-12-01: "Every time I right click, they get sent the whole camera's in back over to everyone else." The
view that goes with the men (D-176) kept the middle of the whole band in its middle part, so an order to four men by a
deer pulled it back to the other sixteen. Now it goes with the men given the last order (`cam_group`, `group_centre`
in `src/smyana.lobster`); when they are already in the middle part of the screen it does not move at all. Tab is still
the whole band. On a phone every man stays chosen, so nothing changes there. Built by Claude.

## D-236: the water's ripples follow the river (2026-12-02)

**Decided by:** Dominic ("Water must follow river... down to the bottom of the screen, and off to the left"), made by
Claude.

Each stream flows from the end where it meets the map's edge highest and furthest right on the screen, down its course.
The ripples are carried along that flow. A game that builds its own ground-under-props texture keeps the flow in its B
and A channels. On `next`, for the films; the voting build is unchanged.

## D-237: the films show no killing (2026-12-02)

**Decided by:** Dominic ("shooting wolves feels a bit cruel", "prefer fighting ottomans, show no death").

The YouTube films show no wolves shot and no one dying. Fights are with the Ottomans, both sides firing. The filming
mode's `spare:1` sets Creel's `combat_spare`, so no hit kills a person (animals are unchanged, so hunting is as in the
game). The camera never follows the men: it holds still or drifts slowly.

## D-238: resting is a clear yes or no, and men away from the fire go on (2026-12-24)

**Decided by:** Dominic ("its not a clear boolean. And if people are away from fire place, should be fine to keep
exploring while others rest"), made by Claude. Issue #144.

The night ran fast (D-150) only once every man in the place slept, and the evening (D-213) only once every man sat at a
lit fire, and nothing said whether it was happening. Now only the men at a camp count: once those are asleep, or from
six in the evening all sit still at a fire that has caught, the world runs faster, and men sent away from the camps go
on exploring at that pace. It stops while there is danger (also at night, which it didn't before), so a man out
exploring never meets wolves at four times the pace. While it runs, the top left corner shows two faint marks running
on and the word "Resting", fading in and out with it, so a click that gets a man at the fire up is seen to stop it.
`rest_speed()` and `draw_resting()` in `src/smyana.lobster`. On `next`; the voting build is unchanged.

## D-239: three of the men's names (2026-12-24)

**Decided by:** Dominic (issue #142: "Add please "Веселин", "Любен" and "Благой" !!!"), made by Claude.

The band is still twenty, so the three new names take the place of the last three placeholders (D-024): Marin, Spas
and Boris become Veselin, Lyuben and Blagoy in `data/men.json`. On `next`.

## D-240: the browser build draws once for each frame the screen shows, and asks the browser less (2026-12-24)

**Decided by:** Claude, on a report Dominic passed on: slow in Firefox on Windows 11, and the camera moved oddly (#143).

Two changes, both a guess at the cause until someone plays it in Firefox on Windows:

1. Lobster handed each frame back to the browser with `emscripten_sleep(0)`, a timer, so frames came at their own
   pace: some drawn and never shown, the rest shown unevenly, which reads as a juddering view and costs a slow GPU work
   for nothing. The Lobster fork now waits for the browser's next paint (`requestAnimationFrame`).
2. The build no longer uses `-sFULL_ES3`. Lobster draws everything from buffers, and that flag's stand-in for drawing
   from memory asked the browser for the bound index buffer at every vertex array bound: about 870 questions a frame
   in the game's menu, measured in Chromium. Without it there are none and the picture is the same.

Still to look at if it's slow: the game makes about 800 small buffer uploads and 1000 draws a frame, which a browser
pays for more than a Mac does.
