
--[[
========================================================
       MEGADIEGOOFICIAL HUB 8.9 NAVIDAD
       CREADOR: DIEGOTOPA865
       PLATAFORMA: ANDROID + iOS
       64 PESTAÑAS
       INTERFAZ NAVIDEÑA AZUL NEON
========================================================
]]

-- SERVICIOS
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- CONFIGURACIÓN
local CONFIG = {
    Version = "8.9",
    Transparency = 0.12,
    Animations = true,
    Notifications = true,
    Sound = false,
    Theme = "AZUL",
    Toggles = {}
}

-- COLORES
local COLORS = {
    Background = Color3.fromRGB(8, 10, 20),
    Panel = Color3.fromRGB(15, 20, 38),
    Blue = Color3.fromRGB(0, 110, 255),
    Cyan = Color3.fromRGB(0, 210, 255),
    White = Color3.fromRGB(245, 250, 255),
    Gray = Color3.fromRGB(145, 155, 175),
    Green = Color3.fromRGB(30, 210, 120),
    Red = Color3.fromRGB(240, 65, 75)
}

-- 64 PESTAÑAS
local PAGES = {
    "Inicio",
    "Juegos populares",
    "Juegos menos populares",
    "Todos los juegos",
    "Brookhaven",
    "Blox Fruits",
    "Adopt Me",
    "Grow a Garden",
    "Murder Mystery 2",
    "RIVALS",
    "DOORS",
    "Dress to Impress",
    "Blade Ball",
    "Natural Disaster",
    "Ajustes del juego",
    "Ajustes del script",
    "Favoritos",
    "Buscador de juegos",
    "Historial",
    "Recomendaciones",
    "Información",
    "Servicios de Mega",
    "Acerca de Mega",
    "Novedades",
    "Actualizaciones",
    "Ayuda",
    "Controles",
    "Interfaz",
    "Temas",
    "Colores",
    "Transparencia",
    "Animaciones",
    "Notificaciones",
    "Sonido",
    "Accesibilidad",
    "Rendimiento",
    "Dispositivo",
    "Pantalla",
    "Idioma",
    "Privacidad",
    "Seguridad",
    "Configuración general",
    "Guardar configuración",
    "Restablecer configuración",
    "Créditos",
    "Creador",
    "Comunidad",
    "YouTube",
    "TikTok",
    "GitHub",
    "Eventos",
    "Navidad",
    "Regalos",
    "Copos de nieve",
    "Luces navideñas",
    "Árbol de Navidad",
    "Personalización",
    "Mis opciones",
    "Herramientas",
    "Prueba de controles",
    "Estado del menú",
    "Soporte",
    "Acerca del Hub",
    "Salir"
}

-- DESCRIPCIONES
local DESCRIPTIONS = {
    ["Inicio"] = "Bienvenido a MEGADIEGOOFICIAL HUB 8.9.",
    ["Juegos populares"] = "Explora una lista de juegos populares de Roblox.",
    ["Juegos menos populares"] = "Descubre otros juegos para explorar.",
    ["Todos los juegos"] = "Consulta las categorías de juegos disponibles.",
    ["Ajustes del juego"] = "Opciones informativas para organizar tu experiencia.",
    ["Ajustes del script"] = "Personaliza el funcionamiento de la interfaz.",
    ["Favoritos"] = "Tu espacio para organizar tus juegos favoritos.",
    ["Servicios de Mega"] = "Información sobre los servicios de Mega.",
    ["Acerca de Mega"] = "MEGADIEGOOFICIAL es un proyecto creado por DIEGOTOPA865.",
    ["Navidad"] = "¡Disfruta de la decoración navideña!",
    ["Créditos"] = "Creador: DIEGOTOPA865.",
    ["Acerca del Hub"] = "MEGADIEGOOFICIAL HUB versión 8.9."
}

-- FUNCIONES GENERALES
local function create(class, properties, parent)
    local object = Instance.new(class)
    for property, value in pairs(properties) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local function corner(object, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, object)
end

