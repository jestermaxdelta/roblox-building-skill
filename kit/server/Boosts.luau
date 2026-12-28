--!strict
-- Boosts: timed personal boosts, saved as remaining PLAY seconds (they pause offline) and extended on repurchase.
-- Copy to ServerScriptService. Needs DataService; saves in data.Boosts. Clients read `Boost_<id>`: the server time it ends, or nil.
local Players = game:GetService("Players")

local MAX_SECONDS = 6 * 60 * 60

local Boosts = {}
local playerData: any
local tickedAt: { [Player]: number } = {}

local function publish(player: Player, id: string, seconds: number?)
	player:SetAttribute(`Boost_{id}`, if seconds then workspace:GetServerTimeNow() + seconds else nil)
end

local function settle(player: Player, data: any)
	local now = os.clock()
	local elapsed = now - (tickedAt[player] or now)
	tickedAt[player] = now
	data.Boosts = data.Boosts or {}
	local boosts: { [string]: number } = data.Boosts
	for id, left in boosts do
		if left > elapsed then
			boosts[id] = left - elapsed
		else
			boosts[id] = nil
			publish(player, id, nil)
		end
	end
end

-- Ask before opening the purchase prompt: false means part of the paid time would be lost to the cap.
function Boosts.canAdd(player: Player, id: string, seconds: number): boolean
	return Boosts.remaining(player, id) + seconds <= MAX_SECONDS
end

-- Call inside a ReceiptService grant with its `data`, or with DataService.get(player). A paid boost is never refused here.
function Boosts.add(player: Player, data: any, id: string, seconds: number)
	settle(player, data)
	data.Boosts[id] = math.min((data.Boosts[id] or 0) + seconds, math.max(MAX_SECONDS, data.Boosts[id] or 0))
	publish(player, id, data.Boosts[id])
end

function Boosts.remaining(player: Player, id: string): number
	local data = playerData.get(player)
	if data == nil or data.Boosts == nil or data.Boosts[id] == nil then
		return 0
	end
	settle(player, data)
	return data.Boosts[id] or 0
end

-- `coins * Boosts.multiplier(player, "DoubleCoins", 2)`
function Boosts.multiplier(player: Player, id: string, factor: number): number
	return if Boosts.remaining(player, id) > 0 then factor else 1
end

function Boosts.start(data: any)
	playerData = data
	playerData.onLoaded(function(player, loaded)
		tickedAt[player] = os.clock()
		loaded.Boosts = loaded.Boosts or {}
		local boosts: { [string]: number } = loaded.Boosts
		for id, left in boosts do
			publish(player, id, left)
		end
	end)
	playerData.onLeaving(settle)
	Players.PlayerRemoving:Connect(function(player)
		task.defer(function()
			tickedAt[player] = nil
		end)
	end)
	task.spawn(function()
		while true do -- clears finished boosts and keeps autosaves honest
			task.wait(5)
			for player in tickedAt do
				local current = playerData.get(player)
				if current then
					settle(player, current)
				end
			end
		end
	end)
end

return Boosts
