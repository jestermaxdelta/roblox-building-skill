---
name: level-up
description: "Audit and improve an existing Roblox game. Use when the user says \"make my game better\", \"review my game\", \"audit my game\", \"why is my game not growing / dying / losing players / not earning\", \"what should I fix first\", or shares stats (DAU, CCU, D1, D7, session time, conversion) for a Roblox game that already exists, even a prototype."
argument-hint: "[your game and any numbers you have]"
---

# Level up an existing Roblox game

The game exists. Find what holds it back, with evidence, then fix the top items. Not a rebuild, and not a report that leaves the work to the user.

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
| Review it, or make it better, with the project in hand | audit-existing-game.md §Operating rules [47–53], §4 [133–172], §5 [174–252], §House-rule debt track [268–295], §Review gate [403–420]; analytics-and-discovery.md §Benchmarks [71–98] ≈6.0K | DataService, ReceiptService, RemoteGuard, Onboarding, whatever else the findings need | The report opens with the three findings that matter most, ranked, each with evidence (file and line, or a number against its benchmark) · fires are out first in code: client-trusted values, saves without a session lock, purchases granted by the client or not granted at all · then the first minute, the upgrade wait, forced popups, the shop on a phone, funnel events · every product on sale really gives something, and past buyers who got nothing are named · visible Parts and walk-through objects are listed with a replacement and collision plan, the ones you fixed included · ten scores with one line of evidence each are saved in the project as `AUDIT.md` · the next content step has numbers, plus one bolder alternative |
| A few numbers, no access | audit-existing-game.md §Numbers-only first pass [80–90], §2 [92–101], §4 [133–172], §Review gate [403–420]; analytics-and-discovery.md §Benchmarks [71–98] ≈4.5K | — | Each number is placed against its benchmark · one stage is named as the leak, with the reasoning · three actions with exact steps · at most three questions, each of which could change the answer |
| Inspect a place read-only | audit-existing-game.md §5 [174–252], §Operating rules [47–53], §House-rule debt track [268–295], §7 [297–324], §Review gate [403–420]; checklists.md §Gate 4 [134–161] ≈4.7K | — | `${CLAUDE_PLUGIN_ROOT}/scripts/studio/house_rule_scan.luau` ran, or the reason it could not is stated · nothing in the place was changed · findings carry paths and counts |
| Score the ten dimensions | audit-existing-game.md §3 [103–131], §7 [297–324], §Review gate [403–420]; tutorial-and-onboarding.md §13 [345–360]; core-loop-tuning.md §4 [96–113]; ui-design-figma.md §9 [287–302]; art-direction-and-quality-bar.md §8 [300–345]; icons-thumbnails-and-store-page.md §15 [321–348] ≈6.8K | — | Every score has evidence or says "assumed" and is scored low · the format is `${CLAUDE_PLUGIN_ROOT}/templates/game-audit-report.md` |
| Rank and plan | audit-existing-game.md §4 [133–172], §6 [254–295], §2 [92–101], §Review gate [403–420] ≈3.8K | — | Actions ordered by impact × confidence ÷ effort in the owner's real weekly hours · each has an owner, a number to move and a rollback |
| Ship a live fix safely | audit-existing-game.md §9 [347–361]; analytics-and-discovery.md §Experiments and Configs [121–160]; engineering-architecture.md §Runbook [199–228]; liveops-quests-retention.md §Shipping an update [414–435]; checklists.md §Gate A [21–68] ≈5.5K | LiveConfig | Baseline number written down · the change sits behind a LiveConfig key whose off value is the old behaviour · rollback trigger and check date set |
| Upcoming Roblox changes that could break it | roblox-changes-2027.md §All dates in one table [15–34], §Six searches [36–47], §Review gate [117–125] ≈0.8K | — | All six searches ran on the project · each hit is fixed, or dated with the section that explains it |
| Genre checklist | genres/<genre>.md (whole); genre-playbooks.md §Level-up [123–135], §Cross-genre rules [58–85] ≈5.8K | — | The game is compared with the genre's loop timings and failure modes, item by item |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Fix in funnel order unless something is on fire: data loss, exploits and crashes, then the first minute, the core loop, retention, monetisation, growth. More players into a leaky first session are wasted.
- No live numbers: say so, score conservatively and state what you assumed.
- Prefer three fixes inside the same universe over a rebuild; ranking history lives with the universe.
- The pass is done when the top actions are in the code or handed over with exact steps, not when the report is written.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If players leave early or do not come back: use the `retention` skill.
- If it does not earn: use the `monetization` skill.
- If lag or crashes: use the `performance` skill.
- If exploits, dupes or lost data: use the `security-data` skill.
- If nobody finds the game: use the `growth` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
