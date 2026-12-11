local _, ns = ...

if GetLocale() == "ptBR" then
    ns.L = {
        MAX = "Máx.",
        STACK = "Pilha",
        CONFIRM = "Tem certeza de que deseja comprar\n %d × %s?",
        STACK_PURCH = "Compra por pilhas",
        STACK_SIZE = "Tamanho da pilha",
        PARTIAL = "Pilha parcial",
        MAX_PURCH = "Compra máxima",
        FIT = "Você tem espaço para",
        AFFORD = "Você pode pagar por",
        AVAILABLE = "O vendedor possui",
        SETTINGS = {
            DISABLED = "Desativado",
            CONFIRM_SETTINGS_HEADER = "Confirmação de compras grandes",
            CONFIRM_CRITERIA = "Solicitar confirmação quando:",
            CONFIRM_LARGE_PURCH_SHORT = "Confirmar compras grandes",
            CONFIRM_LARGE_PURCH_LONG = "Solicitar confirmação antes de realizar uma compra grande.",
            CONFIRM_CRITERIA_STACK_SHORT = "Comprar mais de uma pilha",
            CONFIRM_CRITERIA_STACK_LONG = "Solicitar confirmação ao comprar mais de uma pilha.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "Comprar mais itens que o especificado:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Solicitar confirmação ao comprar mais itens do que o especificado nesta configuração. Mova o controle deslizante totalmente para a esquerda para desativá-la.",
            CONFIRM_CRITERIA_PRICE_SHORT = "O preço exceder o valor especificado:",
            CONFIRM_CRITERIA_PRICE_LONG = "Solicitar confirmação quando o preço total exceder o valor especificado nesta configuração. Mova o controle deslizante totalmente para a esquerda para desativá-la.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Pagar com outras moedas",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Ao pagar com outras moedas em vez de ouro, é difícil distinguir compras baratas de compras caras. Por isso, esta configuração permite solicitar confirmação sempre que outras moedas forem utilizadas."
        },
        UPDATES = {
            WELCOME_TO_5 = "Boas-vindas ao BuyEmAll 5!\n\nO addon possui um recurso integrado que solicita confirmação ao realizar compras grandes ou caras. Esse recurso é ativado por padrão.\n\nVocê pode configurar quando o addon deve avisá-lo com base em quatro critérios (quantidade, preço, tamanho da pilha e pagamento com outras moedas). Deseja abrir as configurações do addon agora?",
            OPEN_SETTINGS = "Abrir configurações"
        }
    }
end