# Roblox Game Design Skill

Free guides and ready-made Luau code that help Claude Code and Codex design, build and fix Roblox games. Say what you want to make or what is going wrong. The agent opens the guide for that job, looks at your game and starts on the work.

[Install](#install) · [What you can ask](#what-you-can-ask) · [A real example](#a-real-example) · [Read the guides online](https://jestermaxdelta.github.io/roblox-building-skill/)

<p align="center">
  <a href="assets/reference/09-template-vs-designed.png"><img src="assets/readme/daily-rewards.png" width="838" alt="The same daily rewards menu drawn twice. Left: grey default boxes. Right: a designed panel with a green header, today's reward highlighted and one large claim button."></a><br>
  <sub>Part of a drawing the skill looks at before it designs a menu. <a href="assets/reference/09-template-vs-designed.png">The full sheet</a> lists what changed at each number.</sub>
</p>

## What you can ask

Use your own words. Each line below has its own skill.

| You say | What it does |
| --- | --- |
| "What should I build next?" | [Picks a genre](SKILL.md) from what is popular and what is crowded |
| "Review my game" | [`level-up`](skills/level-up/SKILL.md): finds what holds it back, with evidence, and fixes the top items |
| "Nobody comes back after day one" | [`retention`](skills/retention/SKILL.md): the first minute, quests and events |
| "What should I sell?" | [`monetization`](skills/monetization/SKILL.md): products, prices, the shop and purchase code |
| "My shop breaks on phones" | [`ui`](skills/ui/SKILL.md): a redesign, small phones first |
| "Combat feels flat" | [`vfx-and-audio`](skills/vfx-and-audio/SKILL.md): effects, hit timing, camera shake and sound |
| "Make a boss intro" | [`cinematics`](skills/cinematics/SKILL.md): a short scene players can skip |
| "My map feels empty" | [`world-and-lighting`](skills/world-and-lighting/SKILL.md): art direction, layout, landmarks and light |
| "Export this Blender model" | [`models-and-animation`](skills/models-and-animation/SKILL.md): collision, rigs and animation |
| "Add pets and trading" | [`systems`](skills/systems/SKILL.md): Luau code, checked and saved by the server |
| "It works in Studio but not live" | [`debug`](skills/debug/SKILL.md): finds the cause, fixes it, leaves a test |
| "It lags on phones" | [`performance`](skills/performance/SKILL.md): measures, fixes the biggest cost, measures again |
| "Players duped items" | [`security-data`](skills/security-data/SKILL.md): remotes, saves and purchases |
| "Nobody plays it" | [`growth`](skills/growth/SKILL.md): thumbnail, title, ads and launch |

For saves, purchases, boosts, offers, tutorials and menus, it copies ready modules from the [starter kit](kit/README.md) into your game.

Roblox is changing several things from January to May 2027 that can break a live game. [See the dates](references/roblox-changes-2027.md), or ask: "Check my scripts against the Roblox changes coming in 2027. Report only, do not edit."

## Install

### Claude Code

You need [Claude Code](https://claude.com/claude-code) and [Git](https://git-scm.com/downloads). Open Claude Code in your game's folder and type these there, one at a time.

**1. Add this repository.** It answers `Successfully added marketplace: roblox-game-design`.

```text
/plugin marketplace add jestermaxdelta/roblox-building-skill
```

**2. Install the plugin.**

```text
/plugin install roblox-dev@roblox-game-design
```

**3. Load it.**

```text
/reload-plugins
```

**4. Check it.** Type `/roblox-dev:` and the skills appear, `/roblox-dev:retention` among them. Now ask your question.

<details>
<summary>Two other ways (use only one)</summary>

One command, in Claude Code 2.1.275 or newer:

```text
/plugin install roblox-dev --marketplace jestermaxdelta/roblox-building-skill
```

A plain copy in your skills folder. Restart Claude Code afterwards:

```bash
git clone https://github.com/jestermaxdelta/roblox-building-skill.git ~/.claude/skills/roblox-game-design
```

</details>

### Codex

You need [Codex](https://developers.openai.com/codex/cli), [Git](https://git-scm.com/downloads) and [Node.js](https://nodejs.org/) 22.20 or newer.

**1. Open a terminal in your game's folder** and run this. If npm asks to install `skills`, press `y`.

```bash
npx skills add jestermaxdelta/roblox-building-skill -a codex -y
```

It ends with `Installed 1 skill`. The other 13 are inside that one.

**2. Start Codex in the same folder.**

**3. Check it.** Type `$` and look for the names that start with `roblox-dev:`. Now ask your question.

### Connect Roblox Studio

Skip this if your scripts are files in the folder, for example with Rojo. Otherwise the agent needs this to see your game:

1. In Studio, open **Assistant**, then **… → Manage MCP Servers**.
2. Turn on **Enable Studio as MCP server**.
3. Under **Quick connect**, turn on Claude Code or Codex CLI, then restart it. Studio shows a green light when it is connected.

The agent can then change any place you can open in Studio, so start with a copy of a live game. [Roblox's instructions](https://create.roblox.com/docs/studio/mcp)

<details>
<summary>Update or remove it</summary>

| | Claude Code | Codex |
| --- | --- | --- |
| Update | `/plugin marketplace update roblox-game-design`, then `/reload-plugins` | `npx skills update -p` |
| Remove | `/plugin uninstall roblox-dev@roblox-game-design` | `npx skills remove roblox-game-design` |

</details>

## A real example

> Players leave before they finish my Roblox game's tutorial. What do I fix first?

We asked Claude Code this on 28 December 2026, with no game files to look at. It opened `retention`, read the [tutorial guide](references/tutorial-and-onboarding.md) and answered with targets: "First action by 15 seconds, first reward by 30, first upgrade by 2 minutes." It also said to log each tutorial step. Once you have those numbers, the guide says, word for word:

> 4\. **Pick one step:** the earliest that loses twice its neighbours. […]
>
> 6\. **Choose the cheapest fix that could work,** in this order: delete the step; move it later; make the target visible (icon over it, move it into the line of sight); rewrite the words; add a timed hint; rebuild the step. […]

The targets come from this plan for the first ten minutes:

<p align="center">
  <a href="assets/reference/22-first-ten-minutes-timeline.png"><img src="assets/readme/first-ten-minutes.png" width="838" alt="Timeline of a new player's first ten minutes in eight steps, from arriving to a first longer goal. Each step says what the game does, when it fails and which event to log. The first reward comes within 30 seconds."></a>
</p>

## Before you rely on it

- **It edits your game.** When it can reach your scripts or Studio, it changes them without asking, save code included. It is told to ask before publishing, touching live saves, setting prices, spending money or deleting your work. Add "report only" if you want a list first.
- **If the wrong skill opens, name the right one:** `/roblox-dev:ui` in Claude Code, `$roblox-dev:ui` in Codex. In [our test](CHANGELOG.md#28-december-2026) with Claude, the right one opened for 34 of 36 questions.
- **It follows three house rules.** Every model is made in Blender. Everything visible is solid. There is plenty to buy, but no popup before ten minutes of play and a first win.
- **Check before you ship.** The starter kit passes its tests on a mock server but has not run in a live game, and most code in the guides was only read, not run. Try it in a private copy with test accounts. Prices, limits and player numbers get old, so check their dates.

## Read it yourself

- [Playbooks for 24 genres](https://jestermaxdelta.github.io/roblox-building-skill/genres/) and [how to pick one](references/genre-playbooks.md#how-to-pick-a-genre)
- [What was popular on 28 December 2026](references/market-scan-2026-12.md), with the [top 100 as CSV](assets/data/roblox-top-100-2026-12-28.csv)
- [28 known games taken apart](references/case-studies-teardowns.md)
- [All 24 drawings](references/visual-library/reference-sheets.md) and the [document templates](templates)

[Full guide](GUIDE.md) · [Every guide by job](references/INDEX.md) · [Changes](CHANGELOG.md) · [Report a wrong fact](https://github.com/jestermaxdelta/roblox-building-skill/issues/new/choose) · [Contributing](CONTRIBUTING.md) · [Credits](CREDITS.md)

Independent project, not affiliated with Roblox Corporation, Anthropic, OpenAI, the Blender Foundation or Figma.
