#!/usr/bin/env python3
"""Writes the shot lists for the Shorts and the season film (shoot.py's format) from where_all.sh's logs, so that no
shot follows the men with the game's own camera (Dominic, 2026-12-02: it jumps). Each shot is held still, drifts
slowly with the men from where they are at its start to where they are at its end, or is held between the men and
whoever they are fighting.

    python3 tools/film/plan.py <where folder> <out folder>
"""
import json
import math
import re
import sys

WHERE = sys.argv[1] if len(sys.argv) > 1 else "/home/user/film/where"
OUT = sys.argv[2] if len(sys.argv) > 2 else "tools/film/shots"
_rows = {}


def rows(log):
    if log not in _rows:
        out = []
        for line in open(f"{WHERE}/{log}.log", errors="replace"):
            m = re.match(r"film-where: ([\d.]+) s, (\S+) (\S+), view at tile ([\d.]+),([\d.]+)(.*)", line.strip())
            if not m:
                continue
            d = {"t": float(m.group(1)), "leg": m.group(2), "phase": m.group(3),
                 "v": (float(m.group(4)), float(m.group(5)), 0)}
            for part in m.group(6).split(";")[1:]:
                mm = re.match(r"\s*(men|kind \d+) ([\d.]+),([\d.]+) \((\d+)\)", part)
                if mm:
                    d[mm.group(1)] = (float(mm.group(2)), float(mm.group(3)), int(mm.group(4)))
            out.append(d)
        _rows[log] = out
    return _rows[log]


def at(log, t, who="men"):
    r = min(rows(log), key=lambda r: abs(r["t"] - t))
    return (r.get(who) or r["v"])[:2]


def foe(log, t):
    """The crowd nearest the men (not the men) at t: whoever they are fighting."""
    r = min(rows(log), key=lambda r: abs(r["t"] - t))
    m = r["men"]
    best = min((k for k in r if k.startswith("kind")), key=lambda k: math.dist(r[k][:2], m[:2]))
    return r[best][:2]


def f2(p):
    return f"{p[0]:.2f},{p[1]:.2f}"


def shot(name, leg, t0, dur, zoom, size, look, pan=None, extra=""):
    a = f"leg:{leg} zoom:{zoom} look:{f2(look)}" + (f" pan:{f2(pan)}" if pan else "")
    return {"name": name, "args": (a + " " + extra).strip(), "from": t0, "for": dur, "size": size}


def drift(name, log, leg, t0, dur, zoom, size, extra="", who="men"):
    """Drifts with them, eased, from where they are at the start to where they are at the end."""
    return shot(name, leg, t0, dur, zoom, size, at(log, t0, who), at(log, t0 + dur, who), extra)


def through(name, log, leg, t0, dur, zoom, size, extra=""):
    """Held still where the men are halfway through the shot, so they walk into the frame and out of it (Dominic,
    2026-12-02: the camera never follows them)."""
    return shot(name, leg, t0, dur, zoom, size, at(log, t0 + dur / 2), extra=extra)


def between(name, log, leg, t0, dur, zoom, size, extra="", lean=0.5):
    """Held between the men and whoever is nearest them, at the middle of the shot (lean 0: on the men, 1: on them)."""
    m, o = at(log, t0 + dur / 2), foe(log, t0 + dur / 2)
    return shot(name, leg, t0, dur, zoom, size, (m[0] + (o[0] - m[0]) * lean, m[1] + (o[1] - m[1]) * lean), extra=extra)


