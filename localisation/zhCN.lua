local _, ns = ...

if GetLocale() == "zhCN" then
    ns.L = {
        MAX = "最大",
        STACK = "整组",
        CONFIRM = "确定要购买以下物品吗？\n %d × %s",
        STACK_PURCH = "按组购买",
        STACK_SIZE = "堆叠数量",
        PARTIAL = "不足一组",
        MAX_PURCH = "最大购买量",
        FIT = "背包可容纳",
        AFFORD = "可负担数量",
        AVAILABLE = "商人库存",
        SETTINGS = {
            DISABLED = "已禁用",
            CONFIRM_SETTINGS_HEADER = "大宗购买确认",
            CONFIRM_CRITERIA = "在以下情况下要求确认：",
            CONFIRM_LARGE_PURCH_SHORT = "确认大宗购买",
            CONFIRM_LARGE_PURCH_LONG = "在进行大宗购买前要求确认。",
            CONFIRM_CRITERIA_STACK_SHORT = "购买数量超过一组",
            CONFIRM_CRITERIA_STACK_LONG = "购买数量超过一组时要求确认。",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "购买数量超过指定值：",
            CONFIRM_CRITERIA_AMOUNT_LONG = "购买的物品数量超过此设置中的指定值时要求确认。将滑块移至最左侧可禁用此选项。",
            CONFIRM_CRITERIA_PRICE_SHORT = "购买价格超过指定值：",
            CONFIRM_CRITERIA_PRICE_LONG = "购买总价超过此设置中的指定金额时要求确认。将滑块移至最左侧可禁用此选项。",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "使用其他货币支付",
            CONFIRM_CRITERIA_CURRENCY_LONG = "使用金币以外的货币支付时，很难判断购买成本的高低。因此，启用此选项后，使用其他货币支付时将始终要求确认。"
        },
        UPDATES = {
            WELCOME_TO_5 = "欢迎使用 BuyEmAll 5！\n\n本插件内置了大宗购买或高价购买时要求确认的功能。此功能默认启用。\n\n你可以根据四项条件（数量、价格、堆叠数量和使用其他货币支付）设置插件何时发出提醒。是否立即打开插件设置进行配置？",
            OPEN_SETTINGS = "打开设置"
        }
    }
end