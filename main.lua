local _, ns = ...

---@param merchantCurrencies {id: number, name: string, amountAvailable: number}[]
---@param currencyName string

hooksecurefunc(StackSplitFrame, "Show", function()
    if(not BuyEmAll.hookBlizzardUI) then return end

    local merchantAdapter = ns.Adapters.MerchantAdapter ---@type MerchantAdapter

    if(not merchantAdapter:IsInteractingWithMerchant()) then return end
    if(StackSplitFrame.owner:GetParent():GetParent() ~= MerchantFrame) then return end

    local itemIndex = StackSplitFrame.owner:GetID()
    local relevantInfo = merchantAdapter:GetRelevantInfoForItem(itemIndex)

    StackSplitFrame:Hide()
    BuyEmAllFrame:Open(relevantInfo, StackSplitFrame.owner)
end)

hooksecurefunc(MerchantFrame, "Hide", function()
    if(not BuyEmAll.hookBlizzardUI) then return end

    BuyEmAllFrame:Hide()
end)

SLASH_BUYEMALL1 = "/buyemall"
SLASH_BUYEMALL2 = "/bea"
SlashCmdList["BUYEMALL"] = function(message, editbox)
    if (message == "") then
        C_SettingsUtil.OpenSettingsPanel(BuyEmAll.settingsCategoryId)
    elseif (message == "confirm") then
		BuyEmAllSettings.confirmLargePurchases = not BuyEmAllSettings.confirmLargePurchases
		print("BuyEmAll: Large purchase confirm window " .. (BuyEmAllSettings.confirmLargePurchases and "enabled." or "disabled."))
    end
end

-----------------------
---Public API functions
-----------------------


---Get relevant information about a merchant item, in a standardized format.
---Used by other BuyEmAll APIs.
---@param itemIndex number itemIndex as used by Blizzard's Merchant APIs
---@return BuyEmAllMerchantProductDto
function BuyEmAll:GetInfoForMerchantItem(itemIndex)
    return ns.Adapters.MerchantAdapter:GetRelevantInfoForItem(itemIndex)
end

---By default, BuyEmAll hooks Blizzard's StackSplitFrame:Open function,
---so that when the stack split frame is opened while at a merchant, BuyEmAll takes over with its own frame.
---Call this method if you want to suppress this behaviour. BuyEmAll will then only open when called via BuyEmAll:OpenStackSplitFrame.
function BuyEmAll:SuppressBlizzardFrameHooking()
    BuyEmAll.hookBlizzardUI = false
end

---Use to manually tell BuyEmAll to open its stack split frame. You must supply a frame for it to anchor to.
---@param anchorFrame The frame to anchor to
---@param itemIndexOrMerchantItemInfo number | BuyEmAllMerchantProductDto the itemIndex as described by Blizzard's Merchant APIs, or a BuyEmAllMerchantProductDto object. Pass the DTO object if you have it.
---@param callbackFunc fun(BuyEmAllFrame)|nil optional callback you can supply to manipulate the BuyEmAllFrame after opening
function BuyEmAll:OpenStackSplitFrame(anchorFrame, itemIndexOrMerchantItemInfo, callbackFunc)
    ---@type BuyEmAllMerchantProductDto
    local merchantItemInfo
    if(type(itemIndexOrMerchantItemInfo) == "number") then
        merchantItemInfo = ns.Adapters.MerchantAdapter:GetRelevantInfoForItem(itemIndexOrMerchantItemInfo)
    else
        merchantItemInfo = itemIndexOrMerchantItemInfo
    end

    BuyEmAllFrame:Open(merchantItemInfo, anchorFrame)
    if(callbackFunc ~= nil) then
        callbackFunc(BuyEmAllFrame)
    end
end

---Get the max amount the player can purchase of a certain item.
---@param merchantItemInfo BuyEmAllMerchantProductDto The object returned by BuyEmAll:GetInfoForMerchantItem()
---@return number maxPurchasable the maximum the player can purchase
---@return number canAfford the amount the player can afford
---@return number canFit the amount the player can fit
function BuyEmAll:GetMaxPurchasable(merchantItemInfo)
    local canAfford = ns.calculateCanAfford(merchantItemInfo)
    local canFit = ns.calculateCanFit(merchantItemInfo)

    return min(canAfford, canFit), canAfford, canFit
end

