---@meta


---@class BuyEmAllFrame : Frame
---@field typing boolean Whether the user has started typing (override default buy size if so)
---@field buyAmount number How much of the item to buy.
---@field merchantItemInfo BuyEmAllMerchantProductDto The merchant item the frame is working on top of.
---@field buyable BuyEmAllFrameBuyableField
---
BuyEmAllFrame = {}

---@class BuyEmAllFrameBuyableField
---@field canAfford number
---@field canFit number
---@field max number

---@class MerchantItemCostItem
---@field type "gold" | "item" | "currency" whether the cost item is a currency or not.
---@field itemTexture string the texture that represents the item's icon
---@field amountRequired number the number of that item required (in copper if gold).
---@field itemLink string|nil an itemLink for the cost item, nil for a currency
---@field currencyName string|nil name of the currency required, nil if an item

---@class BuyEmAllMerchantProductDto
---@field itemIndex number --itemIndex used for talking to the merchant APIs
---@field type "currency" | "item" --whether the vendor is selling a currency or an item
---@field isPurchasable boolean --Whether the player can purchase the item (i.e. is false if the player lacks required reputation when buying from faction quartermasters)
---@field numAvailable number|nil --the amount the merchant has in stock, or nil if stock is unlimited.
---@field defaultBuySize number --the default amount in which the vendor sells these (i.e. vendor selling bread in stacks of 5. We *can* ignore this, and the cost is translated to cost per individual item.)
---@field costPerSingle MerchantItemCostItem[]

---@class BuyEmAllMerchantCurrencyDto : BuyEmAllMerchantProductDto
---@field type "currency"
---@field currencyId number --currency ID, as documented in https://wowpedia.fandom.com/wiki/CurrencyID
---@field name string --currency name
---@field playerQuantity number --the amount of this currency the user already has
---@field maxQuantity number --the maximum amount of this currency the user can have

---@class BuyEmAllMerchantItemDto : BuyEmAllMerchantProductDto
---@field type "item"
---@field itemFamily number the item family as a bit field
---@field itemId number numeric Item ID
---@field name string the item's name
---@field texture any texture identifier that can be used to renter the item in a UI.
---@field maxStackSize number --the maximum amount of these items that can fit in a stack.