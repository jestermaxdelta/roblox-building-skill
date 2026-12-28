--!strict
-- Prices: live Robux prices for passes and products. Regional and managed pricing make a typed-in number wrong.
-- For a Kit button: `Prices.bind(button, id, Enum.InfoType.Product)`.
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

type PriceButton = { set: (state: any, text: string?) -> (), rename: (text: string) -> (), state: () -> string }
-- Waits as "...", then shows the price, or "Unavailable". A button that became "done" or "locked" meanwhile stays so:
-- a slow price must not bring back a Buy button for something already owned.
function Prices.bind(button: PriceButton, id: number, infoType: Enum.InfoType)
	if button.state() == "ready" then
		button.set("pending")
	end
	Prices.show(id, infoType, function(text)
		if text then
			button.rename(text)
		end
		if button.state() == "pending" then
			button.set(if text then "ready" else "locked", if text then nil else "Unavailable")
		end
	end)
end

return Prices
