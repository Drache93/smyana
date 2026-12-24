// ------------------------------------------------------------------ the run: one map per place (issue #4, D-020)
// The run is a route of legs (data/route.json), each a visit to a place, and a place is one map. Only one place is
// loaded at a time: when the men walk off an edge the world is emptied (gen/reset.lobster) and the next place set up,
// and the men walk in from the matching edge. What comes with them is kept here between the two: who is alive, each
// man's health and load, and the clock. What stays behind is kept too, per place, so the way home finds the stumps
// and the worn trails the way out left.
// Sim side only (no window): the game draws from it, run_check.lobster plays it headless.

class Man:
    name:string
    look:int  // which of the looks in men.json
    hp:int
    carry:int = 0  // his load: how much, and of what ("" nothing)
    carry_kind:string = ""
    uid:int = 0  // his unit in the place that's loaded (ids start again in every place)
    alive:bool = true
    wounded:bool = false  // a ball has hit him (smyana/threats.lobster): he walks slowly
    fed:int = 100000      // his needs (smyana/survival.lobster, #65), thousandths of a point: 100000 fine, 0 spent
    warm:int = 100000
    rested:int = 100000
    food:int = 0         // portions of food in his pack, one a day
    wares:[int] = []     // the goods in his pack to take home, each a kind of them (WARES: herbs, wax, hides, wool)
    fell_in:string = ""  // the place he died in (the tally: smyana/knowledge.lobster)
    hurt_uh:int = 0      // health owed to cold and hunger, and back to sleep, in millionths of a point
    heal_uh:int = 0

// The kinds of goods the men take home (data/survival.json "wares", docs/gathering.md), an index each in a pack's
// wares.
let WARES = [ "herbs", "wax", "hides", "wool" ]
let WARE_HERBS = 0
let WARE_WAX = 1
let WARE_HIDES = 2
let WARE_WOOL = 3

// What a place keeps while the men are away (per map id).
class PlaceMemory:
    terrain:[int]  // every cell's terrain: a felled tree is a stump
    amount:[int]   // what's left of each tree being cut
    wear:[int]     // the trails worn by walking
    visits:int
    bridges:[int]  // each bridge of the map: standing (1) or down

var route = jobj()
var men_data = jobj()
var men = []::Man
var leg_id = ""
var arrived_by = ""      // the edge the men came in by
var run_ticks = 0        // the clock: sim ticks since the run began, the walks between places included
var gate_wait = 0        // looks running with most of the band in a gate out and not all of it
var gates_armed = false  // the men have walked clear of the edge they came in by: a gate can take them out again
var gate_names = []::string
var gate_rects = []::[int]  // tiles: x0, y0, x1, y1
var last_load_s = 0.0       // how long the last place took to set up, seconds
var with_mark = false       // a second side, a mark to fire at, in every place (the range: src/smyana/guns.lobster)
var with_patrol = false     // a second side with the patrol's unit in every place (the fight: bench, smyana/threats.lobster)
var with_wolves = false     // and with the wolf (the wolves: bench)
var with_bear = false       // and with the bear (the bear: bench)
let place_memory = dictionary<string, PlaceMemory>(17)

def route_load():
    route = lib_data("route.json")
    men_data = lib_data("men.json")
    threats_load()
    hunting_load()
    survival_load()

def leg_of(id:string) -> JV: return at(at(route, "legs"), id)
def leg_now() -> JV: return leg_of(leg_id)
def place_now() -> string: return gstr(leg_now(), "place", "")
def run_over() -> bool: return gbool(leg_now(), "end", false)

// ---- the season clock (issue #10, D-062)
// The year is counted in thousandths of a season: 0 is high summer, 1000 full autumn, 2000 midwinter, 3000 spring. The
// run goes from late summer to spring. The clock moves while the men are in a place (route.json's "season":
// ticks_per_milli), between the two ends that leg gives it ("year": the walk in brings it at least to the first, and
// it does not pass the second while they stay), so the season turns while you watch and still keeps to the journey.
// Everything the season drives reads it from here: the leaves (leaf_stage_at), the ground, the light, the length of
// the day, the cover the wood gives (#9).
let SEASONS = [ "summer", "autumn", "winter", "spring" ]
var year_m = 0
var wood_force = ""  // (for a look at a place with another wood's trees: the game's wood: option)

// Which trees stand in this place: its map's "wood", or the look's.
def place_wood() -> string: return if wood_force != "": wood_force else: gstr(su_map, "wood", "beech")

var season_force = ""  // (for a look at a place in another season: the game's season: option)
var year_force = -1    // (and at a point of the year between seasons: the game's year: option)

// A leg that names its season ("season", for a look) stands still at that season's height: -1 if this leg runs on
// the clock. "leaf_fall" on an autumn leg: its leaves have mostly fallen.
def year_fixed() -> int:
    if year_force >= 0: return year_force
    let name = if season_force != "": season_force else: gstr(leg_now(), "season", "")
    let k = find(SEASONS) n: n == name
    return if k < 0: -1 else: k * 1000

// The year here: higher ground runs ahead of the valley as the cold comes on (the leg's "altitude", in the year's
// thousandths) and behind it in spring, turning from the one to the other through the winter.
// Whether this leg stands still in its season (a look), off the clock.
def year_still() -> bool: return year_fixed() >= 0 and year_force < 0

def year_here() -> int:
    let fixed = year_fixed()
    if fixed >= 0: return fixed
    let alt = gint(leg_now(), "altitude", 0)
    return year_m + alt * clamp(2000 - year_m, -500, 500) / 500

