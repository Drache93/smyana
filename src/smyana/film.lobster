// ------------------------------------------------------------------ filming (film:<folder>): every frame a picture
// For the YouTube film and Shorts (2026-12-02). Lives on its own branch and never ships: the build on itch.io stays
// the one people vote on. Time steps an exact 1/fps a frame whatever the computer manages (software drawing in the
// cloud is about 10 a second), every frame is saved as a picture once the film is rolling, and each sound the game
// plays is written to the log against its frame, so the sound can be laid back on afterwards (tools/film/).
//   film:<folder> fps:30 for:<seconds> from:<seconds of the run's clock> size:1080x1920
//   look:<x>,<y> (tiles: hold the view there)  pan:<x>,<y> (and drift to here over the film)

import gl

let film_args = command_line_arguments()

def film_arg(key:string) -> string:
    for(film_args) a: if starts_with(a, key + ":"): return substring(a, key.length + 1, -1)
    return ""

def film_num(key:string, def_value:float) -> float:
    let s = film_arg(key)
    return if s != "": string_to_float(s) else: def_value

def film_pair(key:string) -> [float]:
    let s = film_arg(key)
    if s == "": return []
    return map(tokenize(s, ",", " ")) t: string_to_float(t)

let film_dir = film_arg("film")
let filming = film_dir != ""
let film_fps = film_num("fps", 30.0)
let film_for = film_num("for", 10.0)
let film_from = film_num("from", 2.0)
let film_look = film_pair("look")
let film_pan = film_pair("pan")
let film_roll_in = film_arg("roll_in")  // (roll_in:end: wait for that part of the run, as well as from:)
var film_rolling = false
var film_preroll = true  // (before the film: the run goes on half a second a frame, mostly undrawn, to get there)
var film_frame = 0       // frames saved
var film_clock = 0.0     // the film's own clock, a frame at a time, from the start

// The window's size: size:<w>x<h>, else the game's own.
def film_size() -> int2:
    let s = film_arg("size")
    if s == "": return int2 { 1600, 900 }
    let p = tokenize(s, "x", " ")
    return int2 { string_to_int(p[0]), string_to_int(p[1]) }

// A frame's time, and the time now: the film's own steady clock while filming, the wall's otherwise.
def frame_dt() -> float: return if not filming: gl.delta_time() elif film_preroll: 0.5 else: 1.0 / film_fps

def now_t() -> float: return if filming: film_clock else: gl.time()

// Whether to draw this frame: always, but not while getting to the film.
def film_draws() -> bool: return not filming or not film_preroll

// A sound played (smyana.heard), for the mix: its frame, name, loudness and side.
def film_sound(name:string, db:float, pan:float):
    if filming and film_rolling: print "film-sound: {film_frame} {name} {db} {pan}"

// Where the view is at this point of the film, in tiles, when look: is given: held, or drifting to pan: with ease
// in and out.
def film_view() -> [float]:
    if film_look.length < 2: return []
    if film_pan.length < 2: return film_look
    let a = clamp(float(film_frame) / film_fps / max(film_for, 0.001), 0.0, 1.0)
    let e = a * a * (3.0 - 2.0 * a)
    return [ film_look[0] + (film_pan[0] - film_look[0]) * e, film_look[1] + (film_pan[1] - film_look[1]) * e ]

// After a frame is drawn: save it if rolling. True when the film is done.
def film_after_frame(clock_s:float, phase:string) -> bool:
    if not filming: return false
    let wait_phase = film_roll_in != "" and phase != film_roll_in
    film_preroll = clock_s < film_from - 2.0 or wait_phase
    if not film_rolling and clock_s >= film_from and not wait_phase:
        film_rolling = true
        print "film: rolling at {clock_s} s"
    if film_rolling:
        let n = 100000 + film_frame
        gl.screenshot("{film_dir}/{substring(string(n), 1, 5)}.png")
        film_frame++
        if film_frame >= int(film_for * film_fps + 0.5):
            print "film: {film_frame} frames in {film_dir}"
            return true
    film_clock += 1.0 / film_fps
    return false
