--[[
    Merchant APIs adapter for Retail & Forever
]]
local _, ns = ...;

-- Guard: if another adapter is already active, this file was loaded by
-- mistake (TOC mishap, manual import, ...). Refuse to clobber it.
if ns.Adapters and ns.Adapters.MerchantAdapter then
    error("MerchantAdapter cannot be defined twice! error in the toc file load list?")
end

---@class MerchantAdapterCMerchantFrame : MerchantAdapter
local M = ns.Interfaces.MerchantAdapter:Create("Mainline")

---Returns info for a merchant item
---@param itemIndex number index of the item in the merchant's inventory.
---@return MerchantItemInfo
function M:GetItemInfo(itemIndex)
    return C_MerchantFrame.GetItemInfo(itemIndex);
end

---Get all currencies spendable at the currenct merchant
---@return {id: number, name: string, amountAvailable: number}[]
function M:GetMerchantCurrencies()
    ---@type number[]
    local currencyIds = C_MerchantFrame.GetMerchantCurrencies()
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