def season_now() -> string: return SEASONS[((year_here() + 500) / 1000) % 4]

// Which leaves a tree wears when the year stands at y for it: summer's, autumn's, "late" (autumn's colours, most of
// the leaves down, the boughs showing), winter's bare wood, spring's.
def stage_of(y:int) -> string:
    let v = y % 4000
    return if v < 700: "summer" elif v < 1350: "autumn" elif v < 1750: "late" elif v < 2650: "winter" elif v < 3500: "spring" else: "summer"

// No two trees turn on the same day: each is up to this far ahead of the year or behind it (by its cell).
let TURN_SPREAD = 200
def turn_offset(cell:int) -> int: return if year_still(): 0 else: ((cell * 2654435761) >> 9) % (TURN_SPREAD * 2 + 1) - TURN_SPREAD

// The leaves of the tree (or the undergrowth) standing on this cell, now.
def leaf_stage_at(cell:int) -> string:
    if year_still(): return leaf_stage()
    return stage_of(year_here() + turn_offset(cell) + 4000)

// The place's leaves taken together (a leg that stands still in autumn with "leaf_fall" wears "late").
def leaf_stage() -> string:
    if year_still(): return if season_now() == "autumn" and gint(leg_now(), "leaf_fall", 0) > 0: "late" else: season_now()
    return stage_of(year_here())

// Every stage of leaf this leg can show while the men are in it (so the view has their pictures ready).
def leg_stages() -> [string]:
    if year_still(): return [ leaf_stage() ]
    let span = glist(leg_now(), "year")
    let alt = abs(gint(leg_now(), "altitude", 0))
    let lo = (if year_force >= 0: year_force elif span.length: as_int(span[0]) else: year_m) - TURN_SPREAD - alt
    let hi = (if year_force >= 0: year_force elif span.length > 1: as_int(span[1]) else: year_m) + TURN_SPREAD + alt
    let out = []::string
    for([ 0, 700, 1350, 1750, 2650, 3500 ]) begins, k:
        let ends = [ 700, 1350, 1750, 2650, 3500, 4000 ][k]
        if max(lo, 0) < ends and hi >= begins:
            let st = stage_of(begins)
            let seen = find(out) o: o == st
            if seen < 0: out.push(st)
    return out

// How much of their leaves the broadleaves still wear, 0 (bare) to 100: the canopy's part of the cover a wood gives
// (#9), and how thick the year's leaves lie on the ground is its other face.
def leaf_cover_of(stage:string) -> int: return if stage == "summer": 100 elif stage == "autumn": 85 elif stage == "late": 45 elif stage == "spring": 70 else: 0

// How far (0 .. 1000) the year's leaves have come down onto the ground: none in summer, all of them by late autumn,
// lying under the snow, gone with it in spring.
def leaves_down() -> int:
    let y = year_here() % 4000
    if year_still(): return if y == 1000 or y == 2000: 1000 else: 0
    return if y < 700: 0 elif y < 1300: (y - 700) * 1000 / 600 elif y < 2500: 1000 elif y < 2900: (2900 - y) * 1000 / 400 else: 0

// How much snow lies (0 .. 1000): it comes after the leaves are down, and goes in spring.
def snow_lying() -> int:
    let y = year_here() % 4000
    return if y < 1700: 0 elif y < 2000: (y - 1700) * 1000 / 300 elif y < 2500: 1000 elif y < 2900: (2900 - y) * 1000 / 400 else: 0

// How deep in winter the year is (0 high summer .. 1000 midwinter): the days shorten by it.
def winter_depth() -> int:
    let y = year_here() % 4000
    return if y < 2000: y / 2 else: (4000 - y) / 2

// Men sent somewhere (every order of ours to walk goes through here). Creel walks men who are sent together as a
// block, and a block told to go within five tiles of where it was last told is taken as "the same again" and the
// order is dropped, even when the block has long arrived and stands there. In Creel's own game that spares a
// re-shuffle; here five tiles is most of the screen, and it is why men answered and stood still till Halt (the third
// and fourth agent playtests, 2026-11-22 and 23; D-151). So a man leaves his block before the order, unless he is
// walking and it is to nearly the same spot.
def send_men(ids:[int], x:int, y:int):
    for(ids) id:
        let i = index_of(id)
        if i >= 0 and u_block[i] > 0:
            let b = u_block[i] - 1
            if u_moving[i] == 0 or fb_state[b] == BLOCK_THERE or dist2(fb_gx[b], fb_gy[b], x, y) > TILE * TILE * 2: u_block[i] = 0
    issue_cmd(0, CMD_MOVE, ids, x, y, 0, 0)

def ticks_per_hour() -> int: return gint(route, "day_minutes", 8) * 60 * TICK_HZ / 24

// ---- the clock of the day (issue #13)
// Counted in millionths of an hour since the run began, so it can run at two speeds: by day at day_minutes a day, and
// through the night faster (route.json's "night": its hours and its speed in hundredths), so a night is about a
// minute of waiting by the fire and not three.
var clock_uh = 0
var hour_force = -1.0  // (for a look at a place at another hour: the game's hour: option)

def hour_now() -> float:
    if hour_force >= 0.0: return hour_force
    let h = float(gint(route, "start_hour", 7)) + float(clock_uh) / 1000000.0
    return h - floor(h / 24.0) * 24.0

def is_night() -> bool:
    let n = gobj(route, "night")
    let falls = gint(n, "from", 21)
    let ends = gint(n, "to", 5)
    let h = if hour_force >= 0.0: int(hour_force) else: (gint(route, "start_hour", 7) + clock_uh / 1000000) % 24
    return if falls > ends: h >= falls or h < ends else: h >= falls and h < ends

