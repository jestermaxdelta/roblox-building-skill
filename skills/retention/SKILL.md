---
name: retention
description: "Fix or design the core loop, first-time experience, tutorial, progression pacing and retention of a Roblox game. Use when the user says \"players leave after a minute\", \"nobody comes back\", \"low D1/D7\", \"short sessions\", \"my game is boring\", \"players don't know what to do\", \"the tutorial is bad\", \"they run out of things to do\", or asks for rebirths, new worlds, quests, daily rewards, events, a season pass or an update plan."
argument-hint: "[what players do or where they leave]"
---

# Core loop, first session and retention

Players leave too early or do not return. Find the earliest broken stage and rebuild it in the game, not on paper.

## How to work

1. **Look.** Read the project's scripts, README and numbers before judging. No access: give a first pass from what was said and ask at most three questions.
2. **Read.** Take the matching row under "Fast routes". `[a–b]` are line numbers in that guide: read only those lines, several ranges per call, and keep each call under 25,000 characters (about 6K tokens), because longer output is cut to a preview. Guides are in `${CLAUDE_PLUGIN_ROOT}/references/` unless the row says otherwise.
3. **Build all of it, in this turn.** When you can reach the files or Studio, advice is not the deliverable: finished work is. Meet every item under "Done when". Copy the kit modules the row names instead of writing your own: `${CLAUDE_PLUGIN_ROOT}/kit/README.md` has what to copy, the API and the wiring, so their source need not be read. Keep the project's own style and workflow. Also fix what would make the request pointless: egg prices mean nothing while a client can set its own coins.
4. **Ask first only before touching the live game or someone's money:** publishing, running code against live saves, creating or repricing products, spending, deleting the user's work. Editing project files is not on that list, save code included: write it so old saves still load, and say what publishing will do.
5. **Check.** Run the project's build, lint and type check, test the risky logic (a mock, or a Studio MCP playtest when connected), then go through "Done when" and the guide's review gate item by item.
6. **Report** in plain words at the user's level, most important first, in about 250 words: what was wrong and why, what works now, what they must do (ids and prices to create, what publishing changes), how to try it in two to four steps (a second player when it is social), which file holds the numbers they may want to change, what you did not test, the most serious problem you saw and left alone, the one number to watch against today's value, then one next step and a bolder alternative. Explain any term they did not use. No file-by-file log.

**Paths outside Claude Code:** if `${CLAUDE_PLUGIN_ROOT}` is not filled in, it is the folder two levels above this file (`../..`) when that holds `references/INDEX.md`, otherwise `../roblox-game-design`. Neither there: only part of the package was installed, so install all of it.

## Fast routes

Take one row. Read only its lines, then build until every "Done when" item is true. `≈` is the reading cost in tokens.

| Task | Read | Kit | Done when |
|---|---|---|---|
| They leave in the first minutes; the tutorial is bad | tutorial-and-onboarding.md §2 [48–66], §4 [87–105], §9 [259–290], §14 [362–373], §15 [375–390], §Review gate [392–402]; design-foundations.md §7.2 [150–158], §7.3 [160–178] ≈5.1K | DataService, Onboarding, `ui/Kit` goal bar | Control within 10 s of joining, first action by 15 s, first reward by 30 s, first upgrade by 2 min; the walk and tap maths is shown · nothing covers the screen, and no offer appears before 10 min of play and a first win · one goal with its progress and reward is always on screen, and the next upgrade takes over when the tutorial ends · the server logs each step once to the onboarding funnel · every hit, reward and upgrade answers with sight and sound · there is something to do in minutes 5 to 30: built, or designed with costs and multipliers |
| Boring loop, short sessions, low D1 | core-loop-tuning.md §1 [31–86], §4 [96–113], §5 [115–143], §6 [145–169], §Review gate [260–270]; design-foundations.md §3 [42–67] ≈5.3K | LiveConfig, Onboarding | The loop is written as a spec with seconds per beat and scored · the weakest beat is named and changed in code · time to each upgrade is computed before and after · at least one new decision or surprise, not only bigger numbers |
| They run out of things to do; rebirths, new worlds | economy-and-progression.md §Time to afford [32–51], §Progression curves [79–118], §Rebirth and prestige math [120–137]; gameplay-systems-cookbook.md §0 [21–32], §5 [73–80], §Review gate [385–398]; level-design-worldbuilding.md §1 [21–46]; core-loop-tuning.md §4 [96–113] ≈5.1K | DataService, Onboarding, RemoteGuard, LiveConfig, `ui/Kit` | Minutes to each step come from a simulation you ran: first rebirth, each world, and what is left to chase after the last one · each new world differs in layout, landmark and what the player does there, not only colour and numbers · there and back works, the lock shows what is missing and the server checks it · cost, losses and gains are shown before a second tap confirms, and the moment gets a real celebration · the multiplier is on the HUD · old saves load · the players who leave before they reach any of it are named with the number, and the first minute is fixed if that is the bigger leak |
| Test a fix | core-loop-tuning.md §7 [171–245], §Review gate [260–270]; analytics-and-discovery.md §Experiments and Configs [121–160]; liveops-quests-retention.md §Shipping an update [414–435] ≈3.8K | LiveConfig | One key, one change · baseline, expected effect, sample size or weekly cohort comparison, and rollback trigger are written down before shipping |
| Nobody returns (D7, D30) | liveops-quests-retention.md §Level-up [477–504], §Reading retention [35–39], §Retention toolkit [41–84], §Social design [465–475], §Review gate [506–525]; economy-and-progression.md §Time to afford [32–51] ≈5.4K | DataService, Onboarding | Leaving players see what tomorrow brings · the reason to return is content, collection or progress, saved and visible · nothing is lost by missing a day · the return is measurable with one event |
| Daily rewards, playtime gifts, quests | liveops-quests-retention.md §Retention toolkit [41–84], §Quests and missions [112–124], §Notifications done right [86–110], §Social rewards [23–33], §Review gate [506–525]; gameplay-systems-cookbook.md §0 [21–32], §6 [82–91], §7 [93–100] ≈7.2K | DataService, RemoteGuard, `ui/Kit` | The server's UTC day index decides; the client sends no time, slot or progress · marked and paid in one step without a yield · the pool holds at least twice the quests shown, at every power level · a missed day never resets anything · the button shows available, pending and claimed · survives a rejoin |
| Events, season pass, update plan | liveops-quests-retention.md §Update and event cadence [169–207], §LiveOps calendar [209–412], §Season pass [126–167], §Patch notes [437–446], §Resets [448–463], §Review gate [506–525] ≈9.8K | LiveConfig | Every date is real, in UTC and never extended · event data is validated before use · the plan fits the owner's hours · free players can finish something worth having |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Fix the earliest broken stage first: load time and crashes, first minute, funnel, session length, D1, D7, D30.
- One new concept per beat. A hint appears after the time most players need plus 1 second (start at 11 s; test 5 s against 10 s).
- Dailies, quests and passes amplify a loop that works; they do not rescue one that scores under 5/10.
- Retention through content, collection, social play and seasons. Never through punishment: no resetting streaks, pay-to-idle or guilt notifications.
- Shared targets pay by share of the damage: not only the last hit (losing a kill is a reason to leave), and not the full reward for one tap.
- Under about 1,000 DAU compare weekly new-player cohorts instead of running an A/B test.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the loop works but feels flat: use the `vfx-and-audio` skill.
- If lag or crashes: use the `performance` skill.
- If a confusing menu or HUD: use the `ui` skill.
- If prices or upgrade costs are the wall: use the `monetization` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