local function stroke(object, color, thickness)
    create("UIStroke", {
        Color = color or COLORS.Cyan,
        Thickness = thickness or 1,
        Transparency = 0.15
    }, object)
end

local function notify(message)
    if not CONFIG.Notifications then return end
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "MEGADIEGOOFICIAL 8.9",
            Text = message,
            Duration = 3
        })
    end)
end

-- CARGA
local oldGui
pcall(function()
    oldGui = CoreGui:FindFirstChild("MegaDiegoHub89")
    if oldGui then oldGui:Destroy() end
end)

local ScreenGui = create("ScreenGui", {
    Name = "MegaDiegoHub89",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, CoreGui)

local Loading = create("Frame", {
    Size = UDim2.new(0, 300, 0, 130),
    Position = UDim2.new(0.5, -150, 0.5, -65),
    BackgroundColor3 = COLORS.Background,
    BackgroundTransparency = 0.05
}, ScreenGui)
corner(Loading, 14)
stroke(Loading, COLORS.Cyan, 2)

create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 40),
    BackgroundTransparency = 1,
    Text = "🎄 MEGADIEGOOFICIAL 8.9",
    TextColor3 = COLORS.White,
    Font = Enum.Font.GothamBold,
    TextSize = 17
}, Loading)

local LoadBarBack = create("Frame", {
    Size = UDim2.new(0.85, 0, 0, 13),
    Position = UDim2.new(0.075, 0, 0.55, 0),
    BackgroundColor3 = COLORS.Panel
}, Loading)
corner(LoadBarBack, 8)

local LoadBar = create("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = COLORS.Cyan
}, LoadBarBack)
corner(LoadBar, 8)

local LoadText = create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0.72, 0),
    BackgroundTransparency = 1,
    Text = "CARGANDO... 0%",
    TextColor3 = COLORS.White,
    Font = Enum.Font.Gotham,
    TextSize = 13
}, Loading)

for i = 1, 100 do
    LoadBar.Size = UDim2.new(i / 100, 0, 1, 0)
    LoadText.Text = "CARGANDO... " .. i .. "%"
    task.wait(0.015)
end

task.wait(0.3)
Loading:Destroy()

-- VENTANA PRINCIPAL
local Main = create("Frame", {
    Name = "Main",
    Size = UDim2.new(0.92, 0, 0.78, 0),
    Position = UDim2.new(0.04, 0, 0.11, 0),
    BackgroundColor3 = COLORS.Background,
    BackgroundTransparency = CONFIG.Transparency,
    ClipsDescendants = true
}, ScreenGui)
corner(Main, 14)
stroke(Main, COLORS.Blue, 2)

-- CABECERA
local Header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = COLORS.Panel,
    BackgroundTransparency = 0.05
}, Main)

local HeaderTitle = create("TextLabel", {
    Size = UDim2.new(0.7, 0, 1, 0),
    Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1,
    Text = "🎄 MEGADIEGOOFICIAL HUB 8.9",
    TextColor3 = COLORS.White,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = create("TextButton", {
    Size = UDim2.new(0, 38, 0, 32),
    Position = UDim2.new(1, -88, 0, 8),
    BackgroundColor3 = COLORS.Blue,
    Text = "—",
    TextColor3 = COLORS.White,
    Font = Enum.Font.GothamBold,
    TextSize = 20
}, Header)
corner(Minimize, 8)

local Close = create("TextButton", {
    Size = UDim2.new(0, 38, 0, 32),
    Position = UDim2.new(1, -44, 0, 8),
    BackgroundColor3 = COLORS.Red,
    Text = "X",
    TextColor3 = COLORS.White,
    Font = Enum.Font.GothamBold,
    TextSize = 16
}, Header)
corner(Close, 8)

-- MENÚ LATERAL
local Side = create("ScrollingFrame", {
    Size = UDim2.new(0.34, 0, 1, -58),
    Position = UDim2.new(0, 5, 0, 53),
    BackgroundColor3 = COLORS.Panel,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = COLORS.Cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0)
}, Main)
corner(Side, 9)

local SideLayout = create("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Side)

create("UIPadding", {
    PaddingTop = UDim.new(0, 7),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5)
}, Side)

-- CONTENIDO
local Content = create("Frame", {
    Size = UDim2.new(0.64, -5, 1, -58),
    Position = UDim2.new(0.35, 2, 0, 53),
    BackgroundColor3 = COLORS.Panel,
    BackgroundTransparency = 0.12
}, Main)
corner(Content, 9)

local PageTitle = create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.new(0, 10, 0, 5),
    BackgroundTransparency = 1,
    Text = "INICIO",
    TextColor3 = COLORS.Cyan,
    TextSize = 18,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local PageDescription = create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 65),
    Position = UDim2.new(0, 10, 0, 48),
    BackgroundTransparency = 1,
    Text = "Bienvenido a MEGADIEGOOFICIAL HUB 8.9.",
    TextColor3 = COLORS.White,
    TextSize = 13,
    Font = Enum.Font.Gotham,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top
}, Content)

