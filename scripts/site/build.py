"""Build the small public site (home, market report, top 100, genre playbooks) from the guides.

    python -m pip install markdown==3.11.5
    python scripts/site/build.py --out _site
    python -m http.server -d _site          look at it on http://localhost:8000

The guides in references/ stay the source. This script only lays them out, so never edit _site.
It stops with an error when a page links to a file or heading that does not exist.
"""
import argparse
import csv
import html
import json
from pathlib import Path
import re
import shutil

import markdown

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
REPO = json.loads((ROOT / ".claude-plugin/plugin.json").read_text(encoding="utf-8"))["repository"]
OWNER, NAME = REPO.removeprefix("https://github.com/").split("/")
SITE = f"https://{OWNER}.github.io/{NAME}/"
REPORT = "market-scan-2026-12.md"
CHANGES = "roblox-changes-2027.md"
DATE = "2026-12-28"
DATE_TEXT = "28 December 2026"
CSV = f"assets/data/roblox-top-100-{DATE}.csv"

# file stem -> (short name, page title). Titles use the words people search for.
GENRES = {
    "tycoon-and-cozy-management": ("Tycoon and management", "How to design a Roblox tycoon or management game"),
    "simulator-incremental": ("Simulator and incremental", "How to design a Roblox simulator game"),
    "pet-collection-hatching": ("Pet collecting", "How to design a Roblox pet and egg-hatching game"),
    "hero-collector-rpg": ("Hero collector RPG", "How to design a Roblox hero collector or turn-based RPG"),
    "rpg-dungeon": ("RPG and dungeons", "How to design a Roblox RPG or dungeon game"),
    "fighting-battlegrounds": ("Fighting and battlegrounds", "How to design a Roblox fighting or battlegrounds game"),
    "horror-coop-escape": ("Horror and co-op escape", "How to design a Roblox horror game"),
    "one-vs-all": ("One versus all", "How to design a Roblox one-vs-all monster game"),
    "social-deduction": ("Social deduction", "How to design a Roblox social deduction game"),
    "survival-crafting": ("Survival and crafting", "How to design a Roblox survival game"),
    "tower-defense": ("Tower defense", "How to design a Roblox tower defense game"),
    "shooter-pvp": ("Shooter and PvP", "How to design a Roblox shooter or PvP game"),
    "social-roleplay": ("Roleplay and life sim", "How to design a Roblox roleplay game"),
    "fashion-dress-up": ("Fashion and dress-up", "How to design a Roblox fashion or dress-up game"),
    "party-minigames": ("Party and minigames", "How to design a Roblox minigame or party game"),
    "obby-tower": ("Obby and tower", "How to design a Roblox obby"),
    "racing-driving": ("Racing and driving", "How to design a Roblox racing or driving game"),
    "sports": ("Sports", "How to design a Roblox sports game"),
    "fishing": ("Fishing", "How to design a Roblox fishing game"),
    "rng-rolling": ("RNG and rolling", "How to design a Roblox RNG game"),
    "steal-and-defend": ("Steal and defend", "How to design a Roblox steal-and-defend game"),
    "plus-one-evolution": ("+1 and evolution", "How to design a Roblox +1 or evolution game"),
    "throw-for-distance": ("Throw for distance", "How to design a Roblox throw-for-distance game"),
    "physics-sandbox": ("Physics sandbox", "How to design a Roblox ragdoll or physics sandbox game"),
}
SHEETS = [
    ("09-template-vs-designed.png", "The same daily-rewards panel with default properties and designed"),
    ("24-first-person-tile.png", "Anatomy of a first-person thumbnail, tested at 150 pixels"),
    ("23-format-wave-lifecycle.png", "How fast Roblox formats rose and fell in autumn 2026"),
    ("01-phone-hud-anatomy.png", "Where everything goes on a phone HUD"),
]
TAGS = {
    "[VS]": "Volatile: re-check before relying on it",
    "[house]": "This project's own starting value or recommendation, not a measurement",
    "[official]": "From Roblox's own documentation or staff",
    "[community]": "From experienced developers, not official",
    "[lihfolk]": "Adapted from LihFolk Vault V2 (CC BY 4.0)",
}
PAGE_NAMES = {f"genres/{stem}/": f"{name} playbook" for stem, (name, _) in GENRES.items()} | {
    "roblox-trends/": "December 2026 trend report", "roblox-changes-2027/": "Roblox changes in 2027"}