---Tell BuyEmAll to perform a purchase. 
---@param itemIndexOrMerchantItemInfo number | BuyEmAllMerchantProductDto the itemIndex as described by Blizzard's Merchant APIs, or a BuyEmAllMerchantProductDto object. Pass the DTO object if you have it.
---@param amountToPurchase number the amount of this item to purchase
---@return boolean boolean whether the operation succeeded
---@return string|nil error Reason why the operation failed, or nil if it succeeded
function BuyEmAll:DoPurchase(itemIndexOrMerchantItemInfo, amountToPurchase)
    if(amountToPurchase < 0) then
        return false, "Cannot purchase a negative number of items"
    elseif(amountToPurchase == 0) then
        return false, "Cannot purchase zero items"
    end

    if(not ns.Adapters.MerchantAdapter:IsInteractingWithMerchant()) then
        return false, "Not interacting with merchant"
    end

    ---@type BuyEmAllMerchantProductDto
    local merchantItemInfo

    if(type(itemIndexOrMerchantItemInfo) == "number") then
        if(itemIndexOrMerchantItemInfo < 1) then
             return false, "Invalid itemIndex"
        end

        local numMerchantSlots = ns.Adapters.MerchantAdapter:GetAmountOfMerchantItems()
        if itemIndexOrMerchantItemInfo > numMerchantSlots then
            return false, "Invalid itemIndex"
        end

        merchantItemInfo = ns.Adapters.MerchantAdapter:GetRelevantInfoForItem(itemIndexOrMerchantItemInfo)
    else
        merchantItemInfo = itemIndexOrMerchantItemInfo
    end

    if(merchantItemInfo.numAvailable ~= nil and amountToPurchase > merchantItemInfo.numAvailable) then
        return false, "Cannot buy more items than the merchant has available"
    end

    local canAfford = ns.calculateCanAfford(merchantItemInfo)
    if(canAfford < amountToPurchase) then
        return false, "Player cannot afford this many of this item"
    end

    local canFit = ns.calculateCanFit(merchantItemInfo)
    if(canFit < amountToPurchase) then
        return false, "Player cannot fit that much in their bags"
    end

    ns.DoPurchase(merchantItemInfo, amountToPurchase)
    return true, nil
end

----------------------------
---Internal helper functions
----------------------------

local function getCurrencyAmount(merchantCurrencies, currencyName)
    for _, v in pairs(merchantCurrencies) do
        if(v.name == currencyName) then return v.amountAvailable end
    end

    return 0
end

---@param merchantItemInfo BuyEmAllMerchantProductDto
---@return number
function ns.calculateCanAfford(merchantItemInfo)
    local canAfford = -1
    if(merchantItemInfo.numAvailable ~= nil and merchantItemInfo.numAvailable > 0) then
        canAfford = merchantItemInfo.numAvailable
    end

    for _, costItem in ipairs(merchantItemInfo.costPerSingle) do
        if(costItem.type == "gold") then
            local max = floor(GetMoney() / costItem.amountRequired)
            if(canAfford < 0 or max < canAfford) then canAfford = max end
        elseif(costItem.type == "currency") then
            if(ns.merchantCurrenciesCache == nil or ns.merchantCurrenciesCache.unitGUID ~= UnitGUID("npc")) then
                ns.merchantCurrenciesCache = ns.Adapters.MerchantAdapter:GetMerchantCurrencies()
                ns.merchantCurrenciesCache.unitGUID = UnitGUID("npc")
            end

            local playerQuantity = getCurrencyAmount(ns.merchantCurrenciesCache, costItem.currencyName)
            local max = floor(playerQuantity / costItem.amountRequired)
            if(canAfford < 0 or max < canAfford) then canAfford = max end
        else
            local amountInInventory = ns.Adapters.InventoryAdapter:GetAmountOfItemInBags(costItem.itemLink)
            local max = floor(amountInInventory / costItem.amountRequired)
            if(canAfford < 0 or max < canAfford) then canAfford = max end
        end

        if canAfford == 0 then break end
    end
    return canAfford
end

---@param merchantItemInfo BuyEmAllMerchantProductDto
---@return number
function ns.calculateCanFit(merchantItemInfo)
    local canFit = 0

    if(merchantItemInfo.type == "currency") then
        ---@cast merchantItemInfo BuyEmAllMerchantCurrencyDto
        canFit = merchantItemInfo.maxQuantity - merchantItemInfo.playerQuantity
    else
        ---@cast merchantItemInfo BuyEmAllMerchantItemDto
        canFit = ns.Adapters.InventoryAdapter:GetFreeBagSpaceForItem(merchantItemInfo.itemId)
    end

    return canFit
