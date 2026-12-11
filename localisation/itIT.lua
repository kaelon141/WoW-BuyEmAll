local _, ns = ...

if GetLocale() == "itIT" then
    ns.L = {
        MAX = "Max",
        STACK = "Pila",
        CONFIRM = "Vuoi davvero acquistare\n %d × %s?",
        STACK_PURCH = "Acquisto in pile",
        STACK_SIZE = "Dimensione della pila",
        PARTIAL = "Pila parziale",
        MAX_PURCH = "Acquisto massimo",
        FIT = "Hai spazio per",
        AFFORD = "Puoi permetterti",
        AVAILABLE = "Il mercante dispone di",
        SETTINGS = {
            DISABLED = "Disattivato",
            CONFIRM_SETTINGS_HEADER = "Conferma degli acquisti consistenti",
            CONFIRM_CRITERIA = "Chiedi conferma quando:",
            CONFIRM_LARGE_PURCH_SHORT = "Conferma gli acquisti consistenti",
            CONFIRM_LARGE_PURCH_LONG = "Chiedi conferma prima di effettuare un acquisto consistente.",
            CONFIRM_CRITERIA_STACK_SHORT = "Acquisti più di una pila",
            CONFIRM_CRITERIA_STACK_LONG = "Chiedi conferma quando acquisti più di una pila.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "Superi la quantità indicata:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Chiedi conferma quando acquisti più oggetti di quelli indicati in questa impostazione. Sposta il cursore completamente a sinistra per disattivarla.",
            CONFIRM_CRITERIA_PRICE_SHORT = "Il prezzo supera l'importo indicato:",
            CONFIRM_CRITERIA_PRICE_LONG = "Chiedi conferma quando il prezzo totale supera l'importo indicato in questa impostazione. Sposta il cursore completamente a sinistra per disattivarla.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Paghi con altre valute",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Quando paghi con altre valute anziché con oro, è difficile distinguere gli acquisti economici da quelli costosi. Questa impostazione consente quindi di chiedere sempre conferma quando paghi con altre valute."
        },
        UPDATES = {
            WELCOME_TO_5 = "Benvenuto in BuyEmAll 5!\n\nL'addon include una funzionalità che chiede conferma quando effettui acquisti consistenti o costosi. Questa funzionalità è attivata per impostazione predefinita.\n\nPuoi configurare quando l'addon deve avvisarti in base a quattro criteri (quantità, prezzo, dimensione della pila e pagamento con altre valute). Vuoi aprire ora le impostazioni dell'addon?",
            OPEN_SETTINGS = "Apri impostazioni"
        }
    }
end