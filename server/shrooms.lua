local cooldowns = {}

lib.callback.register('shrooms:server:AfterPlInteraction', function(source, item)
    local cooldownTime = 10
    local playerId = tostring(source)
    local now = os.time()
    local lastUsed = cooldowns[playerId] or 0

    if now - lastUsed < cooldownTime then
        return false -- cooldown
    end

    cooldowns[playerId] = now

    local minAmount, maxAmount = 1, 3
    local amount = math.random(minAmount, maxAmount)

    exports.ox_inventory:AddItem(source, item, amount)
    return amount
end)
