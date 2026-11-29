
--[[
    MEGADIEGOOFICIAL HUB 6.2
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ANDROID + PC
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("MegaDiegoOficial")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoOficial"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local fondo = Color3.fromRGB(20,20,28)
local panel = Color3.fromRGB(32,32,44)
local azul = Color3.fromRGB(0,145,255)
local blanco = Color3.fromRGB(255,255,255)

local notificaciones = true
local temaOscuro = true

local function aviso(mensaje)
    if not notificaciones then return end
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "MEGADIEGOOFICIAL",
            Text = mensaje,
            Duration = 3
        })
    end)
end

-- CARGA 0 AL 100

local loading = Instance.new("Frame")
loading.Size = UDim2.new(0,310,0,160)
loading.Position = UDim2.new(0.5,-155,0.5,-80)
loading.BackgroundColor3 = fondo
loading.Parent = gui
Instance.new("UICorner",loading).CornerRadius = UDim.new(0,12)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1,0,0,40)
titulo.BackgroundTransparency = 1
titulo.Text = "MEGADIEGOOFICIAL 6.2"
titulo.TextColor3 = blanco
titulo.TextSize = 19
titulo.Font = Enum.Font.GothamBold
titulo.Parent = loading

local barraFondo = Instance.new("Frame")
barraFondo.Size = UDim2.new(0.85,0,0,18)
barraFondo.Position = UDim2.new(0.075,0,0.53,0)
barraFondo.BackgroundColor3 = panel
barraFondo.ClipsDescendants = true
barraFondo.Parent = loading
Instance.new("UICorner",barraFondo).CornerRadius = UDim.new(1,0)

local barra = Instance.new("Frame")
barra.Size = UDim2.new(0,0,1,0)
barra.BackgroundColor3 = azul
barra.Parent = barraFondo
Instance.new("UICorner",barra).CornerRadius = UDim.new(1,0)

local porcentaje = Instance.new("TextLabel")
porcentaje.Size = UDim2.new(1,0,0,30)
porcentaje.Position = UDim2.new(0,0,0.70,0)
porcentaje.BackgroundTransparency = 1
porcentaje.TextColor3 = blanco
porcentaje.TextSize = 14
porcentaje.Font = Enum.Font.GothamBold
porcentaje.Parent = loading

local mensajes = {
    [0] = "Preparando sistema...",
    [20] = "Preparando interfaz...",
    [40] = "Cargando pestañas...",
    [60] = "Configurando ajustes...",
    [80] = "Finalizando sistema...",
    [100] = "¡Carga completada!"
}

for i = 0,100 do
    porcentaje.Text = i .. "% - " ..
        (mensajes[i] or "Cargando MEGADIEGOOFICIAL...")

    barra:TweenSize(
        UDim2.new(i/100,0,1,0),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Linear,
        0.075,
        true
    )

    task.wait(0.08)
end

task.wait(0.7)
loading:Destroy()

-- VENTANA PRINCIPAL

local main = Instance.new("Frame")
main.Size = UDim2.new(0,340,0,390)
main.Position = UDim2.new(0.5,-170,0.5,-195)
main.BackgroundColor3 = fondo
main.Parent = gui
Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1,-85,0,45)
header.Position = UDim2.new(0,10,0,0)
header.BackgroundTransparency = 1
header.Text = "MEGADIEGOOFICIAL 6.2"
header.TextColor3 = blanco
header.Font = Enum.Font.GothamBold
header.TextSize = 16
header.Parent = main

-- MINIMIZAR

local minimizar = Instance.new("TextButton")
minimizar.Size = UDim2.new(0,35,0,30)
minimizar.Position = UDim2.new(1,-75,0,7)
minimizar.Text = "-"
minimizar.TextSize = 22
minimizar.BackgroundColor3 = azul
minimizar.TextColor3 = blanco
minimizar.Parent = main
Instance.new("UICorner",minimizar).CornerRadius = UDim.new(0,7)

-- CERRAR

local cerrar = Instance.new("TextButton")
cerrar.Size = UDim2.new(0,35,0,30)
cerrar.Position = UDim2.new(1,-35,0,7)
cerrar.Text = "X"
cerrar.TextSize = 16
cerrar.BackgroundColor3 = Color3.fromRGB(190,45,45)
cerrar.TextColor3 = blanco
cerrar.Parent = main
Instance.new("UICorner",cerrar).CornerRadius = UDim.new(0,7)

-- MENU

local menu = Instance.new("Frame")
menu.Size = UDim2.new(1,-20,0,42)
menu.Position = UDim2.new(0,10,0,50)
menu.BackgroundTransparency = 1
menu.Parent = main

local function crearBoton(nombre,x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,95,0,35)
    b.Position = UDim2.new(0,x,0,0)
    b.BackgroundColor3 = azul
    b.TextColor3 = blanco
    b.Text = nombre
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = menu
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    return b
end

