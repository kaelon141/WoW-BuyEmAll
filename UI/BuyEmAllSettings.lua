local _, ns = ...
local L = ns.L;

function ns.InitializeSettingsUI()
    local category, layout = Settings.RegisterVerticalLayoutCategory("BuyEmAll")
    BuyEmAll.settingsCategoryId = category:GetID()

    layout:AddInitializer(
        CreateSettingsListSectionHeaderInitializer(L.SETTINGS.CONFIRM_SETTINGS_HEADER)
    )

    local confirmPurchaseSetting = Settings.RegisterProxySetting(
        category,
        "BuyEmAll_ConfirmPurchase",
        Settings.VarType.Boolean,
        L.SETTINGS.CONFIRM_LARGE_PURCH_SHORT,
        ns.defaultSettings.confirmLargePurchases,
        function() return BuyEmAllSettings.confirmLargePurchases end,
        function(value) BuyEmAllSettings.confirmLargePurchases = value end
    )

    local confirmInitializer = Settings.CreateCheckbox(category, confirmPurchaseSetting, L.SETTINGS.CONFIRM_LARGE_PURCH_LONG)

    layout:AddInitializer(
        CreateSettingsListSectionHeaderInitializer(L.SETTINGS.CONFIRM_CRITERIA)
    )
    local confirmStackSetting = Settings.RegisterProxySetting(
        category,
        "BuyEmAll_ConfirmPurchaseMoreThanStack",
        Settings.VarType.Boolean,
        L.SETTINGS.CONFIRM_CRITERIA_STACK_SHORT,
        ns.defaultSettings.confirmSettings.whenBuyingMoreThanAStack,
        function() return BuyEmAllSettings.confirmSettings.whenBuyingMoreThanAStack end,
        function(value) BuyEmAllSettings.confirmSettings.whenBuyingMoreThanAStack = value end
    )
    local stackSettingInitializer = Settings.CreateCheckbox(category, confirmStackSetting, L.SETTINGS.CONFIRM_CRITERIA_STACK_LONG)
    stackSettingInitializer:SetParentInitializer(
        confirmInitializer,
        function() return confirmPurchaseSetting:GetValue() end
    )

    --set up dynamic step sizes for the item amount treshold setting
    local amountValues = {0}
    for _, range in ipairs({
        {10, 100, 10},
        {150, 500, 50},
        {600, 1000, 100},
        {1500, 5000, 500},
        {6000, 10000, 1000},
        {12500, 25000, 2500},
        {30000, 50000, 5000},
        {60000, 100000, 10000},
    }) do
        for value = range[1], range[2], range[3] do
            amountValues[#amountValues + 1] = value
        end
    end
    local function GetAmountIndex(value)
        for i, v in ipairs(amountValues) do
            if v >= value then
                return i
            end
        end
        return #amountValues
    end

    local confirmAmountSetting = Settings.RegisterProxySetting(
        category,
        "BuyEmAll_ConfirmWhenMoreThanAmount",
        Settings.VarType.Number,
        L.SETTINGS.CONFIRM_CRITERIA_AMOUNT_SHORT,
        GetAmountIndex(ns.defaultSettings.confirmSettings.whenBuyingMoreThanAmount),
        function() return GetAmountIndex(BuyEmAllSettings.confirmSettings.whenBuyingMoreThanAmount or ns.defaultSettings.confirmSettings.whenBuyingMoreThanAmount) end,
        function(index) BuyEmAllSettings.confirmSettings.whenBuyingMoreThanAmount = amountValues[index] end
    )
    local amountSliderOptions = Settings.CreateSliderOptions(1, #amountValues, 1)
    amountSliderOptions:SetLabelFormatter(
        MinimalSliderWithSteppersMixin.Label.Right,
        function(index)
            if(index == 1) then return L.SETTINGS.DISABLED end
            return BreakUpLargeNumbers(amountValues[index])
        end
    )
    local amountInitializer = Settings.CreateSlider(
        category,
        confirmAmountSetting,
        amountSliderOptions,
        L.SETTINGS.CONFIRM_CRITERIA_AMOUNT_LONG
    )
    amountInitializer:SetParentInitializer(confirmInitializer, function() return confirmPurchaseSetting:GetValue() end)

    --set up dynamic step sizes for the price threshold setting, range expressed in silver, converted to copper.
    local moneyValues = {0}
    for _, range in ipairs({
        {1,       10,       1},
        {15,      50,       5},
        {60,      100,      10},
        {200,     1000,     100},
        {1500,    5000,     500},
        {6000,    10000,    1000},
        {15000,   50000,    5000},
        {60000,   100000,   10000},
        {150000,  1000000,  50000},
        {1100000, 2000000,  100000},
        {2250000, 5000000,  250000},
        {5500000, 10000000, 500000},
    }) do
        for value = range[1], range[2], range[3] do
            moneyValues[#moneyValues + 1] = value * 100
        end
    end
    local function GetMoneyIndex(value)
        for i, v in ipairs(moneyValues) do
            if v >= value then
                return i
            end
        end
        return #moneyValues
    end
    local moneySetting = Settings.RegisterProxySetting(
        category,
        "BuyEmAll_ConfirmWhenMoreThanPrice",
        Settings.VarType.Number,
        L.SETTINGS.CONFIRM_CRITERIA_PRICE_SHORT,
        GetMoneyIndex(ns.defaultSettings.confirmSettings.whenPriceIsHigherThan) ,
        function()
            return GetMoneyIndex(BuyEmAllSettings.confirmSettings.whenPriceIsHigherThan or ns.defaultSettings.confirmSettings.whenPriceIsHigherThan)
        end,
        function(index)
            BuyEmAllSettings.confirmSettings.whenPriceIsHigherThan = moneyValues[index]
        end
    )
    local moneySliderOptions = Settings.CreateSliderOptions(1, #moneyValues, 1)
    moneySliderOptions:SetLabelFormatter(
        MinimalSliderWithSteppersMixin.Label.Right,
        function(index)
            local amount = moneyValues[index]
            if(amount == 0) then return L.SETTINGS.DISABLED
            elseif amount < 10000 then
                return BreakUpLargeNumbers(amount / 100) .. " |TInterface\\MoneyFrame\\UI-SilverIcon:12:12|t"
            else
                return BreakUpLargeNumbers(amount / 10000) .. " |TInterface\\MoneyFrame\\UI-GoldIcon:12:12|t"
            end
        end
    )
    local moneyInitializer = Settings.CreateSlider(
        category,
        moneySetting,
        moneySliderOptions,
        L.SETTINGS.CONFIRM_CRITERIA_PRICE_LONG
    )
    moneyInitializer:SetParentInitializer(confirmInitializer, function() return confirmPurchaseSetting:GetValue() end)

    local buyingWithCurrencySetting = Settings.RegisterProxySetting(
        category,
        "BuyEmAll_ConfirmWhenBuyingWithCurrency",
        Settings.VarType.Boolean,
        L.SETTINGS.CONFIRM_CRITERIA_CURRENCY_SHORT,
        ns.defaultSettings.confirmSettings.whenBuyingWithCurrency,
        function() return BuyEmAllSettings.confirmSettings.whenBuyingWithCurrency end,
        function(value) BuyEmAllSettings.confirmSettings.whenBuyingWithCurrency = value end
    )
    local buyingWithCurrencyInitializer = Settings.CreateCheckbox(category, buyingWithCurrencySetting, L.SETTINGS.CONFIRM_CRITERIA_CURRENCY_LONG)
    buyingWithCurrencyInitializer:SetParentInitializer(
        confirmInitializer,
        function() return confirmPurchaseSetting:GetValue() end
    )

    Settings.RegisterAddOnCategory(category)
end