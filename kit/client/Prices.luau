--!strict
-- Prices: live Robux prices for passes and products. Regional and managed pricing make a typed-in number wrong.
-- Copy next to the UI. `Prices.show(id, Enum.InfoType.Product, function(text) button.set("ready", text) end)`
local MarketplaceService = game:GetService("MarketplaceService")

local ROBUX = utf8.char(0xE002) -- the engine's Robux icon; takes the text colour

local Prices = {}
local cache: { [string]: number } = {}

-- Yields. Nil when the id is 0, not for sale, or the call kept failing: show "Unavailable" and do not prompt.
function Prices.get(id: number, infoType: Enum.InfoType): number?
	if id == 0 then
		return nil
	end
	local key = `{infoType.Name}_{id}`
	for attempt = 1, 3 do
		if cache[key] then
			return cache[key]
		end
		local ok, info = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, id, infoType)
		if ok then
			if info.IsForSale and type(info.PriceInRobux) == "number" then
				cache[key] = info.PriceInRobux
			end
			return cache[key]
		end
		task.wait(attempt)
	end
	return nil
end

function Prices.show(id: number, infoType: Enum.InfoType, callback: (text: string?) -> ())
	task.spawn(function()
		local price = Prices.get(id, infoType)
		callback(if price then `{ROBUX} {price}` else nil)
	end)
end

return Prices
