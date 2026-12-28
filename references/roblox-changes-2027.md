# Roblox changes that can break your game, January to May 2027

The announced Roblox changes between 8 January and May 2027 that can stop a working game from working, with what to search for, what to change and how to test it. Collected from Roblox staff posts and the Creator Hub on 28 December 2026; it can miss one, so follow the weekly recap too. Open it before a new year update, in an audit of a live game, or when something that worked last month fails and nobody touched it.

Dates are Roblox's announced targets and can move: open the linked post before you plan around one `[VS]`. Code here is a sketch to adapt, not tested in Studio.

## Start here by level

| Level | Do first | Leave for later |
|---|---|---|
| Beginner | Run the six searches below. No match in your scripts means most of this list does not affect you. Accept your content rating | Web API and plugin rows |
| Intermediate | Work through the table in date order in a test copy; put the February avatar and pre-roll tests in the calendar now | Versioned asset pipeline |
| Expert | Turn each search into a CI check; pin asset versions in the manifest; test joins, deaths and purchases with two clients before each date | — |

## All dates in one table

| Date | What changes | You are affected if |
|---|---|---|
| Fri 8 Jan | The favourites web endpoint needs authentication | A website, bot or proxy reads a player's favourites |
| Tue 12 Jan | `Workspace.RejectCharacterDeletions` is on for every game | A LocalScript destroys part of a character to kill or reset it |
| Tue 12 Jan | Creator data leaves three game pass web responses | An outside tool reads a pass's creator |
| Thu 14 Jan | New game IDs are no longer sequential | A tool sorts or guesses by ID |
| Fri 15 Jan | Client checks of another player's bundles respect inventory privacy | A LocalScript calls `PlayerOwnsBundleAsync` on someone else |
| Fri 15 Jan | Eight inventory web endpoints need authentication | An outside tool reads inventories, collectibles or owners |
| Tue 19 Jan | Meshes and images get versions; an ID without a version loads a frozen one | You handle asset IDs as text, or build plugins |
| Thu 21 Jan | `ProductId` is 0 for assets and passes | A script reads `ProductId` from `GetProductInfoAsync` |
| Tue 2 Feb | Kids and Select games in Australia need an assigned IARC rating | Your game reaches under-16s |
| February | Platform-integrated chat switches on by itself; you can still opt out | You have custom chat, chat tags or preset phrases |
| Mon 15 Feb | Pre-roll ads reach games that need join adjustments | Your round, timer or damage starts when a player joins |
| Wed 17 Feb | Audio and video get versions, with the same freeze | As 19 January |
| Thu 18 Feb | Avatar Joint Upgrade for all R15 games; the opt-out ends | Code looks for `Motor6D` or `AccessoryWeld` on R15 avatars |
| Mon 1 Mar | Revenue share on advertising integrations | You run brand deals inside the game |
| Wed 31 Mar | Animation IDs without a version load a frozen one | You update animations by publishing over the same ID |
| May | Platform-integrated chat is the only way to have custom chat | As February |

## Six searches that find most of it

Search all scripts, including plugins and free models. Each hit is a place to look, not proof of a bug.

| Search for | Change | What to do |
|---|---|---|
| `Destroy()` and `BreakJoints` in LocalScripts that touch a character | 12 Jan | Ask the server to end the life (next section) |
| `PlayerOwnsBundleAsync` | 15 Jan | Move checks on other players to a server Script |
| `.ProductId` | 21 Jan | Keep it in `ProcessReceipt`; replace it for passes and assets |
| `%d+$`, `rbxassetid://` in string code | 19 Jan, 17 Feb | Parse the ID and the version separately |
| `Motor6D`, `AccessoryWeld`, `.C0`, `.C1` | 18 Feb | Test with the upgrade on |
| `PlayerAdded` that starts a round, a timer or damage | 15 Feb | Wait for `Player.Presence` |

## 12 January: client-side character deletion stops working

With `Workspace.RejectCharacterDeletions` enforced, deleting a head or joint in a LocalScript no longer reaches the server, so the server still sees a living player. Typical victims: reset buttons, kill bricks handled on the client, self-destruct tools.

- **Fix:** the client asks through a RemoteEvent; the server checks that the request makes sense and sets `Humanoid.Health = 0` on the caller's own character. Never let the client name another player.
- **Test now:** set the property to Enabled in Studio, then reset, die and respawn with a second client watching. Score, drops and respawn should each happen once.
- Source: [staff post](https://devforum.roblox.com/t/2196175).

## 15 January: bundle checks on other players can fail

A LocalScript that asks whether **another** player owns a bundle can get an HTTP 403 error when that inventory is private. The local player can always be checked.

- **Fix:** move the check to a server Script, wrap it in `pcall`, and treat a failure as unknown, not as "does not own it".
- Source: [staff post](https://devforum.roblox.com/t/5034023).

## 19 January, 17 February and 31 March: asset IDs freeze

Today `rbxassetid://1234` loads the newest version. After each date, an ID without a version loads the version that was newest on that date (or version 1 for an asset made later). Nothing changes by itself; what changes is that publishing over an ID stops updating the game.

- **Fix for updates:** use the pinned form `rbxassetid://1234&version=3`, or call `AssetService:GetLatestVersionUriAsync()` where you always want the newest.
- **Fix for tools:** a pattern that reads the last digits of the string returns the **version**, not the asset. Read both:

```lua
local id = string.match(uri, "rbxassetid://(%d+)")
local version = string.match(uri, "[?&]version=(%d+)")
```

- Models, packages and avatar items load as before; meshes, images, audio, video and animations inside them follow the new rule.
- Roblox calls these the earliest possible dates. Source: [staff post](https://devforum.roblox.com/t/4977769).

## 21 January: ProductId becomes 0 for passes and assets

`MarketplaceService:GetProductInfoAsync()` keeps the `ProductId` key but fills it with 0 when you ask about a pass or an asset (also when you leave out the type).

- **Fix:** use the ID you passed in. An `or` fallback does not help, because 0 counts as true in Luau.
- **Do not touch** `receiptInfo.ProductId` in `ProcessReceipt`, or lookups with `Enum.InfoType.Product`: they stay the same.
- Source: [staff post](https://devforum.roblox.com/t/5027794).

## 15 February: players can join behind an ad

Pre-roll ads play while the game loads. `PlayerAdded` can fire while the player is still watching, so a round, a timer or an enemy can start on somebody who cannot move yet. Since 15 December they show to a small share of mobile players in games that need no change; from 15 February they also appear in games that do.

- **Fix:** hold the player in a waiting state until `player.Presence == Enum.PlayerPresence.Connected`, and give no advantage for waiting. Check the property first, then listen for its change signal.
- **Test now:** Studio's Player Emulator can play a pre-roll. Compare no ad, a skipped ad and a full one. Step by step: `tutorial-and-onboarding.md`.
- Source: [staff post](https://devforum.roblox.com/t/5032249).

## 18 February: new joints on every R15 avatar

Avatar Joint Upgrade replaces the joints of R15 avatars the engine spawns with `AnimationConstraint`, `BallSocketConstraint` and rigid constraints. The opt-out property goes away. Your own models with `Motor6D` keep them, and R6 is not affected.

- **Check:** ragdolls that convert `Motor6D` at runtime, weapons welded to a hand, custom accessories, procedural aiming, VR.
- **Fix and test:** turn it on in a test copy, then equip, attack, die, ragdoll and respawn with two clients. Migration notes: `animation-and-rigs.md`; ragdoll recipe: `physics-and-vehicles.md`.
- Source: [staff post](https://devforum.roblox.com/t/5011479).

## Ratings, chat and ads

- **2 February, Australia:** open Publish settings › Content ratings, review the pre-filled IARC answers and accept them. Without an assigned rating a game may leave the Australian Kids and Select catalogue until it is rated ([docs](https://create.roblox.com/docs/production/promotion/content-ratings)).
- **February to May, chat:** plan the move to platform-integrated chat now. The timeline, the opt-out and Quick Words are in `community-moderation-safety.md`.
- **1 March, brand deals:** advertising integrations start sharing revenue with Roblox; see `team-business-legal.md` and the [staff post](https://devforum.roblox.com/t/4527365).

## Websites, bots and proxies

These touch tools outside the game. Treat a 401 as a failed lookup and keep the last good data; never replace a saved list with an empty one.

- **8 and 15 January:** the public favourites and inventory endpoints return 401 without a login. Friends and Presence already do. Open Cloud is the supported route ([list of endpoints](https://devforum.roblox.com/t/62889/128)).
- **12 January:** the creator object leaves the game pass list and batch responses, and its data leaves product-info. The creator of a pass is always the creator of its game, so read that instead ([staff post](https://devforum.roblox.com/t/62889/129)).
- **14 January:** new game IDs are not in order any more. Sort by creation date. Existing IDs stay the same ([staff recap](https://devforum.roblox.com/t/5038569)).

## Review gate

- [ ] The six searches were run over every script, plugin and free model, and each hit has an owner.
- [ ] `RejectCharacterDeletions` was tested as Enabled with two clients.
- [ ] A pass lookup that returns `ProductId = 0` was tested, and receipts still work.
- [ ] Joining behind a pre-roll was tested in the Player Emulator.
- [ ] An R15 avatar was equipped, killed and ragdolled with the joint upgrade on.
- [ ] The Australian rating is accepted if the game reaches under-16s.
- [ ] Every date was checked again in its linked post this week.

## Sources

All read on 2026-12-28 and linked beside each change. Roblox posts dates as targets; the posts are updated in place.
