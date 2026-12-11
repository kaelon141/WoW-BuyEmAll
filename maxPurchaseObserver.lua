local _, ns = ...

---@class MaxPurchaseObserver
---@field merchantItemInfo BuyEmAllMerchantProductDto
---@field onCanAffordChange fun(canAfford: number)
---@field onCanFitChange fun(canFit: number)
---@field merchantCurrencies? {id: number, name: string, amountAvailable: number}[]
---@field canAfford number|nil current calculated canAfford value
---@field canFit number|nil currenct calculated canFit value
ns.MaxPurchaseObserver = {}

local observerFrame = CreateFrame("Frame")
observerFrame:RegisterEvent("PLAYER_MONEY")
observerFrame:RegisterEvent("BAG_UPDATE")
observerFrame:RegisterEvent("CURRENCY_DISPLAY_UPDATE")
if WOW_PROJECT_ID == WOW_PROJECT_MAINLINE then
    observerFrame:RegisterEvent("CURRENCY_TRANSFER_SUCCESS")
    observerFrame:RegisterEvent("QUEST_CURRENCY_LOOT_RECEIVED")
    observerFrame:RegisterEvent("PERKS_PROGRAM_CURRENCY_AWARDED")
end

local function onEvent(_, event)
    if(event == "PLAYER_MONEY") then
        ns.MaxPurchaseObserver.canAfford = ns.calculateCanAfford(ns.MaxPurchaseObserver.merchantItemInfo)
        ns.MaxPurchaseObserver.onCanAffordChange(ns.MaxPurchaseObserver.canAfford)
    elseif(event == "CURRENCY_DISPLAY_UPDATE" or event == "CURRENCY_TRANSFER_SUCCESS" or event == "QUEST_CURRENCY_LOOT_RECEIVED" or event == "PERKS_PROGRAM_CURRENCY_AWARDED") then ns.MaxPurchaseObserver.onCanAffordChange(calculateCanAfford())
        ns.MaxPurchaseObserver.canAfford = ns.calculateCanAfford(ns.MaxPurchaseObserver.merchantItemInfo)
        ns.MaxPurchaseObserver.onCanAffordChange(ns.MaxPurchaseObserver.canAfford)
    elseif(event == "BAG_UPDATE") then 
        ns.MaxPurchaseObserver.canFit = ns.calculateCanFit(ns.MaxPurchaseObserver.merchantItemInfo)
        ns.MaxPurchaseObserver.onCanFitChange(ns.MaxPurchaseObserver.canFit)
    end
end

local function initialise()
    ns.MaxPurchaseObserver.canAfford = ns.calculateCanAfford(ns.MaxPurchaseObserver.merchantItemInfo)
    ns.MaxPurchaseObserver.canFit = ns.calculateCanFit(ns.MaxPurchaseObserver.merchantItemInfo)
    ns.MaxPurchaseObserver.onCanAffordChange(ns.MaxPurchaseObserver.canAfford)
    ns.MaxPurchaseObserver.onCanFitChange(ns.MaxPurchaseObserver.canFit)
end


---@param merchantItemInfo BuyEmAllMerchantProductDto
---@param onCanAffordChange fun(canAfford: number)
---@param onCanFitChange fun(canFit: number)
function ns.MaxPurchaseObserver:Observe(merchantItemInfo, onCanAffordChange, onCanFitChange)
    self.merchantItemInfo = merchantItemInfo
    self.onCanAffordChange = onCanAffordChange
    self.onCanFitChange = onCanFitChange
    observerFrame:SetScript("OnEvent", onEvent)
    initialise()
end

function ns.MaxPurchaseObserver:StopObserve()
    self.merchantItemInfo = nil
    self.onCanAffordChange = nil
    self.onCanFitChange = nil
    observerFrame:SetScript("OnEvent", nil)
end