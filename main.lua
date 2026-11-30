
--[[
==================================================
 MEGADIEGOOFICIAL HUB 7.6 NAVIDAD
 CREADOR: DIEGOTOPA865
 PLATAFORMA: ANDROID
 9 PESTAÑAS
 INTERFAZ NAVIDEÑA AZUL NEON
==================================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- EVITAR VENTANAS DUPLICADAS
local OldGui = PlayerGui:FindFirstChild("MEGADIEGOOFICIAL_HUB_76")
if OldGui then
    OldGui:Destroy()
end

-- COLORES
local BLUE = Color3.fromRGB(0, 115, 255)
local NEON = Color3.fromRGB(0, 190, 255)
local DARK = Color3.fromRGB(5, 8, 20)
local WHITE = Color3.fromRGB(255, 255, 255)
local GREEN = Color3.fromRGB(0, 220, 100)
local RED = Color3.fromRGB(220, 45, 55)

local Favorites = {}
local GameSettings = {}

local Transparency = 0.15
local Accent = BLUE

-- PAGINAS
local Pages = {
    "Inicio",
    "Juegos populares",
    "Juegos menos populares",
    "Todos los juegos",
    "Ajustes del script",
    "Favoritos",
    "Ajustes por juego",
    "Personalizacion",
    "Acerca de los servicios de MEGA"
}

local PopularGames = {
    "Brookhaven",
    "Blox Fruits",
    "Adopt Me",
    "Murder Mystery 2",
    "Tower of Hell",
    "Doors",
    "Blade Ball"
}

local OtherGames = {
    "Juegos de aventura",
    "Juegos de obby",
    "Juegos de simulacion",
    "Juegos de carreras",
    "Juegos de exploracion"
}

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "MEGADIEGOOFICIAL_HUB_76"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999
Gui.Parent = PlayerGui

-- BOTON FLOTANTE
local Open = Instance.new("TextButton")
Open.Name = "OpenButton"
Open.Parent = Gui
Open.Size = UDim2.fromOffset(55, 55)
Open.Position = UDim2.new(0, 12, 0.4, 0)
Open.BackgroundColor3 = BLUE
Open.Text = "🎄"
Open.TextSize = 27
Open.TextColor3 = WHITE
Open.Font = Enum.Font.GothamBold

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(1, 0)
OpenCorner.Parent = Open

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = NEON
OpenStroke.Thickness = 2
OpenStroke.Parent = Open

-- VENTANA PRINCIPAL
local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Parent = Gui
Main.Size = UDim2.new(0.94, 0, 0.78, 0)
Main.Position = UDim2.new(0.03, 0, 0.11, 0)
Main.BackgroundColor3 = DARK
Main.BackgroundTransparency = Transparency
Main.BorderSizePixel = 0
Main.Visible = false
Main.ClipsDescendants = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = NEON
MainStroke.Thickness = 2
MainStroke.Parent = Main

-- ENCABEZADO
local Header = Instance.new("TextLabel")
Header.Parent = Main
Header.Size = UDim2.new(1, -100, 0, 43)
Header.Position = UDim2.fromOffset(8, 0)
Header.BackgroundTransparency = 1
Header.Text = "🎄 MEGADIEGOOFICIAL HUB 7.6"
Header.TextColor3 = WHITE
Header.TextSize = 15
Header.Font = Enum.Font.GothamBold
Header.TextScaled = true

-- LUCES NAVIDEÑAS
local Lights = Instance.new("TextLabel")
Lights.Parent = Main
Lights.Size = UDim2.new(1, -10, 0, 18)
Lights.Position = UDim2.new(0, 5, 0, 38)
Lights.BackgroundTransparency = 1
Lights.Text = "🔴 🟡 🟢 🔵 🟡 🔴 🟢 🔵"
Lights.TextSize = 13
Lights.TextColor3 = WHITE
Lights.Font = Enum.Font.GothamBold

-- CERRAR
local Close = Instance.new("TextButton")
Close.Parent = Main
Close.Size = UDim2.fromOffset(38, 36)
Close.Position = UDim2.new(1, -44, 0, 4)
Close.BackgroundColor3 = RED
Close.Text = "X"
Close.TextColor3 = WHITE
Close.TextSize = 20
Close.Font = Enum.Font.GothamBold

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 8)

-- MENU LATERAL
local Menu = Instance.new("ScrollingFrame")
Menu.Parent = Main
Menu.Position = UDim2.fromOffset(7, 62)
Menu.Size = UDim2.new(0, 112, 1, -70)
Menu.BackgroundColor3 = Color3.fromRGB(8, 20, 48)
Menu.BackgroundTransparency = 0.1
Menu.BorderSizePixel = 0
Menu.ScrollBarThickness = 3
Menu.ScrollBarImageColor3 = NEON
Menu.CanvasSize = UDim2.new(0, 0, 0, 0)

Instance.new("UICorner", Menu).CornerRadius =
    UDim.new(0, 9)

local MenuLayout = Instance.new("UIListLayout")
MenuLayout.Parent = Menu
MenuLayout.Padding = UDim.new(0, 6)
MenuLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- CONTENIDO
local Content = Instance.new("ScrollingFrame")
Content.Parent = Main
Content.Position = UDim2.fromOffset(125, 62)
Content.Size = UDim2.new(1, -132, 1, -70)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = NEON
Content.CanvasSize = UDim2.new(0, 0, 0, 0)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = Content
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- ACTUALIZAR DESPLAZAMIENTO
local function UpdateCanvas(frame, layout)
    frame.CanvasSize = UDim2.new(
        0, 0, 0,
        layout.AbsoluteContentSize.Y + 15
    )
end

ContentLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()
    UpdateCanvas(Content, ContentLayout)
end)

MenuLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()
    UpdateCanvas(Menu, MenuLayout)
end)

-- LIMPIAR
local function ClearContent()
    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("GuiObject")
            and item ~= ContentLayout then
            item:Destroy()
        end
    end

    Content.CanvasPosition = Vector2.new(0, 0)
end

-- ETIQUETAS
local function Label(value, height)
    local label = Instance.new("TextLabel")
    label.Parent = Content
    label.Size = UDim2.new(1, -8, 0, height or 48)
    label.BackgroundColor3 =
        Color3.fromRGB(12, 35, 75)
    label.BackgroundTransparency = 0.08
    label.TextColor3 = WHITE
    label.Text = value
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Center

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 10)
    padding.PaddingRight = UDim.new(0, 6)
    padding.Parent = label

    Instance.new("UICorner", label).CornerRadius =
        UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = NEON
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = label

    return label
end

-- BOTONES
local function ActionButton(value, callback)
    local button = Instance.new("TextButton")
    button.Parent = Content
    button.Size = UDim2.new(1, -8, 0, 43)
    button.BackgroundColor3 = Accent
    button.TextColor3 = WHITE
    button.Text = value
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.TextWrapped = true
    button.AutoButtonColor = true

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = NEON
    stroke.Thickness = 1
    stroke.Parent = button

    button.Activated:Connect(callback)

    return button
end

-- AJUSTES INDIVIDUALES
local function GetSettings(gameName)
    if not GameSettings[gameName] then
        GameSettings[gameName] = {
            Notifications = true,
            Description = true,
            Color = "Azul"
        }
    end

    return GameSettings[gameName]
end

local ShowPage
local ShowGameCard
local ShowGameSettings

-- TARJETA DEL JUEGO
ShowGameCard = function(gameName)
    ClearContent()

    Label("🎮 " .. gameName, 50)
    Label("CONFIGURACION INDIVIDUAL DEL JUEGO")
    Label("Estas opciones son visuales y se guardan durante esta sesion.")

    ActionButton("⚙️ AJUSTES DEL JUEGO", function()
        ShowGameSettings(gameName)
    end)

    ActionButton(
        Favorites[gameName]
        and "💙 QUITAR DE FAVORITOS"
        or "💙 AGREGAR A FAVORITOS",
        function()
            Favorites[gameName] = not Favorites[gameName]
            ShowGameCard(gameName)
        end
    )

    ActionButton("⬅ VOLVER A TODOS LOS JUEGOS", function()
        ShowPage("Todos los juegos")
    end)
end

