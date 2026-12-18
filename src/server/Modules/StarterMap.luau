-- DANGEROUS ROADS
-- Starter Road Generator
-- Version 0.2.0

local ServerStorage = game:GetService("ServerStorage")

local StarterMap = {}

local function createPart(parent, name, size, cframe, color, material, anchored, canCollide)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.CFrame = cframe
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    part.Anchored = anchored ~= false
    part.CanCollide = canCollide ~= false
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    return part
end

local function createCheckpoint(map, number, zPosition)
    local checkpoint = Instance.new("Model")
    checkpoint.Name = "Checkpoint_" .. number
    checkpoint.Parent = map

    local gateColor = Color3.fromRGB(0, 220, 255)

    createPart(checkpoint, "LeftPost", Vector3.new(2, 12, 2), CFrame.new(-15, 7, zPosition), gateColor, Enum.Material.Neon)
    createPart(checkpoint, "RightPost", Vector3.new(2, 12, 2), CFrame.new(15, 7, zPosition), gateColor, Enum.Material.Neon)
    createPart(checkpoint, "TopBar", Vector3.new(32, 2, 2), CFrame.new(0, 13, zPosition), gateColor, Enum.Material.Neon)

    checkpoint:SetAttribute("CheckpointNumber", number)

    return checkpoint
end

function StarterMap:Generate()
    local mapsFolder = ServerStorage:FindFirstChild("Maps")

    if not mapsFolder then
        mapsFolder = Instance.new("Folder")
        mapsFolder.Name = "Maps"
        mapsFolder.Parent = ServerStorage
    end

    local oldMap = mapsFolder:FindFirstChild("StarterRoad")

    if oldMap then
        oldMap:Destroy()
    end

    local map = Instance.new("Model")
    map.Name = "StarterRoad"

    -- STARTING AREA

    local startArea = Instance.new("Folder")
    startArea.Name = "StartingArea"
    startArea.Parent = map

    createPart(startArea, "StartingPlatform", Vector3.new(60, 2, 50), CFrame.new(0, 0, 0), Color3.fromRGB(55, 150, 75))

    createPart(startArea, "StartMarker", Vector3.new(36, 0.3, 3), CFrame.new(0, 1.15, -18), Color3.fromRGB(0, 255, 100), Enum.Material.Neon, true, false)

    -- MAIN ROAD

    local roadFolder = Instance.new("Folder")
    roadFolder.Name = "Road"
    roadFolder.Parent = map

    createPart(roadFolder, "MainRoad", Vector3.new(36, 2, 350), CFrame.new(0, 0, -200), Color3.fromRGB(45, 45, 45), Enum.Material.Asphalt)

    for i = 1, 17 do
        local zPosition = -35 - (i * 19)

        createPart(roadFolder, "LaneMarking_" .. i, Vector3.new(0.5, 0.15, 9), CFrame.new(0, 1.08, zPosition), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, true, false)
    end

    createPart(roadFolder, "LeftBarrier", Vector3.new(2, 5, 350), CFrame.new(-19, 2.5, -200), Color3.fromRGB(200, 45, 45), Enum.Material.Metal)

    createPart(roadFolder, "RightBarrier", Vector3.new(2, 5, 350), CFrame.new(19, 2.5, -200), Color3.fromRGB(200, 45, 45), Enum.Material.Metal)

    -- OBSTACLES

    local obstaclesFolder = Instance.new("Folder")
    obstaclesFolder.Name = "Obstacles"
    obstaclesFolder.Parent = map

    local obstaclePositions = {
        Vector3.new(0, 2.5, -85),
        Vector3.new(-9, 2.5, -155),
        Vector3.new(9, 2.5, -225),
        Vector3.new(0, 2.5, -295),
    }

    for i, position in ipairs(obstaclePositions) do
        local obstacle = createPart(obstaclesFolder, "Obstacle_" .. i, Vector3.new(8, 3, 8), CFrame.new(position), Color3.fromRGB(255, 145, 0), Enum.Material.Metal)
        obstacle:SetAttribute("ObstacleNumber", i)
    end

    -- CHECKPOINTS

    local checkpointsFolder = Instance.new("Folder")
    checkpointsFolder.Name = "Checkpoints"
    checkpointsFolder.Parent = map

    createCheckpoint(map, 1, -120)
    createCheckpoint(map, 2, -225)
    createCheckpoint(map, 3, -325)

    -- FINISH AREA

    local finishArea = Instance.new("Folder")
    finishArea.Name = "FinishArea"
    finishArea.Parent = map

    createPart(finishArea, "FinishPlatform", Vector3.new(60, 2, 50), CFrame.new(0, 0, -400), Color3.fromRGB(220, 175, 30))

    createPart(finishArea, "FinishMarker", Vector3.new(36, 0.3, 3), CFrame.new(0, 1.15, -380), Color3.fromRGB(255, 220, 0), Enum.Material.Neon, true, false)

    -- VEHICLE SPAWN

    local spawnPoint = Instance.new("Part")
    spawnPoint.Name = "VehicleSpawn"
    spawnPoint.Size = Vector3.new(4, 1, 4)
    spawnPoint.CFrame = CFrame.new(0, 2, 10)
    spawnPoint.Anchored = true
    spawnPoint.Transparency = 1
    spawnPoint.CanCollide = false
    spawnPoint.Parent = map

    map:SetAttribute("MapId", "StarterRoad")
    map:SetAttribute("Difficulty", "Easy")

    map.Parent = mapsFolder

    print("================================")
    print("Starter Road generated!")
    print("Road markings created!")
    print("Obstacles created: 4")
    print("Checkpoint gates created: 3")
    print("Starting and finishing areas ready!")
    print("================================")

    return map
end

return StarterMap