
-- KUKIRIN LIFE HUB v0.1
-- Experimental local prototype

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local enabled = {
    ["Auto Farm"] = false,
    ["Speed Hack"] = false,
    ["Anti-Fall"] = false,
    ["Auto Spin"] = false,
    ["Air Boost"] = false
}

local gui = Instance.new("ScreenGui")
gui.Name = "KUKIRIN_LIFE_HUB"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(220, 270)
frame.Position = UDim2.new(1, -235, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 55, 150)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 38)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "KUKIRIN LIFE HUB"
title.TextColor3 = Color3.fromRGB(255, 75, 165)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -34, 0, 4)
close.BackgroundTransparency = 1
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.TextSize = 18
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local buttons = {}

local function getRoot()
    local char = player.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

local function makeButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 35)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = button

    local function refresh()
        button.Text = name .. "  " ..
            (enabled[name] and "ON" or "OFF")
        button.BackgroundColor3 = enabled[name]
            and Color3.fromRGB(190, 35, 110)
            or Color3.fromRGB(45, 45, 52)
    end

    button.MouseButton1Click:Connect(function()
        enabled[name] = not enabled[name]
        refresh()
    end)

    refresh()
    buttons[name] = button
end

makeButton("Auto Farm", 45)
makeButton("Speed Hack", 85)
makeButton("Anti-Fall", 125)
makeButton("Auto Spin", 165)
makeButton("Air Boost", 205)

-- Experimental local movement controls
local lastFarm = 0

RunService.Heartbeat:Connect(function()
    local root = getRoot()
    if not root then return end

    if enabled["Speed Hack"] then
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 32
        end
    end

    if enabled["Air Boost"] and
       UIS:IsKeyDown(Enum.KeyCode.Space) then
        root.AssemblyLinearVelocity =
            root.AssemblyLinearVelocity + Vector3.new(0, 1.5, 0)
    end

    if enabled["Auto Spin"] then
        root.AssemblyAngularVelocity = Vector3.new(0, 18.85, 0)
    end

    if enabled["Anti-Fall"] and root.Position.Y < 5 then
        root.AssemblyLinearVelocity =
            Vector3.new(root.AssemblyLinearVelocity.X, 0,
            root.AssemblyLinearVelocity.Z)
    end

    if enabled["Auto Farm"] and tick() - lastFarm > 2 then
        lastFarm = tick()
        root.AssemblyLinearVelocity =
            Vector3.new(0, 30, 0)
        root.AssemblyAngularVelocity =
            Vector3.new(0, 18.85, 0)
    end
end)

print("KUKIRIN LIFE HUB loaded")
