--!strict
-- RemoteGuard: rate limit, argument count, validation and a per-player busy lock in front of every remote handler.
-- Copy to ServerScriptService; never replicate it. Remotes carry intent only (an id, a count), never an amount, price or damage.
local Players = game:GetService("Players")

local Check = {}
function Check.number(value: unknown, min: number, max: number): boolean
	return type(value) == "number" and value == value and value >= min and value <= max -- NaN and infinity fail
end
function Check.integer(value: unknown, min: number, max: number): boolean
	return Check.number(value, min, max) and (value :: number) % 1 == 0
end
function Check.string(value: unknown, maxLength: number): boolean
	return type(value) == "string" and #value <= maxLength and utf8.len(value) ~= nil
end
function Check.key(value: unknown, allowed: { [string]: any }): boolean -- a key of a server table
	return type(value) == "string" and allowed[value] ~= nil
end
function Check.instance(value: unknown, className: string, ancestor: Instance): boolean
	return typeof(value) == "Instance"
		and (value :: Instance):IsA(className)
		and (value :: Instance):IsDescendantOf(ancestor)
end
-- Distance from the player's own character on the server.
function Check.near(player: Player, position: Vector3, studs: number): boolean
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	return root ~= nil and root:IsA("BasePart") and (root.Position - position).Magnitude <= studs
end

export type Options = {
	burst: number, -- calls allowed at once
	perSecond: number, -- refill; set it a little above what a fast human does
	args: number, -- exact argument count
	validate: ((player: Player, ...any) -> boolean)?, -- must not yield
}
type Bucket = { tokens: number, at: number, busy: boolean, refused: number }

local RemoteGuard = { Check = Check }

function RemoteGuard.connect(remote: RemoteEvent, options: Options, handler: (player: Player, ...any) -> ())
	local buckets: { [Player]: Bucket } = {}
	Players.PlayerRemoving:Connect(function(player)
		buckets[player] = nil
	end)
	local function refuse(player: Player, bucket: Bucket, reason: string)
		bucket.refused += 1
		if bucket.refused % 50 == 0 then -- a signal to look at, never a reason to ban on its own
			warn(`[RemoteGuard] {player.UserId} {remote.Name}: {bucket.refused} calls refused, last for {reason}`)
		end
	end
	remote.OnServerEvent:Connect(function(player: Player, ...: any)
		if player.Parent ~= Players then
			return
		end
		local now = os.clock()
		local bucket = buckets[player]
		if bucket == nil then
			bucket = { tokens = options.burst, at = now, busy = false, refused = 0 }
			buckets[player] = bucket
		end
		bucket.tokens = math.min(options.burst, bucket.tokens + (now - bucket.at) * options.perSecond)
		bucket.at = now
		if bucket.tokens < 1 then
			refuse(player, bucket, "rate")
			return
		end
		bucket.tokens -= 1
		if select("#", ...) ~= options.args then
			refuse(player, bucket, "argument count")
			return
		end
		if options.validate then
			local ok, valid = pcall(options.validate, player, ...)
			if not ok or valid ~= true then
				refuse(player, bucket, "invalid argument")
				return
			end
		end
		if bucket.busy then
			return -- the previous call is still yielding
		end
		bucket.busy = true
		local ok, err = pcall(handler :: any, player, ...)
		bucket.busy = false
		if not ok then
			warn(`[RemoteGuard] {remote.Name} failed for {player.UserId}: {err}`)
		end
	end)
end

return RemoteGuard
