#!/usr/bin/env python3
"""A strip of frames from a filmed shot, one every <step> seconds, for checking it at a glance.

    python3 tools/film/strip.py <shot folder> [step s] [out.jpg]
"""
import os
import sys

from PIL import Image

d = sys.argv[1]
step = float(sys.argv[2]) if len(sys.argv) > 2 else 2.0
fs = sorted(f for f in os.listdir(d) if f.endswith(".png"))
ims = [Image.open(os.path.join(d, f)) for f in fs[::max(1, int(step * 30))]]
w = 240
h = int(ims[0].height * w / ims[0].width)
out = Image.new("RGB", (w * len(ims), h))
for i, im in enumerate(ims):
    out.paste(im.convert("RGB").resize((w, h)), (i * w, 0))
p = sys.argv[3] if len(sys.argv) > 3 else os.path.join("/home/user/film/sheets", os.path.basename(d.rstrip("/")) + ".jpg")
os.makedirs(os.path.dirname(p), exist_ok=True)
out.save(p, quality=80)
print(p, len(fs))
