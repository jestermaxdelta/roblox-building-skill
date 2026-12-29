# Roblox Game Design Skill

Free guides and ready-made Luau code that help Claude Code and Codex design, build and fix Roblox games. Say what you want to make or what is wrong, and the agent starts on it.

**It edits your game.** When the agent can reach your scripts or Studio, it is told to make changes right away, save code included. It should ask first only before publishing, touching live saves, setting prices, spending money or deleting your work. Use a copy of a live game, or add "report only" to your question.

## Install

### Claude Code

You need [Claude Code](https://claude.com/claude-code) and [Git](https://git-scm.com/downloads). Open Claude Code in your game's folder and enter these one at a time:

```text
/plugin marketplace add jestermaxdelta/roblox-building-skill
/plugin install roblox-dev@roblox-game-design
/reload-plugins
```

Now type `/roblox-dev:`. It worked if a list of skills appears.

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

You need [Codex](https://developers.openai.com/codex/cli), [Git](https://git-scm.com/downloads) and [Node.js](https://nodejs.org/) 22.20 or newer. Open a terminal in your game's folder:

```bash
npx skills add jestermaxdelta/roblox-building-skill -a codex -y
```

It says `Installed 1 skill`. The other 13 are inside that one. Start Codex in the same folder and type `$`. It worked if you see names that start with `roblox-dev:`.

[Update or remove it](GUIDE.md#update-or-remove)

<p align="center">
  <a href="assets/reference/09-template-vs-designed.png"><img src="assets/readme/daily-rewards.png" width="838" alt="The same daily rewards menu drawn twice. Left: grey default boxes. Right: a designed panel with a green header, today's reward highlighted and one large claim button."></a><br>
  <sub>Part of a drawing the skill looks at before it designs a menu. <a href="assets/reference/09-template-vs-designed.png">See the full sheet</a></sub>
</p>

## Connect Roblox Studio

Skip this if your scripts are files in the folder, for example with Rojo.

1. In Studio, open **Assistant**, then **… → Manage MCP Servers**.
2. Turn on **Enable Studio as MCP server**.
3. Under **Quick connect**, turn on Claude Code or Codex CLI, then restart it. Studio shows a green light when it is connected.

The agent can then change any place you can open in Studio. [Roblox's instructions](https://create.roblox.com/docs/studio/mcp)

## What you can ask

| You say | Skill |
| --- | --- |
| "What should I build next?" | [`roblox-game-design`](SKILL.md) |
| "Review my game" | [`level-up`](skills/level-up/SKILL.md) |
| "Nobody comes back after day one" | [`retention`](skills/retention/SKILL.md) |
| "What should I sell?" | [`monetization`](skills/monetization/SKILL.md) |
| "My shop breaks on phones" | [`ui`](skills/ui/SKILL.md) |
| "Combat feels flat" | [`vfx-and-audio`](skills/vfx-and-audio/SKILL.md) |
| "Make a boss intro" | [`cinematics`](skills/cinematics/SKILL.md) |
| "My map feels empty" | [`world-and-lighting`](skills/world-and-lighting/SKILL.md) |
| "Export this Blender model" | [`models-and-animation`](skills/models-and-animation/SKILL.md) |
| "Add pets and trading" | [`systems`](skills/systems/SKILL.md) |
| "It works in Studio but not live" | [`debug`](skills/debug/SKILL.md) |
| "It lags on phones" | [`performance`](skills/performance/SKILL.md) |
| "Players duped items" | [`security-data`](skills/security-data/SKILL.md) |
| "Nobody plays it" | [`growth`](skills/growth/SKILL.md) |

Use your own words and the matching skill opens. If the wrong one does, name it: `/roblox-dev:ui` in Claude Code, `$roblox-dev:ui` in Codex.

**Got a live game?** Roblox changes from January to May 2027 can break it. [See the dates](references/roblox-changes-2027.md), or ask for a check of your scripts.

## A real example

> Players leave before they finish my Roblox game's tutorial. What do I fix first?

With no game files to look at, Claude Code opened `retention`, read the [tutorial guide](references/tutorial-and-onboarding.md) and answered: "First action by 15 seconds, first reward by 30, first upgrade by 2 minutes." It also said to log each tutorial step to see where players stop.

## Before you rely on it

- **It has house rules.** Every model is made in Blender. Everything visible is solid. There is plenty to buy, but no popup before ten minutes of play and a first win.
- **Test the code.** The [starter kit](kit/README.md) it copies from has not run in a live game, and most code in the guides was only read. Use test accounts for purchases and saves.
- **Facts get old.** Check the date on prices, limits and player numbers.

[Read the guides online](https://jestermaxdelta.github.io/roblox-building-skill/) · [Full guide](GUIDE.md) · [Changes](CHANGELOG.md) · [Report a wrong fact](https://github.com/jestermaxdelta/roblox-building-skill/issues/new/choose) · [Credits](CREDITS.md)

Not affiliated with Roblox Corporation, Anthropic, OpenAI, the Blender Foundation or Figma.
