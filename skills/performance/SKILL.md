---
name: performance
description: "Load first, before opening files, when a Roblox game (.luau files) runs badly: \"laggy\", \"freezes for a second\", \"stutters\", \"low FPS\", \"crashes on my old phone\", \"takes ages to join\", \"high ping\", memory, too many parts. Finds the biggest cost and fixes it for cheap phones and full servers."
argument-hint: "[where it lags or crashes]"
---

# Performance and optimization

Measure, find the biggest cost, fix it, measure again. The target is a 3 GB Android phone.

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
| Low FPS | performance.md §Measured investigation [320–367], §Profiling workflow [64–83], §Frame budgets [23–62], §Rendering [95–121], §Physics and collision [152–180], §Review gate [369–387] ≈6.4K | The top cost is named from a capture, or from code with its count × rate, and marked as unmeasured · it is fixed in the code · cheap phones also get named cuts (shadows, lights, transparency, particles, streaming, part count), made in the project or given as exact Studio steps · when scripts are not the cause, the report says so · before and after are reported, or the exact capture steps for the user |
| Phone crashes, memory | performance.md §Mobile crashes and memory [216–224], §Measured investigation [320–367], §Frame budgets [23–62], §Streaming [123–131], §Review gate [369–387]; debugging-and-testing.md §Memory-leak hunting [206–263]; art-pipeline-blender.md §Texturing strategy [75–97] ≈6.7K | Growth is told apart from size · every connection and instance created per player or per spawn has a cleanup path · texture memory is counted |
| Server lag, high ping | performance.md §Measured investigation [320–367], §Frame budgets [23–62], §Physics and collision [152–180], §Profiling workflow [64–83], §Review gate [369–387]; networking-and-security.md §Designing the network surface [43–54] ≈6.1K | Heartbeat work is listed with count × rate · per-frame remotes are gone or merged · every remote a player can spam has a per-player limit · crowds moved to server data with client models |
| Slow join | performance.md §Loading and join [196–214], §Streaming [123–131], §Profiling workflow [64–83], §Review gate [369–387] ≈2.7K | Time to control is measured or estimated by stage · nothing waits for assets the first screen does not need |
| Performance audit (live) | performance.md §Level-up audit [226–318], §Profiling workflow [64–83], §Measured investigation [320–367], §Frame budgets [23–62], §Rendering [95–121], §Review gate [369–387] ≈7.3K | Dashboards, then a low-end phone, then read-only scans · findings ranked by milliseconds or megabytes · the top ones fixed |
| Draw calls, triangles, textures | art-pipeline-blender.md §Level-up [275–291], §Platform limits [32–53], §Mesh specifications [69–73], §Texturing strategy [75–97], §Collision authoring [113–118], §Modular kits [242–255], §Review gate [293–306]; performance.md §Rendering [95–121] ≈4.8K | Counts before and after against the budgets · looks compared side by side at phone size |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Never optimise without naming the top cost first.
- House budgets: under 1,000 draw calls and 1 M triangles in the worst view, 30 FPS or better on low-end Android, 60 Hz server heartbeat.
- Streaming on, interactive models Atomic, `RequestStreamAroundAsync` before teleports; static geometry anchored; cheap collision (`Box`, `Hull` or a `_COL` proxy).
- Graphics tiers follow the player's own preset and measured frame time, never `UserGameSettings.SavedQualityLevel`.
- Effects and UI updates are event-driven. Reach for `--!native`, `buffer` or Actors only after a measurement at the live optimisation level.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If a system is built the wrong way: use the `systems` skill.
- If the crash is really a script error: use the `debug` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
