<p align="center">
  <img src="assets/banner.svg" alt="Roblox Game Design is a skill for Claude Code. Design, build, monetize, optimize, launch." width="100%">
</p>

<h1 align="center">Roblox Game Design Skill</h1>

<p align="center">
  <b>One skill that helps Claude take any Roblox game to the next level.</b><br>
  Brand-new idea or a game that's already live. Beginner or expert.
</p>

---

## What is this?

It's a skill for [Claude Code](https://claude.com/claude-code). A skill is a pack of instructions and knowledge that Claude reads when it needs it.

Install this one, then talk to Claude about your Roblox game like you normally would. Claude now knows how good Roblox games are designed, built, monetized, kept fast and kept safe, and it follows a checklist instead of guessing.

## It works three ways

| You have... | You say... | Claude does... |
|---|---|---|
| 💡 **An idea** | "I want to make a pizza delivery tycoon" | Plans the game with you step by step, then builds it in the right order |
| 🎮 **A game already** | "Review my game and make it better" | Audits it, scores it in 10 areas, and gives you a ranked to-do list, then starts fixing the top items |
| 🔧 **One problem** | "My players lose their coins sometimes" | Goes straight to the right guide and fixes that one thing |

## Install

### Plugin installation in Claude Code

Run each command separately in Claude Code.

```text
/plugin marketplace add jestermaxdelta/roblox-building-skill
```

```text
/plugin install roblox-dev@roblox-game-design
```

Then run `/reload-plugins` (or restart Claude Code). Done.

On newer versions of Claude Code (2.1.275 and up) one command does both.

```text
/plugin install roblox-dev --marketplace jestermaxdelta/roblox-building-skill
```

**Why the plugin is better:** it installs 14 small skills instead of one big one. When you say "my game is laggy", Claude loads only the performance skill and the guides for that topic, so answers come faster and less context is wasted.

### Standalone skill installation

```bash
git clone https://github.com/jestermaxdelta/roblox-building-skill.git ~/.claude/skills/roblox-game-design
```

Restart Claude Code. This gives you the same knowledge as one large skill.

Choose a single installation method.

### Installation in Codex

Run this in your game's folder. It needs Git and Node.js 22.20 or newer.

```bash
npx skills add jestermaxdelta/roblox-building-skill -a codex -y
```

The installer reports one skill. Codex finds the other 13 inside it and lists all of them with names such as `roblox-dev:retention`.

### Update or remove

**Claude Code plugin.** Update with `/plugin marketplace update roblox-game-design`, then `/reload-plugins`. Remove with `/plugin uninstall roblox-dev@roblox-game-design`.

**Standalone skill.** Update with `cd ~/.claude/skills/roblox-game-design && git pull`. To remove it, delete that folder.

**Codex.** Run `npx skills update -p` or `npx skills remove roblox-game-design` in your game's folder.

For the plugin you can also open `/plugin`, go to Marketplaces, and switch on auto-update.

## How to use it

Just talk to Claude about your Roblox game. The right skill turns on by itself.

## Trigger words

You don't need to remember commands. Describe the problem in your own words and Claude picks the matching skill, reads only the guides for that topic, tells you what's wrong, recommends fixes in order, and then **starts fixing the top ones right away**. It only stops to ask before something that's hard to undo, like publishing, touching live saves, or setting real prices.

