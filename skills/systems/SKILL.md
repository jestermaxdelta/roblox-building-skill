---
name: systems
description: "Build and extend Roblox gameplay systems in Luau. Use when the user asks to \"make / add / script\" an inventory, shop, pets or egg hatching, quests, daily rewards, codes, leaderboard, rounds, teams, matchmaking, combat, abilities, NPCs or enemies, tycoon plots, placement, trading, crafting, checkpoints, vehicles or physics, or asks how to structure a Roblox codebase or write better Luau."
argument-hint: "[the system to build]"
---

# Gameplay systems and Luau

Build the system so it works end to end the first time: decided by the server, saved safely, playable on a phone and shaped to fit the rest of the game.

## How to work

1. **Look.** Read the project's scripts, README and numbers before judging. No access: give a first pass from what was said and ask at most three questions.
2. **Read.** Take the matching row under "Fast routes". `[a–b]` are line numbers in that guide: read only those lines, several ranges per call, and keep each call under 25,000 characters (about 6K tokens), because longer output is cut to a preview. Guides are in `${CLAUDE_PLUGIN_ROOT}/references/` unless the row says otherwise.
3. **Build all of it, in this turn.** When you can reach the files or Studio, advice is not the deliverable: finished work is. Meet every item under "Done when". Copy the kit modules the row names instead of writing your own (`${CLAUDE_PLUGIN_ROOT}/kit/README.md`: what to copy and the wiring). Keep the project's own style and workflow. Also fix what would make the request pointless: egg prices mean nothing while a client can set its own coins.
4. **Ask first only before touching the live game or someone's money:** publishing, running code against live saves, creating or repricing products, spending, deleting the user's work. Editing project files is not on that list, save code included: write it so old saves still load, and say what publishing will do.
5. **Check.** Run the project's build, lint and type check, test the risky logic (a mock, or a Studio MCP playtest when connected), then go through "Done when" and the guide's review gate item by item.
6. **Report** in plain words at the user's level, most important first, in about 200 words: what was wrong and why, what works now, what they must do (ids and prices to create, what publishing changes), what you did not test, the one number to watch against today's value, then one next step and a bolder alternative. Explain any term they did not use. No file-by-file log.

**Paths outside Claude Code:** if `${CLAUDE_PLUGIN_ROOT}` is not filled in, it is the folder two levels above this file (`../..`) when that holds `references/INDEX.md`, otherwise `../roblox-game-design`. Neither there: only part of the package was installed, so install all of it.

## Fast routes

Take one row. Read only its lines, then build until every "Done when" item is true. `≈` is the reading cost in tokens.

| Task | Read | Kit | Done when |
|---|---|---|---|
| Pets, eggs, crates, spins | gameplay-systems-cookbook.md §0 [29–40], §4 [69–105], §2 [51–58], §Review gate [417–430]; monetization-and-policy.md §Policy [326–360] ≈4.4K | DataService, Odds, Policy, Passes, RemoteGuard, PetFollower, `ui/Kit` | Eggs stand in the world or a menu, and hatch, reveal, equip, follow and rejoin all work · one Odds table feeds roll and panel; the player sees exact percentages for their own luck before paying, and the boosted percentages before buying the luck pass · Policy gates everything Robux can buy or change, and restricted players are not offered the pass · distance, price and space are checked, then the roll and the write happen with no yield · pets have unique ids and a cap; deleting asks first and protects equipped and rare ones · the server computes the multiplier from equipped pets · the user gets the mesh list (name, size in studs, triangle budget) and the pass to create with a price |
| Any other cookbook system (index below) | gameplay-systems-cookbook.md §0 [29–40], §Review gate [417–430] ≈1.3K | DataService, RemoteGuard, LiveConfig, `ui/Kit` | Read the system's own section too · data, server rule, remote, screen and feedback all exist and survive a rejoin · the client sends an id or a count, never a price, amount, result, progress or time · wrong types, NaN, spam, a full bag and a double click were tried · content sits in one config checked at boot · trading, gifting, codes and events have a LiveConfig switch |
| Combat, abilities, projectiles | gameplay-systems-cookbook.md §12 [175–227], §14 [241–248], §0 [29–40], §Review gate [417–430]; networking-and-security.md §Movement and combat checks [287–311], §Validation layers [123–134]; physics-and-vehicles.md §9 [146–163] ≈5.7K | RemoteGuard | The attacker sees the hit at once and the server confirms it · reach, rate, line of sight and state are checked on the server · nothing deals damage from `Touched` · works at 150 ms ping |
| Trading | gameplay-systems-cookbook.md §17 [297–308], §2 [51–58]; data-and-purchases.md §Duplication [73–169], §Runbook: dupe incident [320–336], §Review gate [499–513]; economy-and-progression.md §Trading [240–272] ≈8.1K | DataService, RemoteGuard, LiveConfig | The full two-profile commit protocol is built from its text, not a summary · its fault-injection test passes at every step · changing an offer clears both confirmations · ledger and kill switch exist |
| Vehicles, physics objects | physics-and-vehicles.md §1 [28–34], §2 [36–43], §3 [45–73], §4 [75–93], §10 [165–281], §11 [283–324], §Review gate [364–375] ≈6.2K | — | Ownership is set on purpose and re-checked by the server · no BodyMovers · tested with a second player and on touch controls |
| Project structure | engineering-architecture.md §Project architecture [47–121], §Client-server model essentials [21–45], §Luau standards [123–133], §Review gate [322–339]; studio-workflow.md §8 [179–210] ≈4.2K | — | One entry script per side · the user's workflow (Studio or Rojo) is kept · the game still runs after every step of the move |
| Better Luau, patterns | luau-mastery.md §Intermediate [95–214], §Deprecated → modern [380–406], §Style conventions [408–416], §Review gate [432–442]; architecture-patterns-luau.md §Pattern table [15–37] ≈4.3K | — | `--!strict` passes · behaviour is unchanged and shown by a test |

Cookbook systems, each a section of `gameplay-systems-cookbook.md`:
<!-- index: gameplay-systems-cookbook.md 1-24 -->
1. Currency and wallet [42–49] · 2. Inventory and equip [51–58] · 3. Shop [60–67] · 4. Pets, eggs and hatching with odds [69–105] · 5. Upgrades and rebirth [107–113] · 6. Quests and achievements [115–124] · 7. Daily rewards and playtime rewards [126–133] · 8. Codes [135–142] · 9. Leaderboards [144–153] · 10. Rounds, match state machine and intermission [155–162] · 11. Teams, matchmaking, queues and reserved servers [164–173] · 12. Combat [175–227] · 13. NPC and enemy spawning and AI [229–239] · 14. Tools and abilities [241–248] · 15. Interaction [250–257] · 16. Plots, tycoon ownership and placement [259–295] · 17. Trading [297–308] · 18. Crafting [310–317] · 19. Stealing and base defence [319–326] · 20. Checkpoints and obby stages [328–335] · 21. Party and friends features [337–344] · 22. Chat commands and admin tools [346–353] · 23. Time and day cycle [355–362] · 24. Server-wide events and boosts [364–373]

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- No yield between a check and its write: that gap is where dupes live.
- Crowds (enemies, pets, workers, droppers) are server data with pooled client models, never one Humanoid or physical part each.
- Modern APIs only: `task.*`, no `wait`, `spawn`, `delay` or BodyMovers.
- A beginner gets the same safety as a ready module with a short explanation, and Studio-native steps.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If it is built but broken: use the `debug` skill.
- If it is exploitable or loses data: use the `security-data` skill.
- If it mostly needs a screen: use the `ui` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
