local _, ns = ...

if GetLocale() == "deDE" then
    ns.L = {
        MAX = "Max",
        STACK = "Stapel",
        CONFIRM = "Möchtest du wirklich\n %d × %s kaufen?",
        STACK_PURCH = "Stapelkauf",
        STACK_SIZE = "Stapelgröße",
        PARTIAL = "Teilstapel",
        MAX_PURCH = "Maximaler Kauf",
        FIT = "Platz vorhanden für",
        AFFORD = "Du kannst dir leisten",
        AVAILABLE = "Händler hat",
        SETTINGS = {
            DISABLED = "Deaktiviert",
            CONFIRM_SETTINGS_HEADER = "Bestätigung großer Einkäufe",
            CONFIRM_CRITERIA = "Bestätigung anfordern, wenn:",
            CONFIRM_LARGE_PURCH_SHORT = "Große Einkäufe bestätigen",
            CONFIRM_LARGE_PURCH_LONG = "Vor einem großen Einkauf eine Bestätigung anfordern.",
            CONFIRM_CRITERIA_STACK_SHORT = "Mehr als ein Stapel gekauft wird",
            CONFIRM_CRITERIA_STACK_LONG = "Beim Kauf von mehr als einem Stapel eine Bestätigung anfordern.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "Die angegebene Menge überschritten wird:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Eine Bestätigung anfordern, wenn mehr Gegenstände als hier angegeben gekauft werden. Zum Deaktivieren den Regler ganz nach links schieben.",
            CONFIRM_CRITERIA_PRICE_SHORT = "Der angegebene Preis überschritten wird:",
            CONFIRM_CRITERIA_PRICE_LONG = "Eine Bestätigung anfordern, wenn der Gesamtpreis den hier angegebenen Betrag überschreitet. Zum Deaktivieren den Regler ganz nach links schieben.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Mit anderen Währungen bezahlt wird",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Beim Bezahlen mit anderen Währungen anstelle von Gold lässt sich der Wert eines Einkaufs nur schwer einschätzen. Daher kann mit dieser Einstellung bei solchen Einkäufen immer eine Bestätigung angefordert werden."
        },
        UPDATES = {
            WELCOME_TO_5 = "Willkommen bei BuyEmAll 5!\n\nDas Addon verfügt über eine integrierte Funktion, die bei großen oder teuren Einkäufen eine Bestätigung anfordert. Diese ist standardmäßig aktiviert.\n\nDu kannst anhand von vier Kriterien (Menge, Preis, Stapelgröße und Zahlung mit anderen Währungen) festlegen, wann das Addon dich warnen soll. Möchtest du jetzt die Einstellungen des Addons öffnen?",
            OPEN_SETTINGS = "Einstellungen öffnen"
        }
    }
end