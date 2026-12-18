-- DANGEROUS ROADS
-- Main Server Script

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Shared Configuration
local GameConfig = require(
    ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameConfig")
)

-- Server Modules
local Modules = script.Parent:WaitForChild("Modules")

local MapManager = require(
    Modules:WaitForChild("MapManager")
)

local StarterMap = require(
    Modules:WaitForChild("StarterMap")
)

local VehicleManager = require(
    Modules:WaitForChild("VehicleManager")
)

-- Game Initialization
print("================================")
print(GameConfig.GameName)
print("Version:", GameConfig.Version)

print("Game configuration loaded!")

-- Map Information
local availableMaps = MapManager:GetAvailableMaps()

print("Available maps:", #availableMaps)

for _, map in ipairs(availableMaps) do
    print("Map:", map.Name, "| Difficulty:", map.Difficulty)
end

-- Generate Starter Road
StarterMap:Generate()

-- Load Starter Road
local mapLoaded = MapManager:LoadMap("StarterRoad")

if not mapLoaded then
    warn("Failed to load Starter Road!")
    return
end

print("Starter Road is ready!")

-- Spawn Starter Vehicle
local carSpawn = CFrame.new(0, 2, 10)

local car, chassis = VehicleManager:CreateStarterCar(carSpawn)

if car and chassis then
    print("Starter vehicle initialized successfully!")
else
    warn("Starter vehicle initialization failed!")
end

print("================================")
print("DANGEROUS ROADS INITIALIZATION COMPLETE")
print("================================")