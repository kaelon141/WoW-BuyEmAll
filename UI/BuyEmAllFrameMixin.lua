local _, ns = ...
local L = ns.L

-- These are used for the text on the Max and Stack buttons. See BuyEmAll.xml.
BUYEMALL_MAX = L.MAX
BUYEMALL_STACK = L.STACK

---@class BuyEmAllFrameMixin
---@field LeftButton Button
---@field RightButton Button
---@field StackButton Button
---@field MaxButton Button
---@field OkayButton Button
---@field CancelButton Button
---@field AmountToPurchaseText FontString
---@field PriceDisplay BuyEmAllPriceDisplayMixin
---@field merchantItemInfo BuyEmAllMerchantProductDto the item the BuyEmAll frame is operating on
---@field amountToPurchase number amount to purchase
BuyEmAllFrameMixin = {};

-- Hooks left-clicks on merchant item buttons.
---@param merchantItemInfo BuyEmAllMerchantProductDto item info obtained from the MerchantAdapter
function BuyEmAllFrameMixin:Open(merchantItemInfo, anchorFrame)
    self.merchantItemInfo = merchantItemInfo
    self.amountToPurchase = merchantItemInfo.defaultBuySize
    self.PriceDisplay:SetMerchantItemInfo(merchantItemInfo)

    self:ClearAllPoints()
    self:SetPoint("BOTTOMLEFT", anchorFrame, "TOPLEFT", 0, 0)
    self:Show()

    ns.MaxPurchaseObserver:Observe(merchantItemInfo, function() self:UpdateDisplay() end, function() self:UpdateDisplay() end)

    self:UpdateDisplay()
end

function BuyEmAllFrameMixin:UpdateDisplay()
    local canAfford = ns.MaxPurchaseObserver.canAfford;
    local canFit = ns.MaxPurchaseObserver.canFit;
    if(canAfford == nil or canFit == nil) then return end --still loading
    local max = ns.iif(canAfford > canFit, canFit, canAfford)

    if (self.amountToPurchase >= max) then
        self.amountToPurchase = max
        self.RightButton:Disable()
        self.MaxButton:Disable()
        self.StackButton:Disable()
    else
        self.RightButton:Enable()
        self.MaxButton:Enable()
        self.StackButton:Enable()
    end
    
    if (self.amountToPurchase <= 1) then
        self.amountToPurchase = 1
        self.LeftButton:Disable()
    else
        self.LeftButton:Enable()
    end

    self.AmountToPurchaseText:SetText(tostring(self.amountToPurchase))
    self.PriceDisplay:UpdateDisplay(self.amountToPurchase)
end


-- Shows the confirmation dialog.

function BuyEmAllFrameMixin:OnChar(char)
    if (char < "0") or (char > "9") then return end

    local num = assert(tonumber(char))

    if (not self.typing) then
        self.typing = true
        self.amountToPurchase = 0
    end

    local input = (self.amountToPurchase * 10) + num
    local maxPurchasable = min(ns.MaxPurchaseObserver.canAfford, ns.MaxPurchaseObserver.canFit)
    if (input <= maxPurchasable) then
        self.amountToPurchase = input
    elseif (input > maxPurchasable) then
        self.amountToPurchase = maxPurchasable
    elseif (input <= 0) then
        self.amountToPurchase = 1
    end
    self:UpdateDisplay()
end


-- Key handler for keys other than 0-9.
function BuyEmAllFrameMixin:OnKeyDown(key)
    if (key == "BACKSPACE") or (key == "DELETE") then
        if (self.typing == false) or (self.amountToPurchase <= 1) then
            return
        end

        self.amountToPurchase = floor(self.amountToPurchase / 10)
        if (self.amountToPurchase <= 1) then
            self.typing = false
        end

        self:UpdateDisplay()
    elseif (key == "ENTER") then
        self:DoPurchase()
    elseif (key == "ESCAPE") then
        self:Hide()
    elseif (key == "LEFT") or (key == "DOWN") then
        self:LeftButton_Click()
    elseif (key == "RIGHT") or (key == "UP") then
        self:RightButton_Click()
    elseif (key == "PRINTSCREEN") then
        Screenshot()
    end
end

function BuyEmAllFrameMixin:LeftButton_Click()
    if(self.amountToPurchase % self.merchantItemInfo.defaultBuySize > 0) then
        self.amountToPurchase = floor(self.amountToPurchase / self.merchantItemInfo.defaultBuySize) * self.merchantItemInfo.defaultBuySize;
    else
        self.amountToPurchase = self.amountToPurchase - self.merchantItemInfo.defaultBuySize;
    end
    self:UpdateDisplay()
end

function BuyEmAllFrameMixin:RightButton_Click()
    if(self.amountToPurchase % self.merchantItemInfo.defaultBuySize > 0) then
        self.amountToPurchase = ceil(self.amountToPurchase / self.merchantItemInfo.defaultBuySize) * self.merchantItemInfo.defaultBuySize;
    else
        self.amountToPurchase = self.amountToPurchase + self.merchantItemInfo.defaultBuySize;
    end
    self:UpdateDisplay()
end

function BuyEmAllFrameMixin:MaxButton_Click()
    local maxAmount = min(ns.MaxPurchaseObserver.canAfford, ns.MaxPurchaseObserver.canFit)
    self.amountToPurchase = maxAmount;
    self:UpdateDisplay()
end

