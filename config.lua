maro = {}
--      ↑ ↑ 
--   Don't change this unless you know what you are doing!

maro.TeleportCoords = vector3(482.2745, -2623.7974, -49.0640) -- position where the player will be teleported when entering the caravan

maro.carModel = `journey` -- model of the caravan

maro.bar = false -- if true, a progress bar will be shown when entering the caravan if false, a progress circle will be shown
maro.barduration = 3000 -- miliseconds

maro.ox = {
    EnterLabel = 'Vstoupit dovnitř',
    Icon = 'fa-solid fa-car-side',
    ExitLabel = 'Opustiť karavan',
    ExitIcon = 'fa-solid fa-car-side',    
}

maro.shrooms = {
    Coords = {
    vec4(-421.4399, 2148.5278, 197.4660, 321.6498) 
    },
    radius = 20.0,
    plantModel = 'prop_plant_group_05e',
    maxPlants = 15,
    itemName = 'ergot',
    harvest_target = {
        distance = 2.0,
        label = 'Zbierať huby',
        icon = 'fa-solid fa-hand-back-fist'
    },
    harvest_progress = {
        label = 'Zbieranie huby...',
        duration = 10000,
        animDict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
        animClip = 'machinic_loop_mechandplayer'
    },
    minHarvestAmount = 1,
    maxHarvestAmount = 3
}


maro.shopData = {
    pedCoords = vec4(-437.5107, -341.4782, 42.2217, 262.0864),
    pedModel = 'g_m_m_chemwork_01',

    pedAnimDict = 'anim@mp_corona_idles@male_c@idle_a',
    pedAnim = 'idle_a',

    itemName = 'diethylamin',

    target = {
        icon = 'fa-solid fa-tags',
        label = 'Talk to Gardener',
        distance = 1.5
    },

    shopMenu = {
        title = 'Laboratory Contact',
        
        buy_chemicals = {
            title = 'Buy chemicals',
            price = 250,
            description = 'Buy chemicals for', -- Description dont need to write the price
            icon = '', -- If dont want icon leave empty
            maxAmount = 3 -- Max amount you can buy at the same time
        }
    },

    buyItemTime = 3000,
    buyProgressLabel = 'Talking...',

}

maro.vehicleNpc = {
    pedCoords = vec4(1218.6212, 1848.7296, 78.9667, 208.2370),
    pedModel = 's_m_m_security_01',
    spawnCoords = vec4(1217.0552, 1840.3177, 79.0778, 165.8252),
    vehicle = 'journey',
    price = 500000,
    label = 'Spawn Vehicle',
    icon = 'fa-solid fa-car',
}


maro.crafting = {
    animDict = 'amb@prop_human_bbq@male@idle_a',
    animClip = 'idle_b',
    label = 'Cooking...',
    zones = {
        {
            coords = vec3(486.9855, -2623.5178, -48.6641), 
            length = 2.0,
            width = 2.0,
            heading = 0.0,
            options = {
                {
                    name = 'ergot_to_acid',
                    label = 'Spracovat ergot na lysergickú kyselinu',
                    inputLabel = 'Kolik dávek chceš spracovat? (3 ergoty = 2 kyseliny)',
                    requiredItems = {
                        {name='ergot', amount=3}
                    },
                    rewardItems = {
                        {name='lysergic_acid', amount=2}
                    }
                },
                {
                    name = 'acid_to_lsd',
                    label = '...LSD',
                    inputLabel = 'Kolik LSD chceš vyrobit? (2 Lysergické kyseliny + 1 Diethylamin = 1 LSD)',
                    requiredItems = {
                        {name='lysergic_acid', amount=2},
                        {name='diethylamin', amount=1}
                    },
                    rewardItems = {
                        {name='lsd', amount=3}
                    }
                }
            }
        }
    }
}