problems = []


def slug(text):
    text = re.sub(r"<[^>]+>", "", html.unescape(text)).strip().casefold()
    return re.sub(r"\s", "-", re.sub(r"[^\w\s-]", "", text))


def page_url(rel):
    """Site path for a repository file that has its own page, else None."""
    if rel == f"references/{REPORT}":
        return "roblox-trends/"
    if rel == f"references/{CHANGES}":
        return "roblox-changes-2027/"
    match = re.fullmatch(r"references/genres/([\w-]+)\.md", rel)
    if match and match[1] in GENRES:
        return f"genres/{match[1]}/"
    return None


def convert(rel, up):
    """Render one guide. `up` is the relative path from the page to the site root."""
    source = ROOT / rel
    text = source.read_text(encoding="utf-8")
    title, body = text.split("\n", 1)
    engine = markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists", "toc"],
                               extension_configs={"toc": {"slugify": lambda value, _: slug(value)}})
    page = engine.convert(body)
    ids = set(re.findall(r'id="([^"]+)"', page))

    def link(match):
        attribute, value = match[1], html.unescape(match[2])
        if re.match(r"[a-z]+:", value):
            return match[0]
        path, _, anchor = value.partition("#")
        if not path:
            if anchor not in ids:
                problems.append(f"{rel}: #{anchor}")
            return match[0]
        target = (source.parent / path).resolve()
        if not target.exists():
            problems.append(f"{rel}: {value}")
            return match[0]
        inside = target.relative_to(ROOT).as_posix()
        if inside.startswith("assets/"):
            return f'{attribute}="{up}{inside}"'
        own = page_url(inside)
        kind = "tree" if target.is_dir() else "blob"
        url = up + own if own else f"{REPO}/{kind}/main/{inside}"
        return f'{attribute}="{url}{"#" + anchor if anchor else ""}"'

    page = re.sub(r'\b(href|src|srcset)="([^"]+)"', link, page)

    def code(match):
        value = html.unescape(match[1])
        if value in TAGS:
            return f'<abbr class="tag" title="{TAGS[value]}">{value[1:-1]}</abbr>'
        if re.fullmatch(r"[\w./-]+\.(?:md|py|luau|csv|png)", value):
            for base in (ROOT, ROOT / "references", ROOT / "templates", source.parent):
                target = base / value
                if target.is_file():
                    inside = target.resolve().relative_to(ROOT).as_posix()
                    own = page_url(inside)
                    if inside == rel:
                        break
                    if own:
                        return f'<a href="{up}{own}">{PAGE_NAMES[own]}</a>'
                    return f'<a href="{REPO}/blob/main/{inside}">{match[0]}</a>'
        return match[0]

    parts = re.split(r"(<pre>.*?</pre>|<a .*?</a>)", page, flags=re.S)
    page = "".join(part if part.startswith(("<pre", "<a ")) else re.sub(r"<code>([^<]+)</code>", code, part)
                   for part in parts)
    page = re.sub(r"(?<![\"'>=])\b(https?://[^\s<)`;]+[^\s<)`;.,])(?![^<]*</a>)", r'<a href="\1">\1</a>', page)
    page = re.sub(r"<li>\s*(?:<p>)?\[ \] ", '<li class="check">', page)
    page = page.replace("<table>", '<div class="scroll" tabindex="0"><table>').replace("</table>", "</table></div>")
    contents = [(m[1], re.sub(r"<[^>]+>", "", m[2])) for m in re.finditer(r'<h2 id="([^"]+)">(.*?)</h2>', page)]
    return title.lstrip("# ").strip(), page, contents


def summary(rel, limit=158):
    """First sentences of the opening paragraph, for the meta description."""
    text = (ROOT / rel).read_text(encoding="utf-8").split("\n\n")[1]
    text = re.sub(r"[`*]", "", re.sub(r"\s*`\[\w+\]`", "", text)).replace("\n", " ")
    text = re.sub(r"^Covers ", "Playbook for ", text)
    if len(text) <= limit:
        return text
    return text[:limit - 1].rsplit(" ", 1)[0].rstrip(",;:. ") + "…"


