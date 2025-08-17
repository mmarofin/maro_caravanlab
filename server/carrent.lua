local rentedVehicles = {} -- ukladáme hráč -> vehicle

lib.callback.register('vehicleNpc:server:SpawnVehicle', function(source)
    local ped = GetPlayerPed(source)
    local playerId = tostring(source)

    -- skontroluj či už má spawnuté vozidlo
    if rentedVehicles[playerId] and DoesEntityExist(rentedVehicles[playerId]) then
        return false, 'Už máš prenajaté vozidlo!'
    end

    -- cena prenájmu
    local price = maro.vehicleNpc.price
    local money = exports.ox_inventory:GetItem(source, 'money', false)
    if not money or money.count < price then
        return false, 'Nemáš dosť peňazí!'
    end

    -- zober peniaze
    exports.ox_inventory:RemoveItem(source, 'money', price)

    local coords = maro.vehicleNpc.spawnCoords
    local vehicleModel = maro.vehicleNpc.vehicle
    local model = joaat(vehicleModel)

    -- spawn vozidla
    local veh = CreateVehicle(model, coords.x, coords.y, coords.z, coords.w, true, true)
    if not DoesEntityExist(veh) then
        return false, 'Auto sa nepodarilo spawnúť!'
    end

    TaskWarpPedIntoVehicle(ped, veh, -1)
    SetEntityAsMissionEntity(veh, true, true)
    SetVehicleNumberPlateText(veh, "RENT"..math.random(100,999))

    rentedVehicles[playerId] = veh -- uložíme referenciu

    return true, 'Prenajal si si auto za $'..price
end)

-- cleanup ak hráč odíde
AddEventHandler('playerDropped', function(reason)
    local playerId = tostring(source)
    if rentedVehicles[playerId] and DoesEntityExist(rentedVehicles[playerId]) then
        DeleteEntity(rentedVehicles[playerId])
        rentedVehicles[playerId] = nil
    end
end)
