#!/usr/bin/env python3
"""Cuts a film from the frames the game's filming mode saved (film:<folder>), with the game's own music, its sounds
laid back on the frames they were played, and words on the picture in the game's font.

    python3 tools/film/cut.py <edit.json> <out.mp4>

The edit (paths relative to the repository unless absolute):
  {"size": [1080, 1920], "fps": 30,
   "clips": [{"dir": "<frames>", "from": 0.0, "len": 7.0, "mix": 1.0, "gamma": 1.0}],   mix: the dissolve
                                                                into the next clip, seconds; gamma lifts a dark clip
   "music": [{"track": "20_intro", "at": 0, "from": 0, "len": 30, "in": 1, "out": 2, "db": 0}],
   "amb": [{"name": "amb_birds", "at": 0, "len": 7, "db": -14}],
   "sfx": [{"name": "howl", "at": 1.0, "db": -6, "pan": 0.3}],   sounds laid by hand
   "sfx_db": 0,                                    the game's sounds (each clip's <dir>.log 'film-sound:' lines)
   "words": [{"text": "Summer", "at": 1, "len": 4, "y": 0.42, "size": 0.05, "italic": false}],
   "fade_in": 1.0, "fade_out": 1.5, "lufs": -16}    lufs: the loudness the whole mix is brought to
'size' in words is a share of the frame's height; 'y' the line's middle, a share of the height.
"""
import json
import math
import os
import random
import subprocess
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
FONT = os.path.join(ROOT, "data/fonts/OldStandard/OldStandard-Regular.ttf")
SFX = os.path.join(ROOT, "assets/audio/sfx")
MUSIC = os.path.join(ROOT, "assets/audio/music")
INK = (242, 234, 214)  # warm off-white, as the game's letters


def path(p):
    return p if os.path.isabs(p) else os.path.join(ROOT, p)


def words_card(text, size, w, h, y, tmp, n):
    """A transparent picture the frame's size with the words centred at y, softly shadowed."""
    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    px = max(12, int(size * h))
    font = ImageFont.truetype(FONT, px)
    lines = []
    for para in text.split("\n"):
        words, line = para.split(" "), ""
        for wd in words:  # (wrapped to 80% of the width)
            t = (line + " " + wd).strip()
            if font.getlength(t) > w * 0.8 and line:
                lines.append(line)
                line = wd
            else:
                line = t
        lines.append(line)
    lh = int(px * 1.35)
    y0 = int(y * h - lh * len(lines) / 2)
    shadow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    ds, dt = ImageDraw.Draw(shadow), ImageDraw.Draw(img)
    for i, line in enumerate(lines):
        lw = font.getlength(line)
        x = (w - lw) / 2
        ds.text((x, y0 + i * lh + px * 0.06), line, font=font, fill=(0, 0, 0, 200))
        dt.text((x, y0 + i * lh), line, font=font, fill=INK + (255,))
    shadow = shadow.filter(ImageFilter.GaussianBlur(px * 0.12))
    # (a soft dark cloud behind the words, so they read over a busy wood)
    cloud = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    widest = max(font.getlength(line) for line in lines)
    ImageDraw.Draw(cloud).rounded_rectangle(
        [(w - widest) / 2 - px, y0 - px * 0.5, (w + widest) / 2 + px, y0 + lh * len(lines) + px * 0.3],
        radius=px, fill=(8, 10, 8, 120))
    cloud = cloud.filter(ImageFilter.GaussianBlur(px * 0.9))
    out = Image.alpha_composite(Image.alpha_composite(cloud, shadow), img)
    f = os.path.join(tmp, f"words_{n}.png")
    out.save(f)
    return f


def frames_of(d):
    return sorted(f for f in os.listdir(d) if f.endswith(".png"))


def sounds_of(d):
    """(frame, name, db, pan) for each sound the game played while that clip was filmed."""
    log = d.rstrip("/") + ".log"
    out = []
    if os.path.exists(log):
        for line in open(log, errors="replace"):
            if line.startswith("film-sound: "):
                p = line.split()
                try:  # (a line the game's stderr broke into is skipped)
                    out.append((int(p[1]), p[2], float(p[3]), float(p[4])))
                except (ValueError, IndexError):
                    pass
    return out


def take(name, rng):
    takes = sorted(f for f in os.listdir(SFX) if f.startswith(name + "_") and f[len(name) + 1:-4].isdigit())
    return os.path.join(SFX, rng.choice(takes)) if takes else None


