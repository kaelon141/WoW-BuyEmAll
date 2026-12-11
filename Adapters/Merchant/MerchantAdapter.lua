--[[
    MerchantAdapter - Bridge between the addon's core logic, and the game client's APIs for interacting with merchants.
    Helps to abstract difference between different WoW versions, so the addon doesn't need to know which client it runs on.
]]
local _, ns = ...

local function unimplemented(self, method)
    error(("MerchantAdapter:%s not implemented by adapter '%s'"):format(method, self.flavor), 3)
end

---@class MerchantAdapter
---@field className string Name of the implementation instance
--Abstract interface between the core addon and the game client's Merchant APIs
local MerchantAdapter = {}
MerchantAdapter.__index = MerchantAdapter

---@return boolean
function MerchantAdapter:IsInteractingWithMerchant()
    return C_PlayerInteractionManager.IsInteractingWithNpcOfType(Enum.PlayerInteractionType.Merchant)
end

---@return number
function MerchantAdapter:GetAmountOfMerchantItems()
    return GetMerchantNumItems()
end

---Returns info for a merchant item
---@param itemIndex number index of the item in the merchant's inventory.
---@return MerchantItemInfo
function MerchantAdapter:GetItemInfo(itemIndex)
    assert(false, unimplemented(self, "GetItemInfo"))
    local x = nil ---@cast x MerchantItemInfo
    return x
end

---Get all currencies spendable at the currenct merchant
---@return {id: number, name: string, amountAvailable: number}[]
function MerchantAdapter:GetMerchantCurrencies()
    assert(false, unimplemented(self, "GetMerchantCurrencies"))
    local x = nil ---@cast x {id:number,name:string}[]
    return x
end

---Returns an array describing the cost to buy a merchant item.
---@param itemIndex number index of the item in the merchant's inventory
---@return MerchantItemCostItem[]
function MerchantAdapter:GetMerchantItemCost(itemIndex)
    ---@type MerchantItemCostItem[]
    local output = {}
    local numCostItems = GetMerchantItemCostInfo(itemIndex)

    if(numCostItems == 0) then
        local itemInfo = self:GetItemInfo(itemIndex)

        ---@type MerchantItemCostItem
        local costItem =  { type = "gold", itemTexture = "Interface\\MoneyFrame\\UI-GoldIcon", amountRequired = itemInfo.price, itemLink = nil, currencyName = nil }
        table.insert(output, costItem)
        return output
    end

    for i = 1, numCostItems do
        local itemTexture, amountRequired, itemLink, currencyName = GetMerchantItemCostItem(itemIndex, i)
        local type = currencyName ~= nil and "currency" or "item"
        ---@type MerchantItemCostItem
        local costItem = { type = type, itemTexture = itemTexture, amountRequired = amountRequired, itemLink = itemLink, currencyName = currencyName}
        table.insert(output, costItem)
    end

    return output
end

---Get all info relevant to BuyEmall for a given item in the merchant's inventory. Check the resulting dto's type (currency or item) to determine which properties are available
---@param itemIndex number index of the item in the merchant's inventory.
---@return BuyEmAllMerchantProductDto
function MerchantAdapter:GetRelevantInfoForItem(itemIndex)
    local merchantItemInfo = self:GetItemInfo(itemIndex)
    local cost = self:GetMerchantItemCost(itemIndex)
    local link = GetMerchantItemLink(itemIndex)
    assert(link)
    local isCurrency = strmatch(link, "currency")

    --translate advertised price to price per individual item,
    --since we can ignore the default buy size via the addon API.
    for _, costItem in ipairs(cost) do 
      costItem.amountRequired = costItem.amountRequired / (merchantItemInfo.stackCount or 1)
    end

    if(isCurrency) then
        local currencyInfo = C_CurrencyInfo.GetCurrencyInfoFromLink(link)

        ---@type BuyEmAllMerchantCurrencyDto
        local currencyDto = {
            itemIndex = itemIndex,
            type = "currency",
            currencyId = currencyInfo.currencyID,
            name = currencyInfo.name,
            playerQuantity = currencyInfo.quantity,
            maxQuantity = currencyInfo.maxQuantity,
            isPurchasable = merchantItemInfo.isPurchasable or false,
            numAvailable = ns.iif(merchantItemInfo.numAvailable < 0, nil, merchantItemInfo.numAvailable),
            defaultBuySize = merchantItemInfo.stackCount or 1,
            costPerSingle = cost
        }
        return currencyDto
    end

    local itemId = tonumber(strmatch(link, "item:(%d+):"))
    assert(itemId)
    local itemInfo = { C_Item.GetItemInfo(itemId) }
   
    ---@type BuyEmAllMerchantItemDto
    local itemDto = {
        itemIndex = itemIndex,
        type = "item",
        itemFamily = C_Item.GetItemFamily(link) or 0,
        itemId = itemId,
        name = itemInfo[1],
        texture = itemInfo[10],
        maxStackSize = tonumber(itemInfo[8]) or 1,
        isPurchasable = merchantItemInfo.isPurchasable or false,
        numAvailable = ns.iif(merchantItemInfo.numAvailable < 0, nil, merchantItemInfo.numAvailable),
        defaultBuySize = merchantItemInfo.stackCount or 0,
        costPerSingle = cost
    }
    return itemDto
