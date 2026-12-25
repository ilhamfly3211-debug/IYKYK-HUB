
-- IYKYK HUB V2 | UI ONLY
-- Roblox Studio LocalScript
-- Black / Purple Premium Interface

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("IYKYK_V2")
if old then old:Destroy() end

local purple = Color3.fromRGB(157, 87, 255)
local dark = Color3.fromRGB(13, 11, 19)
local panel = Color3.fromRGB(25, 21, 34)
local white = Color3.fromRGB(240, 235, 250)
local muted = Color3.fromRGB(155, 145, 170)

local gui = Instance.new("ScreenGui")
gui.Name = "IYKYK_V2"
gui.ResetOnSpawn = false
gui.DisplayOrder = 100
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 330, 0, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = purple
stroke.Thickness = 1.5
stroke.Transparency = 0.2
stroke.Parent = main

local function label(parent, text, size, pos, color)
    local obj = Instance.new("TextLabel")
    obj.BackgroundTransparency = 1
    obj.Size = size
    obj.Position = pos
    obj.Font = Enum.Font.GothamBold
    obj.Text = text
    obj.TextSize = 13
    obj.TextColor3 = color or white
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = parent
    return obj
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 65)
header.BackgroundColor3 = panel
header.BorderSizePixel = 0
header.Parent = main

local hc = Instance.new("UICorner")
hc.CornerRadius = UDim.new(0, 14)
hc.Parent = header

label(header, "IYKYK HUB", UDim2.new(1, -80, 0, 25),
    UDim2.new(0, 17, 0, 10), purple)

label(header, "PREMIUM INTERFACE  •  V2",
    UDim2.new(1, -30, 0, 18),
    UDim2.new(0, 17, 0, 35), muted)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 30, 0, 30)
minimize.Position = UDim2.new(1, -72, 0, 17)
minimize.Text = "—"
minimize.TextColor3 = white
minimize.BackgroundColor3 = Color3.fromRGB(48, 37, 65)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 18
minimize.Parent = header
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -36, 0, 17)
close.Text = "×"
close.TextColor3 = white
close.BackgroundColor3 = Color3.fromRGB(110, 40, 75)
close.Font = Enum.Font.GothamBold
close.TextSize = 18
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local nav = Instance.new("Frame")
nav.Size = UDim2.new(1, -20, 0, 38)
nav.Position = UDim2.new(0, 10, 0, 75)
nav.BackgroundTransparency = 1
nav.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -125)
content.Position = UDim2.new(0, 10, 0, 120)
content.BackgroundTransparency = 1
content.Parent = main

local tabs = {"HOME", "FARMING", "SETTINGS"}
local buttons = {}
local pages = {}

for i, name in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1/3, -5, 1, 0)
    b.Position = UDim2.new((i-1)/3, 0, 0, 0)
    b.BackgroundColor3 = panel
    b.Text = name
    b.TextColor3 = muted
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = nav
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    buttons[name] = b

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = purple
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingBottom = UDim.new(0, 10)
    padding.Parent = page

    pages[name] = page
end

local function showTab(name)
    for tab, page in pairs(pages) do
        page.Visible = tab == name
        buttons[tab].BackgroundColor3 =
            tab == name and Color3.fromRGB(58, 35, 83) or panel
        buttons[tab].TextColor3 = tab == name and white or muted
    end
end

local function card(page, title, desc)
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, -4, 0, 65)
    box.BackgroundColor3 = panel
    box.BorderSizePixel = 0
    box.Parent = page
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 9)

    label(box, title, UDim2.new(1, -20, 0, 22),
        UDim2.new(0, 12, 0, 8), white)

    local d = label(box, desc, UDim2.new(1, -20, 0, 20),
        UDim2.new(0, 12, 0, 33), muted)
    d.Font = Enum.Font.Gotham
    d.TextSize = 10
end

local function toggle(page, title, desc)
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, -4, 0, 62)
    box.BackgroundColor3 = panel
    box.BorderSizePixel = 0
    box.Parent = page
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 9)

    label(box, title, UDim2.new(1, -80, 0, 22),
        UDim2.new(0, 12, 0, 7), white)

    local d = label(box, desc, UDim2.new(1, -80, 0, 18),
        UDim2.new(0, 12, 0, 32), muted)
    d.Font = Enum.Font.Gotham
    d.TextSize = 9

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 42, 0, 24)
    btn.Position = UDim2.new(1, -54, 0.5, -12)
    btn.BackgroundColor3 = Color3.fromRGB(60, 55, 70)
    btn.Text = "OFF"
    btn.TextColor3 = white
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 9
    btn.Parent = box
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    local enabled = false
    btn.Activated:Connect(function()
        enabled = not enabled
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = enabled and purple
                or Color3.fromRGB(60, 55, 70)
        }):Play()
        btn.Text = enabled and "ON" or "OFF"
    end)
end

card(pages.HOME, "Welcome to IYKYK HUB",
    "Premium black-purple interface")
card(pages.HOME, "Version", "IYKYK HUB V2.0")
card(pages.HOME, "Platform", "Mobile / Desktop")
card(pages.HOME, "Status", "GUI loaded successfully")

toggle(pages.FARMING, "Auto Fish UI",
    "Visual toggle only")
toggle(pages.FARMING, "Auto Sell UI",
    "Visual toggle only")
toggle(pages.FARMING, "Secret Tracker UI",
    "Visual toggle only")
toggle(pages.FARMING, "Auto Rejoin UI",
    "Visual toggle only")

toggle(pages.SETTINGS, "Purple Theme",
    "Interface appearance")
toggle(pages.SETTINGS, "Compact Mode",
    "Visual preference")

for name, button in pairs(buttons) do
    button.Activated:Connect(function()
        showTab(name)
    end)
end

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    nav.Visible = not minimized
    main.Size = minimized and UDim2.new(0, 330, 0, 65)
        or UDim2.new(0, 330, 0, 390)
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Drag with mouse or touch
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

showTab("HOME")
print("IYKYK HUB V2 GUI loaded")
