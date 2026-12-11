--[[
    Inventory adapter for Retail & Forever
]]
local _, ns = ...

-- Guard: if another adapter is already active, this file was loaded by
-- mistake (TOC mishap, manual import, ...). Refuse to clobber it.
if ns.Adapters and ns.Adapters.InventoryAdapter then
    error("InventoryAdapter cannot be defined twice! error in the toc file load list?")
end

local scanner = CreateFrame(
    "GameTooltip",
    "BuyEmAllTooltipScanner",
    UIParent,
    "GameTooltipTemplate"
)

---@class InventoryAdapterClassic : InventoryAdapter
local I = ns.Interfaces.InventoryAdapter:Create("Classic")

function I:ItemIsUnique(itemId)
    scanner:SetOwner(UIParent, "ANCHOR_NONE")
    scanner:ClearLines()
    scanner:SetHyperlink("item:" .. itemId)

    for i = 1, scanner:NumLines() do
        local line = _G["BuyEmAllTooltipScannerTextLeft" .. i]
        if (line and line:GetText() == ITEM_UNIQUE) then
            return true
        end
    end

    return false
end

---@return number item family bitfield
function I:GetItemFamily(itemId)
    return GetItemFamily(itemId)
end

function I:GetItemMaxStackSize(itemId)
    return select(8, GetItemInfo(itemId))
end


ns.Adapters = ns.Adapters or {}
ns.Adapters.InventoryAdapter = I