// The men at the camps are all asleep, and there is one: the night has nothing in it to watch, and the game runs it
// faster (D-150; the game's main loop). A man away from every camp doesn't hold it up: he can go on exploring while
// the others sleep (Dominic, 2026-12-24, #144).
def all_asleep() -> bool:
    var n = 0
    for(men) m:
        let i = index_of(m.uid)
        if m.alive and i >= 0 and camp_of(i) >= 0:
            if not is_asleep(m.uid): return false
            n++
    return n > 0

def clock_tick():
    clock_uh += 1000000 / ticks_per_hour() * (if is_night(): gint(gobj(route, "night"), "speed", 100) else: 100) / 100
    // (the season: one thousandth every so many ticks, up to where this leg lets it go)
    let span = glist(leg_now(), "year")
    if span.length > 1 and year_m < as_int(span[1]) and run_ticks % max(1, gint(gobj(route, "season"), "ticks_per_milli", 28)) == 0: year_m++

// ---- wading a ford (issue #20, D-065)
// How high the water stands in the streams, 0 (low) to 1000: up with the thaw as the snow goes, and in a spell of
// rain.
def high_water() -> int:
    let y = year_here() % 4000
    let thaw = if y >= 2500 and y < 2900: 1000 - abs(y - 2700) * 5 else: 0
    let kind, hard = weather_now()
    return max(thaw, if kind == "rain": hard else: 0)

// How fast a man wades, in hundredths of his pace on dry ground (route.json's "ford"): slower with a load on his
// back, and slower still the higher the water stands. So a ford is quick for men walking light in a dry autumn, and
// a long cold crossing for loaded men in the thaw: the mended bridge is worth its wood on the way home.
def wade_pace(loaded:bool) -> int:
    let f = gobj(route, "ford")
    return max(10, gint(f, if loaded: "loaded" else: "wade", 60) - gint(f, "high_water", 20) * high_water() / 1000)

// How cold the water is to a man who wades it, 0 (a summer stream) to 100 (snowmelt): for the men's warmth (#65).
def ford_cold() -> int: return clamp(winter_depth() / 8 + high_water() / 40, 0, 100)

// ---- cover (issue #9, D-064)
// What grows on a cell is worked out from the cell's number, here in the sim, and the view draws the same thing.
def cell_hash(c:int) -> int: return ((c * 2654435761) >> 7) & 0xFFFF

// The pick of which old tree stands on cell c (old_species): its kind by a smooth field over the wood, so the trees of
// a kind stand together in stands and families (a clump of fir among the beeches, an oak wood's hornbeams in a patch)
// as they grow, not one of each by turns (docs/woods.md, D-102); which of its models by the cell's own hash.
def species_pick(c:int) -> int:
    let h = cell_hash(c) / 7
    let f = woods_field(c % W, c / W, 5.0, 4111) * 0.85 + float(cell_hash(c + 77) % 100) / 100.0 * 0.15
    let r = clamp(int(f * 9.0) - 1, 0, 7)  // (the field is rarely at its ends: stretched to reach every kind)
    // (its model: 0 and 2 an old tree, 1 a giant of the old forest, one in six, Dominic 2026-11-13: "some really
    // big/thick ones")
    return [ 0, 2, 0, 2, 0, 1 ][h % 6] + 3 * r + 24 * ((h / 24) % 2)

// Which old tree stands in a wood of this kind (the map's "wood": beech, conifer or deep, the high dark woods where
// the trunks run up out of sight).
def old_species(wood:string, pick:int) -> string:
    let r = (pick / 3) % 8
    // (a pine among the beeches is a Scots pine or a black pine, half and half; the conifer woods mix spruce, silver
    // fir, Scots and black pine; in the deep woods a fir stands among the spruces' tall trunks now and then)
    let other = (pick / 24) % 2 == 1
    // (the beech woods of the western Rhodopes are mixed with silver fir and spruce, D-102)
    var sp = if r < 4: "beech" elif r < 5: "oak" elif r < 6: "hornbeam" elif r < 7: (if other: "fir" else: "spruce") elif other: "bpine" else: "pine"
    if wood == "deep": sp = if r < 6: "tall" elif r < 7: (if other: "fir" else: "spruce") else: "beech"
    if wood == "conifer": sp = if r < 3: "spruce" elif r < 5: "fir" elif r < 6: "pine" elif r < 7: "bpine" else: "beech"
    // (#48, D-077: the village edge's oaks and hornbeams, a beech standing in for the lime and the wild pear; the high
    // woods of the pass and the ridge, Scots pine and spruce with a black pine or a fir now and then)
    if wood == "oak": sp = if r < 4: "oak" elif r < 6: "hornbeam" elif r < 7: "beech" else: "oak"
    if wood == "high": sp = if r < 3: "pine" elif r < 6: "spruce" elif r < 7: "bpine" else: "fir"
    // (the ridge's valley is a spruce wood, as its mock-up has it: "spruce": 1 in the map, D-084)
    if wood == "high" and gint(su_map, "spruce", 0) == 1: sp = if r < 6: "spruce" else: "fir"
    return sp

// Whether this kind of wood is broadleaved (its ground is the beeches' leaf litter, its young trees lose their leaves).
def broadleaved(wood:string) -> bool: return wood == "beech" or wood == "oak"

def leafy(sp:string) -> bool: return sp == "beech" or sp == "oak" or sp == "hornbeam"

