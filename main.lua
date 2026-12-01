
--[[
========================================================
       MEGADIEGOOFICIAL HUB 7.8 NAVIDAD
       CREADOR: DIEGOTOPA865
       PLATAFORMA: ANDROID + iOS
       64 PESTAÑAS
       INTERFAZ AZUL NEON NAVIDEÑA
========================================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- LIMPIAR VERSIÓN ANTERIOR
local old = PlayerGui:FindFirstChild("MegaDiegoHub78")
if old then old:Destroy() end

-- CONFIGURACIÓN
local Settings = {
    Transparency = 0.12,
    TextSize = 14,
    Compact = false,
    Animations = true,
    Snow = true,
    Notifications = true,
    FloatingButton = true,
    Theme = "AZUL NEON"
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

-- 64 PESTAÑAS
local Pages = {
    "Inicio",
    "Centro de servicios",
    "Acerca de Mega",
    "Información general",
    "Novedades",
    "Estado del servicio",
    "Ayuda",
    "Preguntas frecuentes",
    "Soporte",
    "Contacto",
    "Guía de uso",
    "Créditos",
    "Ajustes principales",
    "Apariencia",
    "Tema de color",
    "Transparencia",
    "Tamaño de ventana",
    "Modo compacto",
    "Tamaño de texto",
    "Animaciones",
    "Efectos visuales",
    "Nieve navideña",
    "Notificaciones",
    "Sonidos de interfaz",
    "Idioma",
    "Accesibilidad",
    "Contraste",
    "Rendimiento",
    "Uso de memoria",
    "Optimización visual",
    "Controles táctiles",
    "Gestos",
    "Botón flotante",
    "Ventana principal",
    "Posición de ventana",
    "Restablecer diseño",
    "Guardar configuración",
    "Cargar configuración",
    "Perfil local",
    "Preferencias",
    "Privacidad",
    "Permisos",
    "Seguridad",
    "Diagnóstico",
    "Comprobar interfaz",
    "Estado de conexión",
    "Prueba de botones",
    "Prueba de texto",
    "Prueba de colores",
    "Centro de ayuda",
    "Consejos",
    "Atajos",
    "Actualizaciones",
    "Versión instalada",
    "Historial de versiones",
    "Avisos",
    "Comunidad",
    "Servicios Mega",
    "Herramientas Mega",
    "Personalización",
    "Panel rápido",
    "Información del creador",
    "Agradecimientos",
    "Salir"
}

-- DESCRIPCIONES
local Descriptions = {
    ["Inicio"] = "Bienvenido a la nueva versión 7.8 de Mega Hub.",
    ["Centro de servicios"] = "Accede a los diferentes servicios disponibles de Mega.",
    ["Acerca de Mega"] = "Conoce los servicios, objetivos y características de Mega.",
    ["Información general"] = "Información general de la interfaz y sus funciones.",
    ["Novedades"] = "Consulta las novedades de esta versión.",
    ["Estado del servicio"] = "Estado local de los componentes de la interfaz.",
    ["Ayuda"] = "Encuentra orientación para utilizar Mega Hub.",
    ["Preguntas frecuentes"] = "Respuestas a preguntas habituales.",
    ["Soporte"] = "Información para solicitar asistencia.",
    ["Contacto"] = "Información de contacto del proyecto.",
    ["Guía de uso"] = "Guía básica para navegar por las pestañas.",
    ["Créditos"] = "Créditos del proyecto Mega Hub.",
    ["Ajustes principales"] = "Controla las preferencias principales.",
    ["Apariencia"] = "Personaliza el aspecto de la ventana.",
    ["Tema de color"] = "Consulta el tema azul neón de Mega.",
    ["Transparencia"] = "Modifica la transparencia de la ventana.",
    ["Tamaño de ventana"] = "Controla el tamaño de la interfaz.",
    ["Modo compacto"] = "Activa una ventana de tamaño reducido.",
    ["Tamaño de texto"] = "Cambia el tamaño de las letras.",
    ["Animaciones"] = "Activa o desactiva las animaciones.",
    ["Efectos visuales"] = "Configura los efectos de la interfaz.",
    ["Nieve navideña"] = "Controla el efecto de nieve navideña.",
    ["Notificaciones"] = "Configura los avisos de Mega.",
    ["Sonidos de interfaz"] = "Preferencias de sonido de la interfaz.",
    ["Idioma"] = "Idioma de los textos de Mega.",
    ["Accesibilidad"] = "Opciones para facilitar la navegación.",
    ["Contraste"] = "Consulta las opciones de contraste.",
    ["Rendimiento"] = "Información del rendimiento visual.",
    ["Uso de memoria"] = "Información de uso de recursos.",
    ["Optimización visual"] = "Opciones para simplificar los efectos.",
    ["Controles táctiles"] = "Controles adaptados a pantallas táctiles.",
    ["Gestos"] = "Información de gestos de navegación.",
    ["Botón flotante"] = "Controla el botón flotante de Mega.",
    ["Ventana principal"] = "Opciones de la ventana principal.",
    ["Posición de ventana"] = "Información para mover la ventana.",
    ["Restablecer diseño"] = "Restaura el diseño inicial.",
    ["Guardar configuración"] = "Consulta las preferencias actuales.",
    ["Cargar configuración"] = "Restaura los valores predeterminados.",
    ["Perfil local"] = "Información del perfil de esta sesión.",
    ["Preferencias"] = "Resumen de las preferencias de usuario.",
    ["Privacidad"] = "Información sobre el funcionamiento local.",
    ["Permisos"] = "Información sobre permisos de interfaz.",
    ["Seguridad"] = "Información de seguridad del proyecto.",
    ["Diagnóstico"] = "Consulta el diagnóstico de la interfaz.",
    ["Comprobar interfaz"] = "Comprueba que la ventana siga activa.",
    ["Estado de conexión"] = "Estado de los componentes locales.",
    ["Prueba de botones"] = "Prueba los botones de demostración.",
    ["Prueba de texto"] = "Comprueba la visualización del texto.",
    ["Prueba de colores"] = "Muestra los colores del tema.",
    ["Centro de ayuda"] = "Acceso a información de ayuda.",
    ["Consejos"] = "Consejos para navegar por Mega.",
    ["Atajos"] = "Información sobre controles disponibles.",
    ["Actualizaciones"] = "Información de la versión instalada.",
    ["Versión instalada"] = "MEGADIEGOOFICIAL HUB 7.8.",
    ["Historial de versiones"] = "Versión anterior: 7.7. Versión actual: 7.8.",
    ["Avisos"] = "Avisos generales de Mega Hub.",
    ["Comunidad"] = "Información de la comunidad del proyecto.",
    ["Servicios Mega"] = "Consulta los servicios de Mega.",
    ["Herramientas Mega"] = "Herramientas de personalización de interfaz.",
    ["Personalización"] = "Personaliza la presentación de Mega.",
    ["Panel rápido"] = "Acceso rápido a los ajustes principales.",
    ["Información del creador"] = "Creador: DIEGOTOPA865.",
    ["Agradecimientos"] = "Gracias por utilizar los servicios de Mega.",
    ["Salir"] = "Cierra Mega Hub."
}

-- CREAR OBJETOS
local function Create(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 9)
    }, obj)
end

local function Stroke(obj, color, thickness)
    Create("UIStroke", {
        Color = color or Colors.Blue,
        Thickness = thickness or 1
    }, obj)
end

-- PANTALLA
local ScreenGui = Create("ScreenGui", {
    Name = "MegaDiegoHub78",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

-- CARGA
local Loading = Create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    ZIndex = 100
}, ScreenGui)

local LoadingTitle = Create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 55),
    Position = UDim2.new(0, 0, 0.32, 0),
    BackgroundTransparency = 1,
    Text = "🎄 MEGADIEGOOFICIAL 7.8",
    TextColor3 = Colors.White,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    ZIndex = 101
}, Loading)

