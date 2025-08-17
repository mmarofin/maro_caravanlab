# maro_caravanlab

⚠️ **Warning:** This script is currently in a **very early development stage (work in progress)**.  
It is not fully stable and may contain bugs. Use at your own risk and for inspiration only.

## Features
- 🌱 **Mushroom Gathering** – players can collect ergot.
- 🧪 **Crafting** – produce LSD from ergot and chemicals.
- 🛒 **Shop** – NPC sells chemicals and components needed for crafting.
- 🚐 **Caravan Rental** – NPC rents a caravan for a fee; players can have only **one spawned vehicle at a time**.
- 🔄 **Cooldowns** – anti-abuse mechanics (time restrictions, distance checks).
- 📦 **Configurable** – all positions, prices, items, and models can be set in `config.lua`.

## Dependencies
- [ox_lib](https://overextended.dev/ox_lib)  
- [ox_inventory](https://overextended.dev/ox_inventory)

## Config  
🐱‍👤 Everything can be configured in **config.lua**:  

```lua
maro.vehicleNpc = {
    pedCoords = vec4(1218.6212, 1848.7296, 78.9667, 208.2370),
    pedModel = 's_m_m_security_01',
    spawnCoords = vec4(1217.0552, 1840.3177, 79.0778, 165.8252),
    vehicle = 'journey',
    price = 500,
    label = 'Spawn Vehicle',
}
