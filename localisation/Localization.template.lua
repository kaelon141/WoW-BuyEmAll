-- If you'd like to add a new locale, please open an issue and just paste below code into the issue. I will then make sure the localisation gets included into the addon. Issues url: https://legacy.curseforge.com/wow/addons/buyemall/issues
local _, ns = ...

if GetLocale() == "enUS" or GetLocale == 'enGB' then --change xxXX to the language code, like esES, esMX, frFR or nlNL.
	ns.L = {
	MAX 			= "Max",
	STACK 			= "Stack",
	CONFIRM 		= "Are you sure you want to buy\n %d × %s?", --%d is the number of items, %s is the item name. 'x' in the middle is the times sign (e.g. 201 x 'item')
	STACK_PURCH		= "Stack purchase",
	STACK_SIZE 		= "Stack size",
	PARTIAL 		= "Partial stack",
	MAX_PURCH		= "Maximum purchase",
	FIT				= "You can fit",
	AFFORD			= "You can afford",
	AVAILABLE		= "Vendor has",
	SETTINGS = {
		DISABLED = "Disabled",
		CONFIRM_SETTINGS_HEADER = "Large purchase confirmation",
		CONFIRM_CRITERIA = "Ask for confirmation when:",
		CONFIRM_LARGE_PURCH_SHORT = "Confirm large purchases",
		CONFIRM_LARGE_PURCH_LONG = "Ask for confirmation before making a large purchase",
		CONFIRM_CRITERIA_STACK_SHORT = "Buying more than a stack",
		CONFIRM_CRITERIA_STACK_LONG = "When buying more than one stack, ask for confirmation.",
		CONFIRM_CRITERIA_AMOUNT_SHORT = "Buying more items than specified:",
		CONFIRM_CRITERIA_AMOUNT_LONG = "When buying more items than specified in this setting, ask for confirmation. Slide left to disable.",
		CONFIRM_CRITERIA_PRICE_SHORT = "The price is higher than specified:",
		CONFIRM_CRITERIA_PRICE_LONG = "When the calculated price is higher than specified in this setting, ask for confirmation. Slide left to disable.",
		CONFIRM_CRITERIA_CURRENCY_SHORT = "Paying with currencies",
		CONFIRM_CRITERIA_CURRENCY_LONG = "When buying with currencies instead of gold, there is no good way to differentiate between cheap and expensive currencies. So instead, this settings exists to always ask for confirmation when paying with currency."
	},
	UPDATES = {
		WELCOME_TO_5 = "Welcome to BuyEmAll 5!\n\nThe addon has a built-in feature to ask for confirmation when making large or expensive purchases. This is enabled by default.\n\nYou can set when the addon needs to warn you according to four criteria (amount, price, stack, buying with currency). Do you want to open the Addon's settings now to configure this?",
		OPEN_SETTINGS = "Open Settings"
	}
}
end