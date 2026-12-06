#!/usr/bin/env python3
"""Writes src/gen/reset.lobster: reset_world() puts every global of Creel's sim (core/ and lib/, the strategy and fog
addons' lib/) and the strategy addon's match setup (gen/setup, gen/start) back as it was declared, so one run of the game can set up one place after another (D-020:
one map per place). Creel doesn't ship this yet (its roadmap), so Smyana makes its own.
Run from the repo's root after moving to a newer Creel (tools/creel.sh finds it): python3 tools/gen_reset.py"""
import glob, os, re, subprocess

CREEL = subprocess.run(["tools/creel.sh"], check=True, capture_output=True, text=True).stdout.strip()
SIM = [os.path.join(CREEL, d) for d in ("src/core", "src/lib", "addons/strategy/lib", "addons/fog/lib")]
# Registries an addon fills as it's imported (the strategy addon's columns, its "solid" invariant), with no "not state"
# on them in Creel yet: put back, the kit's columns would be lost on the next place.
KEEP = {"unit_columns_added", "building_columns_added", "invariants_added"}
FILES = sorted(f for d in SIM for f in glob.glob(d + "/*.lobster")) + [os.path.join(CREEL, "addons/strategy/gen", f) for f in ("setup.lobster", "start.lobster")]


def code_of(line):
    """the line without its // comment (a // inside a string stays)"""
    out, quote = "", False
    i = 0
    while i < len(line):
        c = line[i]
        if c == '"' and (i == 0 or line[i - 1] != "\\"): quote = not quote
        if not quote and line.startswith("//", i): break
        out += c
        i += 1
    return out.rstrip()


lines = []
for path in FILES:
    for raw in open(path):
        raw = raw.rstrip("\n")
        m = re.match(r"var ([A-Za-z_0-9]+)(:[^=]+?)? = (.+)$", code_of(raw))
        if m and "// not state" not in raw and m.group(1) not in KEEP:  # (set up at load, as Creel's build/globals leaves them)
            name, init = m.group(1), m.group(3)
            assert init.count("[") == init.count("]") and init.count("(") == init.count(")"), "a declaration over several lines: " + raw
            lines.append("    %s = %s" % (name, init))
            continue
        m = re.match(r"let ([A-Za-z_0-9]+) = dictionary<.*>\(\d+\)$", code_of(raw))
        if m: lines.append("    %s.clear()" % m.group(1))
        if re.match(r"let [A-Za-z_0-9]+ = \[\]", raw):  # (a tick's scratch, grown each tick: Creel's own reset leaves it too)
            print("left as it is: " + raw.split("//")[0].strip())

with open("src/gen/reset.lobster", "w") as f:
    f.write("// Written by tools/gen_reset.py from Creel's sources: don't edit by hand.\n")
    f.write("// Every global of the sim and the match setup, back as declared: the world is empty again, ready for setup_world.\n\n")
    f.write("def reset_world():\n" + "\n".join(lines) + "\n")
print("%d globals" % len(lines))
