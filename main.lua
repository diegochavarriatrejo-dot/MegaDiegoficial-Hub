
--[[
========================================================
 MEGADIEGOOFICIAL HUB 7.6 NAVIDAD
 CREADOR: DIEGOTOPA865
 PLATAFORMA: ANDROID + iOS
 64 PESTAÑAS
 INTERFAZ NAVIDEÑA AZUL NEON
========================================================

Interfaz local. No incluye trampas, aimbot ni funciones
para alterar partidas. La compatibilidad depende del
entorno donde se ejecute.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Evitar duplicados
pcall(function()
    local old = PlayerGui:FindFirstChild("MegaDiegoHub76")
    if old then old:Destroy() end
end)

--========================================================
-- CONFIGURACIÓN
--========================================================

local Config = {
    Theme = "AZUL",
    Transparency = 0.12,
    TextSize = 14,
    Snow = true,
    Animations = true,
    Notifications = true,
    Compact = false,
    ShowDecorations = true,
    ShowStatus = true
}

local SavedConfig = {}
local Favorites = {}
local History = {}
local CurrentPage = "Inicio de Mega"
local CurrentAccent = Color3.fromRGB(0, 145, 255)

local Themes = {
    AZUL = Color3.fromRGB(0, 145, 255),
    MORADO = Color3.fromRGB(155, 75, 255)
}

local BackgroundColor = Color3.fromRGB(8, 12, 25)
local PanelColor = Color3.fromRGB(13, 21, 39)
local White = Color3.fromRGB(245, 249, 255)
local Muted = Color3.fromRGB(165, 180, 205)

--========================================================
-- 64 PESTAÑAS
--========================================================

local Pages = {
    "Inicio de Mega",
    "Herramientas de Mega",
    "Jugador de Mega",
    "Movimiento de Mega",
    "Visuales de Mega",
    "Protección de Mega",
    "Ajustes de Mega",
    "Temas de Mega",
    "Favoritos de Mega",
    "Interfaz de Mega",
    "Notificaciones de Mega",
    "Guardar de Mega",
    "Cargar de Mega",
    "Rendimiento de Mega",
    "Información de Mega",
    "Acerca de Mega",
    "Controles de Mega",
    "Navidad de Mega",
    "Utilidades de Mega",
    "Servidor de Mega",
    "Internet de Mega",
    "Sonido de Mega",
    "Grabación de Mega",
    "Capturas de Mega",
    "Pantalla de Mega",
    "Efectos de Mega",
    "Animaciones de Mega",
    "Navegación de Mega",
    "Portapapeles de Mega",
    "Historial de Mega",
    "Buscador de Mega",
    "Accesibilidad de Mega",
    "Privacidad de Mega",
    "Estadísticas de Mega",
    "Limpieza de Mega",
    "Registro de Mega",
    "Ayuda de Mega",
    "Créditos de Mega",
    "Salir de Mega",
    "Logros de Mega",
    "Regalos de Mega",
    "Personalización de Mega",
    "Alertas de Mega",
    "Modo móvil de Mega",
    "Configuración avanzada de Mega",
    "Estadísticas avanzadas de Mega",
    "Complementos de Mega",
    "Comunidad de Mega",
    "Manual de Mega",
    "Seguridad avanzada de Mega",
    "Música de Mega",
    "Modo nocturno de Mega",
    "Efectos visuales de Mega",
    "Limpiador de Mega",
    "Buscar opciones de Mega",
    "Centro de ayuda de Mega",
    "Novedades de Mega",
    "Favoritos avanzados de Mega",
    "Centro de rendimiento de Mega",
    "Efectos navideños de Mega",
    "Papá Noel de Mega",
    "Árbol navideño de Mega",
    "Cofre de regalos de Mega",
    "Estrellas navideñas de Mega"
}

--========================================================
-- FUNCIONES DE INTERFAZ
--========================================================

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
    return c
end

local function Stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or CurrentAccent
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

local function NewText(parent, text, size, color, height)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 0, height or 30)
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = color or White
    label.TextSize = size or Config.TextSize
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local function NewButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 39)
    button.BackgroundColor3 = CurrentAccent
    button.BackgroundTransparency = 0.08
    button.Text = text
    button.TextColor3 = White
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = Config.TextSize
    button.TextWrapped = true
    button.AutoButtonColor = true
    button.Parent = parent
    Corner(button, 9)

    button.Activated:Connect(function()
        if callback then
            local ok, err = pcall(callback)
            if not ok then warn("[Mega Hub] "..tostring(err)) end
        end
    end)

    return button
