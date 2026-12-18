-- DANGEROUS ROADS
-- Raycer Client Controller

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Raycer = require(
    ReplicatedStorage:WaitForChild("Shared")
        :WaitForChild("Libraries")
        :WaitForChild("Raycer")
)

Raycer.initClient()

print("Raycer client controller initialized!")