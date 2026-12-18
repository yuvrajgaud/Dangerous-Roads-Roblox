--[[
    DANGEROUS ROADS
    Central Game Configuration
]]

local GameConfig = {}

-- General Information
GameConfig.GameName = "Dangerous Roads"
GameConfig.Version = "0.1.0"
GameConfig.Developer = "Yuvraj Gaud"

-- Player Settings
GameConfig.Player = {
    StartingCoins = 0,
    StartingWins = 0,
}

-- Race Settings
GameConfig.Race = {
    CountdownTime = 5,
    MinimumPlayers = 1,
    CheckpointReward = 10,
    FinishReward = 100,
}

-- Map Settings
GameConfig.Maps = {
    {
        Id = "StarterRoad",
        Name = "Starter Road",
        Difficulty = "Easy",
        Type = "Permanent",
        Enabled = true,
    },

    {
        Id = "WeeklyChallenge",
        Name = "Weekly Challenge",
        Difficulty = "Medium",
        Type = "Limited",
        Enabled = false,
    },
}

-- Vehicle Settings
GameConfig.Vehicle = {
    DefaultVehicle = "StarterCar",
    NitroEnabled = true,
}

return GameConfig