local inicioBtn = crearBoton("Inicio",0)
local ajustesBtn = crearBoton("Ajustes",105)
local infoBtn = crearBoton("Info",210)

-- CONTENIDO

local contenido = Instance.new("Frame")
contenido.Size = UDim2.new(1,-20,1,-105)
contenido.Position = UDim2.new(0,10,0,95)
contenido.BackgroundColor3 = panel
contenido.ClipsDescendants = true
contenido.Parent = main
Instance.new("UICorner",contenido).CornerRadius = UDim.new(0,9)

local function limpiar()
    for _,v in pairs(contenido:GetChildren()) do
        v:Destroy()
    end
end

local function texto(mensaje,y,altura)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1,-20,0,altura or 40)
    t.Position = UDim2.new(0,10,0,y)
    t.BackgroundTransparency = 1
    t.Text = mensaje
    t.TextColor3 = blanco
    t.TextSize = 14
    t.Font = Enum.Font.Gotham
    t.TextWrapped = true
    t.Parent = contenido
    return t
end

local function botonAjuste(nombre,y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-30,0,43)
    b.Position = UDim2.new(0,15,0,y)
    b.BackgroundColor3 = azul
    b.TextColor3 = blanco
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = contenido
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    b.Text = nombre
    return b
end

-- INICIO

local function mostrarInicio()
    limpiar()
    texto("¡BIENVENIDO A MEGADIEGOOFICIAL!",15,40)
    texto("Versión: 6.2",65,30)
    texto("Creador: DIEGOTOPA865",105,30)
    texto("Asistente: DIEGOIA",145,30)
    texto("Sistema cargado correctamente.",190,40)
end

-- AJUSTES FUNCIONALES

local function mostrarAjustes()
    limpiar()

    texto("AJUSTES DEL SCRIPT",10,35)

    local toggleNoti = botonAjuste("",60)
    local toggleTema = botonAjuste("",115)
    local restablecer = botonAjuste("RESTABLECER AJUSTES",170)

    local function actualizar()
        toggleNoti.Text = "Notificaciones: " ..
            (notificaciones and "ACTIVADAS" or "DESACTIVADAS")

        toggleTema.Text = "Tema: " ..
            (temaOscuro and "OSCURO" or "CLARO")

        toggleTema.BackgroundColor3 = temaOscuro and azul
            or Color3.fromRGB(80,150,100)
    end

    actualizar()

    toggleNoti.Activated:Connect(function()
        notificaciones = not notificaciones
        actualizar()
        aviso("Ajuste de notificaciones actualizado")
    end)

    toggleTema.Activated:Connect(function()
        temaOscuro = not temaOscuro

        if temaOscuro then
            fondo = Color3.fromRGB(20,20,28)
            panel = Color3.fromRGB(32,32,44)
        else
            fondo = Color3.fromRGB(225,230,240)
            panel = Color3.fromRGB(245,245,250)
        end

        main.BackgroundColor3 = fondo
        contenido.BackgroundColor3 = panel
        actualizar()
        aviso("Tema actualizado")
    end)

    restablecer.Activated:Connect(function()
        notificaciones = true
        temaOscuro = true
        fondo = Color3.fromRGB(20,20,28)
        panel = Color3.fromRGB(32,32,44)
        main.BackgroundColor3 = fondo
        contenido.BackgroundColor3 = panel
        actualizar()
        aviso("Ajustes restablecidos")
    end)

    texto("Configura tu interfaz aquí.",225,35)
end

-- INFORMACION

local function mostrarInfo()
    limpiar()
    texto("INFORMACIÓN",15,35)
    texto("MEGADIEGOOFICIAL HUB 6.2",65,30)
    texto("Creado por DIEGOTOPA865",105,30)
    texto("Asistente: DIEGOIA",145,30)
    texto("Interfaz para Android y PC",185,30)
    texto("Gracias por utilizar el hub.",225,40)
end

inicioBtn.Activated:Connect(mostrarInicio)
ajustesBtn.Activated:Connect(mostrarAjustes)
infoBtn.Activated:Connect(mostrarInfo)

-- ABRIR Y MINIMIZAR

local abrir = Instance.new("TextButton")
abrir.Size = UDim2.new(0,125,0,42)
abrir.Position = UDim2.new(0,15,0.5,-21)
abrir.BackgroundColor3 = azul
abrir.TextColor3 = blanco
abrir.Text = "ABRIR HUB"
abrir.TextSize = 15
abrir.Font = Enum.Font.GothamBold
abrir.Visible = false
abrir.Parent = gui
Instance.new("UICorner",abrir).CornerRadius = UDim.new(0,9)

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

print("MEGADIEGOOFICIAL HUB 6.2 CARGADO")
