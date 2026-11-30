
--[[
========================================================
       MEGADIEGOOFICIAL HUB 7.7 NAVIDAD
       CREADOR: DIEGOTOPA865
       PLATAFORMA: ANDROID + iOS
       9 PESTAÑAS
       INTERFAZ NAVIDEÑA AZUL NEON
========================================================
]]

-- SERVICIOS
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURACIÓN
local Settings = {
    Transparency = 0.12,
    TextSize = 14,
    Compact = false,
    Animations = true,
    Snow = true,
    Notifications = true
}

local Colors = {
    Background = Color3.fromRGB(8, 10, 20),
    Panel = Color3.fromRGB(15, 20, 38),
    Blue = Color3.fromRGB(0, 120, 255),
    Cyan = Color3.fromRGB(0, 220, 255),
    White = Color3.fromRGB(245, 250, 255),
    Gray = Color3.fromRGB(160, 175, 195),
    Green = Color3.fromRGB(50, 220, 130),
    Red = Color3.fromRGB(255, 80, 90)
}

-- CATÁLOGO
local PopularGames = {
    "Brookhaven",
    "Blox Fruits",
    "Adopt Me",
    "Grow a Garden",
    "Murder Mystery 2",
    "RIVALS",
    "DOORS",
    "Dress to Impress",
    "Blade Ball",
    "Natural Disaster Survival",
    "Pet Simulator 99",
    "Tower of Hell"
}

local LessPopularGames = {
    "Work at a Pizza Place",
    "Epic Minigames",
    "Breaking Point",
    "Flee the Facility",
    "Super Bomb Survival",
    "Flood Escape 2",
    "Survive the Killer",
    "The Mimic",
    "Arsenal",
    "Hide and Seek Extreme",
    "Speed Run 4",
    "Restaurant Tycoon 2"
}

local AllGames = {}
for _, gameName in ipairs(PopularGames) do
    table.insert(AllGames, gameName)
end
for _, gameName in ipairs(LessPopularGames) do
    table.insert(AllGames, gameName)
end

local Favorites = {}
local CurrentPage = "Inicio"
local SelectedGame = "Ninguno"
local SnowRunning = Settings.Snow
local SearchText = ""

-- FUNCIONES AUXILIARES
local function Create(className, properties, parent)
    local object = Instance.new(className)

    for property, value in pairs(properties or {}) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function AddCorner(object, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, object)
end

local function AddStroke(object, color, thickness)
    Create("UIStroke", {
        Color = color or Colors.Blue,
        Thickness = thickness or 1
    }, object)
end

local function Notify(message)
    if not Settings.Notifications then
        return
    end

    local notification = Create("TextLabel", {
        Name = "MegaNotification",
        Size = UDim2.new(0.8, 0, 0, 42),
        Position = UDim2.new(0.1, 0, 0.08, 0),
        BackgroundColor3 = Colors.Panel,
        BackgroundTransparency = 0.05,
        Text = tostring(message),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.GothamBold,
        TextWrapped = true,
        ZIndex = 50
    }, ScreenGui)

    AddCorner(notification, 10)
    AddStroke(notification, Colors.Cyan, 1)

    task.delay(2.5, function()
        if notification and notification.Parent then
            notification:Destroy()
        end
    end)
end

-- INTERFAZ PRINCIPAL
local ScreenGui = Create("ScreenGui", {
    Name = "MegaDiegoOficialHub77",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.new(0.92, 0, 0.78, 0),
    Position = UDim2.new(0.04, 0, 0.11, 0),
    BackgroundColor3 = Colors.Background,
    BackgroundTransparency = Settings.Transparency,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, ScreenGui)

AddCorner(Main, 15)
AddStroke(Main, Colors.Blue, 2)

-- ENCABEZADO
local Header = Create("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = Colors.Panel,
    BorderSizePixel = 0
}, Main)

