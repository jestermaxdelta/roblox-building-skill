-- A tiny stand-in for the Roblox server: virtual time, players, stores and services with switchable failures.
-- Enough to run the kit's server modules in the Luau command line tool; it does not replace a Studio playtest.
local M = {}
local now, queue = 1000, {}

local function resume(thread, ...)
	local ok, err = coroutine.resume(thread, ...)
	if not ok then
		error(debug.traceback(thread, tostring(err)), 0)
	end
end
local function at(time, thread, ...)
	table.insert(queue, { time = time, order = #queue, thread = thread, args = table.pack(...) })
end
M.task = {
	spawn = function(f, ...)
		local thread = if type(f) == "thread" then f else coroutine.create(f)
		resume(thread, ...)
		return thread
	end,
	defer = function(f, ...)
		at(now, coroutine.create(f), ...)
	end,
	delay = function(seconds, f, ...)
		at(now + seconds, coroutine.create(f), ...)
	end,
	wait = function(seconds)
		at(now + math.max(seconds or 0, 0.01), coroutine.running())
		return coroutine.yield()
	end,
}
-- Runs everything due within `seconds` of virtual time.
function M.run(seconds)
	local stop = now + seconds
	while true do
		local best
		for index, item in queue do
			if item.time <= stop and (best == nil or item.time < queue[best].time) then
				best = index
			end
		end
		if best == nil then
			break
		end
		local item = table.remove(queue, best)
		now = math.max(now, item.time)
		resume(item.thread, table.unpack(item.args, 1, item.args.n))
	end
	now = stop
end
M.os = setmetatable({
	clock = function()
		return now
	end,
	time = function()
		return math.floor(now) + 1_700_000_000
	end,
}, { __index = os })

local function signal()
	local listeners = {}
	return {
		Connect = function(_, f)
			listeners[f] = true
			return {
				Disconnect = function()
					listeners[f] = nil
				end,
			}
		end,
		Fire = function(_, ...)
			for f in table.clone(listeners) do
				M.task.spawn(f, ...)
			end
		end,
	}
end
M.signal = signal

local Players = { list = {}, PlayerAdded = signal(), PlayerRemoving = signal() }
function Players:GetPlayers()
	return table.clone(self.list)
end
function Players:GetPlayerByUserId(id)
	for _, player in self.list do
		if player.UserId == id then
			return player
		end
	end
	return nil
end
function M.join(userId)
	local player = { UserId = userId, Parent = Players, attributes = {}, CharacterAdded = signal() }
	function player:SetAttribute(name, value)
		self.attributes[name] = value
	end
	function player:GetAttribute(name)
		return self.attributes[name]
	end
	function player:Kick(message)
		self.kicked = message
		M.leave(self)
	end
	table.insert(Players.list, player)
	Players.PlayerAdded:Fire(player)
	return player
end
function M.leave(player)
	local index = table.find(Players.list, player)
	if index then
		table.remove(Players.list, index)
		player.Parent = nil
		Players.PlayerRemoving:Fire(player)
	end
end

local function copy(value)
	if type(value) ~= "table" then
		return value
	end
	local result = {}
	for key, child in value do
		result[key] = copy(child)
	end
	return result
end

M.oldStore, M.oldStoreFails = {}, false
M.passes, M.passFails, M.passCalls = {}, false, 0
M.policyRestricted, M.policyFails = false, 0
M.funnel, M.prompts, M.configs = {}, {}, {}
M.saveFails = false
M.studio = false

local Marketplace = { PromptGamePassPurchaseFinished = signal() }
function Marketplace:UserOwnsGamePassAsync(userId, id)
	M.passCalls += 1
	if M.passFails then
		error("503")
	end
	return M.passes[`{userId}_{id}`] == true
end
function Marketplace:PromptGamePassPurchase(player, id)
	table.insert(M.prompts, id)
end
M.prices = {}
function Marketplace:GetProductInfoAsync(id)
	M.task.wait(2)
	return { IsForSale = M.prices[id] ~= nil, PriceInRobux = M.prices[id] }
end
local snapshot = { UpdateAvailable = signal() }
function snapshot:GetValue(key)
	return self.values[key]
end
function snapshot:Refresh()
	self.values = table.clone(M.configs)
end
M.snapshot = snapshot

local services = {
	Players = Players,
	MarketplaceService = Marketplace,
	RunService = {
		IsStudio = function()
			return M.studio
		end,
	},
	DataStoreService = {
		GetDataStore = function(_, name)
			return {
				GetAsync = function(_, key)
					if M.oldStoreFails then
						error("502")
					end
					return copy(M.oldStore[`{name}/{key}`])
				end,
			}
		end,
	},
	PolicyService = {
		GetPolicyInfoForPlayerAsync = function()
			if M.policyFails > 0 then
				M.policyFails -= 1
				error("500")
			end
			return { ArePaidRandomItemsRestricted = M.policyRestricted }
		end,
	},
	AnalyticsService = {
		LogOnboardingFunnelStepEvent = function(_, player, step, name)
			table.insert(M.funnel, `{player.UserId}:{step}:{name}`)
		end,
		LogCustomEvent = function(_, player, name, value, fields)
			table.insert(M.custom, `{player.UserId}:{name}:{value}:{fields.CustomField01}`)
		end,
	},
	ConfigService = {
		GetConfigAsync = function()
			snapshot:Refresh()
			return snapshot
		end,
	},
	HttpService = {
		JSONEncode = function(_, value)
			return value
		end,
	},
}
M.game = {
	GetService = function(_, name)
		return services[name] or error(`no mock for {name}`)
	end,
}
M.workspace = {
	GetServerTimeNow = function()
		return now
	end,
}
M.Enum = {
	ProductPurchaseDecision = { PurchaseGranted = "PurchaseGranted", NotProcessedYet = "NotProcessedYet" },
	InfoType = { Product = { Name = "Product" }, GamePass = { Name = "GamePass" } },
	AnalyticsCustomFieldKeys = { CustomField01 = { Name = "CustomField01" } },
}
M.warnings = {}
M.custom = {}
M.warn = function(...)
	table.insert(M.warnings, table.concat({ ... }, " "))
end
M.typeof = function(value)
	return type(value)
end
M.Random = {
	new = function(seed)
		local state = seed or 1
		return {
			NextNumber = function()
				state = (state * 48271) % 2147483647
				return state / 2147483647
			end,
		}
	end,
}

-- ProfileStore stand-in with the calls DataService and ReceiptService use. `disk` is what survives a server.
M.disk = {}
M.ProfileStore = {
	New = function(name, template)
		local store = {}
		function store:StartSessionAsync(key, parameters)
			M.task.wait(0.5)
			if parameters.Cancel() then
				return nil
			end
			local path = `{name}/{key}`
			local profile = {
				Data = copy(M.disk[path] or template),
				OnSessionEnd = signal(),
				OnAfterSave = signal(),
				active = true,
			}
			local function write()
				M.disk[path] = copy(profile.Data)
				profile.LastSavedData = copy(profile.Data)
				profile.OnAfterSave:Fire()
			end
			function profile:IsActive()
				return self.active
			end
			function profile:AddUserId() end
			function profile:Reconcile()
				for field, value in template do
					if self.Data[field] == nil then
						self.Data[field] = copy(value)
					end
				end
			end
			function profile:Save()
				if not M.saveFails then
					M.task.delay(1, write)
				end
			end
			function profile:EndSession()
				if self.active then
					self.active = false
					if not M.saveFails then
						write()
					end
					self.OnSessionEnd:Fire()
				end
			end
			return profile
		end
		return store
	end,
}
return M
