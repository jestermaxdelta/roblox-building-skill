---
name: vfx-and-audio
description: "Build and fix visual effects, game feel and sound in a Roblox game. Use when the user says \"the VFX is bad\", \"the effects look cheap\", \"combat feels flat / weightless\", \"hits have no impact\", \"add juice\", \"make it feel better / more satisfying\", \"the sounds are annoying / missing / too loud\", or asks for particles, beams, trails, ability effects, hit-stop, camera shake, SFX, music or mixing."
argument-hint: "[the action or effect]"
---

# VFX, game feel and audio

Make actions feel good: readable effects, timing that sells the impact and sound that supports it, inside a phone's budget.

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
| Build one effect from a recipe | vfx-recipes.md §Conventions [23–68], §Review gate [440–449]; vfx-and-juice.md §6 [178–211], §10 [261–277], §16 [443–460] ≈4.3K | Sheets 11, 12 · `vfx.md`, that section's "Start here" rows | Read the effect's own recipe (index below) · built as client code or an effect template with the recipe's layers, values and timings, in this game's palette · one server event, rendered by each client · pooled, with a cheaper version for low settings · missing textures or meshes are listed with size and shape |
| Make a hit feel heavier | vfx-and-juice.md §6 [178–211], §7 [213–236]; game-craft.md §1.3 [143–216]; vfx-recipes.md §Conventions [23–68], §3 [102–137]; audio-sfx-music.md §5 [155–247] ≈8.6K | Sheets 10, 21 · `vfx.md` #25, #30, #16 | Wind-up, contact and follow-through have frame counts · sound and UI answer first, then particles, camera, hit-stop · hit-stop and shake stay inside the limits below · light and heavy hits clearly differ |
| Effects look cheap | vfx-and-juice.md §1 [23–55], §5 [140–176], §14 [397–416], §15 [418–441], §16 [443–460]; vfx-recipes.md §Conventions [23–68] ≈7.1K | Sheets 12, 11 · `vfx.md` #1, #8–9, #16, #52–55 | Each tell is named and replaced · default textures are gone · shape and value still read in greyscale at phone size |
| Sound for an action | audio-sfx-music.md §2 [56–111], §3 [113–135], §5 [155–247], §6 [249–277], §13 [401–409] ≈5.1K | Sheet 10 · `audio-and-sound.md` #1, #13, #17, #32–33 | Three or more takes with pitch variation and a cooldown · on a mix bus with a volume setting · ids with licences are in a manifest |
| UI and reward sound set | audio-sfx-music.md §9 [323–349], §6 [249–277], §14 [411–425], §3 [113–135]; ui-motion-and-feedback.md §5 [102–144]; vfx-recipes.md §16 [335–348] ≈4.8K | Sheet 08 · `audio-and-sound.md` #30, #33, #44 | Press, confirm, refuse, claim and rare reward sound related and rise in size · none is annoying at 20 plays a minute |
| Cut effect cost on phones | vfx-and-juice.md §11 [279–364], §13 [381–395], §2 [57–105], §4 [131–138], §8 [238–247]; performance.md §VFX [186–194]; audio-sfx-music.md §10 [351–366] ≈5.9K | Sheet 11 · `vfx.md` #51 | Emitters, lights and transparent layers are counted before and after · telegraphs and the player's own hits are never culled |

Effect recipes in `vfx-recipes.md` (each has a "build it tonight" path without custom textures):
<!-- index: vfx-recipes.md 1-22 -->
1. Hit spark [70–83] · 2. Melee slash [85–100] · 3. Heavy melee hit [102–137] · 4. Heavy impact [139–155] · 5. Projectile [157–172] · 6. Charge-up [174–188] · 7. AoE telegraph and detonation [190–206] · 8. Explosion [208–224] · 9. Shockwave [226–239] · 10. Aura or buff [241–254] · 11. Heal [256–269] · 12. Shield [271–285] · 13. Dash [287–301] · 14. Teleport [303–317] · 15. Level-up [319–333] · 16. Coin or reward burst [335–348] · 17. Hatch or open reveal [350–364] · 18. Footstep and landing dust [366–377] · 19. Fire [379–392] · 20. Lightning strike [394–407] · 21. Water splash [409–422] · 22. Environmental ambience [424–438]

More for this topic: `animation-and-rigs.md` §6 (syncing to markers) · `visual-library/vfx-learning.md` (tutorials, texture sources) · `visual-library/reference-sheets.md`.
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Never build or tween effects on the server. The caster predicts, others render the event.
- Hit-stop is client-only: none on light hits, at least 66 ms where it must be felt, at most 200 ms per stop and 140 ms in any 0.6 s.
- No camera roll in gameplay; shake is at most 2° and ends at exactly 0. Shake, flashes and hit-stop read the one comfort resolver (`accessibility-and-player-qol.md` §10).
- Never carry gameplay information by post effects, shadows or sound alone. Every information sound has a visual twin.
- Scale effects from the player's own preset and frame time, never `UserGameSettings.SavedQualityLevel`.
- Use only audio the owner may use. Roblox's licensed catalogue covers use inside Roblox only: a trailer needs owned sound.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the loop itself is unclear: use the `retention` skill.
- If effects cause frame drops: use the `performance` skill.
- If the animation is the problem: use the `models-and-animation` skill.
- If it is a camera sequence: use the `cinematics` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