local HeaderTitle = Create("TextLabel", {
    Size = UDim2.new(0.72, 0, 1, 0),
    Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1,
    Text = "🎄 MEGADIEGOOFICIAL 7.7",
    TextColor3 = Colors.White,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local MinimizeButton = Create("TextButton", {
    Size = UDim2.new(0, 38, 0, 34),
    Position = UDim2.new(1, -88, 0.5, -17),
    BackgroundColor3 = Colors.Blue,
    Text = "—",
    TextColor3 = Colors.White,
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, Header)
AddCorner(MinimizeButton, 8)

local CloseButton = Create("TextButton", {
    Size = UDim2.new(0, 38, 0, 34),
    Position = UDim2.new(1, -44, 0.5, -17),
    BackgroundColor3 = Colors.Red,
    Text = "X",
    TextColor3 = Colors.White,
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, Header)
AddCorner(CloseButton, 8)

-- MENÚ LATERAL
local Sidebar = Create("ScrollingFrame", {
    Name = "Sidebar",
    Size = UDim2.new(0.31, 0, 1, -65),
    Position = UDim2.new(0, 0, 0, 60),
    BackgroundColor3 = Colors.Panel,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Colors.Cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Main)

Create("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 6),
    PaddingRight = UDim.new(0, 6),
    PaddingBottom = UDim.new(0, 8)
}, Sidebar)

-- CONTENIDO
local Content = Create("Frame", {
    Name = "Content",
    Size = UDim2.new(0.69, -5, 1, -65),
    Position = UDim2.new(0.31, 5, 0, 60),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
}, Main)

local PageTitle = Create("TextLabel", {
    Size = UDim2.new(1, -15, 0, 38),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "INICIO",
    TextColor3 = Colors.Cyan,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local PageScroll = Create("ScrollingFrame", {
    Name = "PageScroll",
    Size = UDim2.new(1, -10, 1, -45),
    Position = UDim2.new(0, 5, 0, 42),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Colors.Cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Content)

Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, PageScroll)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 5),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 12)
}, PageScroll)

-- BOTONES Y TARJETAS
local function ClearContent()
    for _, child in ipairs(PageScroll:GetChildren()) do
        if child:IsA("GuiObject") and child.Name ~= "UIListLayout"
            and child.Name ~= "UIPadding" then
            child:Destroy()
        end
    end
end

local function AddLabel(text)
    local label = Create("TextLabel", {
        Size = UDim2.new(1, -5, 0, 38),
        BackgroundTransparency = 1,
        Text = tostring(text),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, PageScroll)

    return label
end

local function AddButton(text, callback)
    local button = Create("TextButton", {
        Size = UDim2.new(1, -5, 0, 42),
        BackgroundColor3 = Colors.Panel,
        BackgroundTransparency = 0.05,
        Text = tostring(text),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.GothamBold,
        TextWrapped = true,
        AutoButtonColor = true
    }, PageScroll)

    AddCorner(button, 9)
    AddStroke(button, Colors.Blue, 1)

    button.Activated:Connect(function()
        if callback then
            callback()
        end
    end)

    return button
end

local function AddGameCard(gameName)
    local card = Create("Frame", {
        Size = UDim2.new(1, -5, 0, 74),
        BackgroundColor3 = Colors.Panel,
        BorderSizePixel = 0
    }, PageScroll)

    AddCorner(card, 9)
    AddStroke(card, Colors.Blue, 1)

    Create("TextLabel", {
        Size = UDim2.new(0.65, 0, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        Text = "🎮 " .. gameName,
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    }, card)

    local favoriteButton = Create("TextButton", {
        Size = UDim2.new(0, 38, 0, 34),
        Position = UDim2.new(1, -88, 0.5, -17),
        BackgroundColor3 = Colors.Blue,
        Text = Favorites[gameName] and "★" or "☆",
        TextColor3 = Colors.White,
        TextSize = 20,
        Font = Enum.Font.GothamBold
    }, card)

    AddCorner(favoriteButton, 8)

    favoriteButton.Activated:Connect(function()
        if Favorites[gameName] then
            Favorites[gameName] = nil
            favoriteButton.Text = "☆"
            Notify("Quitado de favoritos")
        else
            Favorites[gameName] = true
            favoriteButton.Text = "★"
            Notify("Añadido a favoritos")
        end
    end)

    local selectButton = Create("TextButton", {
        Size = UDim2.new(0, 42, 0, 34),
        Position = UDim2.new(1, -44, 0.5, -17),
        BackgroundColor3 = Colors.Blue,
        Text = "➜",
        TextColor3 = Colors.White,
        TextSize = 18,
        Font = Enum.Font.GothamBold
    }, card)

    AddCorner(selectButton, 8)

    selectButton.Activated:Connect(function()
        SelectedGame = gameName
        Notify("Juego seleccionado: " .. gameName)
    end)
end

-- BUSCADOR
local function AddSearchBox()
    local search = Create("TextBox", {
        Size = UDim2.new(1, -5, 0, 40),
        BackgroundColor3 = Colors.Panel,
        Text = SearchText,
        PlaceholderText = "Buscar juego...",
        PlaceholderColor3 = Colors.Gray,
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, PageScroll)

    AddCorner(search, 8)
    AddStroke(search, Colors.Cyan, 1)

    search:GetPropertyChangedSignal("Text"):Connect(function()
        SearchText = search.Text
    end)
end

-- PÁGINAS
local function ShowPage(pageName)
    CurrentPage = pageName
    PageTitle.Text = string.upper(pageName)
    ClearContent()

    if pageName == "Inicio" then
        AddLabel("🎄 ¡Bienvenido a MEGADIEGOOFICIAL HUB 7.7!")
        AddLabel("❄️ Edición especial de Navidad")
        AddLabel("Creador: DIEGOTOPA865")
        AddLabel("Plataforma: Android + iOS")
        AddLabel("Selecciona una pestaña para comenzar.")
        AddLabel("Estado: INTERFAZ CARGADA")
        AddButton("🎮 Ver juegos populares", function()
            ShowPage("Juegos populares")
        end)
        AddButton("⭐ Ver mis favoritos", function()
            ShowPage("Favoritos")
        end)
        AddButton("⚙️ Abrir ajustes", function()
            ShowPage("Ajustes del script")
        end)

    elseif pageName == "Juegos populares" then
        AddLabel("🔥 JUEGOS POPULARES")
        AddSearchBox()

        for _, gameName in ipairs(PopularGames) do
            AddGameCard(gameName)
        end

    elseif pageName == "Juegos menos populares" then
        AddLabel("🎮 OTROS JUEGOS")
        AddSearchBox()

        for _, gameName in ipairs(LessPopularGames) do
            AddGameCard(gameName)
        end

    elseif pageName == "Todos los juegos" then
        AddLabel("📚 CATÁLOGO COMPLETO")
        AddSearchBox()

        for _, gameName in ipairs(AllGames) do
            AddGameCard(gameName)
        end

    elseif pageName == "Ajustes del juego" then
        AddLabel("⚙️ AJUSTES DEL JUEGO")
        AddLabel("Juego seleccionado: " .. SelectedGame)
        AddLabel("Estos controles son informativos y no modifican partidas.")
        AddButton("📋 Copiar nombre del juego", function()
            if setclipboard then
                pcall(setclipboard, SelectedGame)
                Notify("Nombre copiado")
            else
                Notify("Tu executor no permite copiar texto")
            end
        end)
        AddButton("🔄 Quitar selección", function()
            SelectedGame = "Ninguno"
            ShowPage("Ajustes del juego")
            Notify("Selección limpiada")
        end)
        AddButton("📚 Abrir catálogo", function()
            ShowPage("Todos los juegos")
        end)

    elseif pageName == "Ajustes del script" then
        AddLabel("⚙️ PERSONALIZACIÓN DE MEGA HUB")

        AddButton("🌑 Transparencia: " ..
            math.floor(Settings.Transparency * 100) .. "%", function()
            Settings.Transparency = Settings.Transparency + 0.1
            if Settings.Transparency > 0.5 then
                Settings.Transparency = 0
            end
            Main.BackgroundTransparency = Settings.Transparency
            ShowPage("Ajustes del script")
        end)

        AddButton("📐 Tamaño compacto: " ..
            (Settings.Compact and "ACTIVADO" or "DESACTIVADO"), function()
            Settings.Compact = not Settings.Compact

            if Settings.Compact then
                Main.Size = UDim2.new(0.82, 0, 0.68, 0)
                Main.Position = UDim2.new(0.09, 0, 0.16, 0)
            else
                Main.Size = UDim2.new(0.92, 0, 0.78, 0)
                Main.Position = UDim2.new(0.04, 0, 0.11, 0)
            end

            ShowPage("Ajustes del script")
        end)

        AddButton("❄️ Nieve: " ..
            (Settings.Snow and "ACTIVADA" or "DESACTIVADA"), function()
            Settings.Snow = not Settings.Snow
            SnowRunning = Settings.Snow
            ShowPage("Ajustes del script")
        end)

        AddButton("✨ Animaciones: " ..
            (Settings.Animations and "ACTIVADAS" or "DESACTIVADAS"), function()
            Settings.Animations = not Settings.Animations
            ShowPage("Ajustes del script")
        end)

        AddButton("🔔 Notificaciones: " ..
            (Settings.Notifications and "ACTIVADAS" or "DESACTIVADAS"), function()
            Settings.Notifications = not Settings.Notifications
            ShowPage("Ajustes del script")
        end)

        AddButton("🔠 Tamaño de texto: " .. Settings.TextSize, function()
            Settings.TextSize = Settings.TextSize + 1
            if Settings.TextSize > 18 then
                Settings.TextSize = 12
            end
            ShowPage("Ajustes del script")
        end)

        AddButton("🔵 Restablecer ajustes", function()
            Settings.Transparency = 0.12
            Settings.TextSize = 14
            Settings.Compact = false
            Settings.Animations = true
            Settings.Snow = true
            Settings.Notifications = true
            SnowRunning = true

            Main.BackgroundTransparency = Settings.Transparency
            Main.Size = UDim2.new(0.92, 0, 0.78, 0)
            Main.Position = UDim2.new(0.04, 0, 0.11, 0)

            ShowPage("Ajustes del script")
            Notify("Ajustes restablecidos")
        end)

    elseif pageName == "Favoritos" then
        AddLabel("⭐ TUS JUEGOS FAVORITOS")

        local count = 0
        for gameName in pairs(Favorites) do
            count = count + 1
            AddGameCard(gameName)
        end

        if count == 0 then
            AddLabel("Todavía no tienes favoritos.")
            AddLabel("Pulsa la estrella de un juego para guardarlo.")
        end

    elseif pageName == "Información" then
        AddLabel("ℹ️ INFORMACIÓN")
        AddLabel("MEGADIEGOOFICIAL HUB 7.7")
        AddLabel("Edición especial de Navidad.")
        AddLabel("Diseñado para una interfaz móvil.")
        AddLabel("Creador: DIEGOTOPA865")
        AddLabel("Plataformas: Android + iOS")
        AddLabel("Los favoritos y ajustes se conservan durante esta sesión.")

    elseif pageName == "Acerca de Mega" then
        AddLabel("💙 ACERCA DE LOS SERVICIOS DE MEGA")
        AddLabel("Bienvenido a los servicios de Mega.")
        AddLabel("Mega ofrece una interfaz para consultar juegos y organizar favoritos.")
        AddLabel("Puedes personalizar la apariencia desde Ajustes del script.")
        AddLabel("Gracias por usar Mega Hub.")
        AddLabel("CREADOR: DIEGOTOPA865")
        AddButton("💙 Gracias por usar Mega", function()
            Notify("¡Gracias por usar Mega Hub!")
        end)
    end
end

-- PESTAÑAS
local Pages = {
    "Inicio",
    "Juegos populares",
    "Juegos menos populares",
    "Todos los juegos",
    "Ajustes del juego",
    "Ajustes del script",
    "Favoritos",
    "Información",
    "Acerca de Mega"
}

for index, pageName in ipairs(Pages) do
    local pageButton = Create("TextButton", {
        Name = "Page_" .. index,
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Colors.Background,
        BackgroundTransparency = 0.05,
        Text = pageName,
        TextColor3 = Colors.White,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextWrapped = true,
        LayoutOrder = index
    }, Sidebar)

    AddCorner(pageButton, 8)
    AddStroke(pageButton, Colors.Blue, 1)

    pageButton.Activated:Connect(function()
        ShowPage(pageName)
    end)
end

-- BOTÓN FLOTANTE PARA ABRIR
local FloatingButton = Create("TextButton", {
    Name = "MegaOpenButton",
    Size = UDim2.new(0, 52, 0, 52),
    Position = UDim2.new(0, 12, 0.5, -26),
    BackgroundColor3 = Colors.Blue,
    Text = "M",
    TextColor3 = Colors.White,
    TextSize = 24,
    Font = Enum.Font.GothamBold,
    Visible = false,
    ZIndex = 20
}, ScreenGui)

AddCorner(FloatingButton, 50)
AddStroke(FloatingButton, Colors.Cyan, 2)

FloatingButton.Activated:Connect(function()
    Main.Visible = true
    FloatingButton.Visible = false
end)

MinimizeButton.Activated:Connect(function()
    Main.Visible = false
    FloatingButton.Visible = true
end)

CloseButton.Activated:Connect(function()
    ScreenGui:Destroy()
end)

-- ARRASTRAR VENTANA EN MÓVIL
local dragging = false
local dragInput
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- NIEVE NAVIDEÑA
local SnowContainer = Create("Frame", {
    Name = "SnowContainer",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 10
}, Main)

task.spawn(function()
    while ScreenGui.Parent do
        if SnowRunning then
            local flake = Create("TextLabel", {
                Size = UDim2.new(0, 20, 0, 20),
                Position = UDim2.new(math.ra)
loadstring(game:HttpGet("https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"))()