-- AJUSTES DE CADA JUEGO
ShowGameSettings = function(gameName)
    ClearContent()

    local settings = GetSettings(gameName)

    Label("⚙️ AJUSTES DE " .. gameName, 50)

    ActionButton(
        "NOTIFICACIONES: " ..
        (settings.Notifications and "ACTIVADAS" or "DESACTIVADAS"),
        function()
            settings.Notifications = not settings.Notifications
            ShowGameSettings(gameName)
        end
    )

    ActionButton(
        "DESCRIPCION: " ..
        (settings.Description and "ACTIVADA" or "DESACTIVADA"),
        function()
            settings.Description = not settings.Description
            ShowGameSettings(gameName)
        end
    )

    ActionButton(
        "COLOR: " .. settings.Color,
        function()
            settings.Color =
                settings.Color == "Azul" and "Morado" or "Azul"
            ShowGameSettings(gameName)
        end
    )

    ActionButton("⬅ VOLVER", function()
        ShowGameCard(gameName)
    end)
end

-- LISTA DE JUEGOS
local function ShowGameList(list)
    for _, gameName in ipairs(list) do
        ActionButton("🎮 " .. gameName, function()
            ShowGameCard(gameName)
        end)
    end
end

-- PAGINAS
ShowPage = function(name)
    ClearContent()

    if name == "Inicio" then

        Label("🎄 💙 BIENVENIDO A MEGADIEGOOFICIAL HUB", 55)

        Label("¡Hola! Gracias por utilizar MEGADIEGOOFICIAL HUB 7.6.", 55)

        Label("👑 CREADOR: DIEGOTOPA865")
        Label("📱 PLATAFORMA: ANDROID")
        Label("🎮 SERVICIOS DE MEGA")

        Label("🚀 AQUI ENCONTRARAS:", 42)
        Label("✅ Juegos populares.")
        Label("✅ Juegos menos populares.")
        Label("✅ Todos los juegos.")
        Label("✅ Ajustes de cada juego.")
        Label("✅ Sistema de favoritos.")
        Label("✅ Personalizacion del HUB.")

        Label("💙 Nuestro objetivo es ofrecer una interfaz organizada, sencilla y comoda.", 70)

        Label("🎅 ¡GRACIAS POR USAR MEGADIEGOOFICIAL HUB!", 60)

        Label("🎁 FELICES FIESTAS 🎄", 45)

    elseif name == "Juegos populares" then

        Label("🔥 JUEGOS POPULARES")
        ShowGameList(PopularGames)

    elseif name == "Juegos menos populares" then

        Label("⭐ OTROS JUEGOS")
        ShowGameList(OtherGames)

    elseif name == "Todos los juegos" then

        Label("🎮 TODOS LOS JUEGOS")
        ShowGameList(PopularGames)
        ShowGameList(OtherGames)

    elseif name == "Ajustes del script" then

        Label("🛠️ AJUSTES DEL SCRIPT")

        ActionButton("RESTAURAR COLOR AZUL", function()
            Accent = BLUE
            Main.BackgroundColor3 = DARK
            Main.BackgroundTransparency = Transparency
            ShowPage(name)
        end)

        ActionButton("CAMBIAR TRANSPARENCIA", function()
            Transparency = Transparency == 0.15 and 0.35 or 0.15
            Main.BackgroundTransparency = Transparency
        end)

        ActionButton("CAMBIAR COLOR AZUL / MORADO", function()
            Accent = Accent == BLUE
                and Color3.fromRGB(125, 55, 220)
                or BLUE
            ShowPage(name)
        end)

        ActionButton("CERRAR VENTANA", function()
            Main.Visible = false
        end)

    elseif name == "Favoritos" then

        Label("💙 TUS FAVORITOS")

        local count = 0

        for gameName, active in pairs(Favorites) do
            if active then
                count = count + 1

                ActionButton("⭐ " .. gameName, function()
                    ShowGameCard(gameName)
                end)
            end
        end

        if count == 0 then
            Label("Todavia no tienes juegos favoritos.", 55)
        end

    elseif name == "Ajustes por juego" then

        Label("⚙️ CONFIGURACION DE CADA JUEGO")

        for _, gameName in ipairs(PopularGames) do
            ActionButton("⚙️ " .. gameName, function()
                ShowGameSettings(gameName)
            end)
        end

        for _, gameName in ipairs(OtherGames) do
            ActionButton("⚙️ " .. gameName, function()
                ShowGameSettings(gameName)
            end)
        end

    elseif name == "Personalizacion" then

        Label("🎨 PERSONALIZACION DEL HUB")

        ActionButton("COLOR AZUL", function()
            Accent = BLUE
            ShowPage(name)
        end)

        ActionButton("COLOR MORADO", function()
            Accent = Color3.fromRGB(125, 55, 220)
            ShowPage(name)
        end)

        ActionButton("TRANSPARENCIA NORMAL", function()
            Transparency = 0.15
            Main.BackgroundTransparency = Transparency
        end)

        ActionButton("TRANSPARENCIA ALTA", function()
            Transparency = 0.35
            Main.BackgroundTransparency = Transparency
        end)

        Label("🎄 Decoracion navideña: luces, nieve y colores festivos.")
        Label("Los cambios visuales se aplican a esta interfaz.")

    elseif name == "Acerca de los servicios de MEGA" then

        Label("📋 ACERCA DE LOS SERVICIOS DE MEGA", 55)

        Label("💙 BIENVENIDO A MEGADIEGOOFICIAL HUB 7.6", 55)

        Label("👑 INFORMACION DEL PROYECTO")
        Label("Nombre: MEGADIEGOOFICIAL HUB")
        Label("Version: 7.6 NAVIDAD")
        Label("Creador: DIEGOTOPA865")
        Label("Plataforma: Android")
        Label("Interfaz: Negro transparente y azul neon")
        Label("Idioma: Español")

        Label("🛠️ NUESTROS SERVICIOS", 45)
        Label("• Interfaz de herramientas.")
        Label("• Configuracion personalizada.")
        Label("• Lista de juegos.")
        Label("• Juegos populares.")
        Label("• Juegos menos populares.")
        Label("• Sistema de favoritos.")
        Label("• Ajustes individuales por juego.")
        Label("• Personalizacion de colores.")
        Label("• Control de transparencia.")
        Label("• Navegacion entre pestañas.")

        Label("🎮 SERVICIOS DE JUEGOS", 45)
        Label("MEGA ofrece una interfaz para consultar diferentes juegos y organizar tus favoritos. Cada juego dispone de una seccion de informacion y configuracion visual.", 100)

        Label("📱 COMPATIBILIDAD", 45)
        Label("Diseñado pensando en dispositivos Android. La apariencia puede variar segun el tamaño de pantalla y la experiencia de Roblox.", 85)

        Label("🔒 SEGURIDAD Y PRIVACIDAD", 45)
        Label("• No compartas tu contraseña.")
        Label("• No entregues informacion personal.")
        Label("• No instales archivos desconocidos.")
        Label("• Protege tu cuenta de Roblox.")

        Label("🔄 ACTUALIZACIONES", 45)
        Label("Las nuevas versiones pueden incorporar mejoras visuales, correcciones de errores y nuevas herramientas.", 75)

        Label("🎄 SERVICIO NAVIDEÑO DE MEGA", 45)
        Label("Diseño especial con luces, nieve, regalos y decoracion navideña para celebrar esta temporada.", 75)

        Label("💙 AGRADECIMIENTOS", 45)
        Label("Gracias por utilizar MEGADIEGOOFICIAL HUB. Tu apoyo ayuda a continuar mejorando este proyecto.", 75)

        Label("👑 CREADOR: DIEGOTOPA865", 45)
        Label("🎁 ¡GRACIAS POR FORMAR PARTE DE MEGA!", 55)
    end
end

-- CREAR MENU
for index, page in ipairs(Pages) do

    local button = Instance.new("TextButton")
    button.Parent = Menu
    button.LayoutOrder = index
    button.Size = UDim2.new(1, -5, 0, 42)
    button.BackgroundColor3 = BLUE
    button.Text = page
    button.TextColor3 = WHITE
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.TextWrapped = true

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = NEON
    stroke.Thickness = 1
    stroke.Parent = button

    button.Activated:Connect(function()
        ShowPage(page)
    end)
end

-- ABRIR
Open.Activated:Connect(function()
    Main.Visible = not Main.Visible
end)

-- CERRAR
Close.Activated:Connect(function()
    Main.Visible = false
end)

-- INICIAR
ShowPage("Inicio")

print("MEGADIEGOOFICIAL HUB 7.6 NAVIDAD CARGADO")loadstring(game:HttpGet("https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"))()
