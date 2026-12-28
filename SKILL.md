---
name: roblox-game-design
description: "The full playbook for making a Roblox game better at any stage: a new idea, a prototype or a live game. Use for planning or building a whole Roblox game, choosing a genre or what to build, design documents, art direction, economy and progression plans, launch, team and business questions, a beginner's first game, and any Roblox, Luau or Roblox Studio task that no more specific Roblox skill covers. Also the fallback for vague requests such as \"help with my Roblox game\". Enforces the house rules: every model from Blender, everything solid, heavy but never invasive monetization."
argument-hint: "[your idea, your game, or what you need]"
---

# Roblox game design and development

The user wants a better game, not an essay about one. Find the job below, read only the lines its route names, build the result in this turn and check it against "Done when".

Paths are relative to this skill's folder. Fourteen skills share it: this one, and thirteen focused ones in `skills/`.

## Find the job

| The user says something like | Focused skill |
|---|---|
| "make my game better", "review my game", "why is it not growing" | `level-up` |
| "players leave after a minute", "nobody comes back", "it's boring", "the tutorial is bad" | `retention` |
| "it isn't making money", "what should I sell", "set prices", "fix my economy" | `monetization` |
| "my UI looks bad / generic", "the menu is broken on phone", "make a shop / HUD screen" | `ui` |
| "the VFX is bad", "combat feels flat", "no impact", "the sounds are annoying" | `vfx-and-audio` |
| "make a cutscene", "intro cinematic", "the camera is robotic", "make a trailer" | `cinematics` |
| "my game looks generic / like AI slop", "my map feels empty", "the lighting looks flat" | `world-and-lighting` |
| "my models look bad", "export this to Roblox", "the animation is stiff / broken" | `models-and-animation` |
| "make an inventory / pet system / round system / combat / trading", "write better Luau" | `systems` |
| "it's broken", "I get this error", "works in Studio but not live" | `debug` |
| "my game is laggy", "it crashes on phones", "low FPS" | `performance` |
| "exploiters", "players duped items", "players lost their data", "paid and got nothing" | `security-data` |
| "nobody plays my game", "make a thumbnail / icon", "should I run ads", "I'm launching" | `growth` |
| A new game, a genre, a first game, an economy plan, a team or money question | the routes below |
| Anything else | `references/INDEX.md` |

Use the focused skill when your tool lists it (in Claude Code: `roblox-dev:<name>`). Otherwise read `skills/<name>/SKILL.md` here and follow it; its `${CLAUDE_PLUGIN_ROOT}` is this folder. A request that spans several: start with the one that blocks the others, in the order data loss and exploits, first minute, core loop, retention, monetisation, growth.

## How to work

1. **Look.** Read the project's scripts, README and numbers before judging. No access: give a first pass from what was said and ask at most three questions.
2. **Read.** `[a–b]` are line numbers in the guide: read only those lines, several ranges per call, and keep each call under 25,000 characters (about 6K tokens), because longer output is cut to a preview.
3. **Build all of it, in this turn.** When you can reach the files or Studio, finished work is the deliverable, not advice. Copy modules from `kit/` instead of writing your own saves, purchases, remotes, offers, onboarding or UI base (`kit/README.md`: what to copy, the API and the wiring, so their source need not be read). Keep the project's own style and workflow. Also fix what would make the request pointless.
4. **Ask first only before touching the live game or someone's money:** publishing, running code against live saves, creating or repricing products, spending, deleting the user's work. Editing project files is not on that list, save code included: write it so old saves still load, and say what publishing will do.
5. **Check.** Run the project's build, lint and type check, test the risky logic (a mock, or a Studio MCP playtest when connected), then go through "Done when" and the guide's review gate item by item.
6. **Report** in plain words at the user's level, most important first, in about 250 words: what was wrong or what you picked and why, what works now, what they must do, how to try it in two to four steps, which file holds the numbers, what you did not test, the most serious problem you saw and left alone, the one number to watch, then one next step and a bolder alternative.

