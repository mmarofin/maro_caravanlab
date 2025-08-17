local spawnedPlants = 0
local Plants = {}
local data = maro.shrooms
local busyPlants = {}
--         ↑ ↑ ↑ ↑ ↑ ↑ ↑
--   Don't change anything above this line unless you know what you're doing!


local function loadModel(model)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(1)
    end
end

local function GetSafeGroundZ(x, y)
    local z = 230.0
    local foundZ = false
    local groundZ = 0.0
    local tries = 0

    while not foundZ and tries < 20 do
        local success, zCoord = GetGroundZFor_3dCoord(x, y, z, 0)
        if success then
            groundZ = zCoord
            foundZ = true
        else
            Wait(50)
            tries = tries + 1
        end
    end

    return groundZ
end

local function GeneratePlantCoords()
    local changeX = math.random(-data.radius, data.radius)
    local changeY = math.random(-data.radius, data.radius)
    local x = data.Coords[1].x + changeX
    local y = data.Coords[1].y + changeY
    local z = GetSafeGroundZ(x, y)
    return vec3(x, y, z)
end

    
local function SpawnPlant()
    if spawnedPlants >= data.maxPlants then return end

    local coords = GeneratePlantCoords()
    loadModel(data.plantModel)

    local plantObj = CreateObject(data.plantModel, coords.x, coords.y, coords.z - 1, false, false, false)
    PlaceObjectOnGroundProperly(plantObj) -- posadí presne na zem

    spawnedPlants = spawnedPlants + 1
    table.insert(Plants, { object = plantObj, coords = coords })

    -- nastavenie ox_target
    exports.ox_target:addLocalEntity(plantObj, {
        {
            distance = data.harvest_target.distance,
            name = 'harvest_plant',
            label = data.harvest_target.label,
            icon = data.harvest_target.icon,


onSelect = function()
    if busyPlants[plantObj] then return end
    busyPlants[plantObj] = true -- zablokovať ďalšie kliky

    if lib.progressCircle({
        label = data.harvest_progress.label,
        duration = data.harvest_progress.duration,
        position = 'bottom',
        useWhileDead = false,
        canCancel = false,
        disable = { move = true, combat = true, car = true },
        anim = {
            dict = data.harvest_progress.animDict,
            clip = data.harvest_progress.animClip
        }
    }) then
        local harvested = lib.callback.await('shrooms:server:AfterPlInteraction', 10000, data.itemName)

        if harvested and harvested > 0 then
            exports.ox_lib:notify({
                title = 'Zber',
                description = 'Získal si '..harvested..'x',
                type = 'success'
            })
        end

        if DoesEntityExist(plantObj) then
            DeleteObject(plantObj)
        end
        exports.ox_target:removeLocalEntity(plantObj)
        busyPlants[plantObj] = nil -- odblokovať
    else
        busyPlants[plantObj] = nil -- odblokovať, ak cancel
    end
end


        }
    })
end

-- spawnovanie rastlín
CreateThread(function()
    while true do
        Wait(1000)
        if spawnedPlants < data.maxPlants then
            SpawnPlant()
        end
    end
end)
