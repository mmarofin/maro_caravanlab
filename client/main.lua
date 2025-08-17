local teleportCoords = maro.TeleportCoords -- sem portne hráča
local oxData = maro.ox

local currentVehicleCoords = nil
local journeyVehicle = nil
local maxDistance = 50.0 -- maximálna vzdialenosť od auta
local teleportCoords = maro.TeleportCoords -- kam teleportovať hráča, ak je ďaleko

-- nastav vozidlo pri vstupe
RegisterNetEvent('mybucket:setJourneyVehicle', function(netId)
    journeyVehicle = NetworkGetEntityFromNetworkId(netId)
end)

-- kontrola vzdialenosti každú sekundu
CreateThread(function()
    while true do
        Wait(1000) -- kontrola každú sekundu

        if journeyVehicle and DoesEntityExist(journeyVehicle) then
            local playerPed = PlayerPedId()
            local playerPos = GetEntityCoords(playerPed)
            local vehPos = GetEntityCoords(journeyVehicle)

            local dist = #(playerPos - vehPos) -- vektorová vzdialenosť

            if dist > maxDistance then
                -- teleport hráča späť
                SetEntityCoords(playerPed, teleportCoords.x, teleportCoords.y, teleportCoords.z)
                -- voliteľne notifikácia
                exports['ox_lib']:notify('Príliš si sa vzdialil od vozidla, teleportujeme ťa späť!')
            end
        end
    end
end)

exports.ox_target:addModel(maro.carModel, {
    {
        name = 'enter_bucket',
        icon = maro.ox.Icon,
        label = maro.ox.EnterLabel,
        onSelect = function(data)
            local vehicle = data.entity
            if DoesEntityExist(vehicle) then
                currentVehicleCoords = GetEntityCoords(vehicle)
                print(('Coords vozidla: x=%.2f y=%.2f z=%.2f'):format(currentVehicleCoords.x, currentVehicleCoords.y, currentVehicleCoords.z))
            end

            local playerPed = PlayerPedId()
            local netId = NetworkGetNetworkIdFromEntity(vehicle)

            if maro.bar == true then
                exports.ox_lib:progressBar({
                    duration = maro.barduration or 3000,
                    label = 'Vstupuješ do karavanu...',
                    useWhileDead = false,
                    canCancel = false,
                    disable = { move = true, combat = true, car = true }
                }, function(cancelled)
                    if not cancelled then
                        TriggerServerEvent('mybucket:setBucket', netId)
                    else
                        exports.ox_lib:notify('Vstup zrušen')
                    end
                end)
            else
                exports.ox_lib:progressCircle({
                    duration = maro.barduration or 3000,
                    label = 'Vstupuješ do karavanu...',
                    useWhileDead = false,
                    canCancel = false,
                    disable = { move = true, combat = true, car = true }
                }, function(cancelled)
                    if not cancelled then
                        TriggerServerEvent('mybucket:setBucket', netId)
                    else
                        exports.ox_lib:notify('Vstup zrušen')
                    end
                end)

                TriggerServerEvent('mybucket:setBucket')

                SetEntityCoords(playerPed, teleportCoords.x, teleportCoords.y, teleportCoords.z)

            end
        end
    }
})

exports.ox_target:addBoxZone({
    coords = vector3(teleportCoords.x, teleportCoords.y, teleportCoords.z),
    length = 0.5,
    width = 0.5,
    height = 0.5,
    rotation = 0.0,
    debug = false,
    options = {
        {
            name = 'reset_bucket',
            icon = maro.ox.ExitIcon,
            label = maro.ox.ExitLabel,
            onSelect = function()
                if currentVehicleCoords then
                    print('Resetovanie bucketu...')
                    TriggerServerEvent('mybucket:resetBucket')
                    SetEntityCoords(PlayerPedId(), currentVehicleCoords.x, currentVehicleCoords.y, currentVehicleCoords.z)
                else
                    exports.ox_lib:notify({ title = 'Nepodarilo sa získať coords vozidla!'})
                end
            end
        }
    }
})


CreateThread(function()
    local model = maro.carModel

    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    SetVehicleModelIsSuppressed(model, true)
end)
