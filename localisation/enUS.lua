local _, ns = ...

ns.L = {
	MAX = "Max",
	STACK = "Stack",
	CONFIRM = "Are you sure you want to buy\n %d × %s?",
	STACK_PURCH = "Stack purchase",
	STACK_SIZE = "Stack size",
	PARTIAL = "Partial stack",
	MAX_PURCH = "Maximum purchase",
	FIT = "You can fit",
	AFFORD = "You can afford",
	AVAILABLE = "Vendor has",
	SETTINGS = {
		DISABLED = "Disabled",
		CONFIRM_SETTINGS_HEADER = "Large purchase confirmation",
		CONFIRM_CRITERIA = "Ask for confirmation when:",
		CONFIRM_LARGE_PURCH_SHORT = "Confirm large purchases",
		CONFIRM_LARGE_PURCH_LONG = "Ask for confirmation before making a large purchase.",
		CONFIRM_CRITERIA_STACK_SHORT = "Buying more than one stack",
		CONFIRM_CRITERIA_STACK_LONG = "Ask for confirmation when buying more than one stack.",
		CONFIRM_CRITERIA_AMOUNT_SHORT = "Exceeding the specified quantity:",
		CONFIRM_CRITERIA_AMOUNT_LONG = "Ask for confirmation when buying more items than specified in this setting. Move the slider all the way to the left to disable this option.",
		CONFIRM_CRITERIA_PRICE_SHORT = "Exceeding the specified price:",
		CONFIRM_CRITERIA_PRICE_LONG = "Ask for confirmation when the total purchase price exceeds the amount specified in this setting. Move the slider all the way to the left to disable this option.",
		CONFIRM_CRITERIA_CURRENCY_SHORT = "Paying with alternative currencies",
		CONFIRM_CRITERIA_CURRENCY_LONG = "When paying with currencies other than gold, it is difficult to distinguish between cheap and expensive purchases. This setting allows you to always ask for confirmation when paying with alternative currencies."
	},
	UPDATES = {
		WELCOME_TO_5 = "Welcome to BuyEmAll 5!\n\nThe addon includes a built-in feature that asks for confirmation when making large or expensive purchases. This feature is enabled by default.\n\nYou can configure when the addon should warn you based on four criteria (quantity, price, stack size, and payment with alternative currencies). Would you like to open the addon's settings now?",
		OPEN_SETTINGS = "Open Settings"
	}
}