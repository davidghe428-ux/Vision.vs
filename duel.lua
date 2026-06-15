local Players = game:GetService("Players")
-- This ensures the script waits for the LocalPlayer to be fully loaded
local LP = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait() 

-- Wait specifically for the PlayerGui to exist before proceeding
LP:WaitForChild("PlayerGui") 
-- ================= PANNEAU MOBILE (Functional) =================
local function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "vision.vs"
    panel.Parent = LP:WaitForChild("PlayerGui")
    panel.ResetOnSpawn = false

    local frame = Instance.new("Frame", panel)
    frame.Size = UDim2.new(0, 200, 0, 300)
    frame.Position = UDim2.new(0.8, 0, 0.4, 0)
    frame.BackgroundTransparency = 1

    local grid = Instance.new("UIGridLayout", frame)
    grid.CellSize = UDim2.new(0, 58, 0, 58)
    grid.CellPadding = UDim2.new(0, 5, 0, 5)

    local function createBtn(text, func)
        local btn = Instance.new("TextButton", frame)
        btn.Text = text
        btn.Size = UDim2.new(0, 58, 0, 58)
        btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.SourceSansBold
        btn.MouseButton1Click:Connect(func)
    end

    -- CONNECTING BUTTONS TO YOUR FUNCTIONS
    createBtn("DROP\nBR", runDropBrainrot)
    createBtn("AUTO\nLEFT", function() 
        State.autoLeftEnabled = not State.autoLeftEnabled
        print("Auto Left: " .. tostring(State.autoLeftEnabled))
    end)
    createBtn("BAT\nAIMBOT", function() 
        State.autoBatToggled = not State.autoBatToggled 
    end)
    createBtn("AUTO\nRIGHT", function() 
        State.autoRightEnabled = not State.autoRightEnabled 
        print("Auto Right: " .. tostring(State.autoRightEnabled))
    end)
    createBtn("TP\nDOWN", tpToGround)
    createBtn("CARRY\nSPD", toggleSpeedType)
    createBtn("LAGGER\nCARRY", toggleLaggerCarry)
    createBtn("LAGGER\nMODE", toggleLagger)
end

createMobilePanel()
