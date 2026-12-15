--[[
    InventoryAdapter - Bridge between the addon's core logic, and the game client's APIs for interacting with the player's inventory.
    Helps to abstract difference between different WoW versions, so the addon doesn't need to know which client it runs on.
]]
local _, ns = ...

local function unimplemented(self, method)
    error(("InventoryAdapter:%s not implemented by adapter '%s'"):format(method, self.flavor), 3)
end

---@class InventoryAdapter
---@field className string Name of the implementation instance
--Abstract interface between the core addon and the game client's inventory APIs
local InventoryAdapter = {}
InventoryAdapter.__index = InventoryAdapter

local function hasBagEquippedInSlot(slotID)
    local inventorySlotId = GetInventorySlotInfo("Bag" .. (slotID - 1) .. "Slot");
    return GetInventoryItemID("player", inventorySlotId) ~= nil;
end


---Get the amount of space left for this item in the player's inventory.
---This can bound the maximum amount of items they can buy at once.
---@param itemIDOrLink number|string ID or ItemLink obtained from the merchant.
---@return number the amount of items that can be purchased and will fit in the player's bags.
function InventoryAdapter:GetFreeBagSpaceForItem(itemIDOrLink)
    ---@type number
    local itemId = ns.iif(type(itemIDOrLink) == "number", itemIDOrLink, tonumber(string.match(itemIDOrLink, "|Hitem:(%d+):")))

    local uniqueLimit = self:ItemIsUnique(itemId)
    if(self:ItemIsUnique(itemId)) then return 1 end

    local canFit = 0;
    local itemFamily = self:GetItemFamily(itemId);
    local maxStackSize = self:GetItemMaxStackSize(itemId);

    local bagsToScan = {[1]=Enum.BagIndex.Backpack,[2]=Enum.BagIndex.Bag_1,[3]=Enum.BagIndex.Bag_2,[4]=Enum.BagIndex.Bag_3,[5]=Enum.BagIndex.Bag_4,[6]=Enum.BagIndex.ReagentBag}
    for _, currentBag in ipairs(bagsToScan) do
        local freeSpace, bagType = C_Container.GetContainerNumFreeSlots(currentBag);
        if(bagType == 0 or (hasBagEquippedInSlot(currentBag) and (bagType == itemFamily or bit.band(itemFamily, bagType) == bagType))) then
            canFit = canFit + (freeSpace * maxStackSize)
            if(uniqueLimit and canFit >= uniqueLimit) then return uniqueLimit end

            local totalNumBagSlots = C_Container.GetContainerNumSlots(currentBag);
            for currentSlot = 1, totalNumBagSlots do
                local itemInfo = C_Container.GetContainerItemInfo(currentBag, currentSlot);
                if (itemInfo ~= nil and itemInfo.itemID == itemId) then
                    local itemCount = itemInfo.stackCount or 0;
                    canFit = canFit + (maxStackSize - itemCount);
                    if(uniqueLimit and canFit >= uniqueLimit) then return uniqueLimit end
                end
            end
        end
    end

    return canFit;
end


---Get the amount of an item the player has in their personal inventory.
---Needed to calculate how much the player can afford when the item they want to buy costs items rather than gold or currency.
---@param itemIDOrLink number|string ID or ItemLink.
---@return number the amount of items the player has of this item.
function InventoryAdapter:GetAmountOfItemInBags(itemIDOrLink) 
    return InventoryAdapter:GetAmountOfItemInBagsScanOnce({[1]=itemIDOrLink})[itemIDOrLink]
end

---Same function as GetAmountofItemInBags, but only iterates the player's inventory once, for better resource efficieny.
---@param ItemIDOrLinks (number|string)[]
---@return {[number|string]: number} A count for each parameter provided.
function InventoryAdapter:GetAmountOfItemInBagsScanOnce(ItemIDOrLinks)
    local counts = {}
    for _, v in ipairs(ItemIDOrLinks) do
        counts[v] = 0
    end

    local bagsToScan = {[1]=Enum.BagIndex.Backpack,[2]=Enum.BagIndex.Bag_1,[3]=Enum.BagIndex.Bag_2,[4]=Enum.BagIndex.Bag_3,[5]=Enum.BagIndex.Bag_4,[6]=Enum.BagIndex.ReagentBag}
    for _, currentBag in ipairs(bagsToScan) do
        local totalNumBagSlots = C_Container.GetContainerNumSlots(currentBag)
        for currentSlot = 1, totalNumBagSlots do
            local itemInfo = C_Container.GetContainerItemInfo(currentBag, currentSlot);
            local itemLink = C_Container.GetContainerItemLink(currentBag, currentSlot);

            if(itemInfo ~= nil and counts[itemInfo.itemID] ~= nil) then
                counts[itemInfo.itemID] = counts[itemInfo.itemID] + itemInfo.stackCount
            end
            if(itemLink ~= nil and counts[itemLink] ~= nil) then
                counts[itemLink] = counts[itemLink] + itemInfo.stackCount
            end
        end
    end

    return counts;
end

---@return number|false the unique limit for the item, or false
function InventoryAdapter:ItemIsUnique(itemId)
    assert(false, unimplemented(self, "GetItemInfo"))
    return -99;
end

---@return number item family bitfield
function InventoryAdapter:GetItemFamily(itemId)
    assert(false, unimplemented(self, "GetItemInfo"))
    return -99;
end

function InventoryAdapter:GetItemMaxStackSize(itemId)
assert(false, unimplemented(self, "GetItemInfo"))
    return -99;
end

------------------------
---factory
------------------------

---@param className any
---@return InventoryAdapter
function InventoryAdapter:Create(className)
    return setmetatable({ className = className }, self)
end

if(not ns.Interfaces) then ns.Interfaces = {} end
ns.Interfaces.InventoryAdapter = InventoryAdapter
