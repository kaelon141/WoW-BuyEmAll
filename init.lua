local addonName, ns = ...;

local version = C_AddOns.GetAddOnMetadata(addonName, "Version");

BuyEmAll = {
    version = version,
    hookBlizzardUI = true,
}

function ns.iif(condition, if_true, if_false)
    if(condition) then
        return if_true;
    end
    return if_false;
end

ns.merchantCurrenciesCache = nil;

local GOLD_MULT = 10000
ns.defaultSettings = {
    confirmLargePurchases = true,
    confirmSettings = {
        whenBuyingMoreThanAStack = false,
        whenBuyingMoreThanAmount = 200,
        whenPriceIsHigherThan = ({
            [WOW_PROJECT_MAINLINE or 1] = 1000 * GOLD_MULT,
            [WOW_PROJECT_MISTS_CLASSIC or 19] = 100 * GOLD_MULT,
            [WOW_PROJECT_BURNING_CRUSADE_CLASSIC or 5] = 25 * GOLD_MULT,
        })[WOW_PROJECT_ID] or (5 * GOLD_MULT),
        whenBuyingWithCurrency = true,
    },
}

local BEAframe = CreateFrame("FRAME", "BEAFrame");
BEAframe:Hide();
BEAframe:RegisterEvent("ADDON_LOADED");
BEAframe:RegisterEvent("PLAYER_ENTERING_WORLD")
BEAframe:SetScript("OnEvent", function(self, event, arg1)
    if (event == "ADDON_LOADED") and (arg1 == addonName) then
        StaticPopupDialogs["BUYEMALL_CONFIRM_PURCHASE"] = {
            preferredIndex = 3,
            text = ns.L.CONFIRM,
            button1 = YES,
            button2 = NO,
            OnAccept = function() ns.Adapters.MerchantAdapter:DoPurchase(StaticPopupDialogs["BUYEMALL_CONFIRM_PURCHASE"].merchantItemInfo, StaticPopupDialogs["BUYEMALL_CONFIRM_PURCHASE"].amountToPurchase) end,
            timeout = 0,
            hideOnEscape = true,
        }
        
        if(BuyEmAllSettings == nil) then BuyEmAllSettings = {} end
        if(BuyEmAllSettings.confirmLargePurchases == nil) then
             if BEAConfirmToggle ~= nil then
                BuyEmAllSettings.confirmLargePurchases = BEAConfirmToggle ~= 0
            else
                BuyEmAllSettings.confirmLargePurchases = ns.defaultSettings.confirmLargePurchases
            end
        end

        BuyEmAllSettings.confirmSettings = BuyEmAllSettings.confirmSettings or {}
        for key, value in pairs(ns.defaultSettings.confirmSettings) do
            if BuyEmAllSettings.confirmSettings[key] == nil then
                BuyEmAllSettings.confirmSettings[key] = value
            end
        end

        ns.InitializeSettingsUI()

        
    elseif(event == "PLAYER_ENTERING_WORLD") then
        if(BuyEmAllSettings.lastVersion == nil) then
            StaticPopupDialogs["BUYEMALL5_WELCOME"] = {
                text = ns.L.UPDATES.WELCOME_TO_5,
                button1 = ns.L.UPDATES.OPEN_SETTINGS,
                button2 = CLOSE,
                OnAccept = function()
                    BuyEmAllSettings.lastVersion = BuyEmAll.version
                    C_SettingsUtil.OpenSettingsPanel(BuyEmAll.settingsCategoryId)
                end,
                OnCancel = function()
                    BuyEmAllSettings.lastVersion = BuyEmAll.version
                end,
                timeout = 0,
                whileDead = true,
                hideOnEscape = true,
            }

            C_Timer.After(0, function()
                StaticPopup_Show("BUYEMALL5_WELCOME")
            end)
        else
            BuyEmAllSettings.lastVersion = BuyEmAll.version
        end
    end
end);