---@class BuyEmAllPriceDisplayMixin
---@field Texture1 Texture
---@field Texture2 Texture
---@field Texture3 Texture
---@field Amount1 FontString
---@field Amount2 FontString
---@field Amount3 FontString
---@field TooltipFrames BuyEmAllPriceTooltipMixin[]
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
    self:InitializeTooltipFrames()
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
        
        for i = 1, 3 do
            self.TooltipFrames[i]:SetCostItem(nil)
        end

        return
    end

    for i=1, 3 do
        local texture = self["Texture"..i]
        local fontString = self["Amount"..i]
        local tooltipFrame = self.TooltipFrames[i]
        local costItem = merchantItemInfo.costPerSingle[i]

        tooltipFrame:SetCostItem(costItem)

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
    for i = 1, 3 do
        self["Texture" .. i]:Hide()
        self["Amount" .. i]:Hide()

        if self.TooltipFrames then
            self.TooltipFrames[i]:SetCostItem(nil)
        end
    end
    
    self.merchantItemInfo = nil
end

function BuyEmAllPriceDisplayMixin:InitializeTooltipFrames()
    if self.TooltipFrames then
        return
    end

    self.TooltipFrames = {}

    for i = 1, 3 do
        local texture = self["Texture" .. i]
        local frame = CreateFrame("Frame", nil, self)

        Mixin(frame, BuyEmAllPriceTooltipMixin)

        frame:SetAllPoints(texture)
        frame:EnableMouse(true)

        frame:SetScript("OnEnter", frame.OnEnter)
        frame:SetScript("OnLeave", frame.OnLeave)
        frame:SetScript("OnHide", frame.OnLeave)

        frame:Hide()

        self.TooltipFrames[i] = frame
    end
end


-----------------------------------------------------------
---Tooltip mixin for showing tooltip on price display icons
-----------------------------------------------------------

---@class BuyEmAllPriceTooltipMixin
---@field costItem MerchantItemCostItem|nil
BuyEmAllPriceTooltipMixin = {}

---@param costItem MerchantItemCostItem|nil
function BuyEmAllPriceTooltipMixin:SetCostItem(costItem)
    self.costItem = costItem

    if costItem and costItem.type ~= "gold" then
        self:Show()
    else
        self:Hide()
    end
end

function BuyEmAllPriceTooltipMixin:OnEnter()
    local costItem = self.costItem

    if not costItem then
        return
    end

    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")

    if costItem.itemLink then
        GameTooltip:SetHyperlink(costItem.itemLink)
    elseif costItem.currencyName then
        GameTooltip:SetText(costItem.currencyName)
    else
        GameTooltip:Hide()
        return
    end

    GameTooltip:Show()
end

function BuyEmAllPriceTooltipMixin:OnLeave()
    if GameTooltip:IsOwned(self) then
        GameTooltip:Hide()
    end
end