
--[[
 MEGADIEGOOFICIAL HUB 6.5
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 ANDROID + PC
 TEMA: AZUL Y NEGRO
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- COLORES
local Blue = Color3.fromRGB(0, 115, 255)
local Dark = Color3.fromRGB(7, 12, 23)
local Panel = Color3.fromRGB(15, 25, 43)
local White = Color3.fromRGB(240, 245, 255)

-- ELIMINAR VERSION ANTERIOR
local Old = PlayerGui:FindFirstChild("MEGADIEGOOFICIAL")
if Old then Old:Destroy() end

-- GUI PRINCIPAL
local GUI = Instance.new("ScreenGui")
GUI.Name = "MEGADIEGOOFICIAL"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PlayerGui

-- VENTANA
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.90, 0, 0.58, 0)
Main.Position = UDim2.new(0.05, 0, 0.21, 0)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Border = Instance.new("UIStroke")
Border.Color = Blue
Border.Thickness = 2
Border.Parent = Main

-- ENCABEZADO
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 43)
Top.BackgroundColor3 = Panel
Top.BorderSizePixel = 0
Top.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -95, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ MEGADIEGOOFICIAL 6.5"
Title.TextColor3 = White
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Top

-- MINIMIZAR
local Min = Instance.new("TextButton")
Min.Size = UDim2.new(0, 36, 0, 34)
Min.Position = UDim2.new(1, -80, 0, 4)
Min.BackgroundColor3 = Blue
Min.Text = "-"
Min.TextColor3 = White
Min.TextSize = 22
Min.Font = Enum.Font.GothamBold
Min.Parent = Top

-- CERRAR
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 36, 0, 34)
Close.Position = UDim2.new(1, -40, 0, 4)
Close.BackgroundColor3 = Color3.fromRGB(180, 35, 50)
Close.Text = "X"
Close.TextColor3 = White
Close.TextSize = 17
Close.Font = Enum.Font.GothamBold
Close.Parent = Top

-- BARRA LATERAL
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.new(0, 0, 0, 43)
Sidebar.Size = UDim2.new(0, 112, 1, -43)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local NavLayout = Instance.new("UIListLayout")
NavLayout.Padding = UDim.new(0, 7)
NavLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
NavLayout.Parent = Sidebar

local NavPadding = Instance.new("UIPadding")
NavPadding.PaddingTop = UDim.new(0, 10)
NavPadding.Parent = Sidebar

-- CONTENIDO DERECHO
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.new(0, 120, 0, 52)
Content.Size = UDim2.new(1, -130, 1, -62)
Content.BackgroundColor3 = Dark
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Blue
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 8)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 8)
Padding.PaddingLeft = UDim.new(0, 7)
Padding.PaddingRight = UDim.new(0, 7)
Padding.Parent = Content

-- LIMPIAR CONTENIDO
local function Clear()
    for _, v in ipairs(Content:GetChildren()) do
        if v:IsA("GuiObject")
        and v ~= Layout and v ~= Padding then
            v:Destroy()
        end
    end
end

-- TITULOS
local function Label(text)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -5, 0, 37)
    L.BackgroundColor3 = Panel
    L.Text = "  " .. text
    L.TextColor3 = White
    L.TextSize = 13
    L.Font = Enum.Font.GothamBold
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Parent = Content

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 7)
    C.Parent = L

    return L
end

-- BOTONES
local function Button(text, callback)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -5, 0, 39)
    B.BackgroundColor3 = Panel
    B.Text = text
    B.TextColor3 = White
    B.TextSize = 12
    B.Font = Enum.Font.GothamSemibold
    B.Parent = Content

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 7)
    C.Parent = B

    B.Activated:Connect(callback)

    return B
end

-- OPCIONES ON/OFF
local function Toggle(text)
    local enabled = false

    local B = Button(text .. " : OFF", function()
        enabled = not enabled

        B.Text = text .. (enabled and " : ON" or " : OFF")
        B.BackgroundColor3 = enabled and Blue or Panel
    end)

    return B
end

-- PESTAÑAS
local function ShowTab(tab)
    Clear()

    Label("MEGADIEGOOFICIAL / " .. tab)

    if tab == "Home" then
        Label("Bienvenido, " .. Player.Name)
        Label("Version 6.5")
        Label("Creador: DIEGOTOPA865")
        Label("Plataforma: Android + PC")
        Label("Estado: CARGADO")

    elseif tab == "Discord" then
        Label("COMUNIDAD")
        Label("MEGADIEGOOFICIAL")
        Label("Configura tu enlace de Discord aquí")

    elseif tab == "Updates" then
        Label("NOVEDADES 6.5")
        Label("Nueva barra de carga")
        Label("Ventana pequeña")
        Label("Menu azul y negro")
        Label("Controles mejorados")

    elseif tab == "Features" then
        Label("FUNCIONES DE INTERFAZ")
        Toggle("Animaciones")
        Toggle("Efectos visuales")
        Toggle("Interfaz compacta")
        Toggle("Notificaciones")

    elseif tab == "Main" then
        Label("OPCIONES PRINCIPALES")
        Toggle("Mostrar informacion")
        Toggle("Panel flotante")
        Toggle("Mostrar estado")

    elseif tab == "Misc" then
        Label("OPCIONES ADICIONALES")
        Toggle("Mostrar reloj")
        Toggle("Sonidos")
        Toggle("Efectos")

    elseif tab == "Ajustes" then
        Label("AJUSTES DEL HUB")

        Toggle("Animaciones")
        Toggle("Sonidos")
        Toggle("Notificaciones")

        Label("VELOCIDAD DE INTERFAZ")

        Button("Velocidad 0.2 segundos", function()
            Label("Velocidad seleccionada: 0.2")
        end)

        Label("APARIENCIA")

        Button("Tema AZUL Y NEGRO", function()
            Border.Color = Blue
            Top.BackgroundColor3 = Panel
        end)

        Label("INFORMACION")
        Label("Version 6.5")
        Label("DIEGOTOPA865")
    end
