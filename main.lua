
--[[
    MEGADIEGOOFICIAL HUB 6.1
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    PLATAFORMA: ANDROID + PC
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- ELIMINAR VERSION ANTERIOR
local old = PlayerGui:FindFirstChild("MegaDiegoOficial")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoOficial"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

-- COLORES
local fondo = Color3.fromRGB(20, 20, 28)
local panel = Color3.fromRGB(32, 32, 44)
local azul = Color3.fromRGB(0, 145, 255)
local blanco = Color3.fromRGB(255, 255, 255)

-- PANTALLA DE CARGA
local loading = Instance.new("Frame")
loading.Size = UDim2.new(0, 300, 0, 145)
loading.Position = UDim2.new(0.5, -150, 0.5, -72)
loading.BackgroundColor3 = fondo
loading.Parent = gui

Instance.new("UICorner", loading).CornerRadius = UDim.new(0, 12)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0, 40)
titulo.BackgroundTransparency = 1
titulo.Text = "MEGADIEGOOFICIAL 6.1"
titulo.TextColor3 = blanco
titulo.TextSize = 19
titulo.Font = Enum.Font.GothamBold
titulo.Parent = loading

local barraFondo = Instance.new("Frame")
barraFondo.Size = UDim2.new(0.85, 0, 0, 17)
barraFondo.Position = UDim2.new(0.075, 0, 0.55, 0)
barraFondo.BackgroundColor3 = panel
barraFondo.Parent = loading
Instance.new("UICorner", barraFondo).CornerRadius = UDim.new(1, 0)

local barra = Instance.new("Frame")
barra.Size = UDim2.new(0, 0, 1, 0)
barra.BackgroundColor3 = azul
barra.Parent = barraFondo
Instance.new("UICorner", barra).CornerRadius = UDim.new(1, 0)

local porcentaje = Instance.new("TextLabel")
porcentaje.Size = UDim2.new(1, 0, 0, 25)
porcentaje.Position = UDim2.new(0, 0, 0.72, 0)
porcentaje.BackgroundTransparency = 1
porcentaje.TextColor3 = blanco
porcentaje.Text = "0% - Cargando..."
porcentaje.Font = Enum.Font.Gotham
porcentaje.TextSize = 13
porcentaje.Parent = loading

for i = 0, 100, 10 do
    barra:TweenSize(
        UDim2.new(i / 100, 0, 1, 0),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        0.15,
        true
    )
    porcentaje.Text = i .. "% - Cargando sistema..."
    task.wait(0.12)
end

loading:Destroy()

-- VENTANA PRINCIPAL
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 330, 0, 370)
main.Position = UDim2.new(0.5, -165, 0.5, -185)
main.BackgroundColor3 = fondo
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

-- TITULO
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -80, 0, 45)
header.Position = UDim2.new(0, 10, 0, 0)
header.BackgroundTransparency = 1
header.Text = "MEGADIEGOOFICIAL"
header.TextColor3 = blanco
header.Font = Enum.Font.GothamBold
header.TextSize = 17
header.Parent = main

-- BOTON MINIMIZAR
local minimizar = Instance.new("TextButton")
minimizar.Size = UDim2.new(0, 35, 0, 30)
minimizar.Position = UDim2.new(1, -75, 0, 7)
minimizar.Text = "-"
minimizar.TextSize = 22
minimizar.BackgroundColor3 = azul
minimizar.TextColor3 = blanco
minimizar.Parent = main
Instance.new("UICorner", minimizar).CornerRadius = UDim.new(0, 7)

-- BOTON CERRAR
local cerrar = Instance.new("TextButton")
cerrar.Size = UDim2.new(0, 35, 0, 30)
cerrar.Position = UDim2.new(1, -35, 0, 7)
cerrar.Text = "X"
cerrar.TextSize = 16
cerrar.BackgroundColor3 = Color3.fromRGB(190, 45, 45)
cerrar.TextColor3 = blanco
cerrar.Parent = main
Instance.new("UICorner", cerrar).CornerRadius = UDim.new(0, 7)