// Rock or a drop within two tiles: the dry, stony ground pines take to.
def rocky_at(c:int) -> bool:
    let rock = str_index(tr_names, "rock")
    for(5) dy:
        for(5) dx:
            let x = c % W + dx - 2
            let y = c / W + dy - 2
            if x >= 0 and y >= 0 and x < W and y < H:
                let n = y * W + x
                if terrain[n] == rock or level[n] != level[c]: return true
    return false

// The old tree on this cell. Evergreens by the Rhodopes' rules (Dominic asked, 2026-11-12, D-108): the low broadleaf
// woods have no fir or spruce ("firs": 0 in a map: the gorge and the ruins), and their few pines stand on rock; in the
// beech-fir belt the firs and spruces stand in groups among the beeches, and the pines only on rock and crags. A place
// can say it has no pines at all ("pines": 0).
def old_tree_at(c:int) -> string:
    let wood = place_wood()
    let pick = species_pick(c)
    let sp = old_species(wood, pick)
    let broad = if (pick / 3) % 3 == 0: "oak" elif (pick / 3) % 3 == 1: "hornbeam" else: "beech"
    if sp == "pine" or sp == "bpine":
        if gint(su_map, "pines", 1) == 0: return "beech"
        if broadleaved(wood) and not rocky_at(c): return broad
    if (sp == "fir" or sp == "spruce") and gint(su_map, "firs", 1) == 0: return broad
    return sp

// How many old trees stand within two tiles (0 in the open to 25 deep in the wood).
def shade_at(c:int) -> int:
    let old = str_index(tr_names, "tree")
    var n = 0
    for(5) dy:
        for(5) dx:
            let x = c % W + dx - 2
            let y = c / W + dy - 2
            if x >= 0 and y >= 0 and x < W and y < H and terrain[y * W + x] == old: n++
    return n

// Bracken grows in the light, a sea of it over clearings and the wood's edges in drifts a few tiles across, and
// little between them (docs/woods.md: never deep in the shade, where the male fern grows instead).
def bracken_drift(c:int) -> bool: return woods_field(c % W, c / W, 4.0, 4447) > 0.58
def bracken_at(c:int) -> bool:
    if cell_hash(c + 40507) % 100 >= (if bracken_drift(c): 80 else: 4): return false
    return shade_at(c) < 6

// How well a man standing on this cell is hidden, 0 (in plain sight) to 100 (route.json's "cover" has the numbers).
// The canopy is most of it: each old tree within two tiles gives some, a broadleaf by the leaves it still wears
// (leaf_cover_of, so it thins as the leaves fall and is gone in winter), a fir or a pine all year. A young tree beside
// him gives a little, and bracken on his own tile some more, which lasts longer into the year than the leaves and
// stands dead through the winter at half. A felled tree is a stump on the map, which the place remembers, so its
// cover is gone on the way home too.
def cover_at(c:int) -> int:
    let cv = gobj(route, "cover")
    let old = str_index(tr_names, "tree")
    let young = str_index(tr_names, "young_tree")
    let x = c % W
    let y = c / W
    var canopy = 0
    var low = 0
    for(5) j: for(5) i:
        let u = x + i - 2
        let v = y + j - 2
        if u >= 0 and v >= 0 and u < W and v < H:
            let n = v * W + u
            let near = max(abs(i - 2), abs(j - 2)) <= 1
            if terrain[n] == old:
                let sp = old_tree_at(n)
                let leaves = if leafy(sp): leaf_cover_of(leaf_stage_at(n)) elif sp == "tall": gint(cv, "tall", 70) else: 100
                canopy += gint(cv, if near: "tree_near" else: "tree_far", 10) * leaves / 100
            elif terrain[n] == young and near:
                low += gint(cv, "young", 8) * (if broadleaved(place_wood()): leaf_cover_of(leaf_stage_at(n)) else: 100) / 100
    if terrain[c] == str_index(tr_names, "grass") and bracken_at(c):
        let stage = leaf_stage_at(c)
        low += gint(cv, "bracken", 20) * (if stage == "winter": 50 elif stage == "spring": 80 else: 100) / 100
    return min(100, min(gint(cv, "canopy_most", 75), canopy) + low)

// How far anything sees just now, in hundredths of how far it sees on a clear day: less at night, in mist, in rain
// and in falling snow.
def sight_pct() -> int:
    let cv = gobj(route, "cover")
    let kind, hard = weather_now()
    let dim = if kind == "clear": 0 else: gint(cv, kind, 0) * hard / 1000
    return (100 - dim) * (if is_night(): 100 - gint(cv, "night", 40) else: 100) / 100

// Whether a watcher at (fx, fy) who sees `range` on a clear day in the open (sim units, as u_x) spots a man on
// cell c: the man's cover takes off up to cover.hides hundredths of the range, and the hour and the weather more.
// For the spotting checks of wolves, the bear and the patrol (#60 to #62).
def spots(fx:int, fy:int, c:int, range:int) -> bool:
    let reach = range * sight_pct() / 100 * (100 - cover_at(c) * gint(gobj(route, "cover"), "hides", 70) / 100) / 100
    let dx = (c % W) * TILE + TILE / 2 - fx
    let dy = (c / W) * TILE + TILE / 2 - fy
    return dx * dx + dy * dy <= reach * reach

// ---- the weather (issue #15, D-063)
// It comes in spells (route.json's "weather": spell_hours on the clock each): a spell is clear, or mist, rain or snow
// by the season's chances, counted from the spell's number so two runs get the same sky. Rain that would fall where
// snow lies falls as snow. A spell comes on and goes off over its first and last quarter. A leg can name its own
// ("weather": "rain"), and a leg that stands still in its season (a look) is clear unless it does. The first spell of
// the run is always clear.
var weather_force = ""  // (for a look at a place in a weather: the game's weather: option)

