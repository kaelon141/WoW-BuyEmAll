local _, ns = ...

if GetLocale() == "esMX" then
    ns.L = {
        MAX = "Máx.",
        STACK = "Pila",
        CONFIRM = "¿Seguro que quieres comprar\n %d × %s?",
        STACK_PURCH = "Compra por pilas",
        STACK_SIZE = "Tamaño de pila",
        PARTIAL = "Pila parcial",
        MAX_PURCH = "Compra máxima",
        FIT = "Tienes espacio para",
        AFFORD = "Puedes pagar",
        AVAILABLE = "El vendedor tiene",
        SETTINGS = {
            DISABLED = "Desactivado",
            CONFIRM_SETTINGS_HEADER = "Confirmación de compras grandes",
            CONFIRM_CRITERIA = "Solicitar confirmación cuando:",
            CONFIRM_LARGE_PURCH_SHORT = "Confirmar compras grandes",
            CONFIRM_LARGE_PURCH_LONG = "Solicitar confirmación antes de realizar una compra grande.",
            CONFIRM_CRITERIA_STACK_SHORT = "Se compre más de una pila",
            CONFIRM_CRITERIA_STACK_LONG = "Solicitar confirmación al comprar más de una pila.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "Se supere la cantidad indicada:",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Solicitar confirmación al comprar más objetos de los indicados en esta opción. Mueve el control hasta el extremo izquierdo para desactivarla.",
            CONFIRM_CRITERIA_PRICE_SHORT = "Se supere el precio indicado:",
            CONFIRM_CRITERIA_PRICE_LONG = "Solicitar confirmación cuando el precio total supere la cantidad indicada en esta opción. Mueve el control hasta el extremo izquierdo para desactivarla.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Se pague con otras monedas",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Al pagar con otras monedas en lugar de oro, es difícil distinguir entre compras económicas y costosas. Por eso, esta opción permite solicitar confirmación siempre que se pague con otras monedas."
        },
        UPDATES = {
            WELCOME_TO_5 = "¡Te damos la bienvenida a BuyEmAll 5!\n\nEl addon incluye una función que solicita confirmación al realizar compras grandes o costosas. Esta función está activada de forma predeterminada.\n\nPuedes configurar cuándo debe avisarte el addon según cuatro criterios (cantidad, precio, tamaño de pila y pago con otras monedas). ¿Quieres abrir ahora la configuración del addon?",
            OPEN_SETTINGS = "Abrir configuración"
        }
    }
end