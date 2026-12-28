---
name: models-and-animation
description: "Create, fix and import 3D models and animation for Roblox using Blender. Use when the user says \"my models look bad / amateur / like free models\", \"the style doesn't match\", \"make a prop / building / vehicle / pet / character in Blender\", \"export to Roblox\", \"the mesh imports wrong / wrong size / no collision\", \"rig this\", or \"the animation is broken / doesn't play / looks stiff\"."
argument-hint: "[the asset or animation]"
---

# Blender models, import pipeline, rigs and animation

Produce a cohesive look from Blender and get it into Roblox at the right size, with collision.

## How to work

1. **Look.** Read the project's scripts, README and numbers before judging. No access: give a first pass from what was said and ask at most three questions.
2. **Read.** Take the matching row under "Fast routes". `[a–b]` are line numbers in that guide: read only those lines, several ranges per call, and keep each call under 25,000 characters (about 6K tokens), because longer output is cut to a preview. Guides are in `${CLAUDE_PLUGIN_ROOT}/references/` unless the row says otherwise.
3. **Build all of it, in this turn.** When you can reach the files or Studio, advice is not the deliverable: finished work is. Meet every item under "Done when". Copy the kit modules the row names instead of writing your own: `${CLAUDE_PLUGIN_ROOT}/kit/README.md` has what to copy, the API and the wiring, so their source need not be read. Keep the project's own style and workflow. Also fix what would make the request pointless: egg prices mean nothing while a client can set its own coins.
4. **Ask first only before touching the live game or someone's money:** publishing, running code against live saves, creating or repricing products, spending, deleting the user's work. Editing project files is not on that list, save code included: write it so old saves still load, and say what publishing will do.
5. **Check.** Run the project's build, lint and type check, test the risky logic (a mock, or a Studio MCP playtest when connected), then go through "Done when" and the guide's review gate item by item.
6. **Report** in plain words at the user's level, most important first, in about 250 words: what was wrong and why, what works now, what they must do (ids and prices to create, what publishing changes), how to try it in two to four steps (a second player when it is social), which file holds the numbers they may want to change, what you did not test, the most serious problem you saw and left alone, the one number to watch against today's value, then one next step and a bolder alternative. Explain any term they did not use. No file-by-file log.

**Paths outside Claude Code:** if `${CLAUDE_PLUGIN_ROOT}` is not filled in, it is the folder two levels above this file (`../..`) when that holds `references/INDEX.md`, otherwise `../roblox-game-design`. Neither there: only part of the package was installed, so install all of it.

## Look before you design

Open the row's "Look at" entries before drawing or building anything: sheets are `${CLAUDE_PLUGIN_ROOT}/assets/reference/NN-*.png` (Read shows them), library files are in `${CLAUDE_PLUGIN_ROOT}/references/visual-library/` and `#N` is a row in them (download a linked image to a temporary folder and Read it, or use its "Look at it for" note). Pick three that fit this game's genre and tone, take one principle from each (layout, palette, timing, shape), never copy one, and name them in the report. Work built from defaults is what makes a game look generic.

## Fast routes

Take one row. Read only its lines, then build until every "Done when" item is true. `≈` is the reading cost in tokens.

| Task | Read | Look at | Done when |
|---|---|---|---|
| Model one prop to the bar | blender-modeling-craft.md §The numbers [19–75], §Shape language [77–103], §Proportion [105–124], §Edges and shading [126–151], §Colour and value [176–206], §Recipes and budgets [221–259], §Quality rubric [277–294]; art-pipeline-blender.md §Asset acceptance checklist [262–273] ≈6.0K | `models-props-characters.md` #1–3, #8, #16, #17, #25 | The model was built by a headless Blender script or MCP session, and the file exists · it was rendered and looked at, and scored with the rubric · size in studs, triangles, origin and collision are reported · exported and ready to upload |
| Build a first kit | blender-modeling-craft.md §The numbers [19–75], §Edges and shading [126–151], §First kit walkthrough [296–355]; level-design-worldbuilding.md §8 [176–192], §9 [194–204]; art-pipeline-blender.md §Naming [99–111], §Modular kits [242–255], §Asset acceptance checklist [262–273] ≈5.8K | Sheet 17 · `environments-and-maps.md` #7, #11, #29, #44, #55 | Pieces snap on one grid · a small scene made only of the kit was rendered · names follow the convention |
| Export to Roblox, or an import went wrong | art-pipeline-blender.md §Pipeline overview [19–30], §Units [55–61], §Mesh specifications [69–73], §Naming [99–111], §Collision authoring [113–118], §Upload routes [145–168], §Import traps [212–240], §Review gate [293–306] ≈4.3K | none | Size, pivot, orientation and collision are right in Roblox, or the exact import steps are given · `${CLAUDE_PLUGIN_ROOT}/scripts/blender/check_asset.py` passed |
| Attack, hit reaction or walk feel | animation-and-rigs.md §4 [145–231], §5 [233–285], §6 [287–296], §Review gate [487–500] ≈4.5K | Sheet 21 · `animation.md`, that move type | Frame counts for wind-up, contact and recovery are stated · markers drive the hit, sound and effect |
| Animation stiff, broken or not replicating | animation-and-rigs.md §12 [447–477], §5 [233–285], §7 [298–314], §Review gate [487–500] ≈3.3K | Sheet 21 | The cause is one of owner, id, rig, priority or replication, and is shown · it plays for other players |
| Rig and animate from Blender | animation-and-rigs.md §1 [23–58], §2 [60–112], §3 [114–143], §Review gate [487–500]; art-pipeline-blender.md §Upload routes [145–168] ≈5.7K | `animation.md` tool rows | Bone names and rest pose match the Roblox rig · clips are published under the game's owner |
| Keep several artists consistent | art-direction-and-quality-bar.md §6 [199–279], §8 [300–345]; blender-modeling-craft.md §Edges and shading [126–151], §Colour and value [176–206], §Quality rubric [277–294]; art-pipeline-blender.md §Texturing strategy [75–97], §Naming [99–111], §Asset acceptance checklist [262–273] ≈6.7K | Sheet 18 · `models-props-characters.md` #1, #8, #10–11 | One texturing method and one style bible · every asset passes or fails the same checklist |

More for this topic: `${CLAUDE_PLUGIN_ROOT}/scripts/README.md` (export and check scripts) · `ai-toolchain-skills.md` (Blender and Studio MCP servers) · `art-direction-and-quality-bar.md` (the style bible).
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- 1 Blender unit is 1 stud. Check scale against the avatar before detailing, and the silhouette small.
- Run Blender headless (`blender -b --python`), render a preview and look at it before calling a model done. Export GLB in a separate headless process; upload through the Studio MCP's `open_cloud_invoke`, the official add-on or the 3D Importer.
- No asset without a collision plan: a `_COL` proxy or a chosen `CollisionFidelity`. Kit pieces are referenced by package, never by hard-coded MeshId.
- Never ship temporary animation ids. Load each track once and set `Priority` before `Play`.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the layout or overall look is the problem: use the `world-and-lighting` skill.
- If it is a camera move: use the `cinematics` skill.
- If the scene is too heavy: use the `performance` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
