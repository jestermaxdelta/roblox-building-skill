--!strict
-- LiveConfig: tunables and kill switches from Creator Hub Configs, with safe defaults. Values reach running servers.
-- Copy to ServerScriptService. `LiveConfig.get("eggs_enabled")` where the value is used; never cache it at boot.
local ConfigService = game:GetService("ConfigService")

export type Value = number | boolean | string
local LiveConfig = {}
local defaults: { [string]: Value } = {}
local snapshot: any = nil

function LiveConfig.start(startDefaults: { [string]: Value })
	defaults = startDefaults
	task.spawn(function()
		for attempt = 1, 8 do
			local ok, result = pcall(ConfigService.GetConfigAsync, ConfigService)
			if ok then
				snapshot = result
				snapshot.UpdateAvailable:Connect(function() -- a snapshot never updates itself
					snapshot:Refresh()
				end)
				return
			end
			task.wait(2 ^ attempt)
		end
		warn("[LiveConfig] Configs unavailable: running on defaults")
	end)
end

-- A missing key or a value of the wrong type falls back to the default.
function LiveConfig.get(key: string): any
	local fallback = defaults[key]
	assert(fallback ~= nil, `no default for config {key}`)
	local value = if snapshot then snapshot:GetValue(key) else nil
	return if type(value) == type(fallback) then value else fallback
end

return LiveConfig