end

local function NewCard(parent, title, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 76)
    card.BackgroundColor3 = PanelColor
    card.BackgroundTransparency = 0.05
    card.Parent = parent
    Corner(card, 10)
    Stroke(card, CurrentAccent, 1)

    local t = NewText(card, title, Config.TextSize + 1, White, 28)
    t.Position = UDim2.fromOffset(10, 5)
    t.Size = UDim2.new(1, -20, 0, 27)

    local d = NewText(card, description, Config.TextSize - 2, Muted, 35)
    d.Position = UDim2.fromOffset(10, 35)
    d.Size = UDim2.new(1, -20, 0, 35)

    return card
end

local function Notify(message)
    if not Config.Notifications then return end
    print("[MEGADIEGOOFICIAL] "..message)
    if not MainGui then return end

    local note = Instance.new("TextLabel")
    note.Size = UDim2.new(0.8, 0, 0, 42)
    note.Position = UDim2.new(0.1, 0, 0.08, 0)
    note.BackgroundColor3 = CurrentAccent
    note.TextColor3 = White
    note.Font = Enum.Font.GothamBold
    note.TextSize = 14
    note.Text = message
    note.ZIndex = 50
    note.Parent = MainGui
    Corner(note, 10)

    task.delay(2.5, function()
        if note then note:Destroy() end
    end)
end

--========================================================
-- PANTALLA DE CARGA
--========================================================

local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "MegaLoading76"
LoadingGui.IgnoreGuiInset = true
LoadingGui.ResetOnSpawn = false
LoadingGui.DisplayOrder = 1000
LoadingGui.Parent = PlayerGui

local LoadingBackground = Instance.new("Frame")
LoadingBackground.Size = UDim2.fromScale(1, 1)
LoadingBackground.BackgroundColor3 = Color3.fromRGB(3, 7, 17)
LoadingBackground.Parent = LoadingGui

local LoadingTitle = Instance.new("TextLabel")
LoadingTitle.Size = UDim2.new(0.9, 0, 0, 55)
LoadingTitle.Position = UDim2.new(0.05, 0, 0.34, 0)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = "MEGADIEGOOFICIAL"
LoadingTitle.TextColor3 = Color3.fromRGB(60, 175, 255)
LoadingTitle.Font = Enum.Font.GothamBlack
LoadingTitle.TextScaled = true
LoadingTitle.Parent = LoadingBackground

local LoadingSubtitle = Instance.new("TextLabel")
LoadingSubtitle.Size = UDim2.new(0.9, 0, 0, 35)
LoadingSubtitle.Position = UDim2.new(0.05, 0, 0.42, 0)
LoadingSubtitle.BackgroundTransparency = 1
LoadingSubtitle.Text = "HUB 7.6 NAVIDAD"
LoadingSubtitle.TextColor3 = White
LoadingSubtitle.Font = Enum.Font.GothamBold
LoadingSubtitle.TextScaled = true
LoadingSubtitle.Parent = LoadingBackground

local LoadingBarBack = Instance.new("Frame")
LoadingBarBack.Size = UDim2.new(0.78, 0, 0, 16)
LoadingBarBack.Position = UDim2.new(0.11, 0, 0.54, 0)
LoadingBarBack.BackgroundColor3 = Color3.fromRGB(30, 40, 60)
LoadingBarBack.Parent = LoadingBackground
Corner(LoadingBarBack, 20)

local LoadingBar = Instance.new("Frame")
LoadingBar.Size = UDim2.new(0, 0, 1, 0)
LoadingBar.BackgroundColor3 = Color3.fromRGB(0, 160, 255)
LoadingBar.Parent = LoadingBarBack
Corner(LoadingBar, 20)

