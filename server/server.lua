-- Weryfikacja uprawnień (Przykładowa implementacja dla ESX. Zmień pod swój framework jeśli używasz QBCore/ND)
RegisterNetEvent('gg_itemmenu:checkPermissions', function()
    local src = source
    
    -- Przykład dla ESX:
    local xPlayer = exports.es_extended:getSharedObject().GetPlayerFromId(src)
    if xPlayer then
        local playerGroup = xPlayer.getGroup()
        if playerGroup == Config.RequiredPermission or playerGroup == 'superadmin' then
            TriggerClientEvent('gg_itemmenu:openMenu', src, true)
            return
        end
    end
    
    -- Jeśli nie używasz ESX, możesz użyć wbudowanych ACE permissions:
    -- if IsPlayerAceAllowed(src, "command.itemy") then
    --     TriggerClientEvent('gg_itemmenu:openMenu', src, true)
    --     return
    -- end

    TriggerClientEvent('gg_itemmenu:openMenu', src, false)
end)

-- Bezpieczne dodawanie przedmiotu po stronie serwera
RegisterNetEvent('gg_itemmenu:spawnItem', function(itemName, amount)
    local src = source
    
    -- Ponowna weryfikacja na serwerze, aby zapobiec exploitom (triggerom z executorów)
    local xPlayer = exports.es_extended:getSharedObject().GetPlayerFromId(src)
    if xPlayer then
        local playerGroup = xPlayer.getGroup()
        if playerGroup == Config.RequiredPermission or playerGroup == 'superadmin' then
            
            -- Wykorzystanie ox_inventory do dodania przedmiotu
            local canCarry = exports.ox_inventory:CanCarryItem(src, itemName, amount)
            
            if canCarry then
                exports.ox_inventory:AddItem(src, itemName, amount)
                TriggerClientEvent('ox_inventory:notify', src, {type = 'success', description = 'Dodano ' .. amount .. 'x ' .. itemName})
            else
                TriggerClientEvent('ox_inventory:notify', src, {type = 'error', description = 'Nie masz miejsca w ekwipunku.'})
            end
            
        else
            print(string.format("[OSTRZEŻENIE] Gracz %s próbował zespawnować przedmiot bez uprawnień!", GetPlayerName(src)))
        end
    end
end)