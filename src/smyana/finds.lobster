// ------------------------------------------------------------------ finds: what lies at the ends of the side paths
// docs/off-the-path.md: the reasons to leave the trail. A place has up to two finds by the run's seed, each at the
// end of a side path whose clearing has no game at it: an empty shepherds' hut (a camp made at it keeps its fire
// inside, seen from close by only, and the men sleep out of the wind), a cache another band put by under stones, or
// wild bees' honey in a hollow old tree. A cache and the honey are piles (smyana/packs.lobster) of their own kind:
// taken the same way, found by a patrol and smelled by the bear the same way. What is taken stays taken; the hut
// stands. Numbers and sources in data/survival.json "finds". Sim side only.

let FIND_KINDS = [ "hut", "cache", "honey" ]
let PILE_CACHE = 1  // (a Pile's kind: 0 the men's own packs)
let PILE_HONEY = 2

var huts = []::int                              // this place's huts: the cell each stands on
let finds_placed = dictionary<string, int>(17)  // the places whose caches and honey have been set down (once a run)

def finds_cfg() -> JV: return gobj(survival_cfg, "finds")
def find_kind_cfg(kind:string) -> JV: return gobj(gobj(finds_cfg(), "kinds"), kind)

// The run from its start: nothing found anywhere.
def finds_begin(): finds_placed.clear()

// From (lo, hi) in a JSON pair, by h.
def pick_in(v:[JV], h:int) -> int:
    let lo = if v.length: as_int(v[0]) else: 0
    let hi = if v.length > 1: as_int(v[1]) else: lo
    return lo + h % (hi - lo + 1)

// Small caches set down off the trail all over a place, the first time the men come to it (D-223: Dominic, playing,
// 2026-11-29, "there's not enough things in the map too find"): on open ground a man can walk to, three tiles or
// more from the trail, away from the gates and from each other.
def caches_strew(place:string):
    let v = glist(finds_cfg(), "strewn")
    if not v.length: return
    let seed = run_seed * 613 + leg_hash(place)
    let want = pick_in(v, threat_hash(seed, 1, 1))
    let grass = str_index(tr_names, "grass")
    let trail = str_index(tr_names, "trail")
    let rim = gint(su_map, "rim", 0) + 4
    var placed = 0
    for(W * H) n:
        if placed >= want: break
        let c = (n * 7919 + threat_hash(seed, 2, 2)) % (W * H)
        let x = c % W
        let y = c / W
        if x < rim or y < rim or x >= W - rim or y >= H - rim or terrain[c] != grass or walks[0][c] != 1: continue
        var ok = true
        for(49) k:
            let o = c + (k / 7 - 3) * W + k % 7 - 3
            if o >= 0 and o < W * H and (terrain[o] == trail or walks[0][o] != 1 and k / 7 >= 2 and k / 7 <= 4 and k % 7 >= 2 and k % 7 <= 4): ok = false
        for(gate_rects) r: if abs(x - (r[0] + r[2]) / 2) + abs(y - (r[1] + r[3]) / 2) < 14: ok = false
        if not ok or pile_within(x * TILE, y * TILE, 14): continue
        let h = threat_hash(seed, c, 3)
        piles.push(Pile { x * TILE + TILE / 2, y * TILE + TILE / 2, pick_in(glist(finds_cfg(), "strewn_food"), h), if h / 11 % 4 == 0: [ WARE_WOOL ] else: []::int, kind: PILE_CACHE })
        print "find: {place} small cache at {x},{y}"
        placed++

// A place set up, after its game (hunt_enter): its finds set down at the ends of the paths the game is not at. The
// huts every time (they stand); the caches and the honey the first time only (piles keep what is left of them).
def finds_enter(place:string):
    huts = []
    let first = finds_placed.get(place, 0) == 0
    finds_placed.set(place, 1)
    if first: caches_strew(place)
    if not side_paths.length: return
    let hut_t = str_index(tr_names, "hut")
    let old = str_index(tr_names, "tree")
    let wood = place_wood()
    // (the kinds this wood has, and their weights)
    let kinds = []::string
    var total = 0
    for(FIND_KINDS) kind:
        let woods = glist(find_kind_cfg(kind), "woods")
        if not woods.length or (find(woods) w: as_str(w) == wood) >= 0:
            kinds.push(kind)
            total += gint(find_kind_cfg(kind), "weight", 1)
    var placed = 0
    for(side_paths.length) j:
        if placed >= gint(finds_cfg(), "per_place", 2): break
        let k = (run_seed + leg_hash(place) + j) % side_paths.length
        let sp = side_paths[k]
        let end = sp.cells[sp.cells.length - 1]
        let ex = (end % W) * TILE + TILE / 2
        let ey = (end / W) * TILE + TILE / 2
        // (not where the deer or the boar are: they keep away from men's things)
        if (find(game) g: dist2(g.home_x, g.home_y, ex, ey) < sq(6 * TILE)) >= 0: continue
        if total <= 0: break
        var roll = threat_hash(run_seed + 71, leg_hash(place), k) % total
        var kind = kinds[0]
        for(kinds) kd:
            if roll >= 0:
                kind = kd
            roll -= gint(find_kind_cfg(kd), "weight", 1)
            if roll < 0: break
        // (each kind once a place: two finds are two different things)
        total -= gint(find_kind_cfg(kind), "weight", 1)
        kinds.remove(find(kinds) kd: kd == kind)
        let h = threat_hash(run_seed + 113, leg_hash(place), k * 7 + 3)
        if kind == "hut":
            // (it stands at the clearing's end, the path coming to its door)
            if terrain[end] != hut_t: set_terrain(end, hut_t)
            huts.push(end)
        elif kind == "honey":
            // (in an old tree at the clearing's edge, the honey taken from beside it)
            var tx = ex
            var ty = ey
            for(49) n:
                let c = end + (n / 7 - 3) * W + n % 7 - 3
                if c >= 0 and c < W * H and terrain[c] == old and tx == ex:
                    let o = camp_ground_near(c, -1)
                    tx = (o % W) * TILE + TILE / 2
                    ty = (o / W) * TILE + TILE / 2
            if first: piles.push(Pile { tx, ty, pick_in(glist(find_kind_cfg("honey"), "food"), h), map(pick_in(glist(find_kind_cfg("honey"), "wax"), h / 7)): WARE_WAX, kind: PILE_HONEY })
        elif first:
            let cc = find_kind_cfg("cache")
            piles.push(Pile { ex, ey, pick_in(glist(cc, "food"), h), map(pick_in(glist(cc, "goods"), h / 5)): WARE_WOOL, kind: PILE_CACHE })
        print "find: {place} {kind} at {end % W},{end / W}, down the {[ "deer track", "sheep path", "cart track" ][sp.size]}"
        placed++

