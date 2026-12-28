---
name: debug
description: "Load first, before opening files, when anything in a Roblox game (a folder with .luau files) misbehaves: \"nothing happens when I click\", \"it stopped working\", \"only sometimes\", \"gives coins 5 times\", \"attempt to index nil\", \"infinite yield\", \"works in Studio but not live\", \"idk why\". Finds the cause, fixes it and leaves a test."
argument-hint: "[the error or what goes wrong]"
---

# Debugging and testing

Get from "it's broken" to the cause quickly, fix the cause and leave a test behind.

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

| Task | Read | Done when |
|---|---|---|
| Error or broken script | debugging-and-testing.md §Reading errors [83–105], §Symptom → likely causes → confirm → fix [107–137], §The method [25–54], §Review gate [421–431]; luau-mastery.md §Deprecated → modern [380–406] ≈5.9K | The failing line and the state that caused it are named · the fix removes the cause, and the same mistake was searched for elsewhere in the project · every handler on that path checks its arguments, data that has not loaded and a player who left · the client decides no price or reward on it, and owned or unaffordable things cannot be clicked · a test or an exact manual test is left |
| Works in Studio, not live | debugging-and-testing.md §Live-only bugs [181–204], §Symptom → likely causes → confirm → fix [107–137], §Races and load order [139–179], §Review gate [421–431]; studio-workflow.md §2 [52–91] ≈5.9K | Published version, asset owner, game settings, latency and `IsStudio()` branches were checked in that order · logging that would catch it next time is in |
| Only sometimes; infinite yield | debugging-and-testing.md §Races and load order [139–179], §The method [25–54], §Symptom → likely causes → confirm → fix [107–137], §Error handling [265–301], §Review gate [421–431]; luau-mastery.md §Coroutines and the scheduler [177–195] ≈5.9K | The order of events that breaks it is written down and forced in a repro · no wait was added to hide it |
| Memory keeps growing | debugging-and-testing.md §Memory-leak hunting [206–263], §Review gate [421–431]; luau-mastery.md §Memory model and GC [259–273]; performance.md §Mobile crashes and memory [216–224] ≈2.6K | The growing category and its owner are named · cleanup is tied to a lifetime |
| Flinging, jitter, rubber-banding | physics-and-vehicles.md §Level-up [329–355], §1 [21–27], §2 [29–36], §3 [38–66], §4 [68–86], §6 [95–111], §7 [113–128], §Review gate [357–368] ≈5.1K | Network owner and assembly are known at the moment it happens · tested with two clients |
| It worked last month and nobody changed it | roblox-changes-2027.md §All dates in one table [15–34], §Six searches [36–47]; debugging-and-testing.md §Live-only bugs [181–204], §The method [25–54] ≈2.4K | Platform changes were searched with dates · the project was scanned for the others while there |
| Leave a test behind | debugging-and-testing.md §Test strategy [326–403], §Pre-release regression checklist [405–419], §Review gate [421–431]; engineering-architecture.md §Testing [168–175] ≈2.5K | The test fails without the fix and passes with it |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Reproduce before fixing: a written repro with its failure rate, then one sentence naming the cause.
- Never "fix" a bug with a wait or a silent `pcall`.
- After every yield re-check what you captured: the player may have left, the instance may be gone.
- Subscribe to the event, then loop over what already exists, with a guard against handling an item twice.
- A fix is done when the original repro survives at least twice the runs it took to fail.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If lag or a crash: use the `performance` skill.
- If lost data, a dupe or an exploit: use the `security-data` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