def shell(path, title, description, main, data, kind="website", wide=False):
    depth = path.count("/")
    up = "../" * depth
    url = SITE + path
    here = path.split("/")[0]
    nav = "".join(
        f'<a href="{up}{target}"{" aria-current=page" if here == target.split("/")[0] else ""}>{label}</a>'
        for target, label in (("roblox-trends/", "Trends"), ("top-roblox-games/", "Top 100"), ("genres/", "Genres"), ("roblox-changes-2027/", "2027 changes")))
    graph = json.dumps({"@context": "https://schema.org", "@graph": data}, ensure_ascii=False).replace("</", "<\\/")
    return f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(title)}</title>
<meta name="description" content="{html.escape(description)}">
<link rel="canonical" href="{url}">
<meta property="og:type" content="{kind}">
<meta property="og:site_name" content="Roblox Game Design Skill">
<meta property="og:title" content="{html.escape(title)}">
<meta property="og:description" content="{html.escape(description)}">
<meta property="og:url" content="{url}">
<meta property="og:image" content="{SITE}assets/social-preview.png">
<meta property="og:image:width" content="1280">
<meta property="og:image:height" content="640">
<meta name="twitter:card" content="summary_large_image">
<meta name="color-scheme" content="light dark">
<link rel="icon" href="{up}icon.svg" type="image/svg+xml">
<link rel="stylesheet" href="{up}site.css">
<script type="application/ld+json">{graph}</script>
</head>
<body>
<a class="skip" href="#main">Skip to content</a>
<header class="bar"><a class="brand" href="{up or './'}">Roblox Game Design Skill</a><nav aria-label="Site">{nav}</nav><a class="repo" href="{REPO}">GitHub</a></header>
<main id="main"{' class="wide"' if wide else ''}>
{main}
</main>
<footer><p>Independent project, not affiliated with or endorsed by Roblox Corporation, Anthropic, the Blender Foundation or Figma.</p>
<p><a href="{REPO}">Source on GitHub</a> · <a href="{REPO}/issues/new/choose">Report a wrong fact</a> · <a href="{REPO}/blob/main/CREDITS.md">Credits</a></p></footer>
<script src="{up}site.js" defer></script>
</body>
</html>
"""


def crumbs(*steps):
    return {"@type": "BreadcrumbList", "itemListElement": [
        {"@type": "ListItem", "position": n, "name": name, "item": SITE + path} for n, (name, path) in enumerate(steps, 1)]}


def install_box():
    commands = [f"/plugin marketplace add {OWNER}/{NAME}", "/plugin install roblox-dev@roblox-game-design", "/reload-plugins"]
    rows = "".join(f'<li><code>{c}</code><button type="button" data-copy="{c}">Copy</button></li>' for c in commands)
    return f'<ol class="install">{rows}</ol>'


def call_to_action(line):
    return (f'<aside class="cta"><h2>{line}</h2><p>This page is one guide from a free plugin for Claude Code. It reads your scripts, '
            f'finds what is losing players and makes the change with you. Run these one at a time in Claude Code:</p>{install_box()}'
            f'<p><a href="{REPO}">See the project on GitHub</a></p></aside>')


def guide_page(rel, path, title, heading, crumb, cta, read="Market data read"):
    up = "../" * path.count("/")
    _, body, contents = convert(rel, up)
    description = summary(rel)
    toc = "".join(f'<li><a href="#{anchor}">{name}</a></li>' for anchor, name in contents)
    main = (f'<div class="guide"><details class="toc" open><summary>On this page</summary><ol>{toc}</ol></details><article>'
            f'<h1>{html.escape(heading)}</h1><p class="meta">{read} on <time datetime="{DATE}">{DATE_TEXT}</time> · '
            f'<a href="{REPO}/blob/main/{rel}">View or correct this page on GitHub</a></p>{body}</article></div>{call_to_action(cta)}')
    data = [{"@type": "TechArticle", "headline": heading, "description": description, "url": SITE + path, "dateModified": DATE,
             "image": SITE + "assets/social-preview.png", "author": {"@type": "Person", "name": OWNER, "url": f"https://github.com/{OWNER}"},
             "isPartOf": {"@type": "WebSite", "name": "Roblox Game Design Skill", "url": SITE}}, crumbs(("Home", ""), *crumb, (heading, path))]
    return shell(path, title, description, main, data, "article")


def chart(name, alt, up):
    return (f'<picture><source media="(prefers-color-scheme: dark)" srcset="{up}assets/charts/{name}-{DATE}-dark.svg">'
            f'<img src="{up}assets/charts/{name}-{DATE}-light.svg" alt="{alt}" width="860" height="456" loading="lazy"></picture>')


def short(number):
    return f"{number / 1e6:.2f}M" if number >= 1e6 else f"{number / 1e3:.0f}K" if number >= 1e4 else f"{number / 1e3:.1f}K"


def top_page(rows):
    up, path = "../", "top-roblox-games/"
    heading = "Top 100 Roblox games by players online"
    lead = f"The 100 most played Roblox games on {DATE_TEXT}, with players online, creation date, genre, rating and server size."
    cells = "".join(
        f'<tr><td>{r["rank"]}</td><th scope="row"><a href="{html.escape(r["url"])}" rel="nofollow">{html.escape(r["game"])}</a></th>'
        f'<td data-n>{int(r["players_online"]):,}</td><td><time>{r["created"]}</time></td><td>{html.escape(r["genre"])}'
        f'{" › " + html.escape(r["subgenre"]) if r["subgenre"] else ""}</td><td data-n>{r["like_percent"]}%</td><td data-n>{r["max_players_per_server"]}</td></tr>'
        for r in rows)
    total = sum(int(r["players_online"]) for r in rows)
    recent = sum(r["created"] >= "2026-10-01" for r in rows)
    main = (f'<h1>{heading}</h1><p class="meta">Read on <time datetime="{DATE}">{DATE_TEXT}</time>, 07:28 UTC, from Roblox\'s public charts · '
            f'<a href="{up}{CSV}" download>Download as CSV</a></p><p class="lead">Together these games held {total / 1e6:.2f} million players. '
            f'{recent} of the 100 were created since 1 October 2026. This is one moment on a holiday Monday morning, so compare ranks before totals.</p>'
            f'{chart("top-games", "Bar chart of the 15 most played Roblox games", up)}'
            f'<div class="scroll" tabindex="0"><table class="data"><thead><tr><th>#</th><th>Game</th><th>Players online</th><th>Created</th><th>Genre</th><th>Likes</th><th>Server size</th></tr></thead><tbody>{cells}</tbody></table></div>'
            f'<p>What these numbers mean, which formats are rising and what the new hits sell: <a href="{up}roblox-trends/">Roblox trends, December 2026</a>. '
            f'To take your own reading, run <a href="{REPO}/blob/main/scripts/market/snapshot.py"><code>snapshot.py</code></a>.</p>')
    data = [{"@type": "Dataset", "name": f"Top 100 Roblox games by players online, {DATE_TEXT}", "description": lead + " Read from Roblox's public chart and games endpoints.",
             "url": SITE + path, "datePublished": DATE, "temporalCoverage": DATE, "isAccessibleForFree": True, "creator": {"@type": "Person", "name": OWNER, "url": f"https://github.com/{OWNER}"},
             "variableMeasured": ["players online", "creation date", "genre", "like percentage", "total visits", "server size"],
             "distribution": [{"@type": "DataDownload", "encodingFormat": "text/csv", "contentUrl": SITE + CSV}]}, crumbs(("Home", ""), (heading, path))]
    return shell(path, f"Top 100 Roblox games right now ({DATE_TEXT})", lead, main, data, wide=True)


def genre_list(up):
    return '<ul class="genres">' + "".join(f'<li><a href="{up}genres/{stem}/">{html.escape(name)}</a></li>' for stem, (name, _) in GENRES.items()) + "</ul>"


def genres_page():
    path, heading = "genres/", "Roblox genre playbooks"
    description = "24 Roblox genres taken apart: core loop with timings, first five minutes, economy, systems in build order, what to sell and how to fix a live game."
    main = (f'<h1>{heading}</h1><p class="lead">Each one has a core loop with timings, the first five minutes, the economy shape, systems in build order, '
            f'what to sell, common failures and a checklist for a game that is already live.</p>{genre_list("../")}'
            f'<p>Not sure which to pick? Read <a href="{REPO}/blob/main/references/genre-playbooks.md#how-to-pick-a-genre">how to pick a genre</a>, then check it against <a href="../roblox-trends/">what is trending</a>.</p>'
            f'{call_to_action("Let the playbook work on your own game")}')
    data = [{"@type": "CollectionPage", "name": heading, "description": description, "url": SITE + path}, crumbs(("Home", ""), (heading, path))]
    return shell(path, "24 Roblox game genres: design playbooks", description, main, data, wide=True)


def home(rows):
    description = "Free plugin for Claude Code that helps you design, build, monetize and grow a Roblox game. 24 genre playbooks, 28 hit-game teardowns and dated market data."
    sheets = "".join(f'<li><a href="{REPO}/blob/main/assets/reference/{file}"><img src="assets/reference/{file}" alt="" loading="lazy" width="800" height="600"><span>{text}</span></a></li>' for file, text in SHEETS)
    leaders = "".join(f'<li><span>{html.escape(re.sub(r"^\[[^]]*\]\s*|[^\w\s!&+\'’.-]", "", r["game"]).strip())}</span><b>{short(int(r["players_online"]))}</b></li>' for r in rows[:5])
    main = f"""<section class="hero"><div><h1>Make a better Roblox game with Claude Code</h1>
