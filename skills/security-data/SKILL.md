---
name: security-data
description: "Secure a Roblox game and keep player data and purchases safe. Use when the user says \"exploiters are ruining my game\", \"can this be exploited\", \"players duped items\", \"players lost their data / progress / coins\", \"data rollback\", \"they paid and got nothing\", \"is my game secure\", or asks about RemoteEvents, anti-cheat, DataStores, ProfileStore, ProcessReceipt, bans or backdoors."
argument-hint: "[what happened or what to check]"
---

# Security, anti-exploit, saving and purchases

Assume the client is hostile and the server can stop at any line. Protect the players' data and money first.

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
| Someone cheats; is it secure? (remotes) | networking-and-security.md §Remote review procedure [158–202], §Validation layers [115–126], §Threat model [56–64], §Level-up audit [290–378], §Review gate [380–399] ≈3.9K | RemoteGuard, DataService, ReceiptService | Every remote is listed with what it used to trust · coins, damage, prices, rewards and grants are decided by the server from its own records · type, NaN, range, distance and rate are checked · the reported cheat was replayed in a test and fails · balances that are already impossible are found by a rule the user can read, logged and capped; no blind wipe, no ban on one signal |
| Lost data, rollback | data-and-purchases.md §Practices that prevent data loss [48–62], §ProfileStore essentials [162–182], §Runbook: data incident [225–237], §Level-up audit [303–349], §Review gate [351–365]; community-moderation-safety.md §15 [313–340] ≈5.4K | DataService, ProfileStore | The cause is named in the code · saves run through DataService with a session lock · a failed load kicks and never saves · old saves load from the same store and key, and the old store is only read · tested: rejoin, failed load, failed save, old save · the user knows what can be restored (data store versions are kept about 30 days) and has a restore script that prints by default and writes only when told to |
| Paid, got nothing | data-and-purchases.md §Developer products [257–267], §Game passes [269–276], §Level-up audit [303–349], §Review gate [351–365]; monetization-and-policy.md §Refunds [270–282] ≈3.7K | ReceiptService, Passes, DataService | One `ProcessReceipt`; the client grants nothing · every product id on sale has a grant · the id is saved before `PurchaseGranted` · a way to find and repay affected buyers is described |
| Speed, fly, teleport exploits | networking-and-security.md §Movement and combat checks [204–228], §Detection [230–249], §Threat model [56–64], §Server authority mode [74–86], §Review gate [380–399]; physics-and-vehicles.md §11 [276–317] ≈5.3K | RemoteGuard | Checks tolerate lag and every server teleport · the first response is a correction, not a kick · thresholds come from measured play |
| Duped items | data-and-purchases.md §Runbook: dupe incident [239–255], §Duplication [64–160], §Review gate [351–365]; community-moderation-safety.md §9 [211–225], §15 [313–340] ≈7.3K | DataService, LiveConfig | The leak is closed or switched off first · the path is reproduced · duplicates are found by id · good-faith holders are not punished |
| Backdoor or hijacked account | networking-and-security.md §Backdoors [268–288], §Ownership [251–259], §HttpService and secrets [261–266], §Review gate [380–399]; community-moderation-safety.md §15 [313–340] ≈3.5K | — | Every `require(<number>)`, `getfenv`, `loadstring` and obfuscated string is explained or removed · access, keys and plugins were reviewed |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Never `RemoteFunction:InvokeClient`. No secrets or server logic where clients can read them.
- Never change the key pattern of a live store: a new store name with DataService's `legacy` import is the safe way to move.
- In an incident stop the bleeding first (kill switch, shut down old servers), then diagnose.
- No trading without item GUIDs, the two-profile commit protocol, its fault test, a ledger and a kill switch.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If the cause is an ordinary bug: use the `debug` skill.
- If the economy needs repair after a dupe: use the `monetization` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
