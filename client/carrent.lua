local function loadModel(model)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(1)
    end
end

local function loadAnimDict(animDict)
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(1)
    end
end

-- NPC spawn
Citizen.CreateThread(function()
    local data = maro.vehicleNpc
    loadModel(data.pedModel)

    local ped = CreatePed(4, data.pedModel, data.pedCoords.x, data.pedCoords.y, data.pedCoords.z - 1.0, data.pedCoords.w, false, true)
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)

    exports.ox_target:addLocalEntity(ped, {
        {
            name = 'rent_car',
            icon = data.icon,
            label = data.label,
            onSelect = function()
                local success, msg = lib.callback.await('vehicleNpc:server:SpawnVehicle', 10000)
                lib.notify({
                    title = 'Prenájom auta',
                    description = msg,
                    type = 'info'
                })
            end
        }
    })

end)