**Anything visual starts from references, not from memory.** Before designing UI, effects, a map, models, lighting, a cutscene, an icon or a thumbnail: open the matching file in `references/visual-library/`, look at three references that fit this game's genre and tone (the sheets in `assets/reference/` open with the Read tool), take one principle from each and name them. Work built from defaults is what makes a game look generic.

## Fast routes

Take one row. Guides are in `references/`, `economy-balance-sheet.md` and `launch-checklist.md` in `templates/`. `≈` is the reading cost in tokens.

| Task | Read | Kit | Done when |
|---|---|---|---|
| What to make, and start it | market-scan-2026-12.md §The shape of the market [17–38], §The 14 shared patterns [95–110], §Gap ranking [171–182]; genre-playbooks.md §How to pick a genre [15–25], §Routing table [27–56]; process-and-playtesting.md §1 [15–35], §2 [37–41], §4 [58–85], §5 [87–95]; tutorial-and-onboarding.md §2 [48–66] ≈6.2K | DataService, ReceiptService, RemoteGuard, Onboarding, LiveConfig, `ui/Kit` | One game is picked, with a bolder second option; both name the competitors they face and the number that shows demand · one new verb or twist in a sentence · in the project, not only in chat: one-pager, first-minute script by the second, economy table (cost, income and minutes for each step), schedule with dates for the hours they have, stop and continue numbers, Blender asset list for version one, 2027 platform changes that touch it · title and icon idea are tested before the full build · a Rojo project that builds, with the core loop playable on Studio Play, rewards decided by the server, saving and the onboarding funnel wired · stand-in Parts are labelled as such · the report ends with what to do today |
| Choose a genre | genre-playbooks.md §How to pick a genre [15–25], §Routing table [27–56], §Hybrid genres [87–108], §Review gate [137–144]; market-scan-2026-12.md §The shape of the market [17–38], §The 14 shared patterns [95–110], §Gap ranking [171–182], §Review gate [199–210]; case-studies-teardowns.md §5 [454–490]; genres/<genre>.md §Snapshot, §Core loop with timings, §Systems to build, §The one-new-verb angle ≈7.7K | — | A pick and a bolder option, scored on demand, saturation and what this developer can build · named competitors with dated numbers · the cheapest test that would prove it wrong |
| Beginner's first game | learning-paths.md §3 [69–259], §8 [342–358], §Review gate [375–386]; studio-workflow.md §First hour [23–30]; blender-modeling-craft.md §First kit walkthrough [296–355]; genres/<genre>.md §Start here by level, §Systems to build ≈8.8K | DataService | Their idea is kept and cut to something finishable in days, never called saturated · one thing runs today · each step says why, in words they know |
| Plan an economy | economy-and-progression.md §Design the economy before you build it [21–30], §Time to afford [32–51], §Progression curves [79–118], §Rebirth and prestige math [120–137], §Paid multipliers and the curve [139–158], §Offline income [160–168], §Hard currency or direct Robux prices? [53–77], §Pricing soft currency against Robux [202–216], §Review gate [416–436]; economy-balance-sheet.md §Sheet 1 [20–30], §Sheet 2 [32–39], §Sheet 3 [53–61], §Sheet 4 [70–76], §Sheet 7 [96–98], §Validation plan [186–199] ≈6.1K | LiveConfig | The filled sheet is saved in the project · a simulation you ran gives minutes to each purchase, free and paying · values are in one config module |
| Prepare a launch | checklists.md §Gate 5 [163–191], §Growth gate [203–215]; growth-and-marketing.md §1 [21–46], §7 [242–264]; market-scan-2026-12.md §Launch checklist [158–169]; analytics-and-discovery.md §Launch checklist [243–251]; launch-checklist.md ≈6.1K | LiveConfig | The checklist is filled in for this game with pass, fail or owner to do · every fail that is in the code is fixed · date and hour chosen with the reason |
| Team, pay, splits, DevEx | team-business-legal.md §20 [395–411], §3 [49–60], §4 [62–86], §5 [88–112], §6 [114–132], §7 [134–150], §8 [152–182], §11 [221–244], §Review gate [422–434] ≈5.6K | — | Facts carry their date and source · the numbers are worked for this case · where a professional is needed is said |