local LoadingStatus = Create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    Position = UDim2.new(0, 0, 0.43, 0),
    BackgroundTransparency = 1,
    Text = "CARGANDO...",
    TextColor3 = Colors.Cyan,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ZIndex = 101
}, Loading)

local BarBack = Create("Frame", {
    Size = UDim2.new(0.72, 0, 0, 15),
    Position = UDim2.new(0.14, 0, 0.51, 0),
    BackgroundColor3 = Colors.Panel,
    BorderSizePixel = 0,
    ZIndex = 101
}, Loading)
Corner(BarBack, 10)

local Bar = Create("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Colors.Cyan,
    BorderSizePixel = 0,
    ZIndex = 102
}, BarBack)
Corner(Bar, 10)

local Percent = Create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    Position = UDim2.new(0, 0, 0.55, 0),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = Colors.White,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ZIndex = 101
}, Loading)

for i = 1, 100 do
    Bar.Size = UDim2.new(i / 100, 0, 1, 0)
    Percent.Text = i .. "%"
    task.wait(0.025)
end

LoadingStatus.Text = "¡MEGA CARGADO!"

task.wait(0.4)
Loading:Destroy()

-- VENTANA PRINCIPAL
local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.new(0.94, 0, 0.80, 0),
    Position = UDim2.new(0.03, 0, 0.10, 0),
    BackgroundColor3 = Colors.Background,
    BackgroundTransparency = Settings.Transparency,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, ScreenGui)

