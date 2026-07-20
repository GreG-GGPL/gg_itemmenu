Config = {}

-- Grupa lub uprawnienie wymagane do otwarcia menu (zależnie od Twojego frameworka, np. ESX/QB)
Config.RequiredPermission = 'admin' 

-- Lista przedmiotów widocznych w menu po prawej stronie.
-- Nazwy ('name') muszą odpowiadać przedmiotom zdefiniowanym w ox_inventory/data/items.lua
Config.Items = {
    { name = 'water', label = 'Woda', amount = 1 },
    { name = 'bread', label = 'Chleb', amount = 1 },
    { name = 'bandage', label = 'Bandaż', amount = 1 },
    { name = 'medkit', label = 'Apteczka', amount = 1 },
    { name = 'phone', label = 'Telefon', amount = 1 },
    { name = 'weapon_pistol', label = 'Pistolet', amount = 1 },
    { name = 'ammo-9mm', label = 'Aunicja 9mm', amount = 50 },
}