A long build from idea to live follows `references/workflow-phases.md`: twelve phases, each with its gate. Design comes before gameplay code there: the fantasy, three pillars, the loops, the first-minute script, an economy with numbers and an art direction.

## Adapt to the developer's level

Judge the level from evidence in the conversation and the project, separately for code, art, design and platform knowledge. Never ask "what level are you" and never label the person.

- **Beginner:** one concept at a time, Studio-native workflow, the three actions that matter most with the reason for each, a scope they can finish. Define terms (`references/glossary.md`).
- **Intermediate:** what turns a working game into a good one. Show the trade-off, recommend one option.
- **Expert:** terse, measured, trade-off-first: numbers, edge cases, experiments, runbooks.

Simplify the explanation, never the safety: a beginner still gets safe saving, server-side checks and compliant purchases, as a ready module with a short explanation. Detail: `references/learning-paths.md`.

## House rules (verbatim, override all generic advice)

- **Blender for every model.** Make every 3D asset in Blender: street lamps, roads, signs, cars, workers, buildings, props, literally everything. No primitive-Part builds and no generic marketplace models. The bar is a very high-quality, cohesive, put-together look that avoids the generic "AI slop" style. Drive Blender through the Blender Lab MCP add-on bridge (see the game's `tools/blender_exec.py`), export GLB in a separate headless `blender -b` process, and upload through Open Cloud.
- **Only Blender models in the game, and everything is solid (strict).** Every visible object in the whole game is a Blender model. No visible primitive Parts and no leftover placeholders ship. Players and NPCs must not be able to walk through solid objects, so every model gets proper collision (a simple collision mesh or a suitable `CollisionFidelity`). Invisible Parts are allowed only as technical helpers: triggers, prompt anchors, spawn points and collision hulls.
- **Push microtransactions heavily, but never invasively.** Non-invasive is the most important rule of all. Starter-pack and offer popups are small, dismissible, never block play, are well-timed (after a win, not in the first minutes), and are rate-limited. Default product set: timed boosts such as 2× EXP, 2× speed (e.g. 2× delivery speed for 10 min), 2× Cash, Luck and Server Luck (only if the game has luck mechanics), a starter pack, Gift versions of passes, and convenience game passes. Stay within Roblox's monetisation rules: no fake discounts, restarting countdowns or false scarcity.

What follows from them:

- No primitive greybox ships: prototype with a Blender blockout kit or in a throwaway place. Nothing from Studio's generative or marketplace tools ships. Terrain needs the owner's approval per game. No AI-generated art ships as final art (UI, icons and thumbnails included); AI tools are for throwaway ideation.
- "Solid" is about the world players move through. Held tools and viewmodels, short-lived effect meshes, pets that follow a player, foliage canopies and hanging cables do not collide; a pet standing in the world as an object does. Skinned meshes need a `_COL` proxy. Particles, Beams, Trails and UI are not models; a mesh used as an effect is still authored in Blender.
- Luck and Server Luck are paid random items: full numeric odds summing to 100%, boosted odds shown live, gated by `PolicyService`.
- "Push heavily" applies to games built to earn. A first learning game needs no monetisation, and a minor is never told to spend real money to test a purchase.
- Without the owner's bridge (`tools/blender_exec.py`), drive Blender through a Blender MCP server or the shipped `scripts/blender/export_kit.py`, and upload through the Studio MCP's `open_cloud_invoke` or the 3D Importer.

## Rules for every task

The complete set, by topic, is in `references/decision-rules.md`: open the block for the topic you are working on. These apply always:

- Mobile first: design UI, controls and budgets for a small 3 GB Android phone, then widen.
- The client is hostile: never trust it for ids, prices, damage, positions, currency or inventory. Remotes carry intent only; the server validates, rate limits and decides.
- Player data: ProfileStore with session locking; a profile that failed to load never saves; never change a live store's key pattern; no yield between a check and its write.
- Purchases: never grant from a client signal; save the grant before returning `PurchaseGranted`; deduplicate by `PurchaseId`; read prices at runtime.
- Offers: no popup before 10 minutes of play and a first win, at least 8 minutes apart, at most 3 a session. Never power sold in competitive modes. Never reduce something bought with Robux.
- Paid random items need disclosed odds and the `PolicyService` gate. Players converse only through `TextChatService`. No links, invite codes, handles or requests for personal data inside the game.
- Retention through content, collection, social play and seasons, never through punishment.
- Social rewards are bonuses, never gates, asked after the first win. Group join and friend join are the default; like and favourite rewards are a risk to re-check before shipping; none for off-platform actions.
- A next goal with its progress and its reward is always on screen. Fix the earliest broken stage first; reward systems amplify a working loop and do not rescue a broken one.
- `--!strict`, modern APIs only (`task.*`; no `wait`, `spawn`, `delay`, BodyMovers). Effects render on clients. Crowds are server data with pooled client models.
- No live change without a baseline number, a Config flag and a rollback trigger. A `ConfigSnapshot` never updates itself: connect `UpdateAvailable` to `Refresh()` or the flag never reaches running servers.
- Never ban on one signal. Treat `require(<number>)`, `getfenv`, `loadstring` and obfuscated strings as findings until explained.
- Never install a third-party skill, plugin or MCP server unread; never paste keys or cookies.
- Legal, tax and IP topics: state the documented fact with its date and point to the current Roblox terms and a professional. Never present it as advice.

## Using the Roblox Studio MCP

A build and test tool, not a content generator.

- Use freely: `list_roblox_studios` first (pass its `studio_id` on every call), then `get_studio_state` before any edit; `script_read`, `script_grep`, `script_search`, `multi_edit`; `inspect_instance`, `search_game_tree`; `execute_luau` for edit-mode scans and batch fixes; `start_stop_play`, `character_navigation`, `user_keyboard_input`, `user_mouse_input`, `get_console_output`, `screen_capture` for playtests; `open_cloud_invoke` for uploads.
- Never for anything that ships: `generate_mesh`, `generate_procedural_model`, `generate_material`, `search_asset`, or any other generator the server offers. `insert_asset` only for the owner's own Blender-authored assets and packages by id.
- On a live game start read-only, edit in edit mode behind a saved version, and keep live Open Cloud scopes to a dev universe until the change is proven. Re-read instances after each `execute_luau` batch.
- Match the project: Rojo-synced files when there is a Rojo tree, `multi_edit` when there is not. Do not convert a workflow unasked.

## Trust and tags

- Tags: `[official]` Roblox docs; `[VS]` version-sensitive (API names, limits, prices, policy), re-check at https://create.roblox.com/docs before relying on it; `[community]` and `[lihfolk]` are other developers' practice, to test rather than trust; `[house]` is a house estimate. Luau in the guides is unexecuted; the kit is tested.
- `Conflict:` notes record real disagreements. Trust in this order: the house rules, current official docs, numbers measured on the user's own game, the market snapshot in `references/market-scan-2026-12.md` (28 December 2026; if the user's CLAUDE.md or memory names a local research vault, prefer its newer numbers), then community practice. `references/knowledge-base.md` is an unverified archive: never answer from it.

## Done means

1. Every "Done when" item of the route is true, or named in the report as not done with the reason.
2. The gate was checked item by item: the guide's review gate, or a phase gate or Gate A in `references/checklists.md`.
3. `[VS]` facts relied on were re-checked, or the user was told which were not.
4. New Luau is `--!strict` and has a test or a described manual test.
5. Nothing delivered breaks a house rule (scan: `references/checklists.md`, Gate 4); existing violations are listed as findings with a plan.
6. Visual work was built from looked-at references and passed its critique rubric.