Corner(Main, 15)
Stroke(Main, Colors.Blue, 2)

-- ENCABEZADO
local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = Colors.Panel,
    BorderSizePixel = 0
}, Main)

local Title = Create("TextLabel", {
    Size = UDim2.new(0.70, 0, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "🎄 MEGADIEGOOFICIAL 7.8",
    TextColor3 = Colors.White,
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = Create("TextButton", {
    Size = UDim2.new(0, 35, 0, 32),
    Position = UDim2.new(1, -80, 0.5, -16),
    BackgroundColor3 = Colors.Blue,
    Text = "—",
    TextColor3 = Colors.White,
    TextSize = 19,
    Font = Enum.Font.GothamBold
}, Header)
Corner(Minimize, 8)

local Close = Create("TextButton", {
    Size = UDim2.new(0, 35, 0, 32),
    Position = UDim2.new(1, -40, 0.5, -16),
    BackgroundColor3 = Colors.Red,
    Text = "X",
    TextColor3 = Colors.White,
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, Header)
Corner(Close, 8)

-- NOTIFICACIONES
local function Notify(message)
    if not Settings.Notifications then return end

    local notification = Create("TextLabel", {
        Size = UDim2.new(0.78, 0, 0, 42),
        Position = UDim2.new(0.11, 0, 0.04, 0),
        BackgroundColor3 = Colors.Panel,
        Text = tostring(message),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.GothamBold,
        TextWrapped = true,
        ZIndex = 90
    }, ScreenGui)

    Corner(notification, 9)
    Stroke(notification, Colors.Cyan, 1)

    task.delay(2.5, function()
        if notification.Parent then
            notification:Destroy()
        end
    end)
end

-- MENÚ LATERAL
local Sidebar = Create("ScrollingFrame", {
    Size = UDim2.new(0.34, 0, 1, -60),
    Position = UDim2.new(0, 0, 0, 57),
    BackgroundColor3 = Colors.Panel,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Colors.Cyan,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0)
}, Main)

Create("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 7),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 8)
}, Sidebar)

-- PANEL DE CONTENIDO
local Content = Create("Frame", {
    Size = UDim2.new(0.66, -4, 1, -60),
    Position = UDim2.new(0.34, 4, 0, 57),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
}, Main)

local PageTitle = Create("TextLabel", {
    Size = UDim2.new(1, -10, 0, 38),
    Position = UDim2.new(0, 5, 0, 0),
    BackgroundTransparency = 1,
    Text = "INICIO",
    TextColor3 = Colors.Cyan,
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextWrapped = true
}, Content)

local PageScroll = Create("ScrollingFrame", {
    Size = UDim2.new(1, -8, 1, -43),
    Position = UDim2.new(0, 4, 0, 41),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Colors.Cyan,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0)
}, Content)

Create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, PageScroll)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 12)
}, PageScroll)