-- MENU
local menu = Instance.new("Frame")
menu.Size = UDim2.new(1, -20, 0, 42)
menu.Position = UDim2.new(0, 10, 0, 50)
menu.BackgroundTransparency = 1
menu.Parent = main

local function crearBoton(texto, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 95, 0, 35)
    b.Position = UDim2.new(0, x, 0, 0)
    b.BackgroundColor3 = azul
    b.TextColor3 = blanco
    b.Text = texto
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = menu
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local inicioBtn = crearBoton("Inicio", 0)
local ajustesBtn = crearBoton("Ajustes", 105)
local infoBtn = crearBoton("Info", 210)

-- CONTENIDO
local contenido = Instance.new("Frame")
contenido.Size = UDim2.new(1, -20, 1, -105)
contenido.Position = UDim2.new(0, 10, 0, 95)
contenido.BackgroundColor3 = panel
contenido.Parent = main
Instance.new("UICorner", contenido).CornerRadius = UDim.new(0, 9)

local function limpiar()
    for _, v in pairs(contenido:GetChildren()) do
        v:Destroy()
    end
end

local function texto(mensaje, y, altura)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -20, 0, altura or 45)
    t.Position = UDim2.new(0, 10, 0, y)
    t.BackgroundTransparency = 1
    t.Text = mensaje
    t.TextColor3 = blanco
    t.TextSize = 15
    t.Font = Enum.Font.Gotham
    t.TextWrapped = true
    t.Parent = contenido
    return t
end

local notificaciones = true

local function mostrarInicio()
    limpiar()
    texto("¡BIENVENIDO A MEGADIEGOOFICIAL!", 15, 35)
    texto("Versión: 6.1", 65, 30)
    texto("Creador: DIEGOTOPA865", 105, 30)
    texto("Asistente: DIEGOIA", 145, 30)
    texto("Sistema cargado correctamente.", 190, 40)
end

local function mostrarAjustes()
    limpiar()
    texto("AJUSTES DEL SCRIPT", 10, 35)

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(1, -30, 0, 45)
    toggle.Position = UDim2.new(0, 15, 0, 65)
    toggle.BackgroundColor3 = azul
    toggle.TextColor3 = blanco
    toggle.TextSize = 14
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = contenido
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 7)

    local function actualizar()
        toggle.Text = "Notificaciones: " ..
            (notificaciones and "ACTIVADAS" or "DESACTIVADAS")
    end

    actualizar()

    toggle.Activated:Connect(function()
        notificaciones = not notificaciones
        actualizar()
    end)
end

local function mostrarInfo()
    limpiar()
    texto("INFORMACIÓN", 15, 35)
    texto("MEGADIEGOOFICIAL HUB 6.1", 65, 30)
    texto("Creado por DIEGOTOPA865", 105, 30)
    texto("Interfaz para Android y PC", 145, 30)
    texto("Gracias por utilizar el hub.", 190, 40)
end

inicioBtn.Activated:Connect(mostrarInicio)
ajustesBtn.Activated:Connect(mostrarAjustes)
infoBtn.Activated:Connect(mostrarInfo)

-- MINIMIZAR Y REABRIR
local abrir = Instance.new("TextButton")
abrir.Size = UDim2.new(0, 125, 0, 42)
abrir.Position = UDim2.new(0, 15, 0.5, -21)
abrir.BackgroundColor3 = azul
abrir.TextColor3 = blanco
abrir.Text = "ABRIR HUB"
abrir.TextSize = 15
abrir.Font = Enum.Font.GothamBold
abrir.Visible = false
abrir.Parent = gui
Instance.new("UICorner", abrir).CornerRadius = UDim.new(0, 9)

minimizar.Activated:Connect(function()
    main.Visible = false
    abrir.Visible = true
end)

abrir.Activated:Connect(function()
    main.Visible = true
    abrir.Visible = false
end)

cerrar.Activated:Connect(function()
    gui:Destroy()
end)

mostrarInicio()

print("MEGADIEGOOFICIAL HUB 6.1 CARGADO")
