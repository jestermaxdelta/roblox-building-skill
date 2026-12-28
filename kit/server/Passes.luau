--!strict
-- Passes: live game pass ownership, safe for free trials, refunds, failed calls and faked purchase signals.
-- Copy to ServerScriptService. Clients read the attribute `Pass_<name>` on the Player. Wiring: kit/README.md.
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

export type Options = {
	passes: { [string]: number }, -- name = pass id; 0 means "not created yet" and is never checked or prompted
	data: any?, -- DataService, if gifted passes are saved as data.Entitlements[name] = true
	onChanged: ((player: Player, name: string, owned: boolean) -> ())?, -- apply or remove the perk; never save it
}

local RECHECK_SECONDS = 60
local MAX_FAILURES = 3

local Passes = {}
local options: Options
local owned: { [Player]: { [string]: boolean } } = {}
local failures: { [Player]: { [string]: number } } = {}

local function gifted(player: Player, name: string): boolean
	local data = if options.data then options.data.get(player) else nil
	return data ~= nil and data.Entitlements ~= nil and data.Entitlements[name] == true
end

local function set(player: Player, name: string, value: boolean)
	local mine = owned[player]
	if mine == nil or mine[name] == value then
		return
	end
	mine[name] = value
	player:SetAttribute(`Pass_{name}`, value)
	if options.onChanged then
		task.spawn(options.onChanged, player, name, value)
	end
end

-- Yields. Roblox caches the call and refreshes that cache when a purchase prompt finishes.
function Passes.refresh(player: Player, name: string)
	local id = options.passes[name]
	local ok, result = true, false
	if id ~= 0 then
		ok, result = pcall(MarketplaceService.UserOwnsGamePassAsync, MarketplaceService, player.UserId, id)
	end
	local counts = failures[player]
	if counts == nil then
		return -- left during the call
	end
	if ok then
		counts[name] = 0
		set(player, name, result == true or gifted(player, name))
		return
	end
	counts[name] = (counts[name] or 0) + 1
	if counts[name] >= MAX_FAILURES then
		set(player, name, gifted(player, name)) -- unknown for minutes: deny until a check succeeds
	elseif owned[player][name] == nil then
		task.delay(2 ^ counts[name], Passes.refresh, player, name) -- a buyer should not wait a minute after joining
	end
end

local function refreshAll(player: Player)
	for name in options.passes do
		task.spawn(Passes.refresh, player, name)
	end
end

-- Last known answer. Never yields, so it is safe between a check and a write.
function Passes.has(player: Player, name: string): boolean
	assert(options.passes[name] ~= nil, `unknown pass {name}`)
	local mine = owned[player]
	return mine ~= nil and mine[name] == true
end

-- Opens the purchase prompt from the server. False when the pass is not created yet or already owned.
function Passes.prompt(player: Player, name: string): boolean
	local id = options.passes[name]
	if id == nil or id == 0 or Passes.has(player, name) then
		return false
	end
	MarketplaceService:PromptGamePassPurchase(player, id)
	return true
end

local function added(player: Player)
	owned[player], failures[player] = {}, {}
	player.CharacterAdded:Connect(function()
		refreshAll(player)
	end)
	refreshAll(player)
end

function Passes.start(startOptions: Options)
	options = startOptions
	Players.PlayerAdded:Connect(added)
	Players.PlayerRemoving:Connect(function(player)
		owned[player], failures[player] = nil, nil
	end)
	for _, player in Players:GetPlayers() do
		added(player)
	end
	-- An exploiter can fire this event with `true`, so it only triggers a real ownership check.
	MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId)
		for name, id in options.passes do
			if id == passId and id ~= 0 then
				Passes.refresh(player, name)
			end
		end
	end)
	if options.data then
		options.data.onLoaded(refreshAll)
	end
	task.spawn(function()
		while true do -- a trial or a refund ends without an event
			task.wait(RECHECK_SECONDS)
			for _, player in Players:GetPlayers() do
				refreshAll(player)
			end
		end
	end)
end

return Passes
