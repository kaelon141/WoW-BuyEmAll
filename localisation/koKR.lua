local _, ns = ...

if GetLocale() == "koKR" then
    ns.L = {
        MAX = "최대",
        STACK = "묶음",
        CONFIRM = "정말로 다음 아이템을 구매하시겠습니까?\n %d × %s",
        STACK_PURCH = "묶음 구매",
        STACK_SIZE = "묶음 크기",
        PARTIAL = "부분 묶음",
        MAX_PURCH = "최대 구매",
        FIT = "보관 가능 수량",
        AFFORD = "구매 가능 수량",
        AVAILABLE = "상인 보유 수량",
        SETTINGS = {
            DISABLED = "비활성화",
            CONFIRM_SETTINGS_HEADER = "대량 구매 확인",
            CONFIRM_CRITERIA = "다음 조건에서 구매 확인:",
            CONFIRM_LARGE_PURCH_SHORT = "대량 구매 확인",
            CONFIRM_LARGE_PURCH_LONG = "대량 구매를 진행하기 전에 확인을 요청합니다.",
            CONFIRM_CRITERIA_STACK_SHORT = "한 묶음을 초과하여 구매할 때",
            CONFIRM_CRITERIA_STACK_LONG = "한 묶음을 초과하여 구매할 경우 확인을 요청합니다.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "지정된 수량을 초과하여 구매할 때:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "이 설정에서 지정한 수량보다 많은 아이템을 구매할 경우 확인을 요청합니다. 비활성화하려면 슬라이더를 맨 왼쪽으로 이동하세요.",
            CONFIRM_CRITERIA_PRICE_SHORT = "지정된 가격을 초과할 때:",
            CONFIRM_CRITERIA_PRICE_LONG = "총 구매 가격이 이 설정에서 지정한 금액을 초과할 경우 확인을 요청합니다. 비활성화하려면 슬라이더를 맨 왼쪽으로 이동하세요.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "다른 화폐로 결제할 때",
            CONFIRM_CRITERIA_CURRENCY_LONG = "골드 대신 다른 화폐로 결제할 경우 구매 비용이 저렴한지 비싼지 판단하기 어렵습니다. 따라서 이 설정을 활성화하면 다른 화폐로 결제할 때 항상 확인을 요청합니다."
        },
        UPDATES = {
            WELCOME_TO_5 = "BuyEmAll 5에 오신 것을 환영합니다!\n\n이 애드온에는 대량 구매 또는 고가의 구매를 진행할 때 확인을 요청하는 기능이 내장되어 있습니다. 이 기능은 기본적으로 활성화되어 있습니다.\n\n네 가지 조건(수량, 가격, 묶음 크기, 다른 화폐 사용)에 따라 애드온이 언제 경고를 표시할지 설정할 수 있습니다. 지금 애드온 설정을 여시겠습니까?",
            OPEN_SETTINGS = "설정 열기"
        }
    }
end