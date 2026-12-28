---
name: monetization
description: "Design, fix and implement monetization and the in-game economy of a Roblox game. Use when the user says \"my monetization is bad\", \"my game isn't making money\", \"nobody buys anything\", \"what should I sell\", \"set prices\", \"add game passes / dev products / a shop / a starter pack / boosts\", \"the economy is inflated\", \"balance my upgrade costs or rebirths\", or asks about Robux, DevEx or purchase policy."
argument-hint: "[your game and what it sells now]"
---

# Monetization and economy

Decide what to sell and what to charge, then build it: products, shop, offer timing and purchase code that never loses a payment.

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
| Add things to sell, or fix how the game sells now | monetization-and-policy.md §The house default product set [94–118], §Offer and shop playbook [171–239], §Policy [284–318], §Review gate [383–406]; genres/<genre>.md (whole) ≈9.9K | DataService, ReceiptService, Passes, Boosts, OfferGate, Prices, `ui/Kit` | Purchases are granted only by ReceiptService and Passes; no remote grants anything · everything on sale is really delivered, and past buyers who got nothing are pointed out · fake discounts, countdowns and scarcity are gone · popups only through OfferGate, and its rules hold · at least one rung under 100 R$ and one repeatable product, each stated in the game's own unit · new ids are 0 in config and never prompted until set, and the user gets a table to create: type, name, price, what it gives · prices come from Prices at runtime · a boost past its cap, a pass already owned or a pack whose contents they already have is not offered, and a buyer who has part of it gets its worth instead · the shop works on a phone · when sessions are too short to earn, the report says so and what fixes that |
| Nobody buys (live) | monetization-and-policy.md §Level-up [354–381], §What the numbers say [60–92], §The house default product set [94–118], §Price elasticity [241–253], §Review gate [383–406]; analytics-and-discovery.md §Benchmarks [71–98] ≈5.6K | as above | The purchase path was tested end to end first · conversion and D1 are compared with their benchmark · the cause is named: too few minutes played, no moment of need, wrong price, unclear value or a broken grant |
| Starter pack, offers, shop | monetization-and-policy.md §Offer and shop playbook [171–239], §Anti-patterns [320–352], §Review gate [383–406] ≈4.2K | OfferGate, ReceiptService, Prices, `ui/Kit` offer card | The pack's contents are listed and granted once per account · the card covers under 25% of the screen with an X that works at once · shown only after a win, through OfferGate, and dismissals are reported back · visible as a shop tile from the first minute |
| Set or change prices | monetization-and-policy.md §Price ladder [120–169], §Price elasticity [241–253], §What the numbers say [60–92], §Review gate [383–406]; economy-and-progression.md §Pricing soft currency against Robux [202–216], §Paid multipliers and the curve [139–158], §Hard currency or direct Robux prices? [53–77] ≈6.4K | Prices | A ladder table with price, minutes of play it replaces and who it is for · nobody's earlier purchase loses value · the user changes prices in Creator Hub; code never holds them |
| Purchase code only | data-and-purchases.md §Developer products [257–267], §Game passes [269–276], §Subscriptions [278–286], §Review gate [351–365]; monetization-and-policy.md §Gift passes [266–268], §Refunds [270–282] ≈3.3K | DataService, ReceiptService, Passes, Boosts, Policy | One `ProcessReceipt` · grant and `PurchaseId` are saved before `PurchaseGranted` · pass perks apply right after purchase, are never saved, and end with ownership · a failed ownership check does not take a paid perk away |
| Inflation, upgrade costs, rebirth | economy-and-progression.md §Level-up [387–414], §Time to afford [32–51], §Progression curves [79–118], §Rebirth and prestige math [120–137], §Simulate before launch [293–359], §Live rebalancing [361–385], §Review gate [416–436]; economy-balance-sheet.md §Sheet 0 [7–18] ≈5.8K | LiveConfig | A table of minutes to each purchase before and after, from a simulation you ran · no wait grows by more than the guide's ratio without a new layer · earned balances and Robux purchases keep their worth |

Not in the table: `${CLAUDE_PLUGIN_ROOT}/references/INDEX.md` routes everything else. In any guide, `grep -n '^## '` lists the sections.

## Rules for this topic

- Spend follows session length: below the D1 benchmark, fix retention first and say so, but still repair broken or dishonest selling now.
- Offer gate: 10 minutes of lifetime play and a first win, 8 minutes apart, 3 a session, 1 starter-pack prompt a day, silence for 24 hours after two dismissals. Popups follow wins. An offer that answers friction sits inline where the friction is.
- Paid random items, and anything whose odds Robux can change, need numeric odds that sum to 100% and the Policy gate. Players who are restricted are not offered the pass either.
- Personal boosts count play time, pause offline and extend. Server-wide boosts run in real time and show their end.

## Trust and tags

`[VS]` is version-sensitive: re-check it at https://create.roblox.com/docs before relying on it. `[official]` is Roblox documentation, `[community]`, `[lihfolk]` and `[rei]` are other developers' practice to test, `[house]` is our estimate. Trust order: house rules, official docs, numbers from the user's own game, then the guides. Luau inside guides is unexecuted; the kit is tested. `knowledge-base.md` is an unverified archive: never answer from it.

## House rules (the owner's; they override generic advice)

1. **Blender for every model.** Every visible 3D asset is authored in Blender. No primitive-Part builds, marketplace models or generated meshes ship.
2. **Everything in the world is solid.** Players and NPCs cannot walk through world objects. Held tools, pets that follow a player and short-lived effect meshes do not collide.
3. **Monetisation is pushed heavily but never invasively.** Offers are small, dismissible, well-timed and rate-limited. No fake discounts, restarting countdowns or false scarcity, and no power sold in competitive modes.

A game that already breaks these gets each violation listed as a finding with a plan (what to replace, in which order, with what collision), not a refusal or a forced rebuild. A stand-in Part you add is labelled as one, with the mesh it needs. When you make something solid that respawns or moves, it waits until no player stands in its space. A first learning game needs no monetisation. Full text: `${CLAUDE_PLUGIN_ROOT}/SKILL.md`, section "House rules".

## When it is really a different problem

- If purchases do not grant or items duplicate: use the `security-data` skill.
- If players leave before they could buy: use the `retention` skill.
- If the shop looks cheap or breaks on phones: use the `ui` skill.
- If it needs the whole picture (new game, genre choice, full plan): use the `roblox-game-design` skill.