local Options = create("ScrollingFrame", {
    Size = UDim2.new(1, -16, 1, -125),
    Position = UDim2.new(0, 8, 0, 115),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = COLORS.Cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0)
}, Content)

local OptionLayout = create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Options)

create("UIPadding", {
    PaddingTop = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 8)
}, Options)

local function clearOptions()
    for _, child in ipairs(Options:GetChildren()) do
        if child:IsA("GuiObject") and child ~= OptionLayout then
            child:Destroy()
        end
    end
end

local function addInfo(text)
    local label = create("TextLabel", {
        Size = UDim2.new(1, -8, 0, 55),
        BackgroundColor3 = COLORS.Background,
        BackgroundTransparency = 0.15,
        Text = text,
        TextColor3 = COLORS.White,
        TextSize = 13,
        Font = Enum.Font.Gotham,
        TextWrapped = true
    }, Options)
    corner(label, 8)
end

local function addButton(text, callback)
    local button = create("TextButton", {
        Size = UDim2.new(1, -8, 0, 39),
        BackgroundColor3 = COLORS.Blue,
        Text = text,
        TextColor3 = COLORS.White,
        TextSize = 13,
        Font = Enum.Font.GothamBold
    }, Options)
    corner(button, 8)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function addToggle(name, defaultValue, callback)
    local enabled = CONFIG.Toggles[name]
    if enabled == nil then
        enabled = defaultValue or false
    end

    local button = create("TextButton", {
        Size = UDim2.new(1, -8, 0, 39),
        BackgroundColor3 = enabled and COLORS.Green or COLORS.Blue,
        TextColor3 = COLORS.White,
        TextSize = 12,
        Font = Enum.Font.GothamBold
    }, Options)
    corner(button, 8)

    local function refresh()
        button.Text = name .. " : " .. (enabled and "ACTIVADO" or "DESACTIVADO")
        button.BackgroundColor3 = enabled and COLORS.Green or COLORS.Blue
        CONFIG.Toggles[name] = enabled
    end

    refresh()

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        refresh()
        if callback then callback(enabled) end
    end)
end