P, L = "1080x1920", "1920x1080"
FIGHT = "script:play spare:1"
CALM = "script:play spare:1 calm:1"
shorts = [
    # 1: one clearing through a year, held still
    *[shot(f"s1-{n}", "beech_valley_out", fr, du, 2.5, P, (58, 40), extra=f"script:tour hour:13 year:{y}")
      for n, y, fr, du in [("summer", 0, 45, 8), ("autumn", 1000, 45, 8), ("winter", 2000, 45, 8), ("spring", 3000, 70, 12)]],
    # 2: a patrol comes on the men's camp in the fir woods at night: both sides firing, no one dies
    shot("s2-camp", "beech_valley_out", 598, 9, 3, P, at("bvplay", 602), extra=FIGHT),
    drift("s2-coming", "bvplay", "beech_valley_out", 612, 10, 3, P, FIGHT, who="kind 1"),
    between("s2-wide", "bvplay", "beech_valley_out", 640, 14, 2.75, P, FIGHT),
    between("s2-men", "bvplay", "beech_valley_out", 654, 8, 4, P, FIGHT, lean=0.1),
    between("s2-foe", "bvplay", "beech_valley_out", 662, 8, 4, P, FIGHT, lean=0.9),
    between("s2-smoke", "bvplay", "beech_valley_out", 670, 10, 2.75, P, FIGHT),
    # 3: the first fire, in the beech valley
    # (a quiet night with no patrol about, calm:1, from the bvcalm scouting: they come in at dusk and camp at 93,38)
    shot("s3-dusk", "beech_valley_out", 262, 14, 2.5, P, (94.6, 38.9), extra=CALM),
    shot("s3-light", "beech_valley_out", 284, 14, 2.75, P, (93.4, 38.5), extra=CALM),
    shot("s3-night", "beech_valley_out", 318, 16, 3, P, (93.2, 38.4), extra=CALM),
    # 4: the broken bridge, the crossing kept short
    shot("s4-bridge", "gorge_out", 40, 8, 2.25, P, (56, 44), (59, 49), "script:tour"),
    shot("s4-wade", "gorge_out", 108, 10, 3, P, at("gorge", 118), extra="script:tour"),
    drift("s4-out", "gorge", "gorge_out", 128, 8, 2.75, P, "script:tour"),
    # 5: riders come to the fire in the pass at night: both sides firing, no one dies
    drift("s5-riders", "ridge", "ridge", 188, 12, 2.75, P, FIGHT, who="kind 2"),
    between("s5-wide", "ridge", "ridge", 210, 12, 2.75, P, FIGHT),
    between("s5-men", "ridge", "ridge", 222, 8, 4, P, FIGHT, lean=0.1),
    between("s5-foe", "ridge", "ridge", 230, 8, 4, P, FIGHT, lean=0.9),
    between("s5-smoke", "ridge", "ridge", 238, 10, 2.75, P, FIGHT),
    # 6: the ridge in the first snow, and they turn for home
    shot("s6-ridge", "ridge", 24, 10, 2.5, P, at("ridge", 30), extra=FIGHT),
    shot("s6-far", "ridge", 40, 0.2, 2.5, P, (62, 35.5), extra=FIGHT),
    # (held still while they walk through: on the ridge they gather in one knot, so the shots are of them leaving it)
    shot("s6-turn", "ridge", 110, 18, 3.5, P, (17.6, 82.6), extra=FIGHT),
    shot("s6-dusk", "ridge", 158, 16, 2.5, P, (105.0, 23.4), extra=FIGHT),
]
film = [
    # (from where the game itself starts, drifting away from the world's edge: Dominic, 2026-12-03)
    shot("f01-village", "village_out", 2, 14, 2, L, (10, 45.93), (12.5, 47.5), "script:tour"),
    through("f02-lane", "village", "village_out", 38, 10, 2.5, L, "script:tour"),
    through("f03-valley", "bvtour", "beech_valley_out", 40, 9, 2.25, L, "script:tour"),
    through("f04-stream", "bvtour", "beech_valley_out", 84, 9, 2.5, L, "script:tour"),
    through("f05-firs", "firs", "fir_woods_out", 60, 10, 2.25, L, "script:tour"),
    through("f06-firs-gold", "firs", "fir_woods_out", 130, 9, 2.25, L, "script:tour"),
    shot("f07-gorge-high", "gorge_out", 40, 10, 2, L, (55, 44), (60, 49), "script:tour"),
    shot("f08-ford", "gorge_out", 106, 9, 2.75, L, at("gorge", 116), extra="script:tour"),
    through("f09-ruins", "ruins", "ruins_out", 90, 9, 2.25, L, "script:tour"),
    shot("f10-fire", "beech_valley_out", 318, 10, 3, L, (93.2, 38.4), extra=CALM),
    shot("f12-ridge", "ridge", 112, 12, 2.75, L, (17.4, 82.7), extra=FIGHT),
    between("f12b-pass-night", "ridge", "ridge", 214, 10, 2.75, L, FIGHT),
    through("f11-pass", "pass", "pass_out", 150, 9, 2.25, L, "script:tour"),
    through("f13-ruins-snow", "ruinsh", "ruins_home", 4, 9, 2.25, L, "script:tour"),
    through("f14-gorge-snow", "ruinsh", "ruins_home", 160, 9, 2.25, L, "script:tour"),
    through("f15-firs-white", "gorgeh", "gorge_home", 80, 9, 2.25, L, "script:tour"),
    through("f16-melt", "firsh", "fir_woods_home", 60, 9, 2.25, L, "script:tour"),
    through("f17-leaf", "firsh", "fir_woods_home", 150, 9, 2.5, L, "script:tour"),
    through("f18-home-lane", "bvh", "beech_valley_home", 160, 14, 2.5, L, "script:tour"),
    {"name": "f19-after", "args": "leg:beech_valley_home zoom:2.25 script:tour", "from": 200, "for": 30, "size": L},
]
for s in shorts + film:
    print(s["name"], s["args"], s["from"], s["for"])
json.dump(shorts, open(f"{OUT}/shorts.json", "w"), indent=1)
json.dump(film, open(f"{OUT}/film.json", "w"), indent=1)