def weather_hash(n:int) -> int: return ((n * 2654435761 + 40503) >> 7) & 0xFFFF

// The weather now and how hard (0 .. 1000).
def weather_now() -> string, int:
    let own = if weather_force != "": weather_force else: gstr(leg_now(), "weather", "")
    if own != "": return own, 1000
    if year_fixed() >= 0: return "clear", 0
    let w = gobj(route, "weather")
    let span = max(1, gint(w, "spell_hours", 3)) * 1000
    let mh = clock_uh / 1000         // (thousandths of an hour since the run began)
    if mh < span: return "clear", 0  // (the men leave on a clear morning)
    let h = weather_hash(mh / span)
    let chances = gobj(gobj(w, "chances"), season_now())
    var roll = h % 100
    var kind = "clear"
    for([ "mist", "rain", "snow" ]) k:
        let c = gint(chances, k, 0)
        if kind == "clear" and roll >= 0 and roll < c: kind = k
        roll -= c
    if kind == "rain" and snow_lying() > 300: kind = "snow"
    if kind == "snow" and snow_lying() == 0 and year_here() % 4000 < 1600: kind = "rain"
    if kind == "clear": return kind, 0
    let p = mh % span * 1000 / span
    let peak = 500 + (h / 100) % 501
    return kind, peak * min(250, min(p, 1000 - p)) / 250

// The wind (0 .. 1000): a little always, more in rain and snow.
def wind_now() -> int:
    let kind, hard = weather_now()
    let base = 100 + weather_hash(clock_uh / 1000000 / 2 + 77) % 250
    return if kind == "rain" or kind == "snow": min(1000, base + hard / 2) else: base

// How fast the men walk in this weather, in hundredths (#15: "snow slows the men"): lying snow takes off up to
// route.json's weather.snow_slow, and snow coming down hard a little more.
def weather_pace() -> int:
    let w = gobj(route, "weather")
    let kind, hard = weather_now()
    return 100 - gint(w, "snow_slow", 25) * snow_lying() / 1000 - (if kind == "snow": gint(w, "snowfall_slow", 10) * hard / 1000 else: 0)

def men_alive() -> int:
    var n = 0
    for(men) m: if m.alive: n++
    return n

def man_of(uid:int) -> Man?:
    for(men) m: if m.alive and m.uid == uid: return m
    return nil

// The run from its start: twenty men at the first place's edge.
def run_begin():
    let unit = at(men_data, "unit")
    let names = gstrs(men_data, "names")
    let looks = gstrs(men_data, "looks")
    men = map(gint(men_data, "count", 20)) n: Man { names[n % names.length], n % looks.length, as_int(at(unit, "hp")) }
    run_ticks = 0
    clock_uh = 0
    year_m = gint(gobj(route, "season"), "start", 0)
    place_memory.clear()
    survival_begin()
    forage_begin()
    hunt_begin()
    packs_begin()
    finds_begin()
    knowledge_begin()
    trail_begin()
    enter_leg(gstr(route, "start", ""), gstr(route, "start_edge", "west"))

// Why this place is over the size budget ("" if it isn't): checked when it's loaded.
def over_budget() -> string:
    let b = gobj(route, "budget")
    let old = str_index(tr_names, "tree")
    var olds = 0
    for(terrain) t: if t == old: olds++
    let mw = gint(b, "width", W)
    let mh = gint(b, "height", H)
    let mo = gint(b, "old_trees", olds)
    if W > mw: return "{place_now()} is {W} tiles across, the budget is {mw}"
    if H > mh: return "{place_now()} is {H} tiles down, the budget is {mh}"
    if olds > mo: return "{place_now()} has {olds} old trees, the budget is {mo}"
    return ""

