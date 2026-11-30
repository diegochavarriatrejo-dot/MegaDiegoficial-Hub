
--[[
==================================================
 MEGADIEGOOFICIAL HUB 7.5
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 PLATAFORMA: ANDROID
==================================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURACION
local BLUE = Color3.fromRGB(20, 110, 220)
local DARK = Color3.fromRGB(10, 20, 40)
local WHITE = Color3.fromRGB(255, 255, 255)
local PURPLE = Color3.fromRGB(130, 70, 200)

local Favorites = {}
local GameSettings = {}
local CurrentPage = "Inicio"

local Pages = {
    "Inicio",
    "Juegos populares",
    "Juegos menos populares",
    "Todos los juegos",
    "Ajustes del juego",
    "Ajustes del script",
    "Favoritos",
    "Información",
    "DIEGOIA"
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

-- GUI PRINCIPAL
local Gui = Instance.new("ScreenGui")
Gui.Name = "MEGADIEGOOFICIAL_HUB_75"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- BOTON FLOTANTE
local Open = Instance.new("TextButton")
Open.Name = "OpenButton"
Open.Parent = Gui
Open.Size = UDim2.fromOffset(55, 55)
Open.Position = UDim2.new(0, 15, 0.4, 0)
Open.BackgroundColor3 = BLUE
Open.Text = "M"
Open.TextColor3 = WHITE
Open.TextSize = 25
Open.Font = Enum.Font.GothamBold

Instance.new("UICorner", Open).CornerRadius =
    UDim.new(1, 0)

-- VENTANA
local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Parent = Gui
Main.Size = UDim2.new(0.92, 0, 0.76, 0)
Main.Position = UDim2.new(0.04, 0, 0.12, 0)
Main.BackgroundColor3 = DARK
Main.BackgroundTransparency = 0.1
Main.BorderSizePixel = 0
Main.Visible = false

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 15)

-- TITULO
local Header = Instance.new("TextLabel")
Header.Parent = Main
Header.Size = UDim2.new(1, -100, 0, 48)
Header.Position = UDim2.fromOffset(8, 0)
Header.BackgroundTransparency = 1
Header.Text = "MEGADIEGOOFICIAL HUB 7.5"
Header.TextColor3 = WHITE
Header.TextSize = 16
Header.Font = Enum.Font.GothamBold

-- BOTON CERRAR
local Close = Instance.new("TextButton")
Close.Parent = Main
Close.Size = UDim2.fromOffset(40, 40)
Close.Position = UDim2.new(1, -45, 0, 4)
Close.BackgroundColor3 = Color3.fromRGB(190, 40, 50)
Close.Text = "X"
Close.TextColor3 = WHITE
Close.Font = Enum.Font.GothamBold
Close.TextSize = 20

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 8)

-- MENU LATERAL
local Menu = Instance.new("ScrollingFrame")
Menu.Parent = Main
Menu.Position = UDim2.fromOffset(8, 55)
Menu.Size = UDim2.new(0, 120, 1, -65)
Menu.BackgroundColor3 = Color3.fromRGB(18, 35, 65)
Menu.BorderSizePixel = 0
Menu.ScrollBarThickness = 3

local MenuLayout = Instance.new("UIListLayout")
MenuLayout.Parent = Menu
MenuLayout.Padding = UDim.new(0, 5)

-- CONTENIDO
local Content = Instance.new("ScrollingFrame")
Content.Parent = Main
Content.Position = UDim2.fromOffset(135, 55)
Content.Size = UDim2.new(1, -143, 1, -65)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = Content
ContentLayout.Padding = UDim.new(0, 8)

ContentLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()
    Content.CanvasSize = UDim2.fromOffset(
        0, ContentLayout.AbsoluteContentSize.Y + 15
    )
end)

MenuLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()
    Menu.CanvasSize = UDim2.fromOffset(
        0, MenuLayout.AbsoluteContentSize.Y + 10
    )
end)

-- LIMPIAR CONTENIDO
local function ClearContent()
    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("GuiObject")
            and item ~= ContentLayout then
            item:Destroy()
        end
    end
end

-- ETIQUETA
local function Label(value)
    local label = Instance.new("TextLabel")
    label.Parent = Content
    label.Size = UDim2.new(1, -10, 0, 42)
    label.BackgroundColor3 =
        Color3.fromRGB(25, 50, 85)
    label.TextColor3 = WHITE
    label.Text = value
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextWrapped = true

    Instance.new("UICorner", label).CornerRadius =
        UDim.new(0, 8)

    return label
end

-- BOTON
local function ActionButton(value, callback)
    local button = Instance.new("TextButton")
    button.Parent = Content
    button.Size = UDim2.new(1, -10, 0, 42)
    button.BackgroundColor3 = BLUE
    button.TextColor3 = WHITE
    button.Text = value
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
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

-- DECLARACION DE PAGINAS
local ShowPage

