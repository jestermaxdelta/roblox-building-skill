--!strict
-- Policy: may this player use paid random items (paid eggs, crates, spins, or anything whose odds Robux can change)?
-- Answers false until Roblox has said yes. Copy to ServerScriptService. Clients read the attribute `PaidRandom`.
local Players = game:GetService("Players")
local PolicyService = game:GetService("PolicyService")

local Policy = {}
local allowed: { [Player]: boolean } = {}

local function check(player: Player)
	local attempt = 0
	while player.Parent == Players do
		local ok, info = pcall(PolicyService.GetPolicyInfoForPlayerAsync, PolicyService, player)
		if player.Parent ~= Players then
			return
		end
		if ok then
			allowed[player] = info.ArePaidRandomItemsRestricted == false
			player:SetAttribute("PaidRandom", allowed[player])
			return
		end
		attempt += 1
		task.wait(math.min(2 ^ attempt, 60)) -- keep trying: giving up would lock the player out until they rejoin
	end
end

-- Never yields. Check it on the server before the prompt and before the roll; hide the offer on the client when false.
function Policy.canUsePaidRandom(player: Player): boolean
	return allowed[player] == true
end

function Policy.start()
	Players.PlayerAdded:Connect(check)
	Players.PlayerRemoving:Connect(function(player)
		allowed[player] = nil
	end)
	for _, player in Players:GetPlayers() do
		task.spawn(check, player)
	end
end

return Policy
