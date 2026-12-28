---
name: ui
description: "Design, build and fix Roblox UI and UX. Use when the user says \"my UI looks bad / cheap / generic / like AI made it\", \"the menu is broken on phone\", \"make a HUD / shop / inventory / settings screen\", \"the buttons are too small\", \"turn this Figma design into Roblox UI\", or asks about ScreenGui layout, scaling, safe areas, UI animation, controller or mobile input, accessibility or settings."
argument-hint: "[the screen or problem]"
---

# UI, UX and Figma

Make the interface look designed for this game, and work under a thumb on a small phone.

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
| Redesign or build one screen | ui-design-figma.md §3 [83–128], §6 [161–213], §8 [254–285], §9 [287–302]; ui-screen-recipes.md §1 [21–45], §3 [76–82], §Review gate [191–200] ≈9.1K | Sheets 03, 05, 09 · `ui-screens.md`, that screen's section | Built on the kit's `ui` modules or the project's own components · `Theme` is derived from this game (its world, tools and characters) and no longer a placeholder · read the screen's recipe (index below) and followed its layout · one featured item, real art or icon areas, styled price buttons, sections · every card shows the right state: ready, pending, owned or equipped, locked with what is missing ("Need 120") · Robux prices through Prices · open, close and press have short motion · fits 800×360 and 667×375, taps at least 44 px, text at least 12 px · closes by X, tap outside and gamepad B · any client-set price or grant behind the screen is fixed too · the report names the references used and what came from each, and how to check it on a phone (Studio's Device Simulator first, then a real one) |
| New HUD | ui-design-figma.md §1 [25–60], §2 [62–81], §3 [83–128], §4 [130–146], §6 [161–213]; ui-screen-recipes.md §1 [21–45], §2 [47–74], §4 [84–91]; ui-input-crossplatform.md §Mobile layout [220–256] ≈13.1K | Sheets 01, 02, 19 · `ui-hud.md` "Start here" rows, then this genre | The next goal, its progress and the main currency read in one second · at most 7 groups; on a phone at idle at most 16% of the screen, 9 buttons and 2% of the centre · thumb zones and the live jump button are clear |
| Fix phone layout | ui-design-figma.md §2 [62–81], §4 [130–146], §11 [316–329]; ui-input-crossplatform.md §Containers [36–71], §Mobile layout [220–256], §Level-up [296–323] ≈8.0K | Sheets 01, 19, 06 · `ui-hud.md` #4, #18, #20, #36 | Sized from the live safe area, not the screen · no overlaps, 44 px taps and 12 px text at 667×375, 800×360 and a tablet, worked out or measured with `${CLAUDE_PLUGIN_ROOT}/scripts/ui/ui_device_check.luau` |
| Motion and feedback | ui-motion-and-feedback.md §1 [23–25], §2 [27–50], §3 [52–68], §4 [70–100], §5 [102–144], §7 [207–221], §Level-up [229–244] ≈4.8K | Sheets 05, 08 · `ui-components-and-style.md` #33, #38, #39 | Every press answers within 0.1 s · all tweens go through `Motion` · reduced motion still gives feedback · rapid taps end in the right state |
| Figma to Roblox | ui-design-figma.md §3 [83–128], §4 [130–146], §7 [215–252], §11 [316–329], §12 [331–381], §13 [383–410], §14 [412–421]; ui-input-crossplatform.md §Containers [36–71] ≈11.2K | Sheets 06, 05 · `ui-components-and-style.md` #27–31, #47 | Variables became `Theme` tokens · the result was compared with the frame at phone size · images carry no text and stay within 1024 px |
| Critique a UI | ui-design-figma.md §1 [25–60], §8 [254–285], §9 [287–302], §Level-up [429–443]; ui-input-crossplatform.md §Level-up [296–323]; ui-screen-recipes.md §Level-up [177–189] ≈5.0K | Sheets 02, 09, 07 | Scored with the rubric · each finding names the element and the change · with file access, the top three are fixed |
| Apply a named look (toy brick, chunky, dark fantasy) | ui-design-figma.md §3 [83–128], §5 [148–159], §6 [161–213], §7 [215–252]; ui-motion-and-feedback.md §3 [52–68] ≈9.1K | Sheets 05, 09, 18 · `ui-components-and-style.md` §1 | The look is carried by palette, shape, type and one signature detail, and still differs from the games it came from |

Screen recipes in `ui-screen-recipes.md`:
<!-- index: ui-screen-recipes.md 1-12 -->
1. Patterns with sizes [21–45] · 2. HUD layouts by genre [47–74] · 3. Shared window anatomy [76–82] · 4. HUD [84–91] · 5. Shop [93–106] · 6. Inventory and collection [108–118] · 7. Settings [120–126] · 8. Codes [128–132] · 9. Daily rewards [134–140] · 10. Rebirth / prestige [142–147] · 11. Notifications [149–169] · 12. Loading screen [171–175]

More for this topic: `accessibility-and-player-qol.md` (settings, text size, colour-blind safety, reduced motion) · `ui-input-crossplatform.md` (controller, VR, UI performance) · `visual-library/reference-sheets.md` (what each sheet shows).
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Design at the small-phone frame first and scale up; never shrink a desktop layout.
- Native first: `UICorner`, `UIStroke`, `UIGradient`, `UIShadow`. Images only for texture, odd silhouettes or art. Under 300 strokes and 100 shadows on screen.
- No colour, font, size or timing outside the theme and motion modules. No signal carried by colour alone.
- Never hard-code the top-bar height or the jump button: read them live.
- Before using an icon pack, read `ui-components-and-style.md` §8 (licences). Figma MCP output is a spec to translate, not code to paste.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the shop needs a product and pricing plan: use the `monetization` skill.
- If the whole game is slow: use the `performance` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