end

---@param merchantItemInfo BuyEmAllMerchantProductDto
---@param amountToPurchase number
---@return boolean
function ns.ShouldConfirmPurchase(merchantItemInfo, amountToPurchase)
    if not BuyEmAllSettings.confirmLargePurchases then
        return false
    end

    local settings = BuyEmAllSettings.confirmSettings

    -- Check whether the purchase exceeds one stack.
    if settings.whenBuyingMoreThanAStack
        and merchantItemInfo.type == "item" ---@cast merchantItemInfo BuyEmAllMerchantItemDto
        and amountToPurchase > merchantItemInfo.maxStackSize then
        return true
    end

    -- Check whether the purchase exceeds the configured quantity.
    if settings.whenBuyingMoreThanAmount > 0
        and amountToPurchase > settings.whenBuyingMoreThanAmount then
        return true
    end

    -- Calculate the total price in copper and check alternative currencies.
    local totalMoneyCost = 0

    for _, cost in ipairs(merchantItemInfo.costPerSingle) do
        if cost.type == "gold" then
            totalMoneyCost = totalMoneyCost + (cost.amountRequired * amountToPurchase)
        elseif settings.whenBuyingWithCurrency and cost.amountRequired > 0 then
            return true
        end
    end

    -- Check whether the purchase exceeds the configured price.
    if settings.whenPriceIsHigherThan > 0
        and totalMoneyCost > settings.whenPriceIsHigherThan then
        return true
    end

    return false
end

---@param merchantItemInfo BuyEmAllMerchantProductDto
---@param amountToPurchase number
function ns.DoPurchase(merchantItemInfo, amountToPurchase) 
    local shouldConfirm = ns.ShouldConfirmPurchase(merchantItemInfo, amountToPurchase)
   
    if(not shouldConfirm) then
        ns.Adapters.MerchantAdapter:DoPurchase(merchantItemInfo, amountToPurchase)
        return
    end

    local productName = ''
    if(merchantItemInfo.type == "currency") then
        ---@cast merchantItemInfo BuyEmAllMerchantCurrencyDto
        productName = C_CurrencyInfo.GetCurrencyInfo(merchantItemInfo.currencyId).name
    else
        ---@cast merchantItemInfo BuyEmAllMerchantItemDto
        productName = select(2, C_Item.GetItemInfo(merchantItemInfo.itemId))
    end

    StaticPopupDialogs["BUYEMALL_CONFIRM_PURCHASE"].merchantItemInfo = merchantItemInfo
    StaticPopupDialogs["BUYEMALL_CONFIRM_PURCHASE"].amountToPurchase = amountToPurchase
    StaticPopup_Show("BUYEMALL_CONFIRM_PURCHASE", amountToPurchase, productName)
end


--hook Merchant item buttons when item is clicked that the blizzard UI does not want to open the StackSplitFrame for
hooksecurefunc(_G, "MerchantItemButton_OnModifiedClick", function(button)
    if(BuyEmAllFrame:IsShown()) then return end
    if(MerchantFrame.selectedTab ~= 1 or not IsModifiedClick("SPLITSTACK")) then return end
    if(IsModifiedClick("CHATLINK") and ChatEdit_GetActiveWindow() ~= nil) then return end ---user is linking item in chat

    local itemIndex = button:GetID();
    local itemLink = GetMerchantItemLink(itemIndex)

    if (itemLink == nil) then return end

    ---for midnight only: check if the item is housing decor
    if(WOW_PROJECT_ID == WOW_PROJECT_MAINLINE) then
        local housingDecorInfo = C_HousingCatalog.GetCatalogEntryInfoByItem(itemLink, false);
        if(housingDecorInfo ~= nil) then
            BuyEmAll:OpenStackSplitFrame(button, itemIndex)
            return;
        end
    end

    local itemId = assert(tonumber(string.match(itemLink, "|Hitem:(%d+):")))
    local uniqueLimit = ns.Adapters.InventoryAdapter:ItemIsUnique(itemId)
    if(not uniqueLimit or uniqueLimit > 1) then
        BuyEmAll:OpenStackSplitFrame(button, itemIndex)
    end
end)