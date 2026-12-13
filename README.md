![Roblox Game Design Skill](.github/banner.svg)

This [Claude Code](https://claude.com/claude-code) plugin helps you plan a Roblox experience, review a playable build or fix a specific issue using focused guides and Luau examples.

## Install

Choose one method. In Claude Code, run each command separately.

```text
/plugin marketplace add jestermaxdelta/roblox-building-skill
/plugin install roblox-dev@roblox-game-design
/reload-plugins
```

Claude Code 2.1.275 and later also support a single install command.

```text
/plugin install roblox-dev --marketplace jestermaxdelta/roblox-building-skill
```

For a standalone skill, run this in your terminal and restart Claude Code.

```bash
git clone https://github.com/jestermaxdelta/roblox-building-skill.git ~/.claude/skills/roblox-game-design
```

## Try a first review

Open your project in Claude Code. Give it one player problem and a scope.

> Players leave before finishing the tutorial. Review the first minute without editing anything. Cite the scripts you checked and suggest one change I can measure.

With no project available, start with the [one-page design template](templates/game-one-pager.md). Describe the core activity, intended audience and target devices.

## Before publishing

Test changes in a private Studio copy. Verify purchases and saved data against test accounts and check changing platform limits in [Roblox Creator Hub](https://create.roblox.com/docs).

## Explore

- [Full guide](GUIDE.md) and [trigger phrases](GUIDE.md#trigger-words)
- [Reference index](references/INDEX.md) and [audit template](templates/game-audit-report.md)
- [Blender and Studio tools](scripts/README.md) and [checkout checks](GUIDE.md#check-this-checkout)
- [Credits and reuse terms](CREDITS.md), including LihFolk Vault V2 and Roblox documentation

Independent project. Roblox Corporation, the Blender Foundation and Figma do not sponsor this plugin.