local LoadingPercent = Instance.new("TextLabel")
LoadingPercent.Size = UDim2.new(0.8, 0, 0, 35)
LoadingPercent.Position = UDim2.new(0.1, 0, 0.59, 0)
LoadingPercent.BackgroundTransparency = 1
LoadingPercent.Text = "0%"
LoadingPercent.TextColor3 = White
LoadingPercent.Font = Enum.Font.GothamBold
LoadingPercent.TextSize = 18
LoadingPercent.Parent = LoadingBackground

local LoadingStatus = Instance.new("TextLabel")
LoadingStatus.Size = UDim2.new(0.9, 0, 0, 30)
LoadingStatus.Position = UDim2.new(0.05, 0, 0.66, 0)
LoadingStatus.BackgroundTransparency = 1
LoadingStatus.Text = "Preparando Mega..."
LoadingStatus.TextColor3 = Muted
LoadingStatus.Font = Enum.Font.Gotham
LoadingStatus.TextSize = 13
LoadingStatus.Parent = LoadingBackground

for i = 1, 100 do
    LoadingPercent.Text = i.."%"
    LoadingBar:TweenSize(
        UDim2.new(i / 100, 0, 1, 0),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Linear,
        0.1,
        true
    )
    if i < 35 then
        LoadingStatus.Text = "Preparando interfaz..."
    elseif i < 70 then
        LoadingStatus.Text = "Cargando herramientas..."
    else
        LoadingStatus.Text = "Finalizando..."
    end
    task.wait(0.1)
end

LoadingStatus.Text = "¡CARGADO!"
task.wait(0.5)
LoadingGui:Destroy()

--========================================================
-- INTERFAZ PRINCIPAL
--========================================================

MainGui = Instance.new("ScreenGui")
MainGui.Name = "MegaDiegoHub76"
MainGui.ResetOnSpawn = false
MainGui.IgnoreGuiInset = true
MainGui.DisplayOrder = 20
MainGui.Parent = PlayerGui

local OpenButton = Instance.new("TextButton")
OpenButton.Name = "MegaOpen"
OpenButton.Size = UDim2.fromOffset(55, 55)
OpenButton.Position = UDim2.new(0, 12, 0.45, 0)
OpenButton.BackgroundColor3 = CurrentAccent
OpenButton.Text = "🎄"
OpenButton.TextSize = 25
OpenButton.TextColor3 = White
OpenButton.Parent = MainGui
Corner(OpenButton, 18)
Stroke(OpenButton, White, 1)

local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Size = UDim2.new(0.94, 0, 0.82, 0)
Main.Position = UDim2.new(0.03, 0, 0.09, 0)
Main.BackgroundColor3 = BackgroundColor
Main.BackgroundTransparency = Config.Transparency
Main.Visible = true
Main.Parent = MainGui
Corner(Main, 14)
Stroke(Main, CurrentAccent, 2)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(5, 17, 35)
Header.BackgroundTransparency = 0.05
Header.Parent = Main
Corner(Header, 12)

local HeaderTitle = NewText(
    Header,
    "🎄 MEGADIEGOOFICIAL HUB 7.6",
    16,
    White,
    35
)
HeaderTitle.Position = UDim2.fromOffset(10, 7)
HeaderTitle.Size = UDim2.new(1, -65, 0, 35)
HeaderTitle.Font = Enum.Font.GothamBlack

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.fromOffset(38, 38)
CloseButton.Position = UDim2.new(1, -45, 0, 8)
CloseButton.BackgroundColor3 = Color3.fromRGB(190, 45, 65)
CloseButton.Text = "X"
CloseButton.TextColor3 = White
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 16
CloseButton.Parent = Header
Corner(CloseButton, 9)

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(7, 62)
Sidebar.Size = UDim2.new(0.34, -9, 1, -70)
Sidebar.BackgroundColor3 = PanelColor
Sidebar.BackgroundTransparency = 0.05
Sidebar.Parent = Main
Corner(Sidebar, 10)