end

---@class PurchaseLoopFrame : Frame
---@field itemIndex number used in the merchant APIs
---@field stackSize number maximum stack size for the item to be bought
---@field amountToPurchase number amount of items left to purchase
local purchaseLoopFrame = CreateFrame("Frame");
function purchaseLoopFrame:OnUpdate(sinceLastUpdateSeconds)
    self.sinceLastUpdateSeconds = (self.sinceLastUpdateSeconds or 0) + sinceLastUpdateSeconds
    if (self.sinceLastUpdateSeconds >= 0.15) then
        local amountToPurchaseNow = ns.iif(self.amountToPurchase > self.stackSize, self.stackSize, self.amountToPurchase)

        BuyMerchantItem(self.itemIndex, amountToPurchaseNow)
        self.amountToPurchase = self.amountToPurchase - amountToPurchaseNow;

        if(self.amountToPurchase <= 0) then
            self:SetScript("OnUpdate", nil) --Remove update handler once done so its not constantly running in the background
        end

        self.sinceLastUpdateSeconds = 0
    end
end

---@param itemInfo BuyEmAllMerchantProductDto
---@param amount number amount to buy
function MerchantAdapter:DoPurchase(itemInfo, amount)
    assert(amount > 0, "Cannot buy zero or a negative amount of items.")

    --if item being purchased is a currency, then we can skip the loop logic and buy everything at once.
    if(itemInfo.type == "currency") then
        ---@cast itemInfo BuyEmAllMerchantCurrencyDto
        local currencyInfo = C_CurrencyInfo.GetCurrencyInfoFromLink(GetMerchantItemLink(itemInfo.itemIndex))
        assert(currencyInfo.currencyID == itemInfo.currencyId, "Attempting to purchase item that has changed! did the vendor npc somehow change?")

        BuyMerchantItem(itemInfo.itemIndex, amount)
        return;
    end

    ---@cast itemInfo BuyEmAllMerchantItemDto
    local itemId = tonumber(strmatch(GetMerchantItemLink(itemInfo.itemIndex), "item:(%d+):"))
    assert(itemId and itemId == itemInfo.itemId, "Attempting to purchase item that has changed! did the vendor npc somehow change?")


    if(amount <= itemInfo.maxStackSize) then
        BuyMerchantItem(itemInfo.itemIndex, amount)
        return;
    end

    BuyMerchantItem(itemInfo.itemIndex, itemInfo.maxStackSize)

    purchaseLoopFrame.itemIndex = itemInfo.itemIndex
    purchaseLoopFrame.stackSize = itemInfo.maxStackSize
    purchaseLoopFrame.amountToPurchase = (amount - itemInfo.maxStackSize)
    purchaseLoopFrame:SetScript("OnUpdate", function(_, sinceLastUpdate) purchaseLoopFrame:OnUpdate(sinceLastUpdate) end)
end

------------------------
---factory
------------------------

---@param className any
---@return MerchantAdapter
function MerchantAdapter:Create(className)
    return setmetatable({ className = className }, self)
end

if(not ns.Interfaces) then ns.Interfaces = {} end
ns.Interfaces.MerchantAdapter = MerchantAdapter
