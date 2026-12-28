--!strict
-- DataService: session-locked saves on ProfileStore, with migrations and a one-time import from an older plain DataStore.
-- Copy to ServerScriptService. The only module that loads or saves player data. Wiring: kit/README.md.
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

export type Data = { [string]: any }
export type Options = {
	profileStore: any, -- require(path.to.ProfileStore)
	storeName: string, -- a NEW name when `legacy` is used; never rename a live ProfileStore store
	template: Data, -- defaults for a new player: plain data only, string keys
	version: number?, -- current schema version, starting at 1
	migrations: { [number]: (data: Data) -> () }?, -- migrations[n] upgrades n to n + 1; never edit a shipped step
	legacy: { -- set when the live game already saves with GetAsync / SetAsync
		storeName: string,
		scope: string?,
		key: (userId: number) -> any, -- exactly the key the old code used
		convert: (old: any, data: Data) -> (), -- copy old fields into data; clamp values you do not trust
	}?,
}
type Callback = (player: Player, data: Data) -> ()

local DataService = {}
local options: Options
local store: any
local profiles: { [Player]: any } = {}
local loadedCallbacks: { Callback } = {}
local leavingCallbacks: { Callback } = {}

local function deepCopy(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local copy = {}
	for key, child in value do
		copy[key] = deepCopy(child)
	end
	return copy
end
DataService.deepCopy = deepCopy

local function retry(attempts: number, call: () -> any): (boolean, any)
	local ok, result = false, nil :: any
	for attempt = 1, attempts do
		ok, result = pcall(call)
		if ok then
			return true, result
		end
		if attempt < attempts then
			task.wait(2 ^ attempt)
		end
	end
	return false, result
end

-- Both steps work on a copy: whatever sits in profile.Data is saved when the session ends, half-changed or not.
local function migrate(data: Data): (Data?, string?)
	local target = options.version or 1
	local from = if type(data.SchemaVersion) == "number" then data.SchemaVersion else 1
	if from > target then
		return nil, "This server is out of date. Please rejoin to get the latest version."
	end
	local copy = deepCopy(data)
	for version = from, target - 1 do
		local step = if options.migrations then options.migrations[version] else nil
		if step then
			local ok, err = pcall(step :: any, copy)
			if not ok then
				warn(`[DataService] migration {version} failed: {err}`)
				return nil, "We couldn't upgrade your data safely, so nothing was changed. Please try again later."
			end
		end
	end
	copy.SchemaVersion = target
	return copy, nil
end

local function importLegacy(player: Player, data: Data): (Data?, string?)
	local legacy = options.legacy
	if legacy == nil or data.LegacyImported == true or RunService:IsStudio() then
		return data, nil
	end
	local ok, old = retry(4, function()
		return DataStoreService:GetDataStore(legacy.storeName, legacy.scope):GetAsync(legacy.key(player.UserId))
	end)
	if not ok then -- never start an existing player from zero because one read failed
		warn(`[DataService] old save of {player.UserId} could not be read: {old}`)
		return nil, "We couldn't load your old save. Nothing was changed. Please rejoin in a moment."
	end
	local copy = deepCopy(data)
	if old ~= nil then
		local converted, err = pcall(legacy.convert :: any, old, copy)
		if not converted then
			warn(`[DataService] old save of {player.UserId} could not be converted: {err}`)
			return nil, "We couldn't convert your old save. Nothing was changed. Please try again later."
		end
	end
	copy.LegacyImported = true
	return copy, nil
end

local function load(player: Player)
	local profile = store:StartSessionAsync(`Player_{player.UserId}`, {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})
	if profile == nil then
		player:Kick("We couldn't load your data. Please rejoin in a moment.")
		return
	end
	-- Migrate before Reconcile, or the template would hide which fields an old save lacks.
	local data, reason = migrate(profile.Data)
	if data then
		data, reason = importLegacy(player, data)
	end
	if data == nil then
		profile:EndSession()
		player:Kick(reason or "We couldn't load your data.")
		return
	end
	profile.Data = data
	profile:AddUserId(player.UserId)
	profile:Reconcile()
	profile.OnSessionEnd:Connect(function()
		if profiles[player] == profile then
			profiles[player] = nil
			player:Kick("Your data was loaded on another server. Please rejoin.")
		end
	end)
	if player.Parent ~= Players or not profile:IsActive() then
		profile:EndSession()
		return
	end
	profiles[player] = profile
	for _, callback in loadedCallbacks do
		task.spawn(callback, player, profile.Data)
	end
	player:SetAttribute("DataLoaded", true) -- clients wait for this before they show balances
end

local function release(player: Player)
	local profile = profiles[player]
	if profile == nil then
		return
	end
	profile.Data.LastSeen = os.time()
	for _, callback in leavingCallbacks do
		local ok, err = pcall(callback :: any, player, profile.Data) -- must not yield
		if not ok then
			warn(`[DataService] onLeaving callback failed: {err}`)
		end
	end
	profiles[player] = nil
	profile:EndSession() -- final save; ProfileStore also saves every few minutes and on shutdown
end

function DataService.start(startOptions: Options)
	assert(store == nil, "DataService.start runs once")
	options = startOptions
	local template = deepCopy(options.template)
	template.SchemaVersion = options.version or 1
	template.PurchaseIds = template.PurchaseIds or {}
	store = options.profileStore.New(options.storeName, template)
	if RunService:IsStudio() then
		store = store.Mock -- Studio never touches live saves
	end
	Players.PlayerAdded:Connect(load)
	Players.PlayerRemoving:Connect(release)
	for _, player in Players:GetPlayers() do
		task.spawn(load, player)
	end
	task.spawn(function()
		while true do -- LastSeen stays right after a crash or shutdown too; offline income reads it in onLoaded
			task.wait(30)
			for _, profile in profiles do
				if profile:IsActive() then
					profile.Data.LastSeen = os.time()
				end
			end
		end
	end)
end

-- The live table, or nil while loading, after a failed load and once the session has ended. Never keep it across a yield.
function DataService.get(player: Player): Data?
	local profile = profiles[player]
	return if profile and profile:IsActive() then profile.Data else nil
end

function DataService.profile(player: Player): any
	local profile = profiles[player]
	return if profile and profile:IsActive() then profile else nil
end

function DataService.wait(player: Player, seconds: number): Data?
	local deadline = os.clock() + seconds
	while player.Parent == Players and DataService.get(player) == nil and os.clock() < deadline do
		task.wait(0.1)
	end
	return DataService.get(player)
end

-- Check and write inside one mutator that never yields. Returns false when no data is loaded, else what the mutator returned
-- (nil counts as true): `DataService.update(player, function(d) if d.Coins < 50 then return false end d.Coins -= 50 return true end)`
function DataService.update(player: Player, mutator: (data: Data) -> boolean?): boolean
	local data = DataService.get(player)
	if data == nil then
		return false
	end
	return mutator(data) ~= false
end

-- Runs for every loaded player, including those who loaded before the call.
function DataService.onLoaded(callback: Callback)
	table.insert(loadedCallbacks, callback)
	for player in profiles do
		local data = DataService.get(player)
		if data then
			task.spawn(callback, player, data)
		end
	end
end

-- Runs just before the final save: write session counters here. Must not yield.
function DataService.onLeaving(callback: Callback)
	table.insert(leavingCallbacks, callback)
end

return DataService
