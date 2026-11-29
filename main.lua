


--[[
    MEGADIEGOOFICIAL HUB 5.8
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ANDROID
    ANCHO: 467 PX
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local VERSION = "5.8"
local HUB_NAME = "MEGADIEGOOFICIAL"

-- COLORES
local RED = Color3.fromRGB(220, 35, 45)
local BLACK = Color3.fromRGB(18, 18, 22)
local WHITE = Color3.fromRGB(255, 255, 255)

-- EVITAR DUPLICADOS
local oldGui = playerGui:FindFirstChild(HUB_NAME)
if oldGui then
    oldGui:Destroy()
end

-- INTERFAZ
local gui = Instance.new("ScreenGui")
gui.Name = HUB_NAME
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- CARGA
local loading = Instance.new("TextLabel")
loading.Size = UDim2.new(0.85, 0, 0, 65)
loading.Position = UDim2.new(0.075, 0, 0.4, 0)
loading.BackgroundColor3 = BLACK
loading.TextColor3 = WHITE
loading.TextScaled = true
loading.Text = "⏳ CARGANDO MEGADIEGOOFICIAL..."
loading.Parent = gui

task.wait(2)
loading:Destroy()

-- BOTÓN ABRIR
local open = Instance.new("TextButton")
open.Size = UDim2.new(0, 115, 0, 45)
open.Position = UDim2.new(0, 15, 0.35, 0)
open.BackgroundColor3 = RED
open.TextColor3 = WHITE
open.Text = "ABRIR HUB"
open.TextScaled = true
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(0, 12)

-- MENÚ
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 467, 0.6, 0)
main.Position = UDim2.new(0.5, -233.5, 0.2, 0)
main.BackgroundColor3 = BLACK
main.Visible = false
main.Parent = gui

main.ClipsDescendants = true

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

-- TÍTULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = RED
title.TextColor3 = WHITE
title.Text = "MEGADIEGOOFICIAL 5.8"
title.TextScaled = true
title.Parent = main

-- BOTÓN CERRAR
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 45, 0, 40)
close.Position = UDim2.new(1, -50, 0, 5)
close.BackgroundColor3 = BLACK
close.TextColor3 = WHITE
close.Text = "X"
close.TextScaled = true
close.Parent = main

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

-- CONTENIDO
local content = Instance.new("TextLabel")
content.Size = UDim2.new(0.9, 0, 0, 70)
content.Position = UDim2.new(0.05, 0, 0.25, 0)
content.BackgroundTransparency = 1
content.TextColor3 = WHITE
content.TextScaled = true
content.TextWrapped = true
content.Text = "Bienvenido a MEGADIEGOOFICIAL\nCreador: DIEGOTOPA865"
content.Parent = main

-- BOTÓN AJUSTES
local settings = Instance.new("TextButton")
settings.Size = UDim2.new(0.8, 0, 0, 45)
settings.Position = UDim2.new(0.1, 0, 0.58, 0)
settings.BackgroundColor3 = RED
settings.TextColor3 = WHITE
settings.Text = "⚙ AJUSTES"
settings.TextScaled = true
settings.Parent = main

Instance.new("UICorner", settings).CornerRadius = UDim.new(0, 10)

-- ABRIR
open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

-- CERRAR
close.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

-- AJUSTES
settings.MouseButton1Click:Connect(function()
    content.Text = "⚙ AJUSTES\nVersión: " .. VERSION ..
        "\nPlataforma: Android" ..
        "\nCreador: DIEGOTOPA865" ..
        "\nIA: DIEGOIA"
end)

print(HUB_NAME .. " v" .. VERSION .. " cargado")
