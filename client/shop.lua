

local function loadModel(model)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(1)
        RequestModel(model)
    end
end

local function loadAnimDict(animDict)
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(1)
        RequestAnimDict(animDict)
    end
end



local function LoadGardenShop()
    local data = maro.shopData

    loadModel(data.pedModel)
    local ped = CreatePed(1, data.pedModel, data.pedCoords.x, data.pedCoords.y, data.pedCoords.z - 1, data.pedCoords.w, false, false)
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)

    loadAnimDict(data.pedAnimDict)
    TaskPlayAnim(ped, data.pedAnimDict, data.pedAnim, 2.0, 2.0, -1, 51, 0, false, false, false)

      lib.registerContext({
        id = 'gardener_shop_menu',
        title = data.shopMenu.title,
        options = {
            {
                title = data.shopMenu.buy_chemicals.title,
                description = data.shopMenu.buy_chemicals.description .. " $" .. data.shopMenu.buy_chemicals.price,
                icon = data.shopMenu.buy_chemicals.icon,
                onSelect = function()
                    local inputString = 'Amount (1-' .. data.shopMenu.buy_chemicals.maxAmount .. ')'
                    local input = lib.inputDialog('Basic dialog', {inputString})

                    if input[1] == '' then
                        Notify('Chemik', 'You need to enter the amount', 2500, 'error', true)
                        return
                    end

                    if tonumber(input[1]) == nil then
                        Notify('Chemik', 'Musíš zadát počet', 2500, 'error', true)
                        return
                    end

                    if tonumber(input[1]) >= 1 and tonumber(input[1]) <= data.shopMenu.buy_chemicals.maxAmount then
                        if lib.progressCircle({
                            label = data.buyProgressLabel,
                            duration = data.buyItemTime,
                            position = 'bottom',
                            useWhileDead = false,
                            canCancel = false,
                            disable = {
                                car = true,
                                move = true,
                                combat = true
                            },
                            anim = {
                                dict = 'misscarsteal4@actor',
                                clip = 'actor_berating_loop'
                            }
                        }) then
                            local boughtItem = lib.callback.await('shop:server:AfterInteraction', 10000, 'diethylamin', input[1])
                            print(boughtItem)
                        end

                    else
                        lib.notify({
                            title = 'Chemik',
                            description = 'Musíš zadát počet',
                            type = 'error'
                        })

                        return
                    end
                   
                end
            }
        }
    })

    exports.ox_target:addLocalEntity(ped, {
        {
            distance = data.target.distance,
            name = 'talk_with_gardener',
            label = data.target.label,
            icon = data.target.icon,
            onSelect = function ()
                lib.showContext('gardener_shop_menu')
            end
        }
    })
end

Citizen.CreateThread(function()
    LoadGardenShop()
    
end)