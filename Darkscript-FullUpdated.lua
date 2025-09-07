--// Dark Spawner - Full Script (UI + Wrapper + Usage)
local Spawner = loadstring(game:HttpGet("https://gitlab.com/darkdark/dark/-/raw/main/Spawner.lua"))()

--// Wrapper para mas madaling gamitin
local DarkSpawner = {}

-- Getters
function DarkSpawner:GetPets()
    local pets = Spawner.GetPets()
    print("[DarkSpawner] Supported Pets:", table.concat(pets, ", "))
    return pets
end

function DarkSpawner:GetSeeds()
    local seeds = Spawner.GetSeeds()
    print("[DarkSpawner] Supported Seeds:", table.concat(seeds, ", "))
    return seeds
end

function DarkSpawner:GetEggs()
    local eggs = Spawner.GetEggs()
    print("[DarkSpawner] Supported Eggs:", table.concat(eggs, ", "))
    return eggs
end

-- Spawners
function DarkSpawner:SpawnPet(petName, weight, age)
    if not petName or petName == "" then
        warn("[DarkSpawner] Invalid Pet Name!")
        return
    end
    weight = weight or 1
    age = age or 1
    print(string.format("[DarkSpawner] Spawning Pet: %s | Weight: %d | Age: %d", petName, weight, age))
    Spawner.SpawnPet(petName, weight, age)
end

function DarkSpawner:SpawnSeed(seedName)
    if not seedName or seedName == "" then
        warn("[DarkSpawner] Invalid Seed Name!")
        return
    end
    print("[DarkSpawner] Spawning Seed:", seedName)
    Spawner.SpawnSeed(seedName)
end

function DarkSpawner:SpawnEgg(eggName)
    if not eggName or eggName == "" then
        warn("[DarkSpawner] Invalid Egg Name!")
        return
    end
    print("[DarkSpawner] Spawning Egg:", eggName)
    Spawner.SpawnEgg(eggName)
end

function DarkSpawner:Spin(seedName)
    if not seedName or seedName == "" then
        warn("[DarkSpawner] Invalid Spin Seed!")
        return
    end
    print("[DarkSpawner] Spinning:", seedName)
    Spawner.Spin(seedName)
end

-- Default Loader
function DarkSpawner:LoadUI()
    print("[DarkSpawner] Loading Default UI...")
    Spawner.Load()
end

--// === Example Usage ===
DarkSpawner:LoadUI() -- Load the default UI
DarkSpawner:SpawnPet("Raccoon", 3, 5) -- Spawn Raccoon (Weight:3, Age:5)
DarkSpawner:SpawnSeed("Candy Blossom") -- Spawn Seed
DarkSpawner:SpawnEgg("Night Egg") -- Spawn Egg
DarkSpawner:Spin("Sunflower") -- Spin Seed

return DarkSpawner