<p class="lead">A free plugin that knows how good Roblox games are designed: what to build, how to write it in Luau, what to sell and how to get it seen. For a first game or a live one.</p>
{install_box()}
<p class="note">Run them one at a time in Claude Code. Also installs in <a href="{REPO}#other-agents">Codex</a>.</p>
<p><a class="button" href="{REPO}">View and star it on GitHub</a></p></div>
<a class="sheet" href="{REPO}/blob/main/assets/reference/24-first-person-tile.png"><img src="assets/reference/24-first-person-tile.png" alt="Reference sheet: anatomy of a first-person Roblox thumbnail with numbered callouts" width="800" height="600" fetchpriority="high"></a></section>
<section class="split"><div><h2>What is trending on Roblox</h2><p>Measured on {DATE_TEXT} from Roblox's own charts.</p>
<ul><li>A turn-based RPG is number one, seven weeks after it was created.</li><li>Doing it by hand, then carrying it home, is the rising format.</li><li>Throwing things for distance is fading: its November leader fell from 168K to 9.5K players.</li><li>No game built around Christmas passed 10K players.</li></ul>
<p><a href="roblox-trends/">Read the December report</a> · <a href="top-roblox-games/">See the top 100</a></p></div>
<ol class="leaders" aria-label="Five most played games">{leaders}</ol></section>
<section><h2>Before your next update</h2><p class="lead">Client-side character deletion stops on 12 January, <code>ProductId</code> turns into 0 for passes on 21 January, players can join behind an ad from 15 February, and every R15 avatar gets new joints on 18 February.</p><p><a href="roblox-changes-2027/">Dates, six searches and the fix for each</a></p></section>
<section><h2>Playbooks for 24 genres</h2>{genre_list("")}</section>
<section><h2>Say what is wrong. The right skill loads.</h2>
<dl class="asks"><div><dt>“Players leave after a minute”</dt><dd>Finds where they drop off and fixes the first minute, the loop and the reasons to return.</dd></div>
<div><dt>“My shop looks generic and breaks on phones”</dt><dd>Studies real screens first, redesigns yours for a phone, then builds it.</dd></div>
<div><dt>“What should I sell, and for how much?”</dt><dd>Suggests products and prices for your genre, with Roblox's rules on odds and offers.</dd></div>
<div><dt>“Players duped items”</dt><dd>Locks down remotes, saving and purchases, and walks you through the incident.</dd></div></dl>
<p><a href="{REPO}#try-it">All 14 skills</a></p></section>
<section><h2>Pictures it studies before it designs</h2><ul class="sheets">{sheets}</ul><p><a href="{REPO}/blob/main/references/visual-library/reference-sheets.md">All 24 sheets</a></p></section>"""
    data = [{"@type": "WebSite", "name": "Roblox Game Design Skill", "url": SITE, "description": description},
            {"@type": "SoftwareSourceCode", "name": "Roblox Game Design Skill", "description": description, "url": SITE, "codeRepository": REPO,
             "programmingLanguage": ["Luau", "Python"], "runtimePlatform": ["Claude Code", "Codex"], "isAccessibleForFree": True, "dateModified": DATE,
             "author": {"@type": "Person", "name": OWNER, "url": f"https://github.com/{OWNER}"}, "image": SITE + "assets/social-preview.png"}]
    return shell("", "Roblox Game Design Skill for Claude Code: plan, build and grow a game", description, main, data, wide=True)


def llms():
    lines = ["# Roblox Game Design Skill", "", "> A free Claude Code plugin (also installs in Codex) with Roblox game design and development guides: 24 genre playbooks, 28 hit-game teardowns, dated market data, Luau systems, UI, monetization, performance and security.", "",
             f"Install in Claude Code: `/plugin marketplace add {OWNER}/{NAME}`, then `/plugin install roblox-dev@roblox-game-design`.", "", "## Market data", "",
             f"- [Roblox trends, December 2026]({SITE}roblox-trends/): formats rising and fading, prices, thumbnails, gaps and ideas, read {DATE_TEXT}",
             f"- [Top 100 Roblox games]({SITE}top-roblox-games/): table and CSV", "", "## Platform changes", "",
             f"- [Roblox changes that can break your game, January to May 2027]({SITE}roblox-changes-2027/): dates, what to search for, fixes and tests", "", "## Genre playbooks", ""]
    lines += [f"- [{name}]({SITE}genres/{stem}/): {title}" for stem, (name, title) in GENRES.items()]
    lines += ["", "## Source", "", f"- [Every guide by job]({REPO}/blob/main/references/INDEX.md)", f"- [Repository]({REPO})", ""]
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--out", type=Path, default=ROOT / "_site")
    out = parser.parse_args().out.resolve()
    if out.exists() and any(out.iterdir()) and not (out / "sitemap.xml").is_file():
        raise SystemExit(f"{out} is not empty and is not a site built by this script")
    if out == ROOT or ROOT.is_relative_to(out):
        raise SystemExit("Choose a folder of its own for --out")
    missing = {p.stem for p in (ROOT / "references/genres").glob("*.md")} ^ set(GENRES)
    if missing:
        raise SystemExit(f"GENRES in build.py and references/genres differ: {sorted(missing)}")
    with (ROOT / CSV).open(encoding="utf-8-sig", newline="") as file:
        rows = list(csv.DictReader(file))
    pages = {"": home(rows), "top-roblox-games/": top_page(rows), "genres/": genres_page(),
             "roblox-trends/": guide_page(f"references/{REPORT}", "roblox-trends/", "Roblox trends, December 2026: what is trending and what to build",
                                          "Roblox trends, December 2026", (), "Turn a trend into your own game"),
             "roblox-changes-2027/": guide_page(f"references/{CHANGES}", "roblox-changes-2027/", "Roblox API changes in January to March 2027 that can break your game",
                                                "Roblox changes that can break your game, January to May 2027", (), "Check your own scripts against these dates", "Read from staff posts")}
    for stem, (name, title) in GENRES.items():
        pages[f"genres/{stem}/"] = guide_page(f"references/genres/{stem}.md", f"genres/{stem}/", title, title, (("Genres", "genres/"),), f"Use the {name.lower() if name[0] != 'R' else name} playbook on your own game")
    if problems:
        raise SystemExit("Broken links:\n" + "\n".join(problems))
    shutil.rmtree(out, ignore_errors=True)
    for path, text in pages.items():
        (out / path).mkdir(parents=True, exist_ok=True)
        (out / path / "index.html").write_text(text, encoding="utf-8")
    for folder in ("assets/charts", "assets/data"):
        shutil.copytree(ROOT / folder, out / folder)
    (out / "assets/reference").mkdir()
    for file, _ in SHEETS:
        shutil.copy(ROOT / "assets/reference" / file, out / "assets/reference")
    shutil.copy(ROOT / "assets/social-preview.png", out / "assets")
    for file in ("site.css", "site.js", "icon.svg"):
        shutil.copy(HERE / file, out)
    urls = "".join(f"<url><loc>{SITE}{path}</loc><lastmod>{DATE}</lastmod></url>" for path in pages)
    (out / "sitemap.xml").write_text(f'<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">{urls}</urlset>', encoding="utf-8")
    (out / "llms.txt").write_text(llms(), encoding="utf-8")
    lost = shell("404.html", "Page not found", "This page does not exist.", f'<h1>This page does not exist</h1><p>Try the <a href="{SITE}">home page</a> or the <a href="{SITE}genres/">genre playbooks</a>.</p>', [])
    (out / "404.html").write_text(lost.replace('href="site.css"', f'href="{SITE}site.css"').replace('<link rel="canonical"', '<meta name="robots" content="noindex"><link rel="canonical"'), encoding="utf-8")
    print(f"Built {len(pages)} pages in {out}")


if __name__ == "__main__":
    main()
