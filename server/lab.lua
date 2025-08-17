local function HasItems(source, items)
    for _, v in ipairs(items) do
        local item = exports.ox_inventory:GetItem(source, v.name, false)
        if not item or item.count < v.amount then
            return false
        end
    end
    return true
end

local function RemoveItems(source, items)
    for _, v in ipairs(items) do
        exports.ox_inventory:RemoveItem(source, v.name, v.amount)
    end
end

local function GiveItems(source, items)
    for _, v in ipairs(items) do
        exports.ox_inventory:AddItem(source, v.name, v.amount)
    end
end

lib.callback.register('shop:server:CraftItem', function(source, recipeName, amount)
    local zone = maro.crafting.zones[1] -- máme len jednu zónu teraz
    local recipe
    for _, r in ipairs(zone.options) do
        if r.name == recipeName then
            recipe = r
            break
        end
    end

    if not recipe then
        return false, 'Neplatný recept!'
    end

    local totalRequired = {}
    for _, item in ipairs(recipe.requiredItems) do
        totalRequired[#totalRequired+1] = {name=item.name, amount=item.amount * amount}
    end

    if not HasItems(source, totalRequired) then
        return false, 'Nemáš dostatok surovín!'
    end

    -- odstrániť potrebné suroviny
    RemoveItems(source, totalRequired)

    -- dať reward items
    local totalReward = {}
    for _, item in ipairs(recipe.rewardItems) do
        totalReward[#totalReward+1] = {name=item.name, amount=item.amount * amount}
    end
    GiveItems(source, totalReward)

    return true, 'Úspešne vyrobené!'
end)