| Say something like... | Skill that wakes up | What Claude does |
|---|---|---|
| "Make my game better" · "Review my game" · "Why isn't it growing?" | `level-up` | Audits the whole game, scores 10 areas, gives a ranked to-do list, starts on the top items |
| "Players leave after a minute" · "Nobody comes back" · "It's boring" · "The tutorial is bad" | `retention` | Finds where players drop off and fixes the first minute, the core loop and the reasons to return |
| "My monetization is bad" · "It isn't making money" · "What should I sell?" · "Set my prices" | `monetization` | Recommends products and prices for your genre, builds the shop and safe purchase code, times offers so they never annoy |
| "My UI looks bad / generic" · "The menu is broken on phone" · "Make a shop screen" | `ui` | Studies real reference screens first, redesigns yours phone-first (with Figma if you use it), builds it, checks text and button sizes |
| "The VFX is bad" · "Combat feels flat" · "No impact" · "The sounds are annoying" | `vfx-and-audio` | Adds readable effects, hit timing, camera feedback and sound, within a phone's limits |
| "Make a cutscene" · "Add a boss intro" · "The camera looks robotic" · "Make a trailer" | `cinematics` | Plans the shots, builds a short skippable scene with smooth camera paths, and puts everything back afterwards |
| "My game looks generic / like AI slop" · "My map feels empty" · "The lighting looks flat" | `world-and-lighting` | Finds what makes it look generic, sets one clear art direction, fixes layout, landmarks and lighting |
| "My models look bad" · "The style doesn't match" · "The animation is broken" | `models-and-animation` | Improves models in Blender, exports them correctly with collision, fixes rigs and animation |
| "Make an inventory" · "Add pets" · "Build a round system" · "Add trading" | `systems` | Builds the system with server checks and saved state |
| "It's broken" · "I get this error" · "Works in Studio but not in the real game" | `debug` | Reproduces the bug, finds the real cause, fixes it and leaves a test |
| "My game is laggy" · "It crashes on phones" · "Low FPS" | `performance` | Measures, finds the biggest cost, fixes it, measures again |
| "Exploiters are ruining it" · "Players duped items" · "Players lost their data" · "They paid and got nothing" | `security-data` | Locks down remotes, saving and purchases and walks you through an incident |
| "Nobody plays my game" · "Make a thumbnail" · "Should I run ads?" · "I'm launching" | `growth` | Improves thumbnail, title and discovery, plans launch and marketing, checks you're ready |
| "I want to make a game" · "What should I build?" · anything else | `roblox-game-design` | Plans a whole game step by step and builds it in the right order |

Want a specific skill? Type its name with a slash, for example `/roblox-dev:monetization` or `/roblox-dev:level-up`. If you installed the single skill instead, use `/roblox-game-design`. It has the same trigger table built in.

## Examples

**"Make my game better"** (works on a finished game)

> Here's my simulator. It gets 200 players a day but most leave in 2 minutes. What's wrong?

Claude looks at your game and your numbers, finds where players drop off, and fixes the biggest leak first. It won't tell you to rebuild everything when three fixes would do.

**"I have a new idea"**

> I want to make a Roblox tycoon where you run a pizza delivery company. Ages 9 to 14, mostly mobile. I'm solo and want a first version in 4 weeks.

Claude writes a one-page plan, designs the first 5 minutes so players get a reward in 30 seconds, works out prices and upgrade costs with real numbers, then builds one small playable loop before anything else.

**"I don't know what to make"**

> What Roblox game should I build next? I like simulators.

Claude checks what's trending and what's overcrowded, then gives you one safe pick and one bold pick, with reasons.

**"Help me earn from my game"**

> Add monetization to my simulator. It has egg hatching.

Claude plans boosts, a starter pack, gift passes and convenience passes, times offers so they never annoy players, shows odds the way Roblox requires, and writes purchase code that handles repeated receipts and failed saves. Test it with a test account before you sell anything.

**"Design my UI"**

> My shop menu looks cheap and breaks on phones.

Claude designs it phone-first (in Figma if you use it), builds it in Roblox, and checks text size, button size and safe areas.

**"It's laggy" / "It's broken" / "Is it safe?"**

> My game crashes on phones. · My remote can be exploited. · I'm launching Saturday, am I ready?

Claude runs the matching checklist and fixes problems in order of impact.

## What it knows

