-- The Strongest Battlegrounds (v1.1.7) — Luau Module Loader (build bd15062c)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "The Strongest Battlegrounds",
    Version = "v1.1.7",
    BuildHash = "bd15062c",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 184,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
