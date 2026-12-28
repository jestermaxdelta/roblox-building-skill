# Starter kit

Ready Luau modules for the parts of a Roblox game that are easy to get subtly wrong: saves, purchases, passes, remotes, offers, onboarding, odds and phone-safe UI. **Copy the files, then write only the wiring.** Do not retype or shorten them: each odd-looking line covers a failure the tests reproduce.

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
| Screens | `client/ui/*.luau`, `client/Prices.luau` | Buttons, windows, cards, offer card, goal bar, live prices. Keep the four `ui` files together; restyle in `Theme.luau` |
| Following pets | `client/PetFollower.luau` | All players' pets, one loop, no collisions |

```sh
KIT="${CLAUDE_PLUGIN_ROOT:-<path to this package>}/kit"
mkdir -p src/server/Kit src/client/Kit src/shared/Kit
cp "$KIT"/server/{DataService,ReceiptService,RemoteGuard}.luau src/server/Kit/
# ProfileStore 1.0.3 (Apache-2.0), pinned. With Wally instead: ProfileStore = "lm-loleris/profilestore@1.0.3"
curl -fsSL https://raw.githubusercontent.com/MadStudioRoblox/ProfileStore/45c9847cbcf1fc260369c50eb335aba7c35aecdd/ProfileStore.luau -o src/server/Kit/ProfileStore.luau
```

No Rojo: create ModuleScripts with the same names through the Studio MCP and paste each file in whole.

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
})
Onboarding.start({
	data = DataService,
	steps = {
		{ id = "first_hit", text = "Smash a slime", signal = "Smashed", count = 1 },
		{ id = "first_upgrade", text = "Buy the Stone Hammer", signal = "Upgraded", count = 1, reward = "3x power" },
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
			data.Coins = math.clamp(tonumber(old.coins) or 0, 0, Config.MaxLegitCoins)
		end,
	},
})
```

**Moving a live game to DataService.** The old store is never written, so its data stays as a backup. Tell the owner two things: restart all servers right after publishing (an old server still saves to the old store), and progress made after the switch is not in the old store if they roll back. In Studio, saves are mocked and the import is skipped.

**Where a value lives.** `DataService.get(player)` for one read, `DataService.update` for every check-and-change, attributes for what the client shows. Remotes for anything the player asks for. Never hold `data` across a yield.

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
open.root.AnchorPoint, open.root.Position = Vector2.new(1, 0), UDim2.new(1, -8, 0, 8)

local body = Kit.window({ name = "Shop", title = "Hammer Shop", size = Vector2.new(680, 264) })
local row = Kit.row(body)
local _, buy = Kit.card({ parent = row, title = "Stone Hammer", line = "3x power", art = Config.HammerArt.stone, featured = true, button = "500", onActivated = function()
	Remotes.BuyHammer:FireServer("stone")
end })
buy.set("locked", "Need 120") -- ready, pending, done ("Owned"), locked (say what is missing)
Prices.show(Config.Products.Coins1000, Enum.InfoType.Product, function(text)
	packButton.set(if text then "ready" else "locked", text or "Unavailable")
end)
Presenter.onChanged(function(name)
	hud.gui.Enabled = name == nil
	Remotes.PanelOpen:FireServer(name ~= nil) -- server: OfferGate.setBusy(player, "panel", open)
end)
```

`Theme.luau` ships a placeholder palette and warns until you replace it: derive colours and fonts from the game's own world (`../references/ui-design-figma.md` §3), then set `Placeholder = false`. Kit gives structure, states and phone safety. The game's look comes from your theme, icons rendered from its Blender models and one signature shape.

## Check the kit

`python scripts/check_kit.py --luau <luau> --lsp <luau-lsp> --definitions <globalTypes.d.luau>` runs the tests and the type check, as CI does.
