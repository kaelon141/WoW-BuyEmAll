local _, ns = ...

if GetLocale() == "frFR" then
    ns.L = {
        MAX = "Max",
        STACK = "Pile",
        CONFIRM = "Voulez-vous vraiment acheter\n %d × %s ?",
        STACK_PURCH = "Achat par piles",
        STACK_SIZE = "Taille de pile",
        PARTIAL = "Pile partielle",
        MAX_PURCH = "Achat maximal",
        FIT = "Place disponible pour",
        AFFORD = "Vous pouvez acheter",
        AVAILABLE = "Le marchand possède",
        SETTINGS = {
            DISABLED = "Désactivé",
            CONFIRM_SETTINGS_HEADER = "Confirmation des achats importants",
            CONFIRM_CRITERIA = "Demander une confirmation lorsque :",
            CONFIRM_LARGE_PURCH_SHORT = "Confirmer les achats importants",
            CONFIRM_LARGE_PURCH_LONG = "Demander une confirmation avant d'effectuer un achat important.",
            CONFIRM_CRITERIA_STACK_SHORT = "L'achat dépasse une pile",
            CONFIRM_CRITERIA_STACK_LONG = "Demander une confirmation lors de l'achat de plus d'une pile.",
            CONFIRM_CRITERIA_AMOUNT_SHORT = "La quantité indiquée est dépassée :",
            CONFIRM_CRITERIA_AMOUNT_LONG = "Demander une confirmation lorsque le nombre d'objets achetés dépasse la quantité indiquée. Déplacez le curseur complètement à gauche pour désactiver cette option.",
            CONFIRM_CRITERIA_PRICE_SHORT = "Le prix indiqué est dépassé :",
            CONFIRM_CRITERIA_PRICE_LONG = "Demander une confirmation lorsque le prix total dépasse le montant indiqué. Déplacez le curseur complètement à gauche pour désactiver cette option.",
            CONFIRM_CRITERIA_CURRENCY_SHORT = "Le paiement utilise d'autres monnaies",
            CONFIRM_CRITERIA_CURRENCY_LONG = "Lors d'un paiement avec d'autres monnaies que l'or, il est difficile de distinguer les achats peu coûteux des achats onéreux. Cette option permet donc de toujours demander une confirmation lors de ces achats."
        },
        UPDATES = {
            WELCOME_TO_5 = "Bienvenue dans BuyEmAll 5 !\n\nL'addon dispose d'une fonctionnalité intégrée qui demande une confirmation lors des achats importants ou coûteux. Elle est activée par défaut.\n\nVous pouvez définir quand l'addon doit vous avertir selon quatre critères (quantité, prix, taille de pile et paiement avec d'autres monnaies). Souhaitez-vous ouvrir les paramètres de l'addon maintenant ?",
            OPEN_SETTINGS = "Ouvrir les paramètres"
        }
    }
end