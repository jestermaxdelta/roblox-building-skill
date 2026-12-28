# Starter kit

Ready Luau modules for the parts of a Roblox game that are easy to get subtly wrong: saves, purchases, passes, remotes, offers, onboarding, odds and phone-safe UI. **Copy the files, then write only the wiring.** Do not retype or shorten them: each odd-looking line covers a failure the tests reproduce. This page is enough to use them; open a module's source only to change it or when it misbehaves.

The server modules pass behaviour tests against a mock server (`tests/`), and every module passes a strict type check against Roblox's API. None has run in a live game from here: playtest after wiring.

## What to copy

| Need | Files | Notes |
|---|---|---|
| Saving | `server/DataService.luau` | Session lock, migrations, import from an old `GetAsync`/`SetAsync` store. Needs ProfileStore (below) |
| Developer products | `server/ReceiptService.luau` | The one `ProcessReceipt`. Needs DataService |
| Game passes | `server/Passes.luau` | Live ownership, trials, refunds, faked signals |
| Timed boosts | `server/Boosts.luau` | Pause offline, extend, cap. Needs DataService |
| Offer popups | `server/OfferGate.luau` | House timing rules. Needs DataService |
| First minutes and next goal | `server/Onboarding.luau` | Saved steps, funnel events, goal bar data. Needs DataService |
| Eggs, crates, spins | `shared/Odds.luau`, `server/Policy.luau` | One table for roll and display; paid random items gate |
| Remotes | `server/RemoteGuard.luau` | Rate, types, validation, busy lock |
| Tunables, kill switches | `server/LiveConfig.luau` | Creator Hub Configs with defaults |
| Screens | `client/ui/*.luau`, `client/Prices.luau` | Buttons, windows, cards, toasts, offer card, live balance, goal bar, live prices. Keep the `ui` files together; restyle in `Theme.luau` |
| Following pets | `client/PetFollower.luau` | All players' pets, one loop, no collisions |

```sh
KIT="${CLAUDE_PLUGIN_ROOT:-<path to this package>}/kit"
mkdir -p src/server/Kit src/client/Kit src/shared/Kit
cp "$KIT"/server/{DataService,ReceiptService,RemoteGuard}.luau src/server/Kit/
# ProfileStore 1.0.3 (Apache-2.0), pinned. With Wally instead: ProfileStore = "lm-loleris/profilestore@1.0.3"
curl -fsSL https://raw.githubusercontent.com/MadStudioRoblox/ProfileStore/45c9847cbcf1fc260369c50eb335aba7c35aecdd/ProfileStore.luau -o src/server/Kit/ProfileStore.luau
```

No Rojo: create ModuleScripts with the same names through the Studio MCP and paste each file in whole.

## API

`data` is the player's saved table. Callbacks and mutators marked * must not yield.

| Module | Calls |
|---|---|
| DataService | `start{ profileStore, storeName, template, version?, migrations?, legacy? }` · `get(player)` → data or nil · `update(player, function(data) ... return false to refuse end*)` → boolean · `wait(player, seconds)` → data or nil · `onLoaded(function(player, data))` · `onLeaving(function(player, data)*)` · `data.LastSeen` = `os.time()` of the last visit when `onLoaded` runs (offline income) · attribute `DataLoaded` |
| ReceiptService | `start{ data = DataService, products = { [id] = function(player, data, receipt)* }, onGranted? = function(player, productId, receipt) }` · id 0 is ignored |
| Passes | `start{ passes = { Name = id }, data = DataService, onChanged? = function(player, name, owned) }` · `has(player, name)` · `prompt(player, name)` → false when id is 0 or already owned · gifted: `data.Entitlements[name] = true` · attribute `Pass_<name>` |
| Boosts | `start(DataService)` · `add(player, data, id, seconds)` · `canAdd(player, id, seconds)`: check before prompting anything that contains the boost, packs included · `multiplier(player, id, factor)` → factor or 1 · `remaining(player, id)` · attribute `Boost_<id>` = server time it ends |
| OfferGate | `start{ data = DataService, send = function(player, offerId), eligible? = function(player, offerId, data), rules? }` · `win(player)` · `request(player, offerId)` · `dismissed(player, offerId)` · `setBusy(player, reason, boolean)`; asked while busy, the offer shows when the panel closes |
| Onboarding | `start{ data = DataService, steps = { { id, text, signal, count, reward?, grant?*, already? = function(data) } }, isVeteran? = function(data), onDone? = function(player, data) }` · `signal(player, name, amount?)` · `skip(player)` · `isDone(player)` · `setGoal(player, { text, progress, count, reward? })` |
| Policy | `start()` · `canUsePaidRandom(player)` · attribute `PaidRandom`: nil while asking, then true or false |
| RemoteGuard | `connect(remoteEvent, { burst, perSecond, args, validate?* }, function(player, ...))` · `Check.number(v, min, max)`, `.integer(v, min, max)`, `.string(v, maxLength)`, `.key(v, table)`, `.instance(v, className, ancestor)`, `.near(player, position, studs)` |
| LiveConfig | `start{ key = default }` · `get(key)`: read it where it is used |
| Odds | entries `{ id, weight, rare? }` · modifiers `{ luck?, misses?, pityAt? }` · `check(entries)` · `roll(entries, modifiers, rng)` → entry · `list(entries, modifiers)` → `{ id, percent, text }` rows |
| Prices | `bind(button, id, Enum.InfoType.Product or GamePass)`: "...", then the price or "Unavailable"; leaves a button that became done or locked alone · `show(id, infoType, function(text or nil))` · `get(id, infoType)` yields |
| PetFollower | `start(folder)`: one Blender model per kind, facing -Z · the server sets the Player attribute `Pets` = `"Fox,Fox,Dragon"` |
| Presenter | `set(name or nil)` · `isOpen(name?)` · `onChanged(function(name or nil))` |
| Kit | `screen(name, displayOrder)` → `{ gui, root, size(), onResize(fn) }` · `window{ name, title, size, balance?, headerRole? }` → body, screen; `balance` = the attribute of the currency it spends · `balance(parent, attribute, properties?)` → live "1,250 Coins" label · `row(parent)` → sideways list · `card{ parent, title, line, button, onActivated, art?, featured?, order?, role? }` → frame, button · `button{ parent, text, onActivated?, role?, size?, textSize? }` → `{ root, set(state, text?), rename(text), state() }` · `toast(text, key?)`: queued, above windows, the same key replaces · `label(parent, text, size, properties?)` · `goalBar(screen)` · `offer{ screen, title, lines, price, onBuy, onDismiss }` → close function · `corner(parent, radius?)` · `make(className, properties, parent?)` |
| Format | `number(n)` → "9,840", "12.5K", "3.4M" |
| Theme, Motion | tokens `Color`, `Role`, `Rarity`, `Font`, `TextSize`, `Space`, `Radius`, `Stroke` · `Motion.play(target, "press" / "enter" / "exit" / "emphasis" / ..., goal)`, `Motion.countUpTime(gain)` |

## Wire the server

One server script starts everything. `DataService.start` goes last, so every module has registered before the first player loads. Take the blocks you need.

```lua
--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Kit = script.Parent.Kit
local DataService = require(Kit.DataService)
local ReceiptService = require(Kit.ReceiptService)
local Passes = require(Kit.Passes)
local Boosts = require(Kit.Boosts)
local OfferGate = require(Kit.OfferGate)
local Onboarding = require(Kit.Onboarding)
local RemoteGuard = require(Kit.RemoteGuard)
local Config = require(ReplicatedStorage.Shared.Config)
local Remotes = ReplicatedStorage.Remotes

Boosts.start(DataService)
Passes.start({ passes = Config.Passes, data = DataService }) -- { Vip = 0 }: 0 until the pass exists
OfferGate.start({
	data = DataService,
	send = function(player, offerId)
		Remotes.Offer:FireClient(player, offerId)
	end,
	eligible = function(_, _, data) -- never sell a pack to someone who already has what is in it
		return not data.StarterPack and not data.Owned.iron
	end,
})
Onboarding.start({
	data = DataService,
	steps = {
		{ id = "first_hit", text = "Smash a slime", signal = "Smashed", count = 1, reward = "+5 coins" },
		{ id = "first_upgrade", text = "Buy the Stone Hammer", signal = "Upgraded", count = 1, reward = "3x power", already = function(data)
			return data.Owned.stone == true
		end },
	},
	isVeteran = function(data) -- saves from before the tutorial
		return data.Coins > 0
	end,
	onDone = function(player, data)
		Onboarding.setGoal(player, nextUpgradeGoal(data)) -- also call it whenever coins or upgrades change
	end,
})
ReceiptService.start({
	data = DataService,
	products = { -- mutate `data` only, never yield
		[Config.Products.Coins1000] = function(_, data)
			data.Coins += 1000
		end,
		[Config.Products.DoubleCoins10Min] = function(player, data)
			Boosts.add(player, data, "DoubleCoins", 600)
		end,
	},
	onGranted = function(player)
		showCoins(player)
	end,
})

-- The client names an item. The server owns the price, the balance and the result.
RemoteGuard.connect(Remotes.BuyHammer, {
	burst = 4,
	perSecond = 2,
	args = 1,
	validate = function(_, id)
		return RemoteGuard.Check.key(id, Config.HammerById)
	end,
}, function(player, id: string)
	local bought = DataService.update(player, function(data)
		local price = Config.HammerById[id].price
		if data.Owned[id] or data.Coins < price then
			return false
		end
		data.Coins -= price
		data.Owned[id] = true
		return true
	end)
	if bought then
		showCoins(player)
		OfferGate.win(player)
		Onboarding.signal(player, "Upgraded")
	end
end)

DataService.onLoaded(showCoins)
DataService.start({
	profileStore = require(Kit.ProfileStore),
	storeName = "PlayerProfiles", -- a new name; the old store is only read
	template = { Coins = 0, Owned = { wood = true } },
	version = 1,
	legacy = { -- delete this block in a game with no live saves
		storeName = "PlayerData",
		key = function(userId)
			return userId -- exactly what the old code passed
		end,
		convert = function(old, data)
			data.Coins = math.clamp(tonumber(old.coins) or 0, 0, Config.MaxLegitCoins) -- see "Moving a live game"
		end,
	},
})
```

**Moving a live game to DataService.** The old store is never written, so its data stays as a backup. Tell the owner two things: restart all servers right after publishing (an old server still saves to the old store), and progress made after the switch is not in the old store if they roll back. In Studio, saves are mocked and the import is skipped, so test a rejoin and an old save in a private published copy. If the old game let clients set their own coins, set `MaxLegitCoins` to what the best honest player could have earned (best income per hour × most hours played), not to a round big number, log each save it caps, and tell the owner the rule. `convert` keeps everything a player may have paid for: duplicates become their price in coins, and items that may have come through a hole you are closing stay and are reported to the owner.

**Where a value lives.** `DataService.get(player)` for one read, `DataService.update` for every check-and-change, attributes for what the client shows. Remotes for anything the player asks for. Never hold `data` across a yield.

**What every paid grant needs.** It gives something to every buyer: when they already own the item inside, give its worth in coins instead. Anything sold earlier that never granted gets a make-good list (user ids the owner pastes from the sales page) and a one-time grant in `onLoaded`.

**Test your wiring.** Put rules (prices, rolls, rewards, what a kill pays) in plain modules that take `data` and config and touch no services; `luau` or `lune` runs those directly. For the rest `tests/mock.luau` stands in for the server: `M.join(userId)`, `M.run(seconds)` of virtual time, `M.leave(player)`; `../scripts/check_kit.py` shows how the modules are loaded onto it.

**Check types without Studio** (no need to search the disk for a definitions file):

```sh
TMP_DIR=$(mktemp -d)
curl -fsSL https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/1.70.1/scripts/globalTypes.d.luau -o "$TMP_DIR/globalTypes.d.luau"
rojo sourcemap default.project.json -o "$TMP_DIR/sourcemap.json"
luau-lsp analyze --definitions="$TMP_DIR/globalTypes.d.luau" --sourcemap="$TMP_DIR/sourcemap.json" --ignore="**/ProfileStore.luau" src
```

With Rokit, `lune` and `luau-lsp` run only inside a folder whose `rokit.toml` lists them. A test that loops forever needs a time limit and an explicit exit.

## Wire the client

```lua
--!strict
local Kit = require(script.Parent.Kit.ui.Kit)
local Presenter = require(script.Parent.Kit.ui.Presenter)
local Prices = require(script.Parent.Kit.Prices)

local hud = Kit.screen("Hud", 1)
Kit.goalBar(hud) -- draws the goal that Onboarding publishes
local open = Kit.button({ parent = hud.root, text = "Shop", size = UDim2.fromOffset(72, 48), onActivated = function()
	Presenter.set("Shop")
end })
open.root.AnchorPoint, open.root.Position = Vector2.new(1, 0), UDim2.new(1, -8, 0, 8) -- menu column: right edge, above the jump button
Kit.balance(hud.root, "Coins", { Position = UDim2.fromOffset(8, 4), Size = UDim2.fromOffset(180, 28), TextXAlignment = Enum.TextXAlignment.Left }) -- showCoins sets this attribute

local body = Kit.window({ name = "Shop", title = "Hammer Shop", size = Vector2.new(680, 264), balance = "Coins" })
local row = Kit.row(body)
local _, buy = Kit.card({ parent = row, title = "Stone Hammer", line = "3x power", art = Config.HammerArt.stone, featured = true, button = "500", onActivated = function()
	Remotes.BuyHammer:FireServer("stone")
end })
buy.set("locked", "Need 120") -- ready, pending, done ("Owned"), locked (say what is missing)
Prices.bind(packButton, Config.Products.Coins1000, Enum.InfoType.Product)
Remotes.Granted.OnClientEvent:Connect(function(text) -- server: onGranted
	Kit.toast(text)
end)
Presenter.onChanged(function(name)
	hud.gui.Enabled = name == nil
	Remotes.PanelOpen:FireServer(name ~= nil) -- server: OfferGate.setBusy(player, "panel", open)
end)
```

`Theme.luau` ships a placeholder palette and warns until you replace it: derive colours and fonts from the game's own world (`../references/ui-design-figma.md` §3), then set `Placeholder = false`. Kit gives structure, states and phone safety. The game's look comes from your theme, icons rendered from its Blender models and one signature shape.

## Check the kit

`python scripts/check_kit.py --luau <luau> --lsp <luau-lsp> --definitions <globalTypes.d.luau>` runs the tests and the type check, as CI does.