-- CONTENIDO DE CADA PÁGINA
local function showPage(pageName)
    PageTitle.Text = string.upper(pageName)
    PageDescription.Text = DESCRIPTIONS[pageName] or
        ("Sección " .. pageName .. " de MEGADIEGOOFICIAL HUB 8.9.")

    clearOptions()

    if pageName == "Inicio" then
        addInfo("🎄 ¡Bienvenido! Gracias por usar MEGADIEGOOFICIAL HUB.")
        addInfo("Versión: 8.9 NAVIDAD")
        addInfo("Creador: DIEGOTOPA865")
        addInfo("Plataforma: Android + iOS")
        addInfo("Pestañas disponibles: 64")
        addButton("VER SERVICIOS DE MEGA", function()
            showPage("Servicios de Mega")
        end)

    elseif pageName == "Juegos populares" then
        for _, gameName in ipairs({
            "Brookhaven", "Blox Fruits", "Adopt Me",
            "Grow a Garden", "Murder Mystery 2",
            "RIVALS", "DOORS", "Dress to Impress",
            "Blade Ball", "Natural Disaster Survival"
        }) do
            addButton("🎮 " .. gameName, function()
                notify("Juego seleccionado: " .. gameName)
            end)
        end

    elseif pageName == "Juegos menos populares" then
        for _, gameName in ipairs({
            "Epic Minigames", "Work at a Pizza Place",
            "Tower of Hell", "Fishing Simulator",
            "Speed Run 4", "Hide and Seek Extreme"
        }) do
            addButton("🎮 " .. gameName, function()
                notify("Seleccionaste " .. gameName)
            end)
        end

    elseif pageName == "Todos los juegos" or pageName == "Buscador de juegos" then
        addInfo("Usa las pestañas de juegos para explorar las categorías disponibles.")
        addButton("JUEGOS POPULARES", function()
            showPage("Juegos populares")
        end)
        addButton("JUEGOS MENOS POPULARES", function()
            showPage("Juegos menos populares")
        end)

    elseif pageName == "Brookhaven"
        or pageName == "Blox Fruits"
        or pageName == "Adopt Me"
        or pageName == "Grow a Garden"
        or pageName == "Murder Mystery 2"
        or pageName == "RIVALS"
        or pageName == "DOORS"
        or pageName == "Dress to Impress"
        or pageName == "Blade Ball"
        or pageName == "Natural Disaster" then

        addInfo("Juego seleccionado: " .. pageName)
        addInfo("Esta sección contiene información y opciones de interfaz.")
        addToggle("Mostrar información del juego", true)
        addToggle("Recordar juego seleccionado", false)

    elseif pageName == "Ajustes del juego" then
        addToggle("Mostrar nombre del juego", true)
        addToggle("Mostrar información", true)
        addToggle("Notificaciones del juego", true)

    elseif pageName == "Ajustes del script" then
        addToggle("Animaciones", CONFIG.Animations, function(value)
            CONFIG.Animations = value
        end)
        addToggle("Notificaciones", CONFIG.Notifications, function(value)
            CONFIG.Notifications = value
        end)
        addToggle("Sonido", CONFIG.Sound, function(value)
            CONFIG.Sound = value
        end)

    elseif pageName == "Favoritos" then
        addInfo("Tus favoritos se pueden organizar desde las secciones de juegos.")
        addButton("IR A JUEGOS POPULARES", function()
            showPage("Juegos populares")
        end)

    elseif pageName == "Servicios de Mega" then
        addInfo("💙 MEGA ofrece una interfaz para organizar tus opciones.")
        addInfo("🎮 Secciones de juegos")
        addInfo("⚙️ Ajustes de interfaz")
        addInfo("🎄 Personalización navideña")
        addInfo("📱 Diseño para dispositivos móviles")

    elseif pageName == "Acerca de Mega" then
        addInfo("MEGADIEGOOFICIAL es un proyecto de DIEGOTOPA865.")
        addInfo("Su objetivo es ofrecer un menú organizado y personalizable.")

    elseif pageName == "Créditos" or pageName == "Creador" then
        addInfo("CREADOR: DIEGOTOPA865")
        addInfo("PROYECTO: MEGADIEGOOFICIAL HUB")
        addInfo("VERSIÓN: 8.9 NAVIDAD")

    elseif pageName == "YouTube" then
        addInfo("YouTube: Diego Topa 865")
        addButton("COPIAR NOMBRE DEL CANAL", function()
            if setclipboard then
                pcall(setclipboard, "Diego Topa 865")
                notify("Nombre copiado")
            else
                notify("Copia el nombre: Diego Topa 865")
            end
        end)

    elseif pageName == "TikTok" then
        addInfo("TikTok: Diegotopa865oficial")

    elseif pageName == "GitHub" then
        addInfo("Repositorio de MegaDiegoOficial Hub:")
        addInfo("github.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub")

    elseif pageName == "Temas" or pageName == "Colores" then
        addButton("TEMA AZUL NEÓN", function()
            Main.BackgroundColor3 = COLORS.Background
            notify("Tema azul seleccionado")
        end)
        addButton("TEMA NAVIDAD", function()
            Main.BackgroundColor3 = Color3.fromRGB(12, 20, 35)
            notify("Tema navideño seleccionado")
        end)

    elseif pageName == "Transparencia" then
        addButton("TRANSPARENCIA BAJA", function()
            Main.BackgroundTransparency = 0.05
        end)
        addButton("TRANSPARENCIA MEDIA", function()
            Main.BackgroundTransparency = 0.15
        end)
        addButton("TRANSPARENCIA ALTA", function()
            Main.BackgroundTransparency = 0.30
        end)

    elseif pageName == "Interfaz" then
        addToggle("Mostrar interfaz", true, function(value)
            Main.Visible = value
        end)

    elseif pageName == "Pantalla" then
        addInfo("La interfaz se adapta al tamaño de pantalla disponible.")
        addToggle("Ajuste móvil", true)

    elseif pageName == "Idioma" then
        addInfo("Idioma actual: ESPAÑOL")
        addButton("ESPAÑOL", function()
            notify("Español seleccionado")
        end)

    elseif pageName == "Guardar configuración" then
        addInfo("Los ajustes permanecen activos mientras el menú esté abierto.")
        addButton("CONFIRMAR CONFIGURACIÓN", function()
            notify("Configuración confirmada")
        end)

    elseif pageName == "Restablecer configuración" then
        addButton("RESTABLECER AJUSTES", function()
            CONFIG.Toggles = {}
            CONFIG.Animations = true
            CONFIG.Notifications = true
            CONFIG.Sound = false
            notify("Ajustes restablecidos")
            showPage(pageName)
        end)

    elseif pageName == "Controles" or pageName == "Prueba de controles" then
        addInfo("Prueba los botones de esta sección.")
        addButton("PROBAR BOTÓN", function()
            notify("¡El botón funciona!")
        end)
        addToggle("Prueba de interruptor", false)

    elseif pageName == "Estado del menú" then
        addInfo("Estado: ACTIVO")
        addInfo("Versión: 8.9")
        addInfo("Pestañas: " .. #PAGES)

    elseif pageName == "Salir" then
        addButton("CERRAR MEGADIEGOOFICIAL HUB", function()
            ScreenGui:Destroy()
        end)

    else
        addInfo("Sección: " .. pageName)
        addInfo("Personaliza las opciones disponibles.")
        addToggle("Activar opción de " .. pageName, false)
        addToggle("Mostrar información", true)
        addButton("CONFIRMAR", function()
            notify("Opción confirmada")
        end)
    end

    task.defer(function()
        Options.CanvasSize = UDim2.new(0, 0, 0, OptionLayout.AbsoluteContentSize.Y + 15)
    end)
end

-- CREAR LAS 64 PESTAÑAS
for index, pageName in ipairs(PAGES) do
    local tab = create("TextButton", {
        Name = "Tab" .. index,
        Size = UDim2.new(1, -3, 0, 34),
        BackgroundColor3 = COLORS.Background,
        BackgroundTransparency = 0.1,
        Text = string.format("%02d  %s", index, pageName),
        TextColor3 = COLORS.White,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextWrapped = true,
        LayoutOrder = index
    }, Side)
    corner(tab, 7)

    tab.MouseButton1Click:Connect(function()
        showPage(pageName)
    end)
end

SideLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Side.CanvasSize = UDim2.new(0, 0, 0, SideLayout.AbsoluteContentSize.Y + 15)
end)

-- MINIMIZAR Y CERRAR
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Side.Visible = not minimized
    Content.Visible = not minimized
    Main.Size = minimized
        and UDim2.new(0.92, 0, 0, 48)
        or UDim2.new(0.92, 0, 0.78, 0)
    Minimize.Text = minimized and "+" or "—"
end)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    notify("¡Gracias por usar Mega!")
end)

-- MOVER VENTANA CON EL DEDO
local dragging = false
local dragStart
local startPosition
mostrarInicio()
Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart =