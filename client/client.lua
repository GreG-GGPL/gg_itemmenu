local isMenuOpen = false

-- Rejestracja komendy otwierającej menu
RegisterCommand('itemy', function()
    TriggerServerEvent('gg_itemmenu:checkPermissions')
end, false)

-- Event zwracający informację, czy gracz ma uprawnienia do otwarcia menu
RegisterNetEvent('gg_itemmenu:openMenu', function(hasPermission)
    if not hasPermission then
        exports.ox_inventory:Notify({type = 'error', description = 'Nie masz uprawnień do tego menu.'})
        return
    end

    if isMenuOpen then 
        CloseItemMenu()
    else
        OpenItemMenu()
    end
end)

function OpenItemMenu()
    isMenuOpen = true
    
    -- Otwieramy ekwipunek ox_inventory, aby gracz widział swoje EQ po lewej stronie
    exports.ox_inventory:openInventory()
    
    -- Aktywujemy UI naszego menu po prawej stronie
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        items = Config.Items
    })
end

function CloseItemMenu()
    isMenuOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'close'
    })
    -- Zamykamy również ox_inventory dla wygody
    exports.ox_inventory:closeInventory()
end

-- NUI Callback wywoływany, gdy gracz zamknie menu (np. przez ESC)
RegisterNUICallback('closeMenu', function(data, cb)
    CloseItemMenu()
    cb('ok')
end)

-- NUI Callback wywoływany, gdy przedmiot zostanie pomyślnie przeciągnięty/upuszczony "do eq"
RegisterNUICallback('giveItem', function(data, cb)
    if data and data.name and data.amount then
        TriggerServerEvent('gg_itemmenu:spawnItem', data.name, data.amount)
    end
    cb('ok')
end)