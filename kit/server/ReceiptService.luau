--!strict
-- ReceiptService: the one ProcessReceipt handler. Grants each developer product once and confirms the save before acknowledging.
-- Copy to ServerScriptService. Needs DataService. Wiring: kit/README.md.
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

export type Grant = (player: Player, data: { [string]: any }, receipt: any) -> () -- must not yield
export type Options = {
	data: any, -- the DataService module
	products: { [number]: Grant }, -- by product id; an id of 0 (not created yet) is ignored
	onGranted: ((player: Player, productId: number, receipt: any) -> ())?, -- once per purchase: effects, messages, analytics
}

local ID_LIMIT = 100
local LOAD_TIMEOUT, SAVE_TIMEOUT = 30, 25
local Decision = Enum.ProductPurchaseDecision

local ReceiptService = {}
local options: Options

local function isSaved(profile: any, purchaseId: string): boolean
	local saved = profile.LastSavedData
	return saved ~= nil and saved.PurchaseIds ~= nil and table.find(saved.PurchaseIds, purchaseId) ~= nil
end

local function confirmSaved(profile: any, purchaseId: string): boolean
	local deadline = os.clock() + SAVE_TIMEOUT
	while not isSaved(profile, purchaseId) and os.clock() < deadline do
		local finished = false
		local connection = profile.OnAfterSave:Connect(function()
			finished = true
		end)
		if profile:IsActive() then
			profile:Save()
		end
		local waitUntil = math.min(deadline, os.clock() + 10)
		while not finished and os.clock() < waitUntil do
			task.wait(0.2)
		end
		connection:Disconnect()
	end
	return isSaved(profile, purchaseId)
end

local function process(receipt: any): Enum.ProductPurchaseDecision
	local player = Players:GetPlayerByUserId(receipt.PlayerId)
	local grant = options.products[receipt.ProductId]
	if player == nil then
		return Decision.NotProcessedYet
	end
	if grant == nil then
		warn(`[ReceiptService] product {receipt.ProductId} has no grant: the buyer has paid and is waiting`)
		return Decision.NotProcessedYet
	end
	if options.data.wait(player, LOAD_TIMEOUT) == nil then
		return Decision.NotProcessedYet
	end
	local profile = options.data.profile(player)
	if profile == nil then
		return Decision.NotProcessedYet
	end
	local data = profile.Data -- no yield from here until the id is recorded
	data.PurchaseIds = data.PurchaseIds or {}
	if table.find(data.PurchaseIds, receipt.PurchaseId) == nil then
		local before = options.data.deepCopy(data)
		local ok, err = pcall(grant :: any, player, data, receipt)
		if not ok then -- undo a half-finished grant, so the retry cannot pay twice
			table.clear(data)
			for key, value in before do
				data[key] = value
			end
			warn(`[ReceiptService] grant for product {receipt.ProductId} failed: {err}`)
			return Decision.NotProcessedYet
		end
		table.insert(data.PurchaseIds, receipt.PurchaseId)
		while #data.PurchaseIds > ID_LIMIT do
			table.remove(data.PurchaseIds, 1)
		end
		if options.onGranted then
			task.spawn(options.onGranted, player, receipt.ProductId, receipt)
		end
	end
	return if confirmSaved(profile, receipt.PurchaseId) then Decision.PurchaseGranted else Decision.NotProcessedYet
end

function ReceiptService.start(startOptions: Options)
	options = startOptions
	options.products[0] = nil
	MarketplaceService.ProcessReceipt = function(receipt)
		local ok, result = pcall(process, receipt)
		if ok then
			return result
		end
		warn(`[ReceiptService] {result}`)
		return Decision.NotProcessedYet
	end
end

return ReceiptService