end

-- CREAR PESTAÑAS
local Tabs = {
    "Home",
    "Discord",
    "Updates",
    "Features",
    "Main",
    "Misc",
    "Ajustes"
}

local TabButtons = {}

for _, tab in ipairs(Tabs) do
    local B = Instance.new("TextButton")

    B.Size = UDim2.new(1, -12, 0, 39)
    B.BackgroundColor3 = Dark
    B.Text = tab
    B.TextColor3 = White
    B.TextSize = 12
    B.Font = Enum.Font.GothamBold
    B.Parent = Sidebar

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 7)
    C.Parent = B

    TabButtons[tab] = B

    B.Activated:Connect(function()
        ShowTab(tab)

        for _, item in pairs(TabButtons) do
            item.BackgroundColor3 = Dark
        end

        B.BackgroundColor3 = Blue
    end)
end

-- ESTADO MINIMIZADO
local minimized = false

Min.Activated:Connect(function()
    minimized = not minimized

    Sidebar.Visible = not minimized
    Content.Visible = not minimized

    Main.Size = minimized
        and UDim2.new(0.90, 0, 0, 43)
        or UDim2.new(0.90, 0, 0.58, 0)

    Min.Text = minimized and "+" or "-"
end)

-- CERRAR
Close.Activated:Connect(function()
    GUI:Destroy()
end)

-- ARRASTRAR CON DEDO O RATON
local dragging = false
local dragStart
local startPos

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MOSTRAR HOME
ShowTab("Home")
TabButtons["Home"].BackgroundColor3 = Blue

-- PANTALLA DE CARGA
local Loading = Instance.new("Frame")
Loading.Name = "Loading"
Loading.Size = UDim2.new(1, 0, 1, 0)
Loading.BackgroundColor3 = Dark
Loading.BorderSizePixel = 0
Loading.ZIndex = 20
Loading.Parent = Main

local LoadCorner = Instance.new("UICorner")
LoadCorner.CornerRadius = UDim.new(0, 12)
LoadCorner.Parent = Loading

local LoadTitle = Instance.new("TextLabel")
LoadTitle.Size = UDim2.new(1, -20, 0, 45)
LoadTitle.Position = UDim2.new(0, 10, 0.28, 0)
LoadTitle.BackgroundTransparency = 1
LoadTitle.Text = "⚡ MEGADIEGOOFICIAL"
LoadTitle.TextColor3 = White
LoadTitle.TextSize = 19
LoadTitle.Font = Enum.Font.GothamBold
LoadTitle.ZIndex = 21
LoadTitle.Parent = Loading

local LoadText = Instance.new("TextLabel")
LoadText.Size = UDim2.new(1, -20, 0, 30)
LoadText.Position = UDim2.new(0, 10, 0.48, 0)
LoadText.BackgroundTransparency = 1
LoadText.Text = "CARGANDO... 0%"
LoadText.TextColor3 = White
LoadText.TextSize = 13
LoadText.Font = Enum.Font.Gotham
LoadText.ZIndex = 21
LoadText.Parent = Loading

local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0.82, 0, 0, 14)
BarBG.Position = UDim2.new(0.09, 0, 0.62, 0)
BarBG.BackgroundColor3 = Panel
BarBG.BorderSizePixel = 0
BarBG.ZIndex = 21
BarBG.Parent = Loading

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(1, 0)
BarCorner.Parent = BarBG

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0, 0, 1, 0)
Bar.BackgroundColor3 = Blue
Bar.BorderSizePixel = 0
Bar.ZIndex = 22
Bar.Parent = BarBG

local BarFillCorner = Instance.new("UICorner")
BarFillCorner.CornerRadius = UDim.new(1, 0)
BarFillCorner.Parent = Bar

-- CARGA 0% A 100%
-- 0.2 SEGUNDOS POR PORCENTAJE
for i = 0, 100 do
    if not GUI.Parent then return end

    Bar.Size = UDim2.new(i / 100, 0, 1, 0)
    LoadText.Text = "CARGANDO... " .. i .. "%"

    task.wait(0.2)
end

mostrarInicio()

if GUI.Parent then
    Loading:Destroy()
    print("MEGADIEGOOFICIAL HUB 6.5 CARGADO")
end
