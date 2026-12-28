-- Run through `python scripts/check_kit.py --luau <path>`, which copies the modules next to this file.
local M = require("./mock")
local DataService = require("./DataService")
local ReceiptService = require("./ReceiptService")
local Passes = require("./Passes")
local Boosts = require("./Boosts")
local OfferGate = require("./OfferGate")
local Onboarding = require("./Onboarding")
local Policy = require("./Policy")
local LiveConfig = require("./LiveConfig")
local RemoteGuard = require("./RemoteGuard")
local Odds = require("./Odds")
local Format = require("./Format")
local Prices = require("./Prices")

local passed = 0
local function check(name, condition)
	assert(condition, "FAILED: " .. name)
	passed += 1
end

-- Boot order used in kit/README.md
local sent, passChanges, done = {}, {}, {}
M.configs = { eggs_enabled = false, price = "wrong type" }
LiveConfig.start({ eggs_enabled = true, price = 50, missing = 7 })
OfferGate.start({
	data = DataService,
	send = function(player, id)
		table.insert(sent, id)
	end,
	eligible = function(_, id)
		return id ~= "Owned"
	end,
})
Boosts.start(DataService)
Onboarding.start({
	data = DataService,
	steps = {
		{ id = "smash", text = "Smash 3 slimes", signal = "Smashed", count = 3 },
		{
			id = "upgrade",
			text = "Buy a hammer",
			signal = "Upgraded",
			count = 1,
			grant = function(_, data)
				data.Coins += 50
			end,
			already = function(data)
				return data.HasHammer == true
			end,
		},
	},
	isVeteran = function(data)
		return data.Coins >= 1000
	end,
	onDone = function(player)
		table.insert(done, player.UserId)
	end,
})
Passes.start({
	passes = { Lucky = 11, Vip = 0 },
	data = DataService,
	onChanged = function(player, name, owned)
		table.insert(passChanges, `{player.UserId}:{name}:{owned}`)
	end,
})
Policy.start()
local grants = 0
ReceiptService.start({
	data = DataService,
	products = {
		[0] = function() end,
		[501] = function(player, data)
			data.Coins += 1000
			grants += 1
		end,
		[502] = function(_, data)
			data.Coins += 5
			error("half way")
		end,
		[503] = function(player, data)
			Boosts.add(player, data, "DoubleCoins", 600)
		end,
	},
})
DataService.start({
	profileStore = M.ProfileStore,
	storeName = "New",
	template = { Coins = 0, Pets = {} },
	version = 2,
	migrations = {
		[1] = function(data)
			if data.Gold then
				data.Coins, data.Gold = data.Gold, nil
			end
		end,
	},
	legacy = {
		storeName = "Old",
		key = function(userId)
			return tostring(userId)
		end,
		convert = function(old, data)
			data.Coins = math.clamp(old.coins, 0, 1e6)
		end,
	},
})

-- DataService
local a = M.join(1)
check("no data while loading", DataService.get(a) == nil)
M.task.delay(100, function()
	check("LastSeen follows the clock while playing", M.os.time() - DataService.get(a).LastSeen <= 30)
end)
M.run(2)
check("new player gets the template", DataService.get(a).Coins == 0 and DataService.get(a).SchemaVersion == 2)
check("DataLoaded is set", a:GetAttribute("DataLoaded") == true)
check("update refuses without changing", DataService.update(a, function(data)
	if data.Coins < 50 then
		return false
	end
	data.Coins -= 50
	return true
end) == false)
check(
	"update works",
	DataService.update(a, function(data)
		data.Coins += 10
		return nil
	end)
)

M.oldStore["Old/2"] = { coins = 9e15 }
local b = M.join(2)
M.run(2)
check("old save is imported and clamped", DataService.get(b).Coins == 1e6)
DataService.update(b, function(data)
	data.Coins = 7
	return true
end)
M.leave(b)
b = M.join(2)
M.run(2)
check("import runs once", DataService.get(b).Coins == 7)

M.oldStoreFails = true
local c = M.join(3)
M.run(60)
check("unreadable old save kicks instead of resetting", c.kicked ~= nil and DataService.get(c) == nil)
M.oldStoreFails, M.oldStore["Old/3"] = false, { coins = 321 }
c = M.join(3)
M.run(2)
check("and the save is intact at the next join", DataService.get(c).Coins == 321)