function BuyEmAllFrameMixin:StackButton_Click(button)
    local merchantItemInfo = self.merchantItemInfo
    local stackSize = 0
    local partialStack = 0

    if(self.merchantItemInfo.type == "currency") then ---@cast merchantItemInfo BuyEmAllMerchantCurrencyDto
        stackSize = merchantItemInfo.maxQuantity;
        partialStack = merchantItemInfo.maxQuantity - merchantItemInfo.playerQuantity;
    else ---@cast merchantItemInfo BuyEmAllMerchantItemDto
        stackSize = merchantItemInfo.maxStackSize
        partialStack = (ns.MaxPurchaseObserver.canFit - self.amountToPurchase) % merchantItemInfo.maxStackSize;
    end

    local amountToAdd = ns.iif(partialStack > 0, partialStack, stackSize)
    self.amountToPurchase = ns.iif(button == "LeftButton", self.amountToPurchase + amountToAdd, self.amountToPurchase - amountToAdd)
    self:UpdateDisplay()
    self:StackButton_OnEnter();
end

function BuyEmAllFrameMixin:CancelButton_Click()
    ns.MaxPurchaseObserver:StopObserve();
    self.PriceDisplay:Reset()
    self:Hide();
end

function BuyEmAllFrameMixin:MaxButton_OnEnter()
    local maxAmount = min(ns.MaxPurchaseObserver.canAfford, ns.MaxPurchaseObserver.canFit)
    GameTooltip:SetOwner(self.MaxButton, "ANCHOR_BOTTOMRIGHT")
    GameTooltip:SetText(L["MAX_PURCH"] .. "|cFFFFFFFF - |r" .. GREEN_FONT_COLOR_CODE .. maxAmount .. "|r")

    local affordColour = ns.iif(ns.MaxPurchaseObserver.canAfford == maxAmount, GREEN_FONT_COLOR, HIGHLIGHT_FONT_COLOR)
    GameTooltip:AddDoubleLine(L["AFFORD"], tostring(ns.MaxPurchaseObserver.canAfford), 1, 1, 1, affordColour.r, affordColour.g, affordColour.b)
    local fitColour = ns.iif(ns.MaxPurchaseObserver.canFit == maxAmount, GREEN_FONT_COLOR, HIGHLIGHT_FONT_COLOR)
    GameTooltip:AddDoubleLine(L["FIT"], tostring(ns.MaxPurchaseObserver.canFit), 1, 1, 1, fitColour.r, fitColour.g, fitColour.b)
    GameTooltip:Show()
end

function BuyEmAllFrameMixin:StackButton_OnEnter()
    local merchantItemInfo = self.merchantItemInfo
    local stackSize = 0
    local partialStack = 0
    if(self.merchantItemInfo.type == "currency") then ---@cast merchantItemInfo BuyEmAllMerchantCurrencyDto
        stackSize = merchantItemInfo.maxQuantity;
        partialStack = merchantItemInfo.maxQuantity - merchantItemInfo.playerQuantity;
    else ---@cast merchantItemInfo BuyEmAllMerchantItemDto
        stackSize = merchantItemInfo.maxStackSize
        partialStack = (ns.MaxPurchaseObserver.canFit - self.amountToPurchase) % merchantItemInfo.maxStackSize;
    end

    local amountToAdd = ns.iif(partialStack > 0, partialStack, stackSize)

    GameTooltip:SetOwner(self.StackButton, "ANCHOR_BOTTOMRIGHT")
    GameTooltip:SetText(L["STACK_PURCH"] .. "|cFFFFFFFF - |r" .. GREEN_FONT_COLOR_CODE .. amountToAdd .. "|r")

    local stackColor = ns.iif(stackSize == amountToAdd, GREEN_FONT_COLOR, HIGHLIGHT_FONT_COLOR)
    GameTooltip:AddDoubleLine(L["STACK_SIZE"], tostring(stackSize), 1, 1, 1, stackColor.r, stackColor.g, stackColor.b)
    local partialColor = ns.iif(partialStack == amountToAdd, GREEN_FONT_COLOR, HIGHLIGHT_FONT_COLOR)
    GameTooltip:AddDoubleLine(L["PARTIAL"], tostring(partialStack), 1, 1, 1, partialColor.r, partialColor.g, partialColor.b)
    GameTooltip:Show()
end
function BuyEmAllFrameMixin:HideGameTooltip()
    GameTooltip:Hide()
end

function BuyEmAllFrameMixin:DoPurchase()
    self.typing = false
    self:Hide()
    ns.DoPurchase(self.merchantItemInfo, self.amountToPurchase)
end

function BuyEmAllFrameMixin:OnLoad()
    self.LeftButton:SetScript("OnClick", function() self:LeftButton_Click() end)
    self.RightButton:SetScript("OnClick", function() self:RightButton_Click() end)
    self.CancelButton:SetScript("OnClick", function() self:CancelButton_Click() end)
    self.MaxButton:SetScript("OnClick", function() self:MaxButton_Click() end)
    self.MaxButton:SetScript("OnEnter", function() self:MaxButton_OnEnter() end)
    self.MaxButton:SetScript("OnLeave", function() self:HideGameTooltip() end)
    self.StackButton:SetScript("OnClick", function(_, button) self:StackButton_Click(button) end)
    self.StackButton:SetScript("OnEnter", function() self:StackButton_OnEnter() end)
    self.StackButton:SetScript("OnLeave", function() self:HideGameTooltip() end)
    self.OkayButton:SetScript("OnClick", function() self:DoPurchase() end)
end

function BuyEmAllFrameMixin:OnHide()
    self.typing = false
    StaticPopup_Hide("BUYEMALL_CONFIRM_PURCHASE")
end