// The cell of the hut within `tiles` of (x, y), or -1.
// (the cell, not its place in `huts`: it gave the place till 2026-11-25 and three of its five callers took it for the
// cell, so a right click on a hut under the flame was only a walk, and no camp was ever made in one: the twelfth
// first-time play lost a night to it)
def hut_near(x:int, y:int, tiles:int) -> int:
    let k = find(huts) c: dist2((c % W) * TILE + TILE / 2, (c / W) * TILE + TILE / 2, x, y) <= sq(tiles * TILE)
    return if k >= 0: huts[k] else: -1

// Right-click a hut with men chosen: they walk to it and make camp in it when the first of them is at its door.
var hut_goers = []::int
var hut_goal = -1
var hut_sent = 0

def hut_order(ids:[int], hut:int) -> bool:
    if hut < 0: return false
    hut_goers = copy(ids)
    hut_goal = hut
    hut_sent = tick
    // (to the open ground by the hut on the men's own side of it: the first open tile found beside it could be one
    // behind it that nobody can walk to, and the third agent playtest was shown the flame and then told "No way
    // through there", 2026-11-22; and each man to a tile of his own round it, not all to one)
    var mx = 0
    var my = 0
    var n_here = 0
    for(ids) id:
        let i = index_of(id)
        if i >= 0:
            mx += u_x[i]
            my += u_y[i]
            n_here++
    if not n_here: return false
    mx /= n_here
    my /= n_here
    // (and only ground the men can walk to from where they stand: the sixth first-time play, 2026-11-24, sent the men
    // three times to a hut over a cliff and got "No way through there" each time. With none, the order is an
    // ordinary walk, which goes as near as it can)
    let i0 = index_of(ids[0])
    let reach = reach_side(0, u_kind[i0], cell_of(u_x[i0], u_y[i0]))
    let spots = []::int
    for(25) k:
        let x = hut % W + k % 5 - 2
        let y = hut / W + k / 5 - 2
        if x >= 0 and y >= 0 and x < W and y < H and y * W + x != hut and walks[0][y * W + x] == 1 and reach[y * W + x] == 1: spots.push(y * W + x)
    if not spots.length:
        hut_goal = -1
        return false
    insertion_sort(spots) a, b: dist2((a % W) * TILE, (a / W) * TILE, mx, my) < dist2((b % W) * TILE, (b / W) * TILE, mx, my)
    let near = spots.slice(0, min(spots.length, 6))
    for(ids) id, n:
        let o = near[n % near.length]
        send_men([ id ], (o % W) * TILE + 200 + (n * 137) % 600, (o / W) * TILE + 200 + (n * 251) % 600)
    return true

// Every ten sim ticks (route_tick): the men sent to a hut make camp in it as they get there; given up in four minutes (a
// minute was too few for a hut twelve tiles off: the tenth first-time play walked to two and neither took, 2026-11-24) or
// when sent elsewhere.
def finds_tick():
    if hut_goal < 0: return
    let hx = (hut_goal % W) * TILE + TILE / 2
    let hy = (hut_goal / W) * TILE + TILE / 2
    let here = filter(hut_goers) id: index_of(id) >= 0
    if not here.length or tick - hut_sent > 240 * TICK_HZ or (find(huts) c: c == hut_goal) < 0:
        hut_goal = -1
        return
    if (find(here) id: dist2(u_x[index_of(id)], u_y[index_of(id)], hx, hy) <= sq(3 * TILE)) >= 0:
        hut_goal = -1
        camp_order(here)
