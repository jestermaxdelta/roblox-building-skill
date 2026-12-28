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
3. **Build all of it, in this turn.** When you can reach the files or Studio, advice is not the deliverable: finished work is. Meet every item under "Done when". Copy the kit modules the row names instead of writing your own: `${CLAUDE_PLUGIN_ROOT}/kit/README.md` has what to copy, the API and the wiring, so their source need not be read. Keep the project's own style and workflow. Also fix what would make the request pointless: egg prices mean nothing while a client can set its own coins.
4. **Ask first only before touching the live game or someone's money:** publishing, running code against live saves, creating or repricing products, spending, deleting the user's work. Editing project files is not on that list, save code included: write it so old saves still load, and say what publishing will do.
5. **Check.** Run the project's build, lint and type check, test the risky logic (a mock, or a Studio MCP playtest when connected), then go through "Done when" and the guide's review gate item by item.
6. **Report** in plain words at the user's level, most important first, in about 250 words: what was wrong and why, what works now, what they must do (ids and prices to create, what publishing changes), how to try it in two to four steps (a second player when it is social), which file holds the numbers they may want to change, what you did not test, the most serious problem you saw and left alone, the one number to watch against today's value, then one next step and a bolder alternative. Explain any term they did not use. No file-by-file log.

**Paths outside Claude Code:** if `${CLAUDE_PLUGIN_ROOT}` is not filled in, it is the folder two levels above this file (`../..`) when that holds `references/INDEX.md`, otherwise `../roblox-game-design`. Neither there: only part of the package was installed, so install all of it.

## Fast routes

Take one row. Read only its lines, then build until every "Done when" item is true. `≈` is the reading cost in tokens.

| Task | Read | Kit | Done when |
|---|---|---|---|
| Pets, eggs, crates, spins | gameplay-systems-cookbook.md §0 [21–32], §4 [61–71], §2 [43–50], §Review gate [385–398]; monetization-and-policy.md §Policy [284–318] ≈4.3K | DataService, Odds, Policy, Passes, RemoteGuard, PetFollower, `ui/Kit` | Eggs stand in the world or a menu, and hatch, reveal, equip, follow and rejoin all work · one Odds table feeds roll and panel; the player sees exact percentages for their own luck before paying, and the boosted percentages before buying the luck pass · Policy gates everything Robux can buy or change, and restricted players are not offered the pass · distance, price and space are checked, then the roll and the write happen with no yield · pets have unique ids and a cap; deleting asks first and protects equipped and rare ones · the server computes the multiplier from equipped pets · the user gets the mesh list (name, size in studs, triangle budget) and the pass to create with a price |
| Any other cookbook system (index below) | gameplay-systems-cookbook.md §0 [21–32], §Review gate [385–398] ≈1.3K | DataService, RemoteGuard, LiveConfig, `ui/Kit` | Read the system's own section too · data, server rule, remote, screen and feedback all exist and survive a rejoin · the client sends an id or a count, never a price, amount, result, progress or time · wrong types, NaN, spam, a full bag and a double click were tried · content sits in one config checked at boot · trading, gifting, codes and events have a LiveConfig switch |
| Combat, abilities, projectiles | gameplay-systems-cookbook.md §12 [142–194], §14 [208–215], §0 [21–32], §Review gate [385–398]; networking-and-security.md §Movement and combat checks [204–228], §Validation layers [115–126]; physics-and-vehicles.md §9 [139–156] ≈5.7K | RemoteGuard | The attacker sees the hit at once and the server confirms it · reach, rate, line of sight and state are checked on the server · nothing deals damage from `Touched` · works at 150 ms ping |
| Trading | gameplay-systems-cookbook.md §17 [264–276], §2 [43–50]; data-and-purchases.md §Duplication [64–160], §Runbook: dupe incident [239–255], §Review gate [351–365]; economy-and-progression.md §Trading [233–265] ≈8.2K | DataService, RemoteGuard, LiveConfig | The full two-profile commit protocol is built from its text, not a summary · its fault-injection test passes at every step · changing an offer clears both confirmations, and each player sees the other's · accept, decline, cancel, leave and expiry end it on both screens · ledger and kill switch exist |
| Vehicles, physics objects | physics-and-vehicles.md §1 [21–27], §2 [29–36], §3 [38–66], §4 [68–86], §10 [158–274], §11 [276–317], §Review gate [357–368] ≈6.2K | — | Ownership is set on purpose and re-checked by the server · no BodyMovers · tested with a second player and on touch controls |
| Project structure | engineering-architecture.md §Project architecture [47–121], §Client-server model essentials [21–45], §Luau standards [123–133], §Review gate [322–339]; studio-workflow.md §8 [179–210] ≈4.2K | — | One entry script per side · the user's workflow (Studio or Rojo) is kept · the game still runs after every step of the move |
| Better Luau, patterns | luau-mastery.md §Intermediate [95–214], §Deprecated → modern [380–406], §Style conventions [408–416], §Review gate [432–442]; architecture-patterns-luau.md §Pattern table [15–37] ≈4.3K | — | `--!strict` passes · behaviour is unchanged and shown by a test |

Cookbook systems, each a section of `gameplay-systems-cookbook.md`:
<!-- index: gameplay-systems-cookbook.md 1-24 -->
1. Currency and wallet [34–41] · 2. Inventory and equip [43–50] · 3. Shop [52–59] · 4. Pets, eggs and hatching with odds [61–71] · 5. Upgrades and rebirth [73–80] · 6. Quests and achievements [82–91] · 7. Daily rewards and playtime rewards [93–100] · 8. Codes [102–109] · 9. Leaderboards [111–120] · 10. Rounds, match state machine and intermission [122–129] · 11. Teams, matchmaking, queues and reserved servers [131–140] · 12. Combat [142–194] · 13. NPC and enemy spawning and AI [196–206] · 14. Tools and abilities [208–215] · 15. Interaction [217–224] · 16. Plots, tycoon ownership and placement [226–262] · 17. Trading [264–276] · 18. Crafting [278–285] · 19. Stealing and base defence [287–294] · 20. Checkpoints and obby stages [296–303] · 21. Party and friends features [305–312] · 22. Chat commands and admin tools [314–321] · 23. Time and day cycle [323–330] · 24. Server-wide events and boosts [332–341]

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- No yield between a check and its write: that gap is where dupes live.
- Crowds (enemies, pets, workers, droppers) are server data with pooled client models, never one Humanoid or physical part each.
- A target several players can hit pays each of them by share of the damage, never only the last hit.
- Modern APIs only: `task.*`, no `wait`, `spawn`, `delay` or BodyMovers.
- A beginner gets the same safety as a ready module with a short explanation, and Studio-native steps.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If it is built but broken: use the `debug` skill.
- If it is exploitable or loses data: use the `security-data` skill.
- If it mostly needs a screen: use the `ui` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
