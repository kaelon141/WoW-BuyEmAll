local _, ns = ...

if GetLocale() == "zhTW" then
    ns.L = {
        MAX = "最大",
        STACK = "整組",
        CONFIRM = "確定要購買以下物品嗎？\n %d × %s",
        STACK_PURCH = "按組購買",
        STACK_SIZE = "堆疊數量",
        PARTIAL = "不足一組",
        MAX_PURCH = "最大購買量",
        FIT = "背包可容納",
        AFFORD = "可負擔數量",
        AVAILABLE = "商人庫存",
        SETTINGS = {
            DISABLED = "已停用",
            CONFIRM_SETTINGS_HEADER = "大量購買確認",
            CONFIRM_CRITERIA = "在下列情況下要求確認：",
            CONFIRM_LARGE_PURCH_SHORT = "確認大量購買",
            CONFIRM_LARGE_PURCH_LONG = "在進行大量購買前要求確認。",
            CONFIRM_CRITERIA_STACK_SHORT = "購買數量超過一組",
            CONFIRM_CRITERIA_STACK_LONG = "購買數量超過一組時要求確認。",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "購買數量超過指定值：",
            CONFIRM_CRITERIA_AMOUNT_LONG = "購買的物品數量超過此設定中的指定值時要求確認。將滑桿移至最左側即可停用此選項。",
            CONFIRM_CRITERIA_PRICE_SHORT = "購買價格超過指定值：",
            CONFIRM_CRITERIA_PRICE_LONG = "購買總價超過此設定中的指定金額時要求確認。將滑桿移至最左側即可停用此選項。",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "使用其他貨幣付款",
            CONFIRM_CRITERIA_CURRENCY_LONG = "使用金幣以外的貨幣付款時，很難判斷購買成本的高低。因此，啟用此選項後，使用其他貨幣付款時將一律要求確認。"
        },
        UPDATES = {
            WELCOME_TO_5 = "歡迎使用 BuyEmAll 5！\n\n本插件內建大量購買或高價購買時要求確認的功能。此功能預設為啟用。\n\n你可以根據四項條件（數量、價格、堆疊數量及使用其他貨幣付款）設定插件何時顯示警告。是否立即開啟插件設定進行設定？",
            OPEN_SETTINGS = "開啟設定"
        }
    }
end