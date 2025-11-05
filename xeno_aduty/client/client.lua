ESX = exports["es_extended"]:getSharedObject()

local inAduty = false

RegisterNetEvent('aduty:toggle')
AddEventHandler('aduty:toggle', function(state)
    inAduty = state

    if inAduty then
        -- Godmode an
        SetEntityInvincible(PlayerPedId(), true)
        SetPlayerInvincible(PlayerId(), true)

        -- Admin Tag
        NetworkSetFriendlyFireOption(false)
        TriggerEvent('aduty:tag', true)

        ESX.ShowNotification("~r~Du bist nun in Aduty!")
    else
        -- Godmode aus
        SetEntityInvincible(PlayerPedId(), false)
        SetPlayerInvincible(PlayerId(), false)

        TriggerEvent('aduty:tag', false)

        ESX.ShowNotification("~g~Du bist nun nicht mehr in Aduty!")
    end
end)

-- Admin Tag über dem Kopf
RegisterNetEvent('aduty:tag')
AddEventHandler('aduty:tag', function(enable)
    local ped = PlayerPedId()
    if enable then
        SetPedComponentVariation(ped, 0, 0, 0, 2)
        SetHeadOverlay(ped, 0, 0, 0.0)
        SetMpGamerTagVisibility(CreateFakeMpGamerTag(PlayerPedId(), "ADMIN", false), 2, true)
    end
end)
