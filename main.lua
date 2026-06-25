loadstring(game:HttpGet("https://raw.githubusercontent.com/mariorachitan-svg/exe/refs/heads/main/FlyScript.lua"))()



    local UserInputService = game.UserInputService  
    UserInputService.MouseIconEnabled=true
    game.Players.LocalPlayer.CameraMode = Enum.CameraMode.Classic

-- =========================================================================
-- xeno's Waypoint System (Optimized & Cleaned)
-- LocalScript (Place in StarterPlayerScripts or StarterGui)
-- =========================================================================

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "XenosWaypointSystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 420, 0, 520)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 20, 45)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = mainFrame

local uiStroke = Instance.new("UIStroke")
uiStroke.Color = Color3.fromRGB(180, 100, 255)
uiStroke.Thickness = 2
uiStroke.Parent = mainFrame

-- Title Bar (Draggable)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(45, 25, 70)
titleBar.BorderSizePixel = 0
titleBar.Active = true
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -40, 1, 0)
title.BackgroundTransparency = 1
title.Text = "xeno's Waypoint System"
title.TextColor3 = Color3.fromRGB(220, 160, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = titleBar

-- Close Button
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(100, 20, 40)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 200, 200)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextScaled = true
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- =========================================================================
-- DRAGGING SYSTEM
-- =========================================================================
local dragging = false
local dragInput
local dragStart
local startPos

local function updateInput(input)
    if dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateInput(input)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end)

-- =========================================================================
-- UI INTERFACES & LISTS
-- =========================================================================
local addFrame = Instance.new("Frame")
addFrame.Name = "AddFrame"
addFrame.Size = UDim2.new(1, -20, 0, 80)
addFrame.Position = UDim2.new(0, 10, 0, 60)
addFrame.BackgroundColor3 = Color3.fromRGB(45, 30, 65)
addFrame.BorderSizePixel = 0
addFrame.Parent = mainFrame

local addCorner = Instance.new("UICorner")
addCorner.CornerRadius = UDim.new(0, 10)
addCorner.Parent = addFrame

local nameBox = Instance.new("TextBox")
nameBox.Name = "NameBox"
nameBox.Size = UDim2.new(0.65, -10, 0, 35)
nameBox.Position = UDim2.new(0, 10, 0, 10)
nameBox.PlaceholderText = "Waypoint Name"
nameBox.Text = ""
nameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
nameBox.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
nameBox.Font = Enum.Font.Gotham
nameBox.TextScaled = true
nameBox.Parent = addFrame

local nameCorner = Instance.new("UICorner")
nameCorner.CornerRadius = UDim.new(0, 8)
nameCorner.Parent = nameBox

local saveButton = Instance.new("TextButton")
saveButton.Name = "SaveButton"
saveButton.Size = UDim2.new(0.35, -10, 0, 35)
saveButton.Position = UDim2.new(0.65, 10, 0, 10)
saveButton.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
saveButton.Text = "Save Current Pos"
saveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
saveButton.Font = Enum.Font.GothamBold
saveButton.TextScaled = true
saveButton.Parent = addFrame

local saveCorner = Instance.new("UICorner")
saveCorner.CornerRadius = UDim.new(0, 8)
saveCorner.Parent = saveButton

local listFrame = Instance.new("ScrollingFrame")
listFrame.Name = "WaypointList"
listFrame.Size = UDim2.new(1, -20, 1, -170)
listFrame.Position = UDim2.new(0, 10, 0, 150)
listFrame.BackgroundTransparency = 1
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 6
listFrame.ScrollBarImageColor3 = Color3.fromRGB(180, 100, 255)
listFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 8)
listLayout.Parent = listFrame

-- =========================================================================
-- THE REACTOR PRESETS
-- =========================================================================
local waypoints = {
    ["Coolant loader"]   = CFrame.new(311.0, 130.2, -0.3),
    ["C1"]               = CFrame.new(539.1, 166.6, -0.7),
    ["QPU2"]             = CFrame.new(424.3, 309.0, 70.7),
    ["C3"]               = CFrame.new(532.0, 166.6, 97.4),
    ["QPU5"]             = CFrame.new(457.5, 309.0, 51.9),
    ["Mainframe loader"] = CFrame.new(361.4, 280.0, 60.0),
    ["QPU6"]             = CFrame.new(441.4, 309.0, 42.9),
    ["QPU3"]             = CFrame.new(441.4, 309.0, 79.8),
    ["QPU's"]            = CFrame.new(486.6, 279.7, 63.7),
    ["QPU1"]             = CFrame.new(426.0, 309.0, 51.9),
    ["C2"]               = CFrame.new(539.0, 166.6, -97.8),
    ["QPU4"]             = CFrame.new(455.9, 309.0, 69.5),
    ["Control Room"]     = CFrame.new(168.8, 280.0, -0.8),
    ["Health"]           = CFrame.new(248.6, 279.9, 48.1)
}

