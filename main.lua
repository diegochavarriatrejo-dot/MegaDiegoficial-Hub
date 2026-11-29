
--[[
    MEGADIEGOOFICIAL HUB 6.0
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ANDROID + PC
    ARCHIVO UNICO: main.lua
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ELIMINAR VERSION ANTERIOR
local old = playerGui:FindFirstChild("MegaDiegoOficial")
if old then
    old:Destroy()
end

-- COLORES
local azul = Color3.fromRGB(0, 180, 255)
local fondo = Color3.fromRGB(18, 20, 28)
local panel = Color3.fromRGB(30, 33, 45)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoOficial"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- FUNCION DE ESQUINAS
local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

-- CARGA
local loading = Instance.new("Frame")
loading.Size = UDim2.new(0, 300, 0, 125)
loading.Position = UDim2.new(0.5, -150, 0.5, -62)
loading.BackgroundColor3 = fondo
loading.Parent = gui
corner(loading, 12)

local loadTitle = Instance.new("TextLabel")
loadTitle.Size = UDim2.new(1, 0, 0, 35)
loadTitle.BackgroundTransparency = 1
loadTitle.Text = "MEGADIEGOOFICIAL 6.0"
loadTitle.TextColor3 = azul
loadTitle.TextSize = 18
loadTitle.Font = Enum.Font.GothamBold
loadTitle.Parent = loading

local percent = Instance.new("TextLabel")
percent.Size = UDim2.new(1, 0, 0, 25)
percent.Position = UDim2.new(0, 0, 0, 38)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = Color3.new(1,1,1)
percent.TextSize = 16
percent.Parent = loading

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0.85, 0, 0, 12)
bar.Position = UDim2.new(0.075, 0, 0, 72)
bar.BackgroundColor3 = panel
bar.Parent = loading
corner(bar, 8)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = azul
fill.Parent = bar
corner(fill, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 22)
status.Position = UDim2.new(0, 0, 0, 94)
status.BackgroundTransparency = 1
status.Text = "Preparando sistema..."
status.TextColor3 = Color3.new(1,1,1)
status.TextSize = 11
status.Parent = loading

for i = 0, 100 do
    percent.Text = i .. "%"
    fill.Size = UDim2.new(i/100, 0, 1, 0)

    if i < 30 then
        status.Text = "Preparando sistema..."
    elseif i < 60 then
        status.Text = "Cargando interfaz..."
    elseif i < 90 then
        status.Text = "Cargando ajustes..."
    else
        status.Text = "Finalizando..."
    end

    task.wait(0.015)
end

task.wait(0.5)
loading:Destroy()

-- VENTANA PRINCIPAL
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 330, 0, 340)
main.Position = UDim2.new(0.5, -165, 0.5, -170)
main.BackgroundColor3 = fondo
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 12)

-- TITULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 45)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "MEGADIEGOOFICIAL"
title.TextColor3 = azul
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = main

-- BOTON CERRAR
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 30)
close.Position = UDim2.new(1, -42, 0, 7)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
close.Parent = main
corner(close, 8)

-- BOTON MINIMIZAR
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 35, 0, 30)
minimize.Position = UDim2.new(1, -82, 0, 7)
minimize.Text = "-"
minimize.TextSize = 20
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = panel
minimize.Parent = main
corner(minimize, 8)

-- BARRA DE PESTAÑAS
local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -20, 0, 38)
tabs.Position = UDim2.new(0, 10, 0, 48)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -105)
content.Position = UDim2.new(0, 10, 0, 92)
content.BackgroundColor3 = panel
content.Parent = main
corner(content, 10)

local pages = {}

local function newPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, -12, 1, -12)
    page.Position = UDim2.new(0, 6, 0, 6)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
    return page
end

local function newButton(parent, text, position, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 98, 0, 34)
    b.Position = position
    b.BackgroundColor3 = panel
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Parent = parent
    corner(b, 8)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function showPage(name)
    for n, page in pairs(pages) do
        page.Visible = (n == name)
    end