-- AJUSTES DE CADA JUEGO
local function ShowGameSettings(gameName)
    ClearContent()

    local settings = GetSettings(gameName)

    Label("⚙️ AJUSTES DE " .. gameName)
    Label("Estas opciones son independientes.")

    ActionButton(
        "Notificaciones: " ..
        (settings.Notifications and "ACTIVADAS" or "DESACTIVADAS"),
        function()
            settings.Notifications =
                not settings.Notifications
            ShowGameSettings(gameName)
        end
    )

    ActionButton(
        "Descripcion: " ..
        (settings.Description and "ACTIVADA" or "DESACTIVADA"),
        function()
            settings.Description =
                not settings.Description
            ShowGameSettings(gameName)
        end
    )

    ActionButton(
        "Color: " .. settings.Color,
        function()
            settings.Color =
                settings.Color == "Azul" and
                "Morado" or "Azul"

            ShowGameSettings(gameName)
        end
    )

    ActionButton("⬅ VOLVER", function()
        ShowGameCard(gameName)
    end)
end

-- TARJETA DE JUEGO
function ShowGameCard(gameName)
    ClearContent()

    Label("🎮 " .. gameName)
    Label("CONFIGURACION DEL JUEGO")

    ActionButton("⚙️ AJUSTES", function()
        ShowGameSettings(gameName)
    end)

    ActionButton(
        Favorites[gameName] and
        "💙 QUITAR FAVORITO" or
        "💙 AGREGAR FAVORITO",
        function()
            Favorites[gameName] =
                not Favorites[gameName]
            ShowGameCard(gameName)
        end
    )

    ActionButton("⬅ VOLVER A JUEGOS", function()
        ShowPage("Todos los juegos")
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

-- PAGINAS PRINCIPALES
ShowPage = function(name)
    CurrentPage = name
    ClearContent()

    if name == "Inicio" then
        Label("💙 BIENVENIDO")
        Label("MEGADIEGOOFICIAL HUB 7.5")
        Label("CREADOR: DIEGOTOPA865")
        Label("IA: DIEGOIA")
        Label("PLATAFORMA: ANDROID")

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

    elseif name == "Ajustes del juego" then
        Label("⚙️ AJUSTES POR JUEGO")

        for _, gameName in ipairs(PopularGames) do
            ActionButton(gameName .. " ⚙️", function()
                ShowGameSettings(gameName)
            end)
        end

        for _, gameName in ipairs(OtherGames) do
            ActionButton(gameName .. " ⚙️", function()
                ShowGameSettings(gameName)
            end)
        end

    elseif name == "Ajustes del script" then
        Label("🛠️ AJUSTES DEL SCRIPT")

        ActionButton("Restablecer color azul", function()
            Main.BackgroundColor3 = DARK
            Label("Color restablecido.")
        end)

        ActionButton("Transparencia", function()
            Main.BackgroundTransparency =
                Main.BackgroundTransparency == 0.1
                and 0.3 or 0.1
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
            Label("Todavia no tienes favoritos.")
        end

    elseif name == "Información" then
        Label("MEGADIEGOOFICIAL HUB 7.5")
        Label("CREADOR Y CEO: DIEGOTOPA865")
        Label("ADMINISTRADOR AUTORIZADO: j014938")
        Label("IA: DIEGOIA")
        Label("YouTube: Diego Topa 865")
        Label("TikTok: Diegotopa865oficial")
        Label("GitHub: diegochavarriatrejo-dot")

    elseif name == "DIEGOIA" then
        Label("🤖 DIEGOIA")
        Label("ASISTENTE DEL PROYECTO")
        Label("Servidor: diegoia-online.onrender.com")
        Label("La conexión de chat requiere integración API.")
    end
end

-- CREAR MENU
for _, page in ipairs(Pages) do
    local button = Instance.new("TextButton")
    button.Parent = Menu
    button.Size = UDim2.new(1, -5, 0, 40)
    button.BackgroundColor3 = BLUE
    button.Text = page
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        ShowPage(page)
    end)
end

-- ABRIR Y OCULTAR
Open.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- DESPEDIDA
local function ShowExitMessage()
    Main.Visible = true
    ClearContent()

    Label("👋 SESION CERRADA CORRECTAMENTE")
    Label("GRACIAS POR USAR EL SERVICIO MEGA")
    Label("GRACIAS POR USAR MEGADIEGOOFICIAL HUB")
    Label("CREADOR: DIEGOTOPA865")
    Label("ADMINISTRADOR: j014938")
    Label("NUNCA COMPARTAS TU CONTRASEÑA")
    Label("NO NECESITAS LLAVES NI CODIGOS")
    Label("NO COMPARTAS TUS DATOS PRIVADOS")
    Label("YouTube: Diego Topa 865")
    Label("TikTok: Diegotopa865oficial")
    Label("GitHub: diegochavarriatrejo-dot")
    Label("¡GRACIAS POR TU CONFIANZA!")

    ActionButton("💙 FINALIZAR Y CERRAR HUB", function()
        Gui:Destroy()
    end)
end

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    ShowExitMessage()
end)

-- INICIAR
ShowPage("Inicio")

print("MEGADIEGOOFICIAL HUB 7.5 CARGADO")
loadstring(game:HttpGet("https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"))()