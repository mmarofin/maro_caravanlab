Citizen.CreateThread(function()
    for _, zone in pairs(maro.crafting.zones) do
        exports.ox_target:addBoxZone({
            coords = zone.coords,
            size = vec3(zone.length, zone.width, 1.0),
            name = "crafting_zone_" .. _,
            heading = zone.heading,
            debugPoly = false,
            options = {
                {
                    name = "craft",
                    icon = "fa-solid fa-flask",
                    label = "Otvoriť crafting menu",
                    onSelect = function()
                        local choices = zone.options
                        local menuOptions = {}

                        for i, recipe in ipairs(choices) do
                            menuOptions[i] = {
                                title = recipe.label,
                                description = recipe.description,
                                onSelect = function()
                                    local input = lib.inputDialog('Craft', {recipe.inputLabel})
                                    if not input or input[1] == '' then return end
                                    local amount = tonumber(input[1])
                                    if not amount or amount < 1 then
                                        lib.notify({title='Crafting', description='Zadaj platné množstvo!', type='error'})
                                        return
                                    end

                                    local cooldownTime = 5 
                                    local success = lib.progressBar({
                                        label = maro.crafting.label,
                                        duration = cooldownTime * 1000,
                                        position = 'bottom',
                                        useWhileDead = false,
                                        canCancel = false,
                                        disable = {
                                            car = true,
                                            move = true,
                                            combat = true
                                        },
                                        anim = {
                                            dict = maro.crafting.animDict,
                                            clip = maro.crafting.animClip,
                                        }
                                    })

                                    if success then
                                        
                                        local cbSuccess, msg = lib.callback.await('shop:server:CraftItem', 10000, recipe.name, amount)
                                        if cbSuccess then
                                            lib.notify({title='Crafting', description=msg, type='success'})
                                        else
                                            lib.notify({title='Crafting', description=msg, type='error'})
                                        end
                                    end
                                end
                            }
                        end

                        lib.registerContext({
                            id = 'crafting_menu',
                            title = 'Crafting Menu',
                            options = menuOptions
                        })
                        lib.showContext('crafting_menu')
                    end
                }
            }
        })
    end
end)
