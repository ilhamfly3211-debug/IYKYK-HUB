
--[[
    IYKYK HUB
    Dark Premium Mobile GUI
    Version 1.0
    UI Prototype
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove old GUI
local old = playerGui:FindFirstChild("IYKYK_HUB")
if old then old:Destroy() end

local Purple = Color3.fromRGB(155, 85, 255)
local Dark = Color3.fromRGB(17, 14, 24)
local Panel = Color3.fromRGB(29, 24, 40)
local White = Color3.fromRGB(245, 240, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "IYKYK_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Main frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 310, 0, 390)
main.Position = UDim2.new(0.5, -155, 0.5, -195)
main.BackgroundColor3 = Dark
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = Purple
outline.Thickness = 1.5
outline.Parent = main

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -50, 0, 55)
header.Position = UDim2.new(0, 12, 0, 5)
header.BackgroundTransparency = 1
header.Text = "IYKYK HUB"
header.TextColor3 = Purple
header.Font = Enum.Font.GothamBold
header.TextSize = 21
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = main

local version = Instance.new("TextLabel")
version.Size = UDim2.new(1, -20, 0, 22)
version.Position = UDim2.new(0, 12, 0, 45)
version.BackgroundTransparency = 1
version.Text = "FISH IT | MOBILE EDITION v1.0"
version.TextColor3 = Color3.fromRGB(155,145,170)
version.Font = Enum.Font.Gotham
version.TextSize = 10
version.TextXAlignment = Enum.TextXAlignment.Left
version.Parent = main

-- Minimize
local mini = Instance.new("TextButton")
mini.Size = UDim2.new(0, 35, 0, 32)
mini.Position = UDim2.new(1, -45, 0, 12)
mini.BackgroundColor3 = Panel
mini.Text = "-"
mini.TextColor3 = White
mini.TextSize = 22
mini.Parent = main
Instance.new("UICorner", mini).CornerRadius =
    UDim.new(0, 8)

-- Feature list
local list = Instance.new("Frame")
list.Size = UDim2.new(1, -24, 1, -105)
list.Position = UDim2.new(0, 12, 0, 90)
list.BackgroundTransparency = 1
list.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.Parent = list

local features = {
    "Auto Fish",
    "Auto Sell",
    "Auto Farm",
    "Secret Tracker",
    "Auto Rejoin"
}

local states = {}

for _, name in ipairs(features) do
    states[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Panel
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = list

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 9)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = White
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local toggle = Instance.new("TextLabel")
    toggle.Size = UDim2.new(0, 52, 0, 25)
    toggle.Position = UDim2.new(1, -62, 0.5, -12)
    toggle.BackgroundColor3 = Color3.fromRGB(65,55,75)
    toggle.Text = "OFF"
    toggle.TextColor3 = White
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 10
    toggle.Parent = button

    Instance.new("UICorner", toggle).CornerRadius =
        UDim.new(1, 0)

    button.Activated:Connect(function()
        states[name] = not states[name]

        toggle.Text = states[name] and "ON" or "OFF"
        toggle.BackgroundColor3 = states[name]
            and Purple
            or Color3.fromRGB(65,55,75)
    end)
end

-- Minimize functionality
local minimized = false

mini.Activated:Connect(function()
    minimized = not minimized
    list.Visible = not minimized
    version.Visible = not minimized
    main.Size = minimized
        and UDim2.new(0,310,0,65)
        or UDim2.new(0,310,0,390)
    mini.Text = minimized and "+" or "-"
end)

print("IYKYK HUB GUI loaded")
