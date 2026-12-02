#!/usr/bin/env python3
"""Films every shot in a shot list with the game's filming mode, a few at once, skipping shots already filmed.

    python3 tools/film/shoot.py <shots.json> <out folder> [jobs] [only-these-names...]

shots.json: [{"name": "bridge-high", "args": "leg:gorge_out script:tour zoom:2.5 look:58,47", "from": 60, "for": 8,
              "size": "1080x1920"}, ...]
Each shot's frames land in <out>/<name>/ and its log (with the sounds) in <out>/<name>.log.
Needs LOBSTER (default /home/user/lobster/bin/lobster) and xvfb-run.
"""
import json
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LOBSTER = os.environ.get("LOBSTER", "/home/user/lobster/bin/lobster")


def shoot(s, out):
    d = os.path.join(out, s["name"])
    want = int(round(s["for"] * s.get("fps", 30)))
    if os.path.isdir(d) and len([f for f in os.listdir(d) if f.endswith(".png")]) >= want:
        return f"{s['name']}: already filmed"
    os.makedirs(d, exist_ok=True)
    size = s.get("size", "1920x1080")
    w, h = (int(v) for v in size.split("x"))
    cmd = ["xvfb-run", "-a", "-s", f"-screen 0 {w + 64}x{h + 64}x24", LOBSTER, "smyana.lobster", "--",
           f"film:{d}", f"size:{size}", f"from:{s['from']}", f"for:{s['for']}", f"fps:{s.get('fps', 30)}", "music:off"]
    cmd += s.get("args", "").split()
    with open(d + ".log", "w") as log:
        r = subprocess.run(cmd, cwd=os.path.join(ROOT, "src"), stdout=log, stderr=subprocess.STDOUT,
                           timeout=s.get("timeout", 7200))
    n = len([f for f in os.listdir(d) if f.endswith(".png")])
    return f"{s['name']}: {n} frames (exit {r.returncode})"


def main():
    shots = json.load(open(sys.argv[1]))
    out = sys.argv[2]
    jobs = int(sys.argv[3]) if len(sys.argv) > 3 else 2
    only = set(sys.argv[4:])
    if only:
        shots = [s for s in shots if s["name"] in only]
    with ThreadPoolExecutor(jobs) as ex:
        for line in ex.map(lambda s: shoot(s, out), shots):
            print(line, flush=True)


if __name__ == "__main__":
    main()
