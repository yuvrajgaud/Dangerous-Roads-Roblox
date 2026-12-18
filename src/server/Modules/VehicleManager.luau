--!strict
-- DANGEROUS ROADS
-- Custom Vehicle Generator
-- Powered by Raycer

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Raycer = require(
    ReplicatedStorage
        :WaitForChild("Shared")
        :WaitForChild("Libraries")
        :WaitForChild("Raycer")
)

local VehicleManager = {}

local function createPart(
    parent: Instance,
    name: string,
    size: Vector3,
    position: Vector3,
    color: Color3,
    material: Enum.Material
): Part

    local part = Instance.new("Part")

    part.Name = name
    part.Size = size
    part.Position = position
    part.Color = color
    part.Material = material

    part.Anchored = true
    part.CanCollide = false
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth

    part.Parent = parent

    return part
end

function VehicleManager:CreateStarterCar(spawnCFrame: CFrame)

    local car = Instance.new("Model")
    car.Name = "StarterCar"

    -- Driver Seat
    local seat = Instance.new("VehicleSeat")

    seat.Name = "DriveSeat"
    seat.Size = Vector3.new(2, 1, 2)
    seat.CFrame = spawnCFrame * CFrame.new(0, 3.5, 0)
    seat.Anchored = true

    seat.Parent = car

    -- Body Folder
    local body = Instance.new("Folder")
    body.Name = "Body"
    body.Parent = car

    -- Main Body
    local mainBody = createPart(
        body,
        "MainBody",
        Vector3.new(8, 2, 14),
        spawnCFrame * CFrame.new(0, 3, 0).Position,
        Color3.fromRGB(25, 95, 220),
        Enum.Material.Metal
    )

    -- Cabin
    local cabin = createPart(
        body,
        "Cabin",
        Vector3.new(5, 2, 6),
        spawnCFrame * CFrame.new(0, 5, 0).Position,
        Color3.fromRGB(35, 45, 65),
        Enum.Material.SmoothPlastic
    )

    -- Wheels Folder
    local wheels = Instance.new("Folder")
    wheels.Name = "Wheels"
    wheels.Parent = car

    -- Required Raycer wheel positions
    local wheelPositions = {
        FL = Vector3.new(-4.5, 2.5, -4.5),
        FR = Vector3.new(4.5, 2.5, -4.5),
        RL = Vector3.new(-4.5, 2.5, 4.5),
        RR = Vector3.new(4.5, 2.5, 4.5),
    }

    for name, offset in pairs(wheelPositions) do

        local wheel = createPart(
            wheels,
            name,
            Vector3.new(1.2, 3, 3),
            (spawnCFrame * CFrame.new(offset)).Position,
            Color3.fromRGB(25, 25, 25),
            Enum.Material.Rubber
        )

        wheel.Shape = Enum.PartType.Cylinder
    end

    -- Set Primary Part
    car.PrimaryPart = seat

    -- Add car to Workspace
    car.Parent = Workspace

    -- Initialise Raycer Physics
    local chassis = Raycer.new(car)

    chassis:Init()

    print("================================")
    print("StarterCar generated!")
    print("Raycer physics initialized!")
    print("Four wheels configured!")
    print("================================")

    return car, chassis
end

return VehicleManager