local function updateList()
    for _, child in pairs(listFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    for name, cf in pairs(waypoints) do
        local pos = cf.Position
        local posText = string.format("X: %.1f   Y: %.1f   Z: %.1f", pos.X, pos.Y, pos.Z)
        
        local item = Instance.new("Frame")
        item.Size = UDim2.new(1, 0, 0, 60)
        item.BackgroundColor3 = Color3.fromRGB(40, 25, 55)
        item.BorderSizePixel = 0
        item.Parent = listFrame
        
        local itemCorner = Instance.new("UICorner")
        itemCorner.CornerRadius = UDim.new(0, 10)
        itemCorner.Parent = item
        
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(0.5, -10, 0, 30)
        nameLabel.Position = UDim2.new(0, 10, 0, 5)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = name
        nameLabel.TextColor3 = Color3.fromRGB(220, 180, 255)
        nameLabel.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel.Font = Enum.Font.GothamSemibold
        nameLabel.TextScaled = true
        nameLabel.Parent = item
        
        local posLabel = Instance.new("TextLabel")
        posLabel.Size = UDim2.new(0.5, -10, 0, 20)
        posLabel.Position = UDim2.new(0, 10, 0, 35)
        posLabel.BackgroundTransparency = 1
        posLabel.Text = posText
        posLabel.TextColor3 = Color3.fromRGB(160, 140, 200)
        posLabel.TextXAlignment = Enum.TextXAlignment.Left
        posLabel.Font = Enum.Font.Gotham
        posLabel.TextSize = 13
        posLabel.Parent = item
        
        local tpButton = Instance.new("TextButton")
        tpButton.Size = UDim2.new(0.23, 0, 0, 35)
        tpButton.Position = UDim2.new(0.52, 5, 0.5, -17.5)
        tpButton.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        tpButton.Text = "Teleport"
        tpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        tpButton.Font = Enum.Font.GothamBold
        tpButton.TextScaled = true
        tpButton.Parent = item
        
        local tpCorner = Instance.new("UICorner")
        tpCorner.CornerRadius = UDim.new(0, 8)
        tpCorner.Parent = tpButton
        
        local delButton = Instance.new("TextButton")
        delButton.Size = UDim2.new(0.23, 0, 0, 35)
        delButton.Position = UDim2.new(0.76, 5, 0.5, -17.5)
        delButton.BackgroundColor3 = Color3.fromRGB(180, 40, 60)
        delButton.Text = "Delete"
        delButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        delButton.Font = Enum.Font.GothamBold
        delButton.TextScaled = true
        delButton.Parent = item
        
        local delCorner = Instance.new("UICorner")
        delCorner.CornerRadius = UDim.new(0, 8)
        delCorner.Parent = delButton
        
        tpButton.MouseButton1Click:Connect(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = cf
            end
        end)
        
        delButton.MouseButton1Click:Connect(function()
            waypoints[name] = nil
            updateList()
        end)
    end
    
    listFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y)
end

-- Save Waypoint
saveButton.MouseButton1Click:Connect(function()
    local name = nameBox.Text:match("^%s*(.-)%s*$")
    if name == "" then
        nameBox.Text = "Enter a name!"
        task.wait(1)
        nameBox.Text = ""
        return
    end
    
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        waypoints[name] = player.Character.HumanoidRootPart.CFrame
        updateList()
        nameBox.Text = ""
    else
        nameBox.Text = "No character!"
        task.wait(1)
        nameBox.Text = ""
    end
end)

-- Close Button
closeButton.MouseButton1Click:Connect(function()
    screenGui.Enabled = false
end)

-- Keybinds Handling
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then 
        return 
    end
    
    if input.KeyCode == Enum.KeyCode.Insert then
        screenGui.Enabled = not screenGui.Enabled
    end
    
    if input.KeyCode == Enum.KeyCode.P and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
        for _, v in ipairs(playerGui:GetChildren()) do
            if v.Name == "XenosWaypointSystem" then
                v:Destroy()
            end
        end
    end
end)

screenGui.Enabled = true
updateList()
