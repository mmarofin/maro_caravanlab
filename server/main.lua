RegisterNetEvent('mybucket:setBucket', function(netId)
    local src = source
    local playerBucket = src -- každý hráč dostane unikátny bucket

    SetPlayerRoutingBucket(src, playerBucket)
    print(('Hráč %s bol presunutý do bucketu %s'):format(src, playerBucket))

    -- pošleme clientovi netId vozidla, aby sa teleportoval k nemu
    TriggerClientEvent('mybucket:enterBucket', src, netId)
end)

RegisterNetEvent('mybucket:resetBucket', function(netId)
    local src = source
    local playerBucket = src -- každý hráč dostane unikátny bucket

    SetPlayerRoutingBucket(src, 0)
    local cBucket = GetPlayerRoutingBucket(src)
    TriggerClientEvent('mybucket:enterBucket', src, netId)
    print(cBucket)
end)