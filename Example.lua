-- 1. Load Both Libraries
local Fever = loadstring(game:HttpGet("https://raw.githubusercontent.com/d1versity/Fever/refs/heads/main/Library.lua"))()
local Velocity = loadstring(game:HttpGet("https://raw.githubusercontent.com/d1versity/Velocity/refs/heads/main/Library.lua"))()

-- 2. Create the Fever UI Window
local Window = Fever:CreateWindow("Velocity Movement Controller", true)

-- ========================================== --
--              BASIC MOVEMENT                --
-- ========================================== --
local BasicTab = Window:CreateTab("Basic")

BasicTab:CreateParagraph("Standard Modifiers", "Safely modify basic character physics.")

BasicTab:CreateToggle("Modify WalkSpeed", Velocity.State.ModifySpeed, function(state)
    Velocity:ToggleSpeedModifier(state)
end)

BasicTab:CreateSlider("WalkSpeed Value", 16, 200, Velocity.Config.WalkSpeed, function(value)
    Velocity.Config.WalkSpeed = value
end)

BasicTab:CreateToggle("Modify Jump Height", Velocity.State.ModifyJump, function(state)
    Velocity:ToggleJumpModifier(state)
end)

BasicTab:CreateSlider("Jump Height Value", 7, 200, Velocity.Config.JumpHeight, function(value)
    Velocity.Config.JumpHeight = value
end)

BasicTab:CreateToggle("Air Jump (Multi-Jump)", Velocity.State.AirJump, function(state)
    Velocity:ToggleAirJump(state)
end)

BasicTab:CreateToggle("Noclip (Walk Through Walls)", Velocity.State.Noclip, function(state)
    Velocity:ToggleNoclip(state)
end)

-- ========================================== --
--            ADVANCED MOVEMENT               --
-- ========================================== --
local AdvTab = Window:CreateTab("Advanced")

AdvTab:CreateParagraph("Bypasses & Flight", "Alternative movement methods for strict anti-cheats.")

AdvTab:CreateToggle("Enable Flight", Velocity.State.Fly, function(state)
    Velocity:ToggleFly(state)
end)

AdvTab:CreateSlider("Flight Speed", 16, 300, Velocity.Config.FlySpeed, function(value)
    Velocity.Config.FlySpeed = value
end)

AdvTab:CreateToggle("Enable Bunny Hop (Bhop)", Velocity.State.Bhop, function(state)
    Velocity.State.Bhop = state
end)

AdvTab:CreateSlider("Bhop Speed", 16, 300, Velocity.Config.BhopSpeed, function(value)
    Velocity.Config.BhopSpeed = value
end)

AdvTab:CreateToggle("Enable CFrame Walk", Velocity.State.CFrameWalk, function(state)
    Velocity.State.CFrameWalk = state
end)

AdvTab:CreateSlider("CFrame Speed", 16, 300, Velocity.Config.CFrameSpeed, function(value)
    Velocity.Config.CFrameSpeed = value
end)

-- ========================================== --
--          TELEPORTATION & TRAVEL            --
-- ========================================== --
local TpTab = Window:CreateTab("Teleport")

TpTab:CreateParagraph("Click Action", "Hover your mouse over a spot and press the bound key to move there.")

TpTab:CreateToggle("Smooth Travel Mode", Velocity.State.TravelMode, function(state)
    Velocity.State.TravelMode = state
end)

TpTab:CreateSlider("Travel Speed", 50, 500, Velocity.Config.TravelSpeed, function(value)
    Velocity.Config.TravelSpeed = value
end)

-- Bind the ExecuteClickAction function to the 'T' key by default
Velocity:Bind(Enum.KeyCode.T, function()
    Velocity:ExecuteClickAction()
end)

TpTab:CreateKeybind("Change Click-Action Key", Enum.KeyCode.T, function(newKey)
    -- Clear old binds by re-initializing the table (optional depending on how you want to manage binds)
    table.clear(Velocity.Binds) 
    
    -- Bind the new key
    Velocity:Bind(newKey, function()
        Velocity:ExecuteClickAction()
    end)
end)

-- ========================================== --
--                  SETTINGS                  --
-- ========================================== --
local SettingsTab = Window:CreateTab("Settings")

SettingsTab:CreateButton("Unload Everything", function()
    Velocity:Unload()
    Fever:Unload()
end)

-- Create the built-in cinematic settings tab for Fever
Window:CreateSettingsTab()