local SideScroll = Instance.new("ScrollingFrame")
SideScroll.Size = UDim2.new(1, -8, 1, -8)
SideScroll.Position = UDim2.fromOffset(4, 4)
SideScroll.BackgroundTransparency = 1
SideScroll.BorderSizePixel = 0
SideScroll.ScrollBarThickness = 3
SideScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
SideScroll.Parent = Sidebar

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 5)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = SideScroll

local Content = Instance.new("Frame")
Content.Position = UDim2.new(0.34, 4, 0, 62)
Content.Size = UDim2.new(0.66, -11, 1, -70)
Content.BackgroundColor3 = PanelColor
Content.BackgroundTransparency = 0.05
Content.Parent = Main
Corner(Content, 10)

local ContentScroll = Instance.new("ScrollingFrame")
ContentScroll.Size = UDim2.new(1, -12, 1, -12)
ContentScroll.Position = UDim2.fromOffset(6, 6)
ContentScroll.BackgroundTransparency = 1
ContentScroll.BorderSizePixel = 0
ContentScroll.ScrollBarThickness = 3
ContentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentScroll.Parent = Content

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = ContentScroll

local function UpdateCanvas()
    SideScroll.CanvasSize = UDim2.new(0, 0, 0, SideLayout.AbsoluteContentSize.Y + 10)
    ContentScroll.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 15)
end

SideLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)

--========================================================
-- ACTUALIZAR APARIENCIA
--========================================================

