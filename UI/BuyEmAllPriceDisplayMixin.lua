---@class BuyEmAllPriceDisplayMixin
---@field Texture1 Texture
---@field Texture2 Texture
---@field Texture3 Texture
---@field Amount1 FontString
---@field Amount2 FontString
---@field Amount3 FontString
---@field merchantItemInfo BuyEmAllMerchantProductDto
BuyEmAllPriceDisplayMixin = {}

--- @param priceItems MerchantItemCostItem[]
--- @param amountToPurchase number
--- @return MerchantItemCostItem[]
local function calculateNewPrice(priceItems, amountToPurchase)
    assert(amountToPurchase >= 1, "cannot buy 0 or a negative number of items")

    local newCost = {}
    for _, costItem in ipairs(priceItems) do
        ---@type MerchantItemCostItem
        local newPriceItem = {
            type = costItem.type,
            itemTexture = costItem.itemTexture,
            currencyName = costItem.currencyName,
            itemLink = costItem.itemLink,
            amountRequired = ceil(costItem.amountRequired * amountToPurchase)
        }
        table.insert(newCost, newPriceItem)
    end
    return newCost
end

function BuyEmAllPriceDisplayMixin:Onload()
    self.Texture1:SetTexture()
    self.Texture2:SetTexture()
    self.Texture3:SetTexture()
    self.Amount1:SetText()
    self.Amount2:SetText()
    self.Amount3:SetText()
end

---sets the item that the Price display uses to calculate the price
---@param merchantItemInfo BuyEmAllMerchantProductDto
function BuyEmAllPriceDisplayMixin:SetMerchantItemInfo(merchantItemInfo)
    self.merchantItemInfo = merchantItemInfo
    
    self.Amount1:Show()
    self.Amount2:Show()
    self.Amount3:Show()

    if(#merchantItemInfo.costPerSingle == 1 and merchantItemInfo.costPerSingle[1].type == "gold") then
        self.Texture1:SetTexture("Interface\\MONEYFRAME\\UI-GoldIcon")
        self.Texture2:SetTexture("Interface\\MONEYFRAME\\UI-SilverIcon")
        self.Texture3:SetTexture("Interface\\MONEYFRAME\\UI-CopperIcon")
        self.Texture1:Show()
        self.Texture2:Show()
        self.Texture3:Show()
        return
    end

    for i=1, 3 do
        local texture = self["Texture"..i]
        local fontString = self["Amount"..i]
        if(merchantItemInfo.costPerSingle[i] ~= nil) then
            texture:SetTexture(merchantItemInfo.costPerSingle[i].itemTexture)
            texture:Show()
            fontString:Show()
        else
            texture:Hide()
            fontString:Hide()
        end
    end
end

---
function BuyEmAllPriceDisplayMixin:UpdateDisplay(amountToPurchase)
    local price = calculateNewPrice(self.merchantItemInfo.costPerSingle, amountToPurchase)

    if(#price == 1 and price[1].type == "gold") then
        local price = price[1].amountRequired
        local gold = floor(price / 1e4)
        local silver = floor(price / 100 % 100)
        local copper = floor(price % 100)

        self.Amount1:SetText(gold)
        self.Amount2:SetText(silver)
        self.Amount3:SetText(copper)
        return
    end

    for i=1, 3 do
        local fontString = self["Amount"..i]
        if(price[i] ~= nil) then
            fontString:SetText(price[i].amountRequired)
        end
    end
end

function BuyEmAllPriceDisplayMixin:Reset()
    self.Texture1:Hide()
    self.Texture2:Hide()
    self.Texture3:Hide()
    self.Amount1:Hide()
    self.Amount2:Hide()
    self.Amount3:Hide()
    self.merchantItemInfo = nil
end
