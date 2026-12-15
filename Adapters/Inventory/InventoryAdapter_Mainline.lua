--[[
    Inventory adapter for Retail & Forever
]]
local _, ns = ...;

-- Guard: if another adapter is already active, this file was loaded by
-- mistake (TOC mishap, manual import, ...). Refuse to clobber it.
if ns.Adapters and ns.Adapters.InventoryAdapter then
    error("InventoryAdapter cannot be defined twice! error in the toc file load list?")
end

---@class InventoryAdapterMainline : InventoryAdapter
local I = ns.Interfaces.InventoryAdapter:Create("Mainline")

function I:ItemIsUnique(itemId)
    local tooltip = C_TooltipInfo.GetItemByID(itemId);

    local pattern = ITEM_UNIQUE_MULTIPLE
        :gsub("(%W)", "%%%1")
        :gsub("%%%%d", "(%%d+)")

    for _, line in ipairs(tooltip.lines) do
        if(line.leftText == ITEM_UNIQUE) then
            return 1;
        end

        local limit = line.leftText:match("^" .. pattern .. "$")
        if limit then return assert(tonumber(limit)) end
    end
   
    return false;
end

---@return number item family bitfield
function I:GetItemFamily(itemId)
    return C_Item.GetItemFamily(itemId)
end

function I:GetItemMaxStackSize(itemId)
    return select(8, C_Item.GetItemInfo(itemId))
end


ns.Adapters = ns.Adapters or {}
ns.Adapters.InventoryAdapter = I