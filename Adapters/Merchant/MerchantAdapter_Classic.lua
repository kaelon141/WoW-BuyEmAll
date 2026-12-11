--[[
    Merchant APIs adapter for Mists, BCC Anniversary & Classic Era
]]
local _, ns = ...;

-- Guard: if another adapter is already active, this file was loaded by
-- mistake (TOC mishap, manual import, ...). Refuse to clobber it.
if ns.Adapters and ns.Adapters.MerchantAdapter then
    error("MerchantAdapter cannot be defined twice! error in the toc file load list?")
end

---@class MerchantAdapterCMerchantFrame : MerchantAdapter
local M = ns.Interfaces.MerchantAdapter:Create("Classic")

local scanTooltip = CreateFrame("GameTooltip", "BuyEmAllScanTooltip", nil, "GameTooltipTemplate")
scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")

local function IsMerchantQuestStartItem(index)
    scanTooltip:ClearLines()
    scanTooltip:SetMerchantItem(index)

    for i = 2, scanTooltip:NumLines() do
        local line = _G["MyAddonScanTooltipTextLeft" .. i]
        if line and line:GetText() == ITEM_STARTS_QUEST then
            return true
        end
    end

    return false
end

---Returns info for a merchant item
---@param itemIndex number index of the item in the merchant's inventory.
---@return MerchantItemInfo
function M:GetItemInfo(itemIndex)
    local name, texture, price, stackCount, numAvailable, isPurchasable, isUsable, hasExtendedCost, currencyID, spellID = GetMerchantItemInfo(itemIndex);

    ---@type MerchantItemInfo
    local merchantItemInfo = {
        currencyID = currencyID,
        hasExtendedCost = hasExtendedCost,
        isPurchasable = isPurchasable,
        isQuestStartItem = IsMerchantQuestStartItem(itemIndex),
        isUsable = isUsable,
        name = name,
        numAvailable = numAvailable,
        price = price,
        spellID = spellID,
        stackCount = stackCount,
        texture = texture
    }
    return merchantItemInfo
end

---Get all currencies spendable at the currenct merchant
---@return {id: number, name: string, amountAvailable: number}[]
function M:GetMerchantCurrencies()
    ---@type number[]
    local currencyIds = {GetMerchantCurrencies()}
    ---@type {id: number, name: string, amountAvailable: number}[]
    local output = {}

    for _, currencyId in ipairs(currencyIds) do
        local currencyInfo = C_CurrencyInfo.GetCurrencyInfo(currencyId);
        ---@type {id: number, name: string, amountAvailable: number}
        local currencyItem = { id = currencyId, name = currencyInfo.name, amountAvailable = currencyInfo.quantity}
        table.insert(output, currencyItem)
    end

    return output;
end

ns.Adapters = ns.Adapters or {}
ns.Adapters.MerchantAdapter = M