-- ELEMENTOS DE PÁGINA
local function ClearPage()
    for _, child in ipairs(PageScroll:GetChildren()) do
        if child:IsA("GuiObject")
            and child.Name ~= "UIListLayout"
            and child.Name ~= "UIPadding" then
            child:Destroy()
        end
    end
end

local function AddLabel(message)
    local label = Create("TextLabel", {
        Size = UDim2.new(1, -5, 0, 48),
        BackgroundTransparency = 1,
        Text = tostring(message),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, PageScroll)
    return label
end

local function AddButton(message, callback)
    local button = Create("TextButton", {
        Size = UDim2.new(1, -5, 0, 43),
        BackgroundColor3 = Colors.Panel,
        BackgroundTransparency = 0.03,
        Text = tostring(message),
        TextColor3 = Colors.White,
        TextSize = Settings.TextSize,
        Font = Enum.Font.GothamBold,
        TextWrapped = true
    }, PageScroll)

    Corner(button, 9)
    Stroke(button, Colors.Blue, 1)

    button.Activated:Connect(function()
        if callback then callback() end
    end)

    return button
end

local ShowPage

-- AJUSTES FUNCIONALES
local function ShowSettings()
    AddLabel("⚙️ PERSONALIZA TU MEGA HUB")

    AddButton("🌑 Transparencia: " ..
        math.floor(Settings.Transparency * 100) .. "%", function()
        Settings.Transparency = Settings.Transparency + 0.1
        if Settings.Transparency > 0.5 then
            Settings.Transparency = 0
        end
        Main.BackgroundTransparency = Settings.Transparency
        ShowPage("Ajustes principales")
    end)

    AddButton("📐 Modo compacto: " ..
        (Settings.Compact and "ACTIVADO" or "DESACTIVADO"), function()
        Settings.Compact = not Settings.Compact
        if Settings.Compact then
            Main.Size = UDim2.new(0.84, 0, 0.68, 0)
            Main.Position = UDim2.new(0.08, 0, 0.16, 0)
        else
            Main.Size = UDim2.new(0.94, 0, 0.80, 0)
            Main.Position = UDim2.new(0.03, 0, 0.10, 0)
        end
        ShowPage("Ajustes principales")
    end)

    AddButton("❄️ Nieve: " ..
        (Settings.Snow and "ACTIVADA" or "DESACTIVADA"), function()
        Settings.Snow = not Settings.Snow
        ShowPage("Ajustes principales")
    end)

    AddButton("✨ Animaciones: " ..
        (Settings.Animations and "ACTIVADAS" or "DESACTIVADAS"), function()
        Settings.Animations = not Settings.Animations
        ShowPage("Ajustes principales")
    end)

    AddButton("🔔 Notificaciones: " ..
        (Settings.Notifications and "ACTIVADAS" or "DESACTIVADAS"), function()
        Settings.Notifications = not Settings.Notifications
        ShowPage("Ajustes principales")
    end)

    AddButton("🔠 Tamaño del texto: " .. Settings.TextSize, function()
        Settings.TextSize = Settings.TextSize + 1
        if Settings.TextSize > 18 then Settings.TextSize = 12 end
        ShowPage("Ajustes principales")
    end)

    AddButton("🔵 Restablecer ajustes", function()
        Settings.Transparency = 0.12
        Settings.TextSize = 14
        Settings.Compact = false
        Settings.Animations = true
        Settings.Snow = true
        Settings.Notifications = true

        Main.BackgroundTransparency = Settings.Transparency
        Main.Size = UDim2.new(0.94, 0, 0.80, 0)
        Main.Position = UDim2.new(0.03, 0, 0.10, 0)

        ShowPage("Ajustes principales")
        Notify("Ajustes restablecidos")
    end)
end

-- MOSTRAR PÁGINAS
ShowPage = function(pageName)
    if pageName == "Salir" then
        ScreenGui:Destroy()
        return
    end

    PageTitle.Text = string.upper(pageName)
    ClearPage()

    AddLabel("💙 " .. pageName)
    AddLabel(Descriptions[pageName] or "Servicio de Mega Hub.")
    AddLabel("MEGADIEGOOFICIAL HUB 7.8")
    AddLabel("CREADOR: DIEGOTOPA865")
    AddLabel("PLATAFORMA: ANDROID + iOS")

    if pageName == "Inicio" then
        AddLabel("🎄 ¡BIENVENIDO A MEGA!")
        AddLabel("❄️ Edición especial azul neón.")
        AddLabel("64 pestañas disponibles.")
        AddLabel("Estado: INTERFAZ CARGADA")
        AddButton("⚙️ Abrir ajustes", function()
            ShowPage("Ajustes principales")
        end)
        AddButton("💙 Acerca de Mega", function()
            ShowPage("Acerca de Mega")
        end)

    elseif pageName == "Ajustes principales"
        or pageName == "Apariencia"
        or pageName == "Personalización"
        or pageName == "Panel rápido" then

        ShowSettings()

    elseif pageName == "Transparencia" then
        AddButton("Cambiar transparencia", function()
            Settings.Transparency = (Settings.Transparency + 0.1) % 0.6
            Main.BackgroundTransparency = Settings.Transparency
            Notify("Transparencia actualizada")
            ShowPage(pageName)
        end)

    elseif pageName == "Tamaño de texto" then
        AddButton("Aumentar tamaño", function()
            Settings.TextSize = math.min(Settings.TextSize + 1, 20)
            ShowPage(pageName)
        end)
        AddButton("Reducir tamaño", function()
            Settings.TextSize = math.max(Settings.TextSize - 1, 10)
            ShowPage(pageName)
        end)

    elseif pageName == "Nieve navideña" then
        AddButton("Activar / desactivar nieve", function()
            Settings.Snow = not Settings.Snow
            Notify(Settings.Snow and "Nieve activada" or "Nieve desactivada")
            ShowPage(pageName)
        end)

    elseif pageName == "Notificaciones" then
        AddButton("Activar / desactivar avisos", function()
            Settings.Notifications = not Settings.Notifications
            ShowPage(pageName)
            Notify("Preferencia actualizada")
        end)

    elseif pageName == "Animaciones" then
        AddButton("Activar / desactivar animaciones", function()
            Settings.Animations = not Settings.Animations
            ShowPage(pageName)
        end)

    elseif pageName == "Modo compacto" then
        AddButton("Cambiar modo compacto", function()
            Settings.Compact = not Settings.Compact
            Main.Size = Settings.Compact
                and UDim2.new(0.84, 0, 0.68, 0)
                or UDim2.new(0.94, 0, 0.80, 0)
            ShowPage(pageName)
        end)

    elseif pageName == "Comprobar interfaz"
        or pageName == "Diagnóstico"
        or pageName == "Estado del servicio" then

        AddButton("🔍 Ejecutar comprobación", function()
            local ok = ScreenGui.Parent ~= nil
            Notify(ok and "Interfaz funcionando" or "Error de interfaz")
        end)

    elseif pageName == "Prueba de botones" then
        AddButton("Probar botón azul", function()
            Notify("¡Botón funcionando!")
        end)

    elseif pageName == "Prueba de co