-- DANGEROUS ROADS
-- Map Management System

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local GameConfig = require(
    ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameConfig")
)

local MapManager = {}

local MAP_STORAGE_NAME = "Maps"
local ACTIVE_MAP_NAME = "ActiveMap"

-- Get map storage
local function getMapStorage()

    return ServerStorage:FindFirstChild(MAP_STORAGE_NAME)

end

-- Get available maps
function MapManager:GetAvailableMaps()

    local availableMaps = {}

    for _, map in ipairs(GameConfig.Maps) do

        if map.Enabled then
            table.insert(availableMaps, map)
        end

    end

    return availableMaps

end

-- Unload current map
function MapManager:UnloadMap()

    local activeMap = Workspace:FindFirstChild(ACTIVE_MAP_NAME)

    if activeMap then

        activeMap:Destroy()

        print("Previous map unloaded.")

    end

end

-- Load selected map
function MapManager:LoadMap(mapId)

    local mapStorage = getMapStorage()

    if not mapStorage then

        warn("Map storage folder not found!")
        return false

    end

    local mapTemplate = mapStorage:FindFirstChild(mapId)

    if not mapTemplate then

        warn("Map not found:", mapId)
        return false

    end

    self:UnloadMap()

    local activeMap = mapTemplate:Clone()

    activeMap.Name = ACTIVE_MAP_NAME
    activeMap.Parent = Workspace

    print("Map loaded successfully:", mapId)

    return true

end

return MapManager