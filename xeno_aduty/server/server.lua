ESX = exports["es_extended"]:getSharedObject()

local adutyPlayers = {}

RegisterCommand('aduty', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local group = xPlayer.getGroup()

    if Config.AllowedGroups[group] then
        adutyPlayers[source] = not adutyPlayers[source]
        TriggerClientEvent('aduty:toggle', source, adutyPlayers[source])

        if adutyPlayers[source] then
            TriggerClientEvent('chat:addMessage', -1, {
                args = { Config.ChatPrefix .. xPlayer.getName() .. " ist nun im Dienst." }
            })
        else
            TriggerClientEvent('chat:addMessage', -1, {
                args = { Config.ChatPrefix .. xPlayer.getName() .. " ist nun außer Dienst." }
            })
        end
    else
        TriggerClientEvent("esx:showNotification", source, "~r~Keine Berechtigung!")
    end
end)
