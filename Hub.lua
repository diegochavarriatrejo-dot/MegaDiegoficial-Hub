
--[[
    MEGADIEGOOFICIAL HUB 5.9
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ANDROID + PC
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local VERSION = "5.9"
local NAME = "MEGADIEGOOFICIAL"

local RED = Color3.fromRGB(220, 35, 45)
local BLACK = Color3.fromRGB(18, 18, 22)
local WHITE = Color3.fromRGB(255, 255, 255)

local old = playerGui:FindFirstChild(NAME)
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = NAME
gui.ResetOnSpawn = false
gui.Parent = playerGui

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(125, 45)
open.Position = UDim2.new(0, 12, 0.4, 0)
open.BackgroundColor3 = RED
open.TextColor3 = WHITE
open.Text = "ABRIR HUB"
open.TextScaled = true
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(0, 10)

local main = Instance.new("Frame")
main.Size = UDim2.new(0.9, 0, 0.65, 0)
main.Position = UDim2.new(0.05, 0, 0.17, 0)
main.BackgroundColor3 = BLACK
main.Visible = false
main.Parent = gui

local limit = Instance.new("UISizeConstraint")
limit.MaxSize = Vector2.new(467, 520)
limit.MinSize = Vector2.new(260, 300)
limit.Parent = main

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = RED
title.TextColor3 = WHITE
title.Text = NAME .. " " .. VERSION
title.TextScaled = true
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(42, 42)
close.Position = UDim2.new(1, -47, 0, 6)
close.BackgroundColor3 = BLACK
close.TextColor3 = WHITE
close.Text = "X"
close.TextScaled = true
close.Parent = main

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local content = Instance.new("TextLabel")
content.Size = UDim2.new(0.9, 0, 0.4, 0)
content.Position = UDim2.new(0.05, 0, 0.2, 0)
content.BackgroundTransparency = 1
content.TextColor3 = WHITE
content.TextScaled = true
content.TextWrapped = true
content.Text = "BIENVENIDO A MEGADIEGOOFICIAL\n\nCREADOR: DIEGOTOPA865\nIA: DIEGOIA"
content.Parent = main

local settings = Instance.new("TextButton")
settings.Size = UDim2.new(0.8, 0, 0, 48)
settings.Position = UDim2.new(0.1, 0, 0.7, 0)
settings.BackgroundColor3 = RED
settings.TextColor3 = WHITE
settings.Text = "⚙ AJUSTES"
settings.TextScaled = true
settings.Parent = main

Instance.new("UICorner", settings).CornerRadius = UDim.new(0, 10)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

settings.MouseButton1Click:Connect(function()
    content.Text = "AJUSTES\n\nVERSION: " .. VERSION ..
        "\nPLATAFORMA: ANDROID / PC" ..
        "\nCREADOR: DIEGOTOPA865" ..
        "\nIA: DIEGOIA"
end)

print(NAME .. " v" .. VERSION .. " cargado")
