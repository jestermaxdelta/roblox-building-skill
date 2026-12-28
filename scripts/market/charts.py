"""Draw the README market charts (light and dark SVG) from the published December 2026 numbers.

    python scripts/market/charts.py

Writes assets/charts/*.svg. Standard library only.
"""
import csv
from html import escape
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "assets/data/roblox-top-100-2026-12-28.csv"
OUT = ROOT / "assets/charts"
FONT = "-apple-system,BlinkMacSystemFont,'Segoe UI','Noto Sans',Helvetica,Arial,sans-serif"
THEMES = {
    "light": dict(bg="#ffffff", ink="#1f2328", mute="#59636e", grid="#e6e9ed", axis="#818b98", a="#257de0", b="#f47230"),
    "dark": dict(bg="#0d1117", ink="#f0f6fc", mute="#9198a1", grid="#21262d", axis="#656c76", a="#338ced", b="#e76624"),
}
SHORT = {"คนใต้เนทีฟ - Native Southerner": "Native Southerner"}
# Players online on 28 Dec 2026 divided by players online on 26 Nov 2026, same source.
# Medians cover 30 established and 47 format games; the named games are examples from both ends.
KEPT = [
    ("Established games (median of 30)", 1.6, "a", True),
    ("Murder Mystery 2 (2014)", 8.1, "a", False),
    ("Bee Swarm Simulator (2018)", 4.5, "a", False),
    ("Fisch (2024)", 3.7, "a", False),
    ("Brookhaven (2020)", 1.5, "a", False),
    ("Attack on Titan Revolution (2023)", 0.72, "a", False),
    ("November formats (median of 47)", 0.37, "b", True),
    ("Hyper Realistic Ragdoll", 1.4, "b", False),
    ("Warnetopia: Internet Cafe", 0.28, "b", False),
    ("Ant Evolution", 0.10, "b", False),
    ("Throw Food For Animals", 0.057, "b", False),
    ("Throw a Seed", 0.014, "b", False),
]


def text(x, y, value, fill, size=13, weight=400, anchor="start", halo=None):
    stroke = f' stroke="{halo}" stroke-width="4" paint-order="stroke"' if halo else ""
    return (f'<text x="{x:.1f}" y="{y:.1f}" fill="{fill}" font-size="{size}" font-weight="{weight}" '
            f'text-anchor="{anchor}"{stroke}>{escape(value)}</text>')


def bar(x0, x1, y, height, fill):
    """Bar from the baseline x0 to x1, square at the baseline and rounded at the data end."""
    r, s = min(4, abs(x1 - x0)), 1 if x1 >= x0 else -1
    return (f'<path fill="{fill}" d="M{x0:.1f} {y:.1f}H{x1 - s * r:.1f}Q{x1:.1f} {y:.1f} {x1:.1f} {y + r:.1f}'
            f'V{y + height - r:.1f}Q{x1:.1f} {y + height:.1f} {x1 - s * r:.1f} {y + height:.1f}H{x0:.1f}Z"/>')


def page(width, height, theme, title, desc, body):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" '
            f'role="img" aria-labelledby="t d" font-family="{FONT}"><title id="t">{escape(title)}</title>'
            f'<desc id="d">{escape(desc)}</desc><rect width="{width}" height="{height}" rx="8" fill="{theme["bg"]}"/>{body}</svg>\n')


def compact(value):
    return f"{value / 1e6:.3g}M" if value >= 1e6 else f"{value / 1e3:.0f}K"


def clean(name):
    """Drop status tags and emoji so the label is the game's name."""
    for found, short in SHORT.items():
        if found in name:
            return short
    while "[" in name and "]" in name[name.index("["):]:
        start = name.index("[")
        name = name[:start] + name[name.index("]", start) + 1:]
    return " ".join("".join(c for c in name if ord(c) < 0x2000 or c in "–’").split()).strip(" -|:!")