// Empties the world and sets up this leg's place, as the men left it if they've been, and walks them in by `edge`.
def enter_leg(id:string, edge:string):
    let t0 = seconds_elapsed()
    leg_id = id
    arrived_by = edge
    gates_armed = false
    gate_names = []
    gate_rects = []
    reset_world()
    threats_clear()
    survival_enter()
    forage_enter(place_now())
    packs_enter(place_now())
    knowledge_enter()
    if run_over(): return
    // (the walk here brought the season on at least to where this leg begins)
    let span = glist(leg_now(), "year")
    if span.length: year_m = max(year_m, as_int(span[0]))
    let unit = shallow_copy(at(men_data, "unit"))
    set(unit, "line", jarr([ shallow_copy(unit) ]))
    let side = jobj()
    set(side, "units", jarr([ unit ]))
    let sides = [ side ]
    // (a second side: the mark on the range, and the patrol where this leg has one, or on the fight: bench)
    let theirs = []::JV
    if with_mark: theirs.push(shallow_copy(at(lib_data("guns.json"), "mark")))
    // (the patrol may be met anywhere, on foot or riding, docs/threats.md: their horses too)
    if with_patrol or has(leg_now(), "patrol") or not gbool(leg_now(), "end", false):
        theirs.push(shallow_copy(at(patrol_cfg(), "unit")))
        theirs.push(shallow_copy(at(riders_cfg(), "unit")))
        theirs.push(shallow_copy(at(riders_cfg(), "horse")))
    if with_wolves or has(leg_now(), "wolves"): theirs.push(shallow_copy(at(wolf_cfg(), "unit")))
    if with_bear or has(leg_now(), "bear"): theirs.push(shallow_copy(at(bear_cfg(), "unit")))
    if not gbool(leg_now(), "end", false): for(game_units()) u: theirs.push(u)  // (the game that lives here: smyana/hunting.lobster)
    if theirs.length:
        for(theirs) u: set(u, "line", jarr([ shallow_copy(u) ]))
        let other = jobj()
        set(other, "units", jarr(theirs))
        sides.push(other)
    let place = place_now()
    setup_world(1878, place, sides, load_rules("smyana"), [])
    events_on = true  // (the shots are read from the sim's events: guns.lobster; setting the world up turns them off)
    let gs = gobj(su_map, "gates")
    for(gs.keys) name, k:
        gate_names.push(name)
        gate_rects.push(map(gs.a[k].a) v: as_int(v))
    woods_grow()  // (the wood grown out from the map's trees: smyana/woods.lobster)
    let why = over_budget()
    if why != "": print "over budget: {why}"
    let mem = place_memory.get(place)
    if mem:
        for(mem.terrain) t, c: if terrain[c] != t: set_terrain(c, t)
        for(mem.amount) a, c: amount[c] = a
        wear = copy(mem.wear)
        // (a bridge is as the men left it: mended, or still down)
        for(mem.bridges) up, k: if up == 0 and k < br_up.length: bridge_hurt(k, 1 << 20)
    else:
        // a bridge found broken (#20: the leg's "bridge_down")
        if gint(leg_now(), "bridge_down", 0) > 0: for(br_id.length) k: bridge_hurt(k, 1 << 20)
        // the first time here: the trail is already worn (others walk it too)
        let trail = str_index(tr_names, "trail")
        for(terrain) t, c: if t == trail: wear[c] = tr_max
    walk_in(edge)
    // (a patrol on its road through this place, #62: "patrol": { "road": [ x, y, ... tiles ], "men": n, "after_s": s })
    if has(leg_now(), "patrol"):
        let pl = gobj(leg_now(), "patrol")
        patrol_later(map(glist(pl, "road")) v: as_int(v) * TILE + TILE / 2, gint(pl, "men", 7), gint(pl, "after_s", 0), gbool(pl, "mounted", false), gbool(pl, "trail", false))
    // (a pack of wolves, #60: "wolves": { "at": [ x, y tiles ], "n": n, "bold": winter's })
    if has(leg_now(), "wolves"):
        let wl = gobj(leg_now(), "wolves")
        let at_ = map(glist(wl, "at")) v: as_int(v) * TILE + TILE / 2
        pack_spawn(at_[0], at_[1], gint(wl, "n", 5), gbool(wl, "bold", false))
    // (the bear, #61: "bear": { "at": [ x, y tiles ] })
    if has(leg_now(), "bear"):
        let ba = map(glist(gobj(leg_now(), "bear"), "at")) v: as_int(v) * TILE + TILE / 2
        bear_spawn(ba[0], ba[1])
    // (the game that lives here, set down about the place: smyana/hunting.lobster)
    hunt_enter(place)
    // (what lies at the ends of the side paths: a hut, a cache, wild honey; smyana/finds.lobster)
    finds_enter(place)
    // (the stands of what the wood gives, by the seed: smyana/forage.lobster)
    stands_grow()
    // (riders on the trail, and a chance meeting: docs/threats.md, riders)
    trail_enter()
    meet_roll()
    last_load_s = seconds_elapsed() - t0

def gate_index(edge:string) -> int: return find(gate_names) n: n == edge

def in_rect(r:[int], x:int, y:int) -> bool: return x >= r[0] and y >= r[1] and x <= r[2] and y <= r[3]

// The men put down in the gate they came by, each with what he had, and sent a few tiles in along the trail.
def walk_in(edge:string):
    let g = gate_index(edge)
    assert g >= 0
    let r = gate_rects[g]
    let cells = []::int
    for(W * H) c: if in_rect(r, c % W, c / W) and walks[0][c] == 1: cells.push(c)
    assert cells.length > 0
    let k = type_of_slot(0, "worker")
    let ids = []::int
    var n = 0
    for(men) m:
        if m.alive:
            let c = cells[n % cells.length]
            let lap = n / cells.length  // (more men than cells: the next lot a little aside)
            let i = add_unit(0, k, (c % W) * TILE + 300 + (lap % 2) * 400, (c / W) * TILE + 300 + ((lap / 2) % 2) * 400)
            u_hp[i] = m.hp
            let kind = str_index(resource_names, m.carry_kind)
            if kind >= 0 and m.carry > 0:
                u_carry[i] = m.carry
                u_carry_kind[i] = kind + 1
            m.uid = u_id[i]
            ids.push(m.uid)
            n++
    grow_scratch()
    update_pop()
    let cx = (r[0] + r[2] + 1) * TILE / 2
    let cy = (r[1] + r[3] + 1) * TILE / 2
    let step = 7 * TILE
    let tx = cx + (if edge == "west": step elif edge == "east": -step else: 0)
    let ty = cy + (if edge == "north": step elif edge == "south": -step else: 0)
    if ids.length: send_men(ids, tx, ty)

// Each man's health and load as they are now, and who has died.
def men_read():
    for(men) m:
        if m.alive:
            let i = index_of(m.uid)
            if i < 0: m.alive = false
            else:
                m.hp = u_hp[i]
                m.carry = u_carry[i]
                m.carry_kind = if u_carry[i] > 0 and u_carry_kind[i] > 0: resource_names[u_carry_kind[i] - 1] else: ""