M.disk["New/Player_4"] = { Gold = 77, SchemaVersion = 1, LegacyImported = true }
local d = M.join(4)
M.run(2)
check("migration runs", DataService.get(d).Coins == 77 and DataService.get(d).Gold == nil)
M.disk["New/Player_5"] = { Coins = 5, SchemaVersion = 9 }
local e = M.join(5)
M.run(2)
check("a newer save is refused untouched", e.kicked ~= nil and M.disk["New/Player_5"].SchemaVersion == 9)

-- ReceiptService
local process = M.game:GetService("MarketplaceService").ProcessReceipt
local function buy(player, product, purchase)
	local result
	M.task.spawn(function()
		result = process({ PlayerId = player.UserId, ProductId = product, PurchaseId = purchase })
	end)
	M.run(40)
	return result
end
local before = DataService.get(a).Coins
check("purchase is granted", buy(a, 501, "p1") == "PurchaseGranted" and DataService.get(a).Coins == before + 1000)
check("the same receipt never pays twice", buy(a, 501, "p1") == "PurchaseGranted" and grants == 1)
check("unknown product waits", buy(a, 999, "p2") == "NotProcessedYet")
before = DataService.get(a).Coins
check("a failed grant is undone", buy(a, 502, "p3") == "NotProcessedYet" and DataService.get(a).Coins == before)
M.saveFails = true
check("no acknowledgement without a save", buy(a, 501, "p4") == "NotProcessedYet")
M.saveFails = false
check("the retry acknowledges without a second grant", buy(a, 501, "p4") == "PurchaseGranted" and grants == 2)

-- Boosts
check(
	"boost is granted through a receipt",
	buy(a, 503, "b1") == "PurchaseGranted" and Boosts.multiplier(a, "DoubleCoins", 2) == 2
)
local left = Boosts.remaining(a, "DoubleCoins")
M.run(100)
check("boost counts down in play time", math.abs(left - Boosts.remaining(a, "DoubleCoins") - 100) < 0.1)
left = Boosts.remaining(a, "DoubleCoins")
M.leave(a)
M.run(5000)
a = M.join(1)
M.run(2)
check("boost pauses offline", math.abs(left - Boosts.remaining(a, "DoubleCoins")) < 3)
check(
	"the shop can refuse a boost past the cap",
	Boosts.canAdd(a, "DoubleCoins", 600) and not Boosts.canAdd(a, "DoubleCoins", 21600)
)
Boosts.add(a, DataService.get(a), "Damage", 5 * 3600)
Boosts.add(a, DataService.get(a), "Damage", 5 * 3600)
check("paid time is never cut", Boosts.remaining(a, "Damage") == 10 * 3600)
M.run(700)
check("boost ends", Boosts.multiplier(a, "DoubleCoins", 2) == 1 and a:GetAttribute("Boost_DoubleCoins") == nil)