end

local inicio = newPage("Inicio")
local ajustes = newPage("Ajustes")
local informacion = newPage("Informacion")

-- INICIO
local welcome = Instance.new("TextLabel")
welcome.Size = UDim2.new(1, 0, 0, 75)
welcome.BackgroundTransparency = 1
welcome.Text = "¡BIENVENIDO!\nMEGADIEGOOFICIAL HUB 6.0"
welcome.TextColor3 = azul
welcome.TextSize = 17
welcome.Font = Enum.Font.GothamBold
welcome.Parent = inicio

local creator = Instance.new("TextLabel")
creator.Size = UDim2.new(1, 0, 0, 45)
creator.Position = UDim2.new(0, 0, 0, 80)
creator.BackgroundTransparency = 1
creator.Text = "Creador: DIEGOTOPA865\nAsistente: DIEGOIA"
creator.TextColor3 = Color3.new(1,1,1)
creator.TextSize = 14
creator.Parent = inicio

-- AJUSTES
local settingTitle = Instance.new("TextLabel")
settingTitle.Size = UDim2.new(1, 0, 0, 35)
settingTitle.BackgroundTransparency = 1
settingTitle.Text = "AJUSTES DEL HUB"
settingTitle.TextColor3 = azul
settingTitle.TextSize = 16
settingTitle.Font = Enum.Font.GothamBold
settingTitle.Parent = ajustes

local soundEnabled = true

local soundButton = Instance.new("TextButton")
soundButton.Size = UDim2.new(1, -10, 0, 40)
soundButton.Position = UDim2.new(0, 5, 0, 45)
soundButton.BackgroundColor3 = fondo
soundButton.TextColor3 = Color3.new(1,1,1)
soundButton.Text = "Notificaciones: ACTIVADAS"
soundButton.TextSize = 13
soundButton.Parent = ajustes
corner(soundButton, 8)

soundButton.MouseButton1Click:Connect(function()
    soundEnabled = not soundEnabled
    soundButton.Text = "Notificaciones: " ..
        (soundEnabled and "ACTIVADAS" or "DESACTIVADAS")
end)

-- INFORMACION
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -10, 1, -10)
info.Position = UDim2.new(0, 5, 0, 5)
info.BackgroundTransparency = 1
info.Text = "MEGADIEGOOFICIAL HUB\n\nVERSION: 6.0\nCREADOR: DIEGOTOPA865\nIA: DIEGOIA\n\nAndroid + PC\nArchivo principal: main.lua"
info.TextColor3 = Color3.new(1,1,1)
info.TextSize = 14
info.Parent = informacion

-- PESTAÑAS
newButton(tabs, "INICIO", UDim2.new(0, 0, 0, 0), function()
    showPage("Inicio")
end)

newButton(tabs, "AJUSTES", UDim2.new(0, 105, 0, 0), function()
    showPage("Ajustes")
end)

newButton(tabs, "INFO", UDim2.new(0, 210, 0, 0), function()
    showPage("Informacion")
end)

showPage("Inicio")

-- ABRIR Y CERRAR
local openButton = Instance.new("TextButton")
openButton.Size = UDim2.new(0, 115, 0, 40)
openButton.Position = UDim2.new(0, 15, 0.5, -20)
openButton.BackgroundColor3 = azul
openButton.TextColor3 = Color3.new(1,1,1)
openButton.Text = "ABRIR HUB"
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 13
openButton.Visible = false
openButton.Parent = gui
corner(openButton, 10)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    openButton.Visible = true
end)

openButton.MouseButton1Click:Connect(function()
    main.Visible = true
    openButton.Visible = false
end)

minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    openButton.Visible = true
end)

print("MEGADIEGOOFICIAL HUB 6.0 CARGADO")

    end

    task.wait(0.025)
end

status.Text = "¡MEGADIEGOOFICIAL LISTO!"
task.wait(1.5)

-- AQUÍ DEBE INICIARSE EL CÓDIGO PRINCIPAL DEL HUB