// After every sim tick: the clock, and whether the men are all standing in a gate that leads on. Returns that
// gate's edge ("" while they aren't).
// The chosen men mend broken bridge k (#20, D-049) with what lies about it: no wood to cut and carry first (D-221,
// Dominic 2026-11-29: "i thought we were getting rid of cutting wood, no real value im seeing"). The engine's price
// for it is put in the store as they start. Whether.
def mend_bridge(ids:[int], k:int) -> bool:
    if br_up[k] == 1: return false
    let wood = str_index(resource_names, "wood")
    if br_payer[k] < 0: stock[wood][0] += br_cost[wood]
    issue_cmd(0, CMD_HELP_BUILD, ids, br_id[k], 0, 0, 0)
    return true

// A man walking with the others who has not moved for half a minute, far from where he was sent, is sent on by himself.
// (2026-11-12, a playthrough: after the bear came into a night's camp, the man it mauled stood waiting on his block
// and his block waited on him, so nobody could leave by the gate. Creel's block steering, sim side; this is the safety
// net while that is found.) Every 80 ticks.
let unstick_d = dictionary<int, int>(32)      // a man's id: how far he was from where he was sent at the last look (tenths of a tile)
let unstick_looks = dictionary<int, int>(32)  // how many looks running he has come no nearer
let unstick_sent = dictionary<int, int>(32)   // how many times running sending him on by himself did not help
// The man stood on the walkable tile near him that is nearest where he was going, and sent again.
def unstick_nudge(uid:int, i:int, d:int):
    let cx = u_x[i] / TILE
    let cy = u_y[i] / TILE
    var best = -1
    var best_d = dist2(u_x[i], u_y[i], u_tx[i], u_ty[i])
    // (up to three tiles off: a tile at a time, a man in the pass's corner took four tries to come nine tiles, and
    // the band stood at the gate in the cold for him till its strength was gone; a bot's run, 2026-11-24)
    for(49) k:
        let x = cx + k % 7 - 3
        let y = cy + k / 7 - 3
        if x >= 0 and y >= 0 and x < W and y < H and walks[lane(i)][y * W + x] == 1:
            let far = dist2(x * TILE + TILE / 2, y * TILE + TILE / 2, u_tx[i], u_ty[i])
            if far < best_d:
                best_d = far
                best = y * W + x
    if best >= 0:
        print "(unstick: man {uid} given up at {cx},{cy}, {d / 10} tiles from where he was sent: stood on {best % W},{best / W} and sent again)"
        u_x[i] = (best % W) * TILE + TILE / 2
        u_y[i] = (best / W) * TILE + TILE / 2
        u_stuck[i] = 0
        send_men([ uid ], u_tx[i], u_ty[i])

def unstick_men():
    for(men) m:
        if not m.alive: continue
        let i = index_of(m.uid)
        if i < 0: continue
        let d = isqrt(dist2(u_x[i], u_y[i], u_tx[i], u_ty[i])) / 100
        if u_moving[i] == 1 and d > 30 and u_foe[i] == 0 and d >= unstick_d.get(m.uid, 1 << 30) - 5:
            let n = unstick_looks.get(m.uid, 0) + 1
            unstick_looks.set(m.uid, n)
            if n >= 3:
                unstick_looks.set(m.uid, 0)
                // (2026-11-24, a playthrough: one man walked on the spot in the gorge, 41 tiles behind, through every
                // sending on, and fifteen fed men waited five days for him. Sent on twice for nothing, he is stood on
                // the next tile instead. Creel's steering again: D-146.)
                let sent = unstick_sent.get(m.uid, 0) + 1
                unstick_sent.set(m.uid, sent)
                if sent > 2: unstick_nudge(m.uid, i, d)
                else:
                    print "(unstick: man {m.uid} {d / 10} tiles from where he was sent and no nearer: sent on by himself)"
                    send_men([ m.uid ], u_tx[i], u_ty[i])
        elif u_moving[i] == 0 and d > 50 and u_stuck[i] >= STUCK_LIMIT and u_foe[i] == 0 and not is_asleep(m.uid):
            // (2026-11-22, a playthrough: a man wedged on the first tile of the gorge's ford gave up every order to
            // walk on, and the other twelve waited five days at the gate for him and starved. Given up on his way
            // eight looks running, he is stood on the tile beside him that is nearest where he was going, and sent
            // again. The cause is in Creel's steering, not found yet: D-146.)
            let n = unstick_looks.get(m.uid, 0) + 1
            unstick_looks.set(m.uid, n)
            if n >= 8:
                unstick_looks.set(m.uid, 0)
                unstick_nudge(m.uid, i, d)
        else:
            unstick_looks.set(m.uid, 0)
            if d < unstick_d.get(m.uid, 1 << 30) - 5: unstick_sent.set(m.uid, 0)
        unstick_d.set(m.uid, d)

var gate_in = 0  // how many of the men stand in the gate out with the most of them in it, and of how many
var gate_of = 0
var gate_called = false  // a man left behind has just been called on to the gate, for one of the others to say so

