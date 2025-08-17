local cooldowns = {}
local items = {
    diethylamin = maro.shopData.shopMenu.buy_chemicals

}



local function DistCheck(playerID, coords, check)
    local ped = GetPlayerPed(playerID)
    if not DoesEntityExist(ped) then return false end

    local playerCoords = GetEntityCoords(ped)
    local dist = #(playerCoords.xyz - coords)

    return dist <= check
end


lib.callback.register('shop:server:AfterInteraction', function(source, item, amount)
    local cooldownTime = 5
    local playerId = tostring(source)
    local coords = maro.shopData.pedCoords.xyz

    local now = os.time()
    local lastUsed = cooldowns[playerId] or 0

    if now - lastUsed < cooldownTime then
        --Notify too fast
        return false
    end

    if not DistCheck(source, coords, 5.0) then
        --Cheatr
        return false
    end

    if not items[item] then
        --Cheatr
        return false
    end

    local itemDir = items[item]

    if tonumber(amount) <= 0 or tonumber(amount) > itemDir.maxAmount then
        --Cheatr
        return false
    end

    cooldowns[playerId] = now
    
    local totalCost = itemDir.price * amount
    local money = exports.ox_inventory:GetItem(source, 'money', false)

    if not money or money.count < totalCost then
        -- Notify
        return false
    end


    exports.ox_inventory:RemoveItem(source, 'money', totalCost)

    exports.ox_inventory:AddItem(source, item, amount)
    return true


end)