<p align="center"><img src="assets/hero.jpg" alt="Roblox Game Design Skill for Claude Code: plan, build, monetize, optimize and launch Roblox games. Shown with four of its bundled reference sheets." width="100%"></p>

# Roblox Game Design Skill for Claude Code and Codex

A free [Claude Code](https://claude.com/claude-code) plugin that helps you make a better Roblox game: what to build, how to design it, how to write it in Luau, what to sell, and how to get it seen. It works through Roblox Studio (with the Studio MCP server), Blender and Figma, for a first game or a live one. It also installs in [Codex](#other-agents).

Most Roblox skills teach an agent the API. This one also teaches it **game design**: [24 genre playbooks](#genre-playbooks), [28 teardowns of hit games](references/case-studies-teardowns.md), dated market data, and [pictures of what good looks like](references/visual-library/reference-sheets.md).

It builds, it does not only advise. A [starter kit](kit/README.md) of tested Luau modules covers the parts that are easy to get wrong: saves that survive two servers, purchases confirmed only once they are saved, honest odds, offers that do not annoy, and menus that fit a phone.

**Market data last measured: 28 December 2026.** [Read the scan](references/market-scan-2026-12.md) · [Download the top 100 as CSV](assets/data/roblox-top-100-2026-12-28.csv)

## Install

In Claude Code, run these one at a time:

```text
/plugin marketplace add jestermaxdelta/roblox-building-skill
/plugin install roblox-dev@roblox-game-design
/reload-plugins
```

To check that it worked, type `/roblox-dev:level-up`. It should appear in the list.

<details>
<summary>Other ways to install</summary>

One command, in Claude Code 2.1.275 or later:

```text
/plugin install roblox-dev --marketplace jestermaxdelta/roblox-building-skill
```

As a single standalone skill (then restart Claude Code):

```bash
git clone https://github.com/jestermaxdelta/roblox-building-skill.git ~/.claude/skills/roblox-game-design
```

Use one method, not several. To update the plugin: `/plugin marketplace update roblox-game-design`, then `/reload-plugins`.

</details>

### Other agents

For Codex, run this in your game's folder:

```bash
npx skills add jestermaxdelta/roblox-building-skill -a codex
```

Codex CLI 0.180.0 then lists all 14 skills. Leave out `--full-depth`, which creates duplicates. The same installer supports Cursor and others, but we have only tested Codex.

## Try it

Open your game's folder in Claude Code and describe the problem in your own words. The matching skill loads by itself.

> Players leave before finishing the tutorial. Review the first minute without editing anything, and suggest one change I can measure.

| Say something like | Skill |
|---|---|
| "Review my game and make it better" | [`level-up`](skills/level-up/SKILL.md) |
| "Nobody comes back after the first day" | [`retention`](skills/retention/SKILL.md) |
| "What should I sell, and for how much?" | [`monetization`](skills/monetization/SKILL.md) |
| "My shop looks generic and breaks on phones" | [`ui`](skills/ui/SKILL.md) |
| "Combat feels flat" | [`vfx-and-audio`](skills/vfx-and-audio/SKILL.md) |
| "Make a boss intro" | [`cinematics`](skills/cinematics/SKILL.md) |
| "My map feels empty" | [`world-and-lighting`](skills/world-and-lighting/SKILL.md) |
| "Export this Blender model with collision" | [`models-and-animation`](skills/models-and-animation/SKILL.md) |
| "Add pets, trading or a round system" | [`systems`](skills/systems/SKILL.md) |
| "It works in Studio but not live" | [`debug`](skills/debug/SKILL.md) |
| "It lags on phones" | [`performance`](skills/performance/SKILL.md) |
| "Players duped items" | [`security-data`](skills/security-data/SKILL.md) |
| "Nobody plays it. Make a thumbnail" | [`growth`](skills/growth/SKILL.md) |
| "I want to make a game. What should I build?" | [the main skill](SKILL.md) |

<details>
<summary>What an answer looks like</summary>

An illustration of the format. The game and its numbers are made up.

> **Finding 1 of 3: the first reward comes too late.** `TutorialService` waits for three text boxes before it enables the pickaxe (lines 41–78). Your numbers: 38% leave before `FirstOre`.
>
> **Cause.** Reading comes before doing. The guide's target is a first reward inside 30 seconds; yours is at about 70.
>
> **Change.** Spawn the player facing a glowing rock with the pickaxe in hand. Move text boxes 2 and 3 to the moment each system is first used.
>
> **How you will know.** Compare `Spawned → FirstOre` for a week behind a Config flag. If it does not rise by 10 points, revert it.
>
> **Not checked.** I read the scripts but did not playtest on a phone.

</details>

## What is trending on Roblox (December 2026)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/charts/kept-2026-12-28-dark.svg">
  <img src="assets/charts/kept-2026-12-28-light.svg" alt="Bar chart of players on 28 December 2026 compared with 26 November. Established games stood at a median 1.6 times their November level, November's format games at 0.37 times." width="100%">
</picture>

- **A turn-based RPG is number one.** Anime Pixel Legends had 1.07M players online, seven weeks after it was created.
- **Do it by hand, then carry it home** is rising: Chop a Tree and Grow an Egg holds 199K, and 36 of 40 similar search results have under 1K.
- **Throwing things for distance is fading.** Throw Food For Animals fell from 168K to 9.5K in a month.
- **No game built around Christmas passed 10K.** Winter belonged to updates of games people already played.

[The full scan](references/market-scan-2026-12.md) has the format table, what the new hits charge, 14 thumbnail rules, a gap ranking and eight original game ideas. Take your own snapshot, or see what each game kept since ours:

```bash
python scripts/market/snapshot.py --compare assets/data/roblox-top-100-2026-12-28.csv
```

## Roblox changes that can break your game in early 2027

Client-side character deletion stops on 12 January, `ProductId` turns into 0 for passes on 21 January, players can join behind an ad from 15 February, and every R15 avatar gets new joints on 18 February. [Dates, six searches and the fix for each](references/roblox-changes-2027.md), or ask:

> Check my scripts against the Roblox changes coming in 2027. Report only, do not edit.

## Genre playbooks

Each has a core loop with timings, the first five minutes, economy shape, systems in build order, what to sell, common failures and a checklist for a live game.

| | | |
|---|---|---|
| [Tycoon and management](references/genres/tycoon-and-cozy-management.md) | [Simulator and incremental](references/genres/simulator-incremental.md) | [Pet collecting](references/genres/pet-collection-hatching.md) |
| [Hero collector RPG](references/genres/hero-collector-rpg.md) (new) | [RPG and dungeons](references/genres/rpg-dungeon.md) | [Fighting and battlegrounds](references/genres/fighting-battlegrounds.md) |
| [Horror and co-op escape](references/genres/horror-coop-escape.md) | [One versus all](references/genres/one-vs-all.md) (new) | [Social deduction](references/genres/social-deduction.md) |
| [Survival and crafting](references/genres/survival-crafting.md) | [Tower defense](references/genres/tower-defense.md) | [Shooter and PvP](references/genres/shooter-pvp.md) |
| [Roleplay and life sim](references/genres/social-roleplay.md) | [Fashion and dress-up](references/genres/fashion-dress-up.md) | [Party and minigames](references/genres/party-minigames.md) |
| [Obby and tower](references/genres/obby-tower.md) | [Racing and driving](references/genres/racing-driving.md) | [Sports](references/genres/sports.md) |
| [Fishing](references/genres/fishing.md) | [RNG and rolling](references/genres/rng-rolling.md) | [Steal and defend](references/genres/steal-and-defend.md) |
| [+1 and evolution](references/genres/plus-one-evolution.md) | [Throw for distance](references/genres/throw-for-distance.md) | [Physics sandbox](references/genres/physics-sandbox.md) |

Not sure which one? [How to pick a genre](references/genre-playbooks.md#how-to-pick-a-genre).

## Pictures, not only text

24 original sheets the skill opens before it designs anything, plus notes on about 720 outside references. [See them all](references/visual-library/reference-sheets.md).

| | |
|---|---|
| [![A default daily-rewards panel beside a designed one, with each property difference listed](assets/reference/09-template-vs-designed.png)](assets/reference/09-template-vs-designed.png) | [![Anatomy of a first-person Roblox thumbnail, tested at 150 pixels and in greyscale](assets/reference/24-first-person-tile.png)](assets/reference/24-first-person-tile.png) |

## Before you rely on it

- Prices, limits and policies on Roblox change. Facts are dated, and the skill is told to re-check them in the [Creator Hub](https://create.roblox.com/docs).
- Most Luau examples were reviewed by reading, not by running. Test in a private copy, and test purchases and saved data with test accounts.
- The skill follows three house rules: models are made in Blender, everything visible is solid, and there is plenty to buy but nothing that blocks play. If your game breaks one, it is listed as a finding, never a refusal.

## More

[Website](https://jestermaxdelta.github.io/roblox-building-skill/) · [Full guide](GUIDE.md) · [Every guide by job](references/INDEX.md) · [What changed](CHANGELOG.md) · [Report a wrong or outdated fact](https://github.com/jestermaxdelta/roblox-building-skill/issues/new/choose) · [Contributing](CONTRIBUTING.md) · [Credits and sources](CREDITS.md)

If it helped your game, a star helps other Roblox developers find it.

Independent project, not affiliated with or endorsed by Roblox Corporation, Anthropic, the Blender Foundation or Figma.
