local _, ns = ...

if GetLocale() == "esES" then
    ns.L = {
        MAX = "Máx.",
        STACK = "Pila",
        CONFIRM = "¿Seguro que quieres comprar\n %d × %s?",
        STACK_PURCH = "Compra por pilas",
        STACK_SIZE = "Tamaño de pila",
        PARTIAL = "Pila parcial",
        MAX_PURCH = "Compra máxima",
        FIT = "Tienes espacio para",
        AFFORD = "Puedes permitirte",
        AVAILABLE = "El vendedor tiene",
        SETTINGS = {
            DISABLED = "Desactivado",
            CONFIRM_SETTINGS_HEADER = "Confirmación de compras grandes",
            CONFIRM_CRITERIA = "Pedir confirmación cuando:",
            CONFIRM_LARGE_PURCH_SHORT = "Confirmar compras grandes",
            CONFIRM_LARGE_PURCH_LONG = "Pedir confirmación antes de realizar una compra grande.",
            CONFIRM_CRITERIA_STACK_SHORT = "Se compre más de una pila",
            CONFIRM_CRITERIA_STACK_LONG = "Pedir confirmación al comprar más de una pila.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "Se supere la cantidad indicada:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Pedir confirmación al comprar más objetos de los indicados en este ajuste. Desliza el control hacia la izquierda del todo para desactivarlo.",
            CONFIRM_CRITERIA_PRICE_SHORT = "Se supere el precio indicado:",
            CONFIRM_CRITERIA_PRICE_LONG = "Pedir confirmación cuando el precio total supere el importe indicado en este ajuste. Desliza el control hacia la izquierda del todo para desactivarlo.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Se pague con otras monedas",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Al pagar con otras monedas en lugar de oro, resulta difícil distinguir entre compras baratas y caras. Por ello, este ajuste permite pedir confirmación siempre que se pague con otras monedas."
        },
        UPDATES = {
            WELCOME_TO_5 = "¡Te damos la bienvenida a BuyEmAll 5!\n\nEl addon incluye una función que pide confirmación al realizar compras grandes o caras. Esta función está activada por defecto.\n\nPuedes configurar cuándo debe avisarte el addon según cuatro criterios (cantidad, precio, tamaño de pila y pago con otras monedas). ¿Quieres abrir ahora los ajustes del addon?",
            OPEN_SETTINGS = "Abrir ajustes"
        }
    }
end