| | |
|---|---|
| 🎯 **Game design** | Core loops, first-time experience, progression, what makes players come back |
| 🗂️ **24 genre playbooks** | Tycoon, simulator, pet collecting, hero collecting, obby, horror, one versus all, RPG, fighting, tower defense, roleplay, survival, shooter, racing, fishing and more |
| 🔍 **Real game teardowns** | 28 hit games taken apart, and why some collapsed |
| 💰 **Monetization** | What to sell, what to charge, when to offer it, and Roblox's rules |
| 🔥 **What is trending** | A dated market scan (28 December 2026): formats rising and fading, what new hits charge, gaps, ideas and the top 100 as a table |
| 📈 **Economy** | Currencies, upgrade costs, rebirths, luck odds, trading, inflation |
| 🎨 **Art direction** | How to give a game its own look, and the exact things that make a game look generic or AI-made, with the fix for each |
| 🖼️ **UI and Figma** | Design systems, screen recipes (HUD, shop, inventory, settings), animation, phone layouts |
| 🧊 **Blender art** | Modelling well, exporting to Roblox, collision, textures, rigs and animation |
| ✨ **Feel** | Visual effects (with 22 build recipes), sound, music, camera, lighting, level design |
| 🎬 **Cutscenes and tutorials** | Short skippable cinematics with smooth cameras and tutorials that teach by playing |
| 🧭 **Icons and thumbnails** | What earns clicks honestly, tested at the sizes players really see |
| 🧱 **Game systems** | 24 designs including inventory, shop, pets, quests, combat, rounds, trading, leaderboards... |
| 💻 **Code** | Luau from first script to expert, project structure, physics and vehicles, debugging |
| 🛡️ **Security and saving** | Server checks against exploiters, careful saving, purchases that survive retries |
| ⚡ **Performance** | Making it run on cheap phones |
| 📊 **Growth** | Analytics, the Roblox algorithm, thumbnails, ads, TikTok and YouTube, launch |
| 🤝 **People** | Accessibility, community and moderation, child safety, teams and business basics |

## A library of things to look at

The skill ships with a visual library, and Claude studies a few examples that fit your game before it designs anything.

- **24 original reference sheets** provide diagrams for HUD layout, shop screens, buttons, colour, effect timing, camera shots, lighting, level metrics, thumbnails and more. Claude can open them at any time, even offline.
- **About 720 curated references** across 13 topics (HUDs, menus, effects, cutscenes, tutorials, maps, models, lighting, animation, sound, icons and thumbnails). Each one has a note saying exactly what to study in it. Roughly 430 are images the curators actually looked at before listing them. Weak, generic or AI-looking examples were thrown out.
- These are for **studying, never for copying**. The library links to images that belong to their creators.

<p align="center">
  <img src="assets/reference/09-template-vs-designed.png" alt="The same daily-rewards panel built with default properties and with a designed theme, with the property differences listed" width="70%">
</p>
<p align="center"><sub>A bundled sheet shows the same panel built two ways, with the exact property differences.</sub></p>

## Built for every level

- **🌱 New to this?** Claude explains one thing at a time, keeps your first game small, and gives you safe code ready to use.
- **🔨 Made a game before?** Claude reviews structure, data safety, mobile layouts and polish.
- **🚀 Running a live game?** Claude focuses on metrics, trade-offs, experiments and step-by-step runbooks.

You don't pick a level. Claude works it out from how you talk and what your project looks like.

## Rules the skill always follows

1. **Every 3D model is made in Blender.** No basic Roblox parts and no free marketplace models in the finished game.
2. **Everything is solid.** Players can't walk through walls, props or buildings.
3. **Lots to buy, but never annoying.** Offers are small, easy to close and never block play. No fake discounts, fake countdowns or fake "limited stock".

These are the owner's house rules. If your existing game breaks them, Claude lists that as something to fix over time. It doesn't refuse to help.

## What to tell Claude (the more, the better)

| Tell it | Example |
|---|---|
| Your idea or your game | "You run a pizza delivery empire" |
| Genre | Tycoon, simulator, obby, horror, RPG |
| A similar game | "Like Restaurant Tycoon 2" |
| Who plays it | "Ages 9 to 14, mostly on phones" |
| Your time and team | "Solo, 4 weeks" |
| Your numbers, if it's live | Players per day, how long they stay, how many come back |
| Luck mechanics? | Yes or no |
| Where it is | New idea, prototype or live game, plus your project folder |

If you leave something out, Claude picks a sensible default and tells you.

## What you need

- [Claude Code](https://claude.com/claude-code)
- Roblox Studio. Connect the Studio MCP so Claude can look at your game, build and playtest
- Blender, if you want Claude to help make models
- Figma, if you want to design UI there (optional)

**Tip:** keep the planning files Claude writes in your game's `docs/` folder. Claude doesn't remember between chats, but it reads those files to pick up where you left off.

## What's inside

| Path | What it is |
|---|---|
| `SKILL.md` | The main skill: which focused skill fits the request, how to work, routes for new games, and the rules. Kept short on purpose |
| `skills/` | The 13 focused skills (level-up, retention, monetization, ui, vfx-and-audio, cinematics, world-and-lighting, models-and-animation, systems, debug, performance, security-data, growth). Each lists, per task, the exact lines to read, the kit modules to copy and what must be true before the job is done |
| `kit/` | Tested Luau modules Claude copies into your game: saves, purchases, passes, boosts, offers, onboarding, odds, remote guard and phone-safe UI. Start at `kit/README.md` |
| `.claude-plugin/` | What makes this installable as a plugin |
| `references/` | About 50 topic guides, plus `INDEX.md` (which guide to open for which job). Each guide starts with a "start here by level" table and ends with a checklist |
| `references/genres/` | 24 genre playbooks |
| `references/visual-library/` | The curated reference library, one file per topic |
| `assets/reference/` | The 24 bundled reference sheets, with their sources |
| `assets/data/`, `assets/charts/` | The top 100 of 28 December 2026 as CSV, and the market charts |
| `templates/` | Templates for the audit report, one-page plan, design doc, economy sheet, product plan, analytics plan, playtest plan, launch checklist |
| `scripts/` | Ready-to-run helper scripts (Blender export and checks, thumbnail tile test, a market snapshot, a read-only Studio scan for house-rule problems, and an Obsidian vault builder with a search script) |
| `CREDITS.md` | Where the knowledge comes from |

## Where the knowledge comes from

- **Roblox's official Creator Docs**, for every platform fact
- **31 open-source repositories**, for the original knowledge base
- **Live chart data, read on 28 December 2026**: 902 games from 26 of Roblox's own charts, 42 format searches, 168 thumbnails of the 60 biggest games looked at one by one, and the store prices of 28 breakout games. Earlier readings from 7 and 26 November are kept as an archive. See [CHANGELOG.md](CHANGELOG.md) for what each refresh added
- **[LihFolk Vault V2](https://github.com/lihfolk-cy/v2-vault)** (CC BY 4.0), compared against our research and credited wherever we learned from it
- **The Roblox DevForum and RealtimeVFX**, including tutorials, staff announcements, and threads where experienced developers critique each other's work
- **Game-craft writing and talks from outside Roblox** (UI, effects, animation, cinematography, onboarding), where the principles carry over

The review checked guides against Roblox documentation, corrected factual errors, read code sketches, merged duplicate material and cut weak text.

Prices, limits and policies on Roblox change, so the skill tells Claude to re-check those against the live docs. Tips from the community are labelled separately. Most code examples were reviewed by reading only, so treat them as starting points to test. The hit games in the market scan were studied from their public pages, not played. Reddit could not be read directly, so anything from there came through search results. Business and legal notes give dated background only.

Full details in [CREDITS.md](CREDITS.md).

---

<p align="center"><sub>Not affiliated with or endorsed by Roblox Corporation, the Blender Foundation or Figma.</sub></p>

## Check this checkout

Run `python scripts/check_guides.py` with Python 3.12 to check local Markdown links, linked images and file paths in SKILL.md files and the main reference index. Add `--luau /path/to/luau` to exercise the amount validator, tagged effects and spring example directly from the guide. CI uses Luau 0.750. The remaining examples still need testing in their target environment.

Run `python scripts/check_routes.py` to check the installation examples and every **Fast routes** table: the sections, their line numbers, the kit modules and the text the focused skills share. After editing a guide run it with `--write-routes`, which refreshes all of that. The focused skills get their shared sections from `scripts/skill-shared.md`; edit them there.

Run `python scripts/check_kit.py --luau /path/to/luau` to test the starter kit against a mock server. Add `--lsp /path/to/luau-lsp --definitions globalTypes.d.luau` to check its types, as CI does.

After a repository rename, update the repository and homepage in `.claude-plugin/plugin.json`. Run `python scripts/check_routes.py --write-install` to regenerate the four commands from the plugin and marketplace manifests. Inspect the README diff before committing.

Run `python scripts/market/snapshot.py` to take a new market reading and `python scripts/market/charts.py` to redraw the charts.
