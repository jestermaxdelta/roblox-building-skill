---
name: world-and-lighting
description: "Give a Roblox game a distinct, cohesive look and fix its maps and lighting. Use when the user says \"my game looks generic / cheap / like AI slop / like every other game\", \"the style doesn't fit together\", \"my map feels empty / cluttered / confusing\", \"players get lost\", \"the lighting looks flat / ugly\", \"make it look better\", \"build a map / lobby / obby / arena / town\", or asks about art style, a style guide, atmosphere or post-processing."
argument-hint: "[the map, area or mood]"
---

# Art direction, maps, level design and lighting

Make a world that looks like one game made on purpose, guides players and runs on phones.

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
| Give a new game its look | art-direction-and-quality-bar.md §1 [19–29], §3 [118–126], §4 [128–183], §5 [185–197], §6 [199–279]; lighting-and-atmosphere.md §2 [47–62], §12 [327–350] ≈8.8K | Sheets 18, 16 · `environments-and-maps.md` #63–81 (this genre), #1, #54 | A one-page style bible is saved in the project: palette and value range in hex, shape language, bevel rule, material list, lighting key · the direction differs from the genre default on at least two axes, and the report says which · lighting code or settings are in |
| Make a generic-looking live game distinct | art-direction-and-quality-bar.md §2 [31–116], §4 [128–183], §8 [300–345], §10 [368–398], §11 [400–415]; lighting-and-atmosphere.md §12 [327–350], §14 [373–389] ≈11.0K | Sheets 18, 16 · `environments-and-maps.md` #63, #70, #72, #75, #76 · `lighting-and-mood.md` #1–2, #6 | The tells found in this game are listed · ordered passes, cheapest first, and pass one is done · assets to replace carry size, triangle budget and priority |
| Fix an empty or confusing map | level-design-worldbuilding.md §1 [21–46], §4 [107–120], §5 [122–140], §6 [142–156], §7 [158–174], §8 [176–192], §16 [363–379], §17 [381–397], §Map polish checklist [399–410]; lighting-and-atmosphere.md §3 [64–75] ≈6.3K | Sheet 17 · `environments-and-maps.md` #1–4, #6, #13–19, #23–24 | From spawn the player sees the goal, a landmark and something moving · walk times between places are computed in seconds and dead distance is cut · each space has one job |
| Fix flat lighting | lighting-and-atmosphere.md §1 [23–45], §2 [47–62], §3 [64–75], §4 [77–114], §5 [116–136], §6 [138–155], §8 [210–219], §11 [313–325], §13 [352–371], §14 [373–389] ≈7.1K | Sheet 16 · `lighting-and-mood.md` #1–3, #6, #10, #16 | Values are set in one client script or in place properties with one writer each · key, fill and rim are explained · it still reads at low quality without shadows |
| Keep several artists consistent | art-direction-and-quality-bar.md §6 [199–279], §8 [300–345]; blender-modeling-craft.md §Edges and shading [126–151], §Colour and value [176–206], §Quality rubric [277–294]; art-pipeline-blender.md §Naming [99–111], §Asset acceptance checklist [262–273] ≈5.9K | Sheet 18 · `models-props-characters.md` #1, #8, #10–11 | The style bible is measurable · every asset passes or fails the same checklist |

More for this topic: `performance.md` §Streaming (cost of a layout) · `art-pipeline-blender.md` (getting a kit into Roblox) · `visual-library/reference-sheets.md`.
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Cohesion beats detail: a small kit used consistently reads as designed; mixed sources and default materials read as generic.
- Plan the map from the core loop: decide what each space teaches and how long it takes before placing anything.
- No dressing until the blockout passes a walk test on a phone. Blockouts use a Blender blockout kit. Terrain needs the owner's approval for that game.
- Lighting presets are starting rows that need a stated deviation, never answers. Lighting belongs to the client, one writer per property; low-detail mode follows the player's toggle.
- Review with the squint, phone-size, greyscale and one-screenshot tests.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the models look amateur: use the `models-and-animation` skill.
- If the map is too heavy for phones: use the `performance` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