def leaders(theme):
    with open(DATA, encoding="utf-8", newline="") as handle:
        games = list(csv.DictReader(handle))[:15]
    width, left, right, top, row = 860, 262, 64, 92, 27
    peak = 1_200_000
    height = top + row * len(games) + 40
    x = lambda value: left + value / peak * (width - left - right)
    body = [text(24, 34, "The 15 most played Roblox games", theme["ink"], 18, 650),
            text(24, 56, "Players online, Monday 28 December 2026, 07:28 UTC. Orange: created since October 2026.", theme["mute"])]
    for tick in (0, 400_000, 800_000, 1_200_000):
        body.append(f'<line x1="{x(tick):.1f}" x2="{x(tick):.1f}" y1="{top - 6}" y2="{top + row * len(games)}" stroke="{theme["axis"] if tick == 0 else theme["grid"]}"/>')
        body.append(text(x(tick), top - 12, compact(tick) if tick else "0", theme["mute"], 12, 400, "middle"))
    for index, game in enumerate(games):
        y, value = top + index * row, int(game["players_online"])
        body.append(text(left - 12, y + 17, clean(game["game"]), theme["ink"], 13, 500, "end"))
        body.append(bar(left, x(value), y + 5, 17, theme["b"] if game["created"] >= "2026-10-01" else theme["a"]))
        body.append(text(x(value) + 8, y + 18, compact(value), theme["ink"], 12.5, 600, halo=theme["bg"]))
    y = height - 18
    body.append(f'<rect x="24" y="{y - 10}" width="12" height="12" rx="2" fill="{theme["a"]}"/>' + text(42, y, "Older game", theme["mute"], 12))
    body.append(f'<rect x="122" y="{y - 10}" width="12" height="12" rx="2" fill="{theme["b"]}"/>' + text(140, y, "Created since October 2026", theme["mute"], 12))
    body.append(text(width - 24, y, "Source: Roblox public charts and games endpoints", theme["mute"], 12, 400, "end"))
    return page(width, height, theme, "The 15 most played Roblox games on 28 December 2026",
                "; ".join(f'{clean(g["game"])} {compact(int(g["players_online"]))}' for g in games), "".join(body))


def kept(theme):
    width, left, right, top, row = 860, 262, 64, 92, 27
    height = top + row * len(KEPT) + 40
    low, high = math.log10(0.005), math.log10(10)
    x = lambda value: left + (math.log10(value) - low) / (high - low) * (width - left - right)
    body = [text(24, 34, "Old games grew over the holidays. November's format games shrank.", theme["ink"], 18, 650),
            text(24, 56, "Players on 28 December 2026 as a multiple of 26 November. Log scale; 1× means no change.", theme["mute"])]
    for tick, label in ((0.01, "0.01×"), (0.1, "0.1×"), (1, "1×"), (10, "10×")):
        body.append(f'<line x1="{x(tick):.1f}" x2="{x(tick):.1f}" y1="{top - 6}" y2="{top + row * len(KEPT)}" stroke="{theme["axis"] if tick == 1 else theme["grid"]}"/>')
        body.append(text(x(tick), top - 12, label, theme["mute"], 12, 400, "middle"))
    for index, (name, value, series, main) in enumerate(KEPT):
        y, thick = top + index * row, 17 if main else 9
        body.append(text(left - 12, y + 18, name, theme["ink"] if main else theme["mute"], 13, 700 if main else 400, "end"))
        body.append(bar(x(1), x(value), y + 13.5 - thick / 2, thick, theme[series]))
        body.append(text(x(value) + (8 if value >= 1 else -8), y + 18, f"{value:g}×", theme["ink"], 12.5, 700 if main else 500,
                         "start" if value >= 1 else "end", theme["bg"]))
    y = height - 18
    body.append(f'<rect x="24" y="{y - 10}" width="12" height="12" rx="2" fill="{theme["a"]}"/>' + text(42, y, "Established", theme["mute"], 12))
    body.append(f'<rect x="122" y="{y - 10}" width="12" height="12" rx="2" fill="{theme["b"]}"/>' + text(140, y, "Format game from the November scan", theme["mute"], 12))
    body.append(text(width - 24, y, "Named games are examples; medians use all 77", theme["mute"], 12, 400, "end"))
    return page(width, height, theme, "Players kept between 26 November and 28 December 2026",
                "; ".join(f"{name} {value:g} times" for name, value, *_ in KEPT), "".join(body))


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for mode, theme in THEMES.items():
        for name, draw in (("top-games-2026-12-28", leaders), ("kept-2026-12-28", kept)):
            target = OUT / f"{name}-{mode}.svg"
            target.write_text(draw(theme), encoding="utf-8", newline="\n")
            print(target.relative_to(ROOT).as_posix(), f"{target.stat().st_size / 1024:.1f} KB")
