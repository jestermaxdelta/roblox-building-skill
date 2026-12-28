---
name: cinematics
description: "Create and fix cutscenes, camera sequences and trailers in a Roblox game. Use when the user says \"make a cutscene\", \"add an intro cinematic\", \"boss intro\", \"the camera movement is robotic / janky\", \"camera animation\", \"letterbox\", \"dialogue scene\", \"make a trailer\", or asks about scripted cameras, camera paths, Moon Animator camera work, skippable scenes or cinematic moments."
argument-hint: "[the scene or shot you want]"
---

# Cutscenes, cameras and trailers

Short, directed, skippable scenes that look intentional and never trap the player or freeze anyone else.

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
| First cutscene (beginner) | cutscenes-and-cinematics.md §1 [23–38], §2 [40–57], §8 [169–176], §First cutscene [234–335]; tutorial-and-onboarding.md §2 [48–66] ≈4.5K | Sheet 14 · `cutscenes-and-cameras.md` #61, #63, #65 | The short script from the guide runs with this game's points, never the full runner · Skip works, and the camera and controls return after finish, skip, death and leaving |
| Boss or reveal intro | cutscenes-and-cinematics.md §1 [23–38], §2 [40–57], §3 [59–75], §4 [77–98], §5 [100–128], §6 [130–140], §7 [142–167], §8 [169–176]; cutscenes-and-cinematics-runner.md §The module [13–164], §How it moves [166–174], §Exits [176–180] ≈8.2K | Sheets 13, 14 · `cutscenes-and-cameras.md` #67–71, #27 | A shot list with size, move, ease and seconds exists before code · one restore function covers every exit · other players keep playing and late joiners are handled · the area is streamed in before the cut |
| Fix a robotic camera | cutscenes-and-cinematics.md §4 [77–98], §5 [100–128], §17 [367–383], §19 [402–418]; cutscenes-and-cinematics-runner.md §How it moves [166–174] ≈3.1K | Sheet 14 · `cutscenes-and-cameras.md` #28, #33–35 | One spline and one ease per shot, aimed with a look-at curve · constant speed along the path · cuts replace whip pans · no roll while moving |
| Dialogue scene with subtitles | cutscenes-and-cinematics.md §4 [77–98], §6 [130–140], §8 [169–176], §9 [178–192], §11 [202–208]; accessibility-and-player-qol.md §6 [132–156] ≈3.7K | Sheet 13 · `cutscenes-and-cameras.md` #37–41 | Subtitles for every line, paced for children, readable at phone size · advance and skip are separate · the 180-degree line holds |
| Trailer capture | cutscenes-and-cinematics.md §3 [59–75], §4 [77–98], §5 [100–128], §16 [352–365]; icons-thumbnails-and-store-page.md §9 [211–219]; growth-and-marketing.md §4 [166–216] ≈4.9K | Sheet 13 · `cutscenes-and-cameras.md` #2–5, #9–11, #43–47 | Real gameplay in the first 2 seconds · shot list and capture steps are ready to run · music is owned or commissioned |

More for this topic: `animation-and-rigs.md` (actors, markers) · `lighting-and-atmosphere.md` (scene light and restoring it) · `audio-sfx-music.md` (stingers, ducking).
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- If the moment can be played, let the player play it. No intro on first join by default; non-interactive time stays under about 5% of a session.
- Scenes over 3 seconds show Skip at 2 seconds. Letterbox bars are at most 10% of the height.
- Client-only: the server changes game state before the scene and never waits for it. Scene actors are local clones.
- Scene motion reads the comfort resolver (`accessibility-and-player-qol.md` §10): reduced motion gets cuts and fades.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the actors' animation is the problem: use the `models-and-animation` skill.
- If it needs effects or sound: use the `vfx-and-audio` skill.
- If it is the tutorial: use the `retention` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