def route_tick() -> string:
    run_ticks++
    clock_tick()
    threats_tick()
    // (clearing a landslide (#20): what a man digs out he throws aside, down the slope, so he is never loaded with
    // it and digs on till the heap is gone)
    let spoil = str_index(resource_names, "spoil") + 1
    for(u_carry) n, i:
        if n > 0 and u_carry_kind[i] == spoil: u_carry[i] = 0
    if tick % 10 != 0 or run_over(): return ""
    // (every four seconds, so a man held by his block is sent on in twelve: at ten it took half a minute and more, and
    // the third agent playtest gave five orders to thirteen men who stood deaf until Halt, 2026-11-22)
    if tick % 80 == 0: unstick_men()
    survival_tick()
    forage_tick()
    hunt_tick()
    packs_tick()
    knowledge_tick()
    finds_tick()
    // (the weather's pace on the men, and the water's on a man in a ford, and his needs')
    let pace = weather_pace()
    // (on the trail the snow is trodden down, by the riders too: it takes only trail_snow hundredths of what it
    // takes in the wood, so the trail is the quick way in winter, and the seen one)
    let trail_pace = 100 - (100 - pace) * gint(gobj(route, "weather"), "trail_snow", 35) / 100
    let trail_t = str_index(tr_names, "trail")
    let ford = str_index(tr_names, "ford")
    for(men) m:
        if m.alive:
            let i = index_of(m.uid)
            if i >= 0:
                let ground = terrain[cell_of(u_x[i], u_y[i])]
                let wading = ground == ford
                // (all the shares at once, rounded once: at a march's slow pace, cut a share at a time, a loaded man
                // in the snow came down to a crawl, D-109; and never under half his pace: hurt, hungry, loaded and in
                // the snow, a man still walks)
                let share = float(if ground == trail_t: trail_pace else: pace) * float(if wading: wade_pace(u_carry[i] > 0) else: 100) * float(wound_pace(i)) * float(needs_pace(m)) * float(load_pace(m, i)) / 10000000000.0
                u_speed[i] = max(1, int(float(t_speed[u_kind[i]]) * max(share, 0.5) + 0.5))
    let inside = map(gate_names): 0
    var alive = 0
    var in_any = 0
    for(men) m:
        if m.alive:
            let i = index_of(m.uid)
            if i < 0: m.alive = false
            else:
                alive++
                let x = u_x[i] / TILE
                let y = u_y[i] / TILE
                var here = false
                for(gate_rects) r, g:
                    // (in the gate, or past it toward the map's edge: the seventh first-time play, 2026-11-24, sent
                    // the men through the first gate to the very edge of the place, where they stood in a row
                    // against the dark and nothing happened)
                    let past = y >= r[1] - 8 and y <= r[3] + 8 and (if r[0] + r[2] > W: x > r[2] else: x < r[0])
                    if in_rect(r, x, y) or past:
                        inside[g]++
                        here = true
                if here: in_any++
    if not gates_armed:
        if in_any == 0 and alive > 0: gates_armed = true
        return ""
    let exits = gobj(leg_now(), "exits")
    gate_in = 0
    gate_of = alive
    for(gate_names) name, g: if has(exits, name): gate_in = max(gate_in, inside[g])
    // (a camp made in the gate in the evening or at night: they stay the night there, and go on in the morning.
    // Only with men at its fire: a fire left burning behind them held the gate shut till morning)
    if (is_night() or hour_now() >= 18.0) and men_at_a_camp(): return ""
    for(gate_names) name, g:
        if alive > 0 and inside[g] == alive and has(exits, name): return name
        // (three in four of them a minute in the gate and the rest not come, called or not: they go on, and the
        // last come up on the road. Dominic, playing, 2026-11-29: "going to next place, does it require all men?
        // unsure if im missing one or not ... im stuck and cant leave it". D-224)
        if alive > 1 and has(exits, name) and inside[g] * 4 >= alive * 3 and gate_wait >= 120:
            print "(gate: {alive - inside[g]} not come after a minute, the band goes on)"
            return name
    // (most of the band stood in a gate out and somebody left behind: after some seconds he is called on to them.
    // Playing the homecoming by hand, 2026-11-24, one man missed by the drag stood at the far gate, the other
    // nineteen stood in the gate home, and nothing happened or was said. This runs every tenth tick.)
    var waiting = false
    for(gate_names) name, g:
        if alive > 1 and has(exits, name) and inside[g] * 4 >= alive * 3 and not men_at_a_camp():
            waiting = true
            gate_wait++
            if gate_wait >= 12 and gate_wait % 20 == 12:
                let r = gate_rects[g]
                for(men) m:
                    let i = index_of(m.uid)
                    if m.alive and i >= 0 and not in_rect(r, u_x[i] / TILE, u_y[i] / TILE) and u_foe[i] == 0 and u_moving[i] == 0:
                        print "(gate: {m.name} is called on to the others)"
                        gate_called = true
                        send_men([ m.uid ], (r[0] + r[2]) * TILE / 2 + TILE / 2, (r[1] + r[3]) * TILE / 2 + TILE / 2)
    if not waiting: gate_wait = 0
    return ""

def exit_by(edge:string) -> JV: return at(at(leg_now(), "exits"), edge)

// The men walk off by `edge`: what they carry is read, and the place remembers how they left it.
def route_leave(edge:string):
    men_read()
    trail_leave()
    let place = place_now()
    forage_leave(place)
    hunt_leave(place)
    packs_leave(place)
    let was = place_memory.get(place)
    place_memory.set(place, PlaceMemory { copy(terrain), copy(amount), copy(wear), if was: was.visits + 1 else: 1, copy(br_up) })

// The walk to the next place (the clock moves on), and the next place loaded with the men at its edge.
def route_arrive(edge:string):
    let ex = exit_by(edge)
    run_ticks += gint(ex, "hours", 0) * ticks_per_hour()
    clock_uh += gint(ex, "hours", 0) * 1000000
    survival_walk(gint(ex, "hours", 0))
    enter_leg(rstr(ex, "to"), gstr(ex, "arrive", ""))