local function ApplyAppearance()
    CurrentAccent = Themes[Config.Theme] or Themes.AZUL

    Main.BackgroundTransparency = Config.Transparency
    Main.BackgroundColor3 = BackgroundColor
    Stroke(Main, CurrentAccent, 2)

    OpenButton.BackgroundColor3 = CurrentAccent
    HeaderTitle.TextSize = Config.TextSize + 2

    for _, obj in ipairs(MainGui:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if obj ~= CloseButton then
                obj.TextSize = Config.TextSize
            end
        end
        if obj:IsA("TextButton") and obj ~= CloseButton then
            obj.BackgroundColor3 = CurrentAccent
        end
        if obj:IsA("UIStroke") then
            obj.Color = CurrentAccent
        end
    end
end

--========================================================
-- NIEVE NAVIDEÑA
--========================================================

local SnowContainer = Instance.new("Frame")
SnowContainer.Name = "Snow"
SnowContainer.Size = UDim2.fromScale(1, 1)
SnowContainer.BackgroundTransparency = 1
SnowContainer.ClipsDescendants = true
SnowContainer.ZIndex = 30
SnowContainer.Parent = Main

local SnowRunning = true

local function MakeSnow()
    if not Config.Snow or not Config.ShowDecorations then return end

    local flake = Instance.new("TextLabel")
    flake.BackgroundTransparency = 1
    flake.Text = "❄"
    flake.TextColor3 = Color3.fromRGB(210, 235, 255)
    flake.TextTransparency = 0.2
    flake.TextSize = math.random(12, 21)
    flake.Size = UDim2.fromOffset(25, 25)
    flake.Position = UDim2.new(math.random(), 0, -0.05, 0)
    flake.ZIndex = 31
    flake.Parent = SnowContainer

    local duration = math.random(5, 10)
    local targetX = math.clamp(flake.Position.X.Scale + math.random(-10, 10) / 100, 0, 1)
    local tween = TweenService:Create(
        flake,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        {Position = UDim2.new(targetX, 0, 1.1, 0)}
    )
    tween:Play()
    tween.Completed:Connect(function()
        flake:Destroy()
    end)
end

task.spawn(function()
    while MainGui.Parent do
        if Config.Snow and Config.ShowDecorations then
            MakeSnow()
        end
        task.wait(0.35)
    end
end)

--========================================================
-- CONTROLES DE AJUSTES
--========================================================

local function ClearContent()
    for _, child in ipairs(ContentScroll:GetChildren()) do
        if child ~= ContentLayout then child:Destroy() end
    end
end

local function AddTitle(text)
    local title = NewText(ContentScroll, text, Config.TextSize + 3, CurrentAccent, 36)
    title.Font = Enum.Font.GothamBlack
end

local function AddInfo(title, description)
    NewCard(ContentScroll, title, description)
end

local function AddAction(text, callback)
    NewButton(ContentScroll, text, callback)
end

local function SetTransparency(value)
    Config.Transparency = math.clamp(value, 0, 0.75)
    Main.BackgroundTransparency = Config.Transparency
    Notify("Transparencia: "..math.floor(Config.Transparency * 100).."%")
end

local function SetTextSize(value)
    Config.TextSize = math.clamp(value, 10, 22)
    ApplyAppearance()
    Notify("Tamaño de texto actualizado")
end

local function SaveSettings()
    SavedConfig = {}
    for key, value in pairs(Config) do
        SavedConfig[key] = value
    end
    Notify("Configuración guardada durante esta sesión")
end

local function LoadSettings()
    if next(SavedConfig) == nil then
        Notify("Todavía no hay ajustes guardados")
        return
    end
    for key, value in pairs(SavedConfig) do
        Config[key] = value
    end
    ApplyAppearance()
    Notify("Configuración cargada")
end

local function ToggleFavorite()
    Favorites[CurrentPage] = not Favorites[CurrentPage]
    Notify(Favorites[CurrentPage] and "Añadido a favoritos" or "Quitado de favoritos")
end

--========================================================
-- CONTENIDO DE LAS PESTAÑAS
--========================================================

local function BuildPage(page)
    ClearContent()
    CurrentPage = page
    table.insert(History, page)

    AddTitle("🎄 "..page)

    if page == "Inicio de Mega" then
        AddInfo("¡Bienvenido!", "Gracias por usar los servicios de Mega.")
        AddInfo("Versión", "MEGADIEGOOFICIAL HUB 7.6 NAVIDAD")
        AddInfo("Plataforma", "Interfaz adaptable para Android y iOS.")
        AddInfo("Estado", "Interfaz cargada correctamente.")
        AddAction("⭐ Añadir inicio a favoritos", ToggleFavorite)

    elseif page == "Ajustes de Mega" or page == "Configuración avanzada de Mega" then
        AddInfo("AJUSTES GENERALES", "Cambia la apariencia y el comportamiento de Mega.")

        AddAction("🎨 Tema AZUL", function()
            Config.Theme = "AZUL"
            ApplyAppearance()
            Notify("Tema azul activado")
        end)

        AddAction("💜 Tema MORADO", function()
            Config.Theme = "MORADO"
            ApplyAppearance()
            Notify("Tema morado activado")
        end)

        AddAction("Transparencia -", function()
            SetTransparency(Config.Transparency - 0.05)
        end)

        AddAction("Transparencia +", function()
            SetTransparency(Config.Transparency + 0.05)
        end)

        AddAction("Texto pequeño", function() SetTextSize(11) end)
        AddAction("Texto mediano", function() SetTextSize(14) end)
        AddAction("Texto grande", function() SetTextSize(19) end)

        AddAction("Activar / desactivar nieve", function()
            Config.Snow = not Config.Snow
            Notify(Config.Snow and "Nieve activada" or "Nieve desactivada")
        end)

        AddAction("Activar / desactivar animaciones", function()
            Config.Animations = not Config.Animations
            Notify(Config.Animations and "Animaciones activadas" or "Animaciones desactivadas")
        end)

        AddAction("Activar / desactivar notificaciones", function()
            Config.Notifications = not Config.Notifications
            print("Notificaciones: "..tostring(Config.Notifications))
        end)

        AddAction("Activar / desactivar decoraciones", function()
            Config.ShowDecorations = not Config.ShowDecorations
            SnowContainer.Visible = Config.ShowDecorations
            Notify("Decoraciones actualizadas")
        end)

        AddAction("Modo compacto", function()
            Config.Compact = not Config.Compact
            Main.Size = Config.Compact and UDim2.new(0.94, 0, 0.68, 0)
                or UDim2.new(0.94, 0, 0.82, 0)
            Notify("Modo compacto actualizado")
        end)

mostrarInicio()
       
AddAction("Guardar ajustes", SaveSettings)
        AddAction("Cargar a) loadstring(game:HttpGet("https://raw.g
ithubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"))()