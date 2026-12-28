---
name: growth
description: "Grow a Roblox game's audience. Use when the user says \"nobody plays my game\", \"how do I get players\", \"my game isn't getting impressions\", \"make a thumbnail / icon / title / description\", \"should I run ads\", \"how do I go viral on TikTok\", \"I'm about to launch\", or asks about the Roblox algorithm, Recommended For You, analytics, sponsored ads, creators, Discord or community."
argument-hint: "[your game and your goal]"
---

# Discovery, analytics and growth

Get the right players to the game, and make sure the game deserves them first.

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
| Icon, thumbnails, title | icons-thumbnails-and-store-page.md §2 [39–54], §3 [56–83], §4 [85–106], §5 [108–127], §8 [191–209], §10 [221–231], §11 [233–256], §15 [321–348], §Review gate [371–384]; market-scan-2026-12.md §Thumbnail and title playbook v3 [121–144] ≈6.7K | Sheet 20 · `icons-and-thumbnails.md`, this genre | Three concepts from different families, each with its composition, text of 3 words or fewer and capture or render steps · built images were checked at 150, 64 and 32 px with `${CLAUDE_PLUGIN_ROOT}/scripts/images/tile_test.py` · title and description are written, ready to paste |
| Nobody plays (impressions, play-through) | analytics-and-discovery.md §Recommended For You [162–235], §Level-up [253–268], §Review gate [270–282]; growth-and-marketing.md §1 [21–46], §11 [337–345]; market-scan-2026-12.md §Discovery facts [146–156]; icons-thumbnails-and-store-page.md §Level-up [350–369] ≈5.8K | none | The broken step is named (impressions, play-through, bounce or return) with the number that shows it · if it is the first minute, that is fixed first · one change per week, with its date |
| About to launch | checklists.md §Gate 5 [163–191], §Growth gate [203–215]; growth-and-marketing.md §1 [21–46], §7 [242–264]; market-scan-2026-12.md §Launch checklist [158–169]; analytics-and-discovery.md §Launch checklist [243–251] ≈3.3K | none | `${CLAUDE_PLUGIN_ROOT}/templates/launch-checklist.md` is filled in for this game with pass, fail or owner to do · every fail that is in the code is fixed · date and hour are chosen with the reason |
| Should I run ads? | growth-and-marketing.md §1 [21–46], §3 [65–164], §10 [321–335], §Review gate [365–382]; checklists.md §Growth gate [203–215] ≈4.9K | none | A yes or no with the numbers behind it · if yes: budget, days, audience, stop rule and the number to read |
| TikTok, creators, codes, community | growth-and-marketing.md §4 [166–216], §5 [218–227], §6 [229–240], §8 [266–299], §10 [321–335], §Review gate [365–382]; community-moderation-safety.md §10 [227–256] ≈5.4K | none | Five clip scripts from moments this game really has · code redemption runs on the server · no banned reward for off-platform actions |
| Analytics events | analytics-and-discovery.md §Analytics: what to measure [29–69], §Event API and limits [100–119], §Experiments and Configs [121–160], §Review gate [270–282] ≈3.8K | none | Funnel, economy and custom events are in the server code, each logged once, inside the limits · `${CLAUDE_PLUGIN_ROOT}/templates/analytics-event-plan.md` names the decision each event serves · the kit's Onboarding logs the first-session funnel |

More for this topic: `market-scan-2026-12.md` (what is winning or saturated) · `community-moderation-safety.md` (moderation, child safety, ratings).
Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- No paid traffic while bounce or D1 is below the dashboard median (no benchmark: D1 above 11%), likes are under 85% or crashes above 2–3%.
- Icons and thumbnails come from real captures or Blender renders, never AI-generated, and show real gameplay from the first minute. A misleading tile is punished by its bounce.
- Never "free Robux", giveaways or "like for rewards". Group join (checked on the server) and friend join are the default social rewards; like and favourite rewards are a risk to re-check.
- No links, invite codes or handles inside the game.
- Thumbnail tests change one family at a time, keep the winner in the set and run 7 days or more. Read play-through beside first-play bounce and playtime.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If players arrive but leave: use the `retention` skill.
- If the whole game needs an audit: use the `level-up` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