-- Passes
check("no pass at first", not Passes.has(a, "Lucky"))
check("a pass with id 0 is never prompted", not Passes.prompt(a, "Vip") and #M.prompts == 0)
check("a real pass is prompted", Passes.prompt(a, "Lucky") and M.prompts[1] == 11)
local finished = M.game:GetService("MarketplaceService").PromptGamePassPurchaseFinished
finished:Fire(a, 11, true)
check("a faked purchase signal grants nothing", not Passes.has(a, "Lucky"))
M.passes["1_11"] = true
finished:Fire(a, 11, true)
check("a real purchase applies at once", Passes.has(a, "Lucky") and a:GetAttribute("Pass_Lucky") == true)
M.passFails = true
M.run(70)
check("one failed check does not take a paid pass away", Passes.has(a, "Lucky"))
M.run(200)
check("lasting failure denies", not Passes.has(a, "Lucky"))
M.passFails = false
M.run(70)
check("and recovers by itself", Passes.has(a, "Lucky"))
M.passes["1_11"] = nil
M.run(70)
check("an ended trial removes the perk", not Passes.has(a, "Lucky"))
M.passFails, M.passes["6_11"] = true, true
local f = M.join(6)
M.run(1)
M.passFails = false
M.run(5)
check("a failed first check is retried within seconds", Passes.has(f, "Lucky"))
DataService.update(f, function(data)
	data.Entitlements = { Vip = true }
	return true
end)
M.run(61)
check("gifted pass counts", Passes.has(f, "Vip"))

-- OfferGate
local g = M.join(7)
M.run(2)
check("no offer before a win", not OfferGate.request(g, "Starter"))
OfferGate.win(g)
check("no offer in the first minutes", not OfferGate.request(g, "Starter"))
M.run(601)
OfferGate.setBusy(g, "panel", true)
check("no offer over an open panel", not OfferGate.request(g, "Starter") and #sent == 0)
OfferGate.setBusy(g, "panel", false)
check("it follows when the panel closes", #sent == 1 and sent[1] == "Starter")
check("a pack they already own is never offered", not OfferGate.request(g, "Owned") and #sent == 1)
OfferGate.dismissed(g, "Starter")
M.run(300)
check("eight minutes apart", not OfferGate.request(g, "Starter"))
M.run(200)
check("second offer", OfferGate.request(g, "Starter"))
OfferGate.dismissed(g, "Starter")
M.run(500)
check("rests after two dismissals", not OfferGate.request(g, "Starter"))
check("another offer may use the third slot", OfferGate.request(g, "Boost"))
M.run(500)
check("three a session", not OfferGate.request(g, "Boost"))
M.leave(g)
g = M.join(7)
M.run(2)
check("lifetime play survives a rejoin", OfferGate.request(g, "Boost"))

-- Onboarding
local h = M.join(8)
M.run(1)
check("the first goal is published", h:GetAttribute("Goal").text == "Smash 3 slimes")
Onboarding.signal(h, "Upgraded")
check("steps complete in order", h:GetAttribute("Goal").text == "Smash 3 slimes")
Onboarding.signal(h, "Smashed", 2)
M.leave(h)
h = M.join(8)
M.run(1)
check("progress survives a rejoin", h:GetAttribute("Goal").progress == 2)
Onboarding.signal(h, "Smashed")
Onboarding.signal(h, "Smashed")
Onboarding.signal(h, "Upgraded")
check("the reward is paid once", DataService.get(h).Coins == 50 and Onboarding.isDone(h))
local mine = {}
for _, line in M.funnel do
	if string.sub(line, 1, 2) == "8:" then
		table.insert(mine, line)
	end
end
check("each funnel step is logged once", table.concat(mine, " ") == "8:1:Joined 8:2:smash 8:3:upgrade")
check("onDone runs", table.find(done, 8) ~= nil)
check(
	"a rich imported save skips the tutorial, a new player does not",
	Onboarding.isDone(b) and table.find(done, 3) == nil
)
local early = M.join(87)
M.run(1)
DataService.get(early).HasHammer = true
Onboarding.signal(early, "Smashed", 3)
check("a step they already did is passed and paid", Onboarding.isDone(early) and DataService.get(early).Coins == 50)
local s = M.join(88)
M.run(1)
Onboarding.skip(s)
Onboarding.skip(s)
check("skip logs the step where the player gave up", table.concat(M.custom) == "88:TutorialSkip:1:smash")
check(
	"skip pays the remaining rewards once and ends the tutorial",
	DataService.get(s).Coins == 50 and Onboarding.isDone(s)
)
M.oldStore["Old/9"] = { coins = 5000 }
local i = M.join(9)
M.run(1)
check("an old player is not sent to the tutorial", Onboarding.isDone(i))

-- Policy
M.policyFails = 9
local j = M.join(10)
check("closed until Roblox answers", not Policy.canUsePaidRandom(j))
M.run(600)
check("a long outage does not lock the player out", Policy.canUsePaidRandom(j))
M.policyRestricted = true
local k = M.join(11)
M.run(5)
check("restricted players stay out", not Policy.canUsePaidRandom(k))

-- LiveConfig
check("live value wins", LiveConfig.get("eggs_enabled") == false)
check("wrong type and missing keys use defaults", LiveConfig.get("price") == 50 and LiveConfig.get("missing") == 7)
M.configs = { eggs_enabled = true }
M.snapshot.UpdateAvailable:Fire()
check("an update reaches a running server", LiveConfig.get("eggs_enabled") == true)

-- RemoteGuard
local remote = { Name = "Buy", OnServerEvent = M.signal() }
local calls, items = 0, { sword = 1 }
RemoteGuard.connect(remote, {
	burst = 3,
	perSecond = 1,
	args = 1,
	validate = function(_, id)
		return RemoteGuard.Check.key(id, items)
	end,
}, function()
	calls += 1
	M.task.wait(0.5)
end)
remote.OnServerEvent:Fire(a, "sword")
remote.OnServerEvent:Fire(a, "sword")
check("no second call while the first yields", calls == 1)
M.run(1)
remote.OnServerEvent:Fire(a, "shield")
remote.OnServerEvent:Fire(a, "sword", 1)
check("bad arguments are refused", calls == 1)
M.run(10)
for _ = 1, 10 do
	remote.OnServerEvent:Fire(a, "sword")
	M.run(0.6)
end
check("rate limit holds", calls >= 4 and calls <= 10)
check(
	"number checks",
	not RemoteGuard.Check.integer(0 / 0, 0, 9)
		and not RemoteGuard.Check.integer(1.5, 0, 9)
		and not RemoteGuard.Check.integer(math.huge, 0, math.huge - 1)
		and RemoteGuard.Check.integer(3, 0, 9)
)

-- Odds
local eggs = { { id = "Cat", weight = 90 }, { id = "Fox", weight = 9.5 }, { id = "Dragon", weight = 0.5, rare = true } }
Odds.check(eggs)
local rows = Odds.list(eggs)
check("odds text", rows[1].text == "90%" and rows[2].text == "9.5%" and rows[3].text == "0.5%")
local sum = 0
for _, row in Odds.list(eggs, { luck = 2 }) do
	sum += row.percent
end
check("boosted odds still sum to 100", math.abs(sum - 100) < 1e-9)
check("luck shows in the list", math.abs(Odds.list(eggs, { luck = 2 })[3].percent - 1 / 100.5 * 100) < 1e-9)
local rng, hits = M.Random.new(7), 0
for _ = 1, 100000 do
	if Odds.roll(eggs, { luck = 2 }, rng).id == "Dragon" then
		hits += 1
	end
end
check("the roll matches the list", math.abs(hits / 1000 - 0.995) < 0.12)
check("pity guarantees", Odds.roll(eggs, { misses = 99, pityAt = 100 }, rng).id == "Dragon")
check(
	"small odds keep digits",
	Odds.list({ { id = "A", weight = 1e6 }, { id = "B", weight = 1 } })[2].text == "0.0001%"
)

-- Numbers and late prices
for value, text in
	{
		[0] = "0",
		[999] = "999",
		[9840.7] = "9,840",
		[12500] = "12.5K",
		[100000] = "100K",
		[999950] = "999K",
		[1e6] = "1M",
		[1.02e9] = "1.02B",
		[-2500] = "-2,500",
	}
do
	check(`{value} reads {text}`, Format.number(value) == text)
end
local function fakeButton()
	local button = { now = "ready", ready = "Buy", shown = "Buy" }
	function button.state()
		return button.now
	end
	function button.rename(text)
		button.ready = text
		if button.now == "ready" then
			button.shown = text
		end
	end
	function button.set(state, text)
		button.now, button.shown = state, text or (if state == "pending" then "..." else button.ready)
	end
	return button
end
M.prices[5] = 99
local forSale, owned, missing = fakeButton(), fakeButton(), fakeButton()
Prices.bind(forSale, 5, M.Enum.InfoType.GamePass)
Prices.bind(owned, 5, M.Enum.InfoType.GamePass)
Prices.bind(missing, 0, M.Enum.InfoType.GamePass)
check("a price waits", forSale.now == "pending" and forSale.shown == "...")
M.run(1)
owned.set("done", "Owned")
M.run(5)
check("the live price shows", forSale.now == "ready" and string.find(forSale.shown, "99") ~= nil)
check("a late price leaves an owned button alone", owned.now == "done" and owned.shown == "Owned")
check("no product, no prompt", missing.now == "locked" and missing.shown == "Unavailable")

print(`{passed} kit checks passed`)