def main(edit_path, out):
    e = json.load(open(edit_path))
    w, h = e.get("size", [1920, 1080])
    fps = e.get("fps", 30)
    tmp = os.path.join("/tmp", "film-parts-" + os.path.basename(out))
    os.makedirs(tmp, exist_ok=True)
    rng = random.Random(7)
    args = ["ffmpeg", "-y", "-hide_banner", "-loglevel", "error"]
    vf, af, n_in = [], [], 0
    # ---- the picture: each clip from its frames, dissolved into the next
    at, starts, prev, total = 0.0, [], None, 0.0
    clips = e["clips"]
    for i, c in enumerate(clips):
        d = path(c["dir"])
        fs = frames_of(d)
        first = int(round(c.get("from", 0.0) * fps))
        ln = c.get("len", len(fs) / fps - c.get("from", 0.0))
        args += ["-framerate", str(fps), "-start_number", str(first), "-i", os.path.join(d, "%05d.png")]
        vf.append(f"[{n_in}:v]trim=duration={ln},setpts=PTS-STARTPTS,scale={w}:{h},"
                  f"eq=gamma={c.get('gamma', 1.0)}:brightness={c.get('bright', 0.0)},format=yuv420p,fps={fps}[c{i}]")
        n_in += 1
        if prev is None:
            prev, total = f"c{i}", ln
            starts.append(0.0)
        else:
            mix = clips[i - 1].get("mix", 0.0)
            off = total - mix
            starts.append(off)
            if mix > 0:
                vf.append(f"[{prev}][c{i}]xfade=transition=fade:duration={mix}:offset={off}[x{i}]")
            else:
                vf.append(f"[{prev}][c{i}]concat=n=2:v=1:a=0[x{i}]")
            prev, total = f"x{i}", off + ln
    # ---- the words
    for k, wd in enumerate(e.get("words", [])):
        card = words_card(wd["text"], wd.get("size", 0.045), w, h, wd.get("y", 0.45), tmp, k)
        ln = wd["len"]
        fi, fo = wd.get("in", 0.8), wd.get("out", 0.8)
        args += ["-loop", "1", "-framerate", str(fps), "-t", str(ln), "-i", card]
        vf.append(f"[{n_in}:v]format=rgba,fade=in:st=0:d={fi}:alpha=1,fade=out:st={ln - fo}:d={fo}:alpha=1,"
                  f"setpts=PTS-STARTPTS+{wd['at']}/TB[w{k}]")
        vf.append(f"[{prev}][w{k}]overlay=eof_action=pass:format=auto[o{k}]")
        prev = f"o{k}"
        n_in += 1
    fin, fout = e.get("fade_in", 1.0), e.get("fade_out", 1.5)
    vf.append(f"[{prev}]fade=in:st=0:d={fin},fade=out:st={total - fout}:d={fout},format=yuv420p[vout]")
    # ---- the sound
    alabels = []
    for k, m in enumerate(e.get("music", [])):
        args += ["-i", os.path.join(MUSIC, m["track"] + ".ogg")]
        ln = m["len"]
        vol = 10 ** (m.get("db", 0) / 20)
        af.append(f"[{n_in}:a]atrim=start={m.get('from', 0)}:duration={ln},asetpts=PTS-STARTPTS,"
                  f"afade=in:st=0:d={m.get('in', 1.0)},afade=out:st={ln - m.get('out', 2.0)}:d={m.get('out', 2.0)},"
                  f"volume={vol},aformat=channel_layouts=stereo,adelay={int(m['at'] * 1000)}:all=1[m{k}]")
        alabels.append(f"[m{k}]")
        n_in += 1
    for k, a in enumerate(e.get("amb", [])):
        f = take(a["name"], rng)
        if not f:
            continue
        args += ["-stream_loop", "-1", "-i", f]
        ln = a["len"]
        vol = 10 ** (a.get("db", -14) / 20)
        af.append(f"[{n_in}:a]atrim=duration={ln},asetpts=PTS-STARTPTS,afade=in:st=0:d=1,afade=out:st={max(0, ln - 1.5)}:d=1.5,"
                  f"volume={vol},aformat=channel_layouts=stereo,adelay={int(a['at'] * 1000)}:all=1[a{k}]")
        alabels.append(f"[a{k}]")
        n_in += 1
    sfx_db = e.get("sfx_db", 0.0)
    ns = 0
    for i, c in enumerate(clips):
        first = int(round(c.get("from", 0.0) * fps))
        ln = c.get("len", 1e9)
        for frame, name, db, pan in sounds_of(path(c["dir"])):
            t = (frame - first) / fps
            if t < 0 or t > ln:
                continue
            f = take(name, rng)
            if not f:
                continue
            g = 10 ** ((db + sfx_db) / 20)
            l, r = g * min(1.0, 1.0 - pan), g * min(1.0, 1.0 + pan)
            args += ["-i", f]
            af.append(f"[{n_in}:a]aformat=channel_layouts=stereo,pan=stereo|c0={l:.4f}*c0|c1={r:.4f}*c1,"
                      f"adelay={int((starts[i] + t) * 1000)}:all=1[s{ns}]")
            alabels.append(f"[s{ns}]")
            ns += 1
            n_in += 1
    for k, x in enumerate(e.get("sfx", [])):  # sounds laid by hand: {"name", "at", "db", "pan"}
        f = take(x["name"], rng)
        if not f:
            continue
        g = 10 ** (x.get("db", 0) / 20)
        pan = x.get("pan", 0.0)
        l, r = g * min(1.0, 1.0 - pan), g * min(1.0, 1.0 + pan)
        args += ["-i", f]
        af.append(f"[{n_in}:a]aformat=channel_layouts=stereo,pan=stereo|c0={l:.4f}*c0|c1={r:.4f}*c1,"
                  f"adelay={int(x['at'] * 1000)}:all=1[h{k}]")
        alabels.append(f"[h{k}]")
        n_in += 1
    if alabels:
        af.append(f"{''.join(alabels)}amix=inputs={len(alabels)}:normalize=0:duration=longest,"
                  f"atrim=duration={total},afade=out:st={total - fout}:d={fout},"
                  f"loudnorm=I={e.get('lufs', -16)}:TP=-1.5:LRA=11,aresample=48000,alimiter=limit=0.95[aout]")
    graph = ";".join(vf + af)
    gf = os.path.join(tmp, "graph.txt")
    open(gf, "w").write(graph)
    args += ["-filter_complex_script", gf, "-map", "[vout]"]
    if alabels:
        args += ["-map", "[aout]", "-c:a", "aac", "-b:a", "256k"]
    args += ["-c:v", "libx264", "-preset", "slow", "-crf", "17", "-pix_fmt", "yuv420p", "-r", str(fps),
             "-movflags", "+faststart", "-t", str(total), out]
    subprocess.run(args, check=True)
    print(f"{out}: {total:.1f} s, {len(clips)} clips, {ns} sounds")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
