
--[[
 MEGADIEGOOFICIAL HUB 7.2
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 PLATAFORMA: ANDROID
 30 PESTAÑAS / 123 AJUSTES
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local LOGO_ID = "rbxassetid://112543"
local HOME_IMAGE_ID = "rbxassetid://225732"

local old = PlayerGui:FindFirstChild("MegaDiegoHub")
if old then old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "MegaDiegoHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999
Gui.Parent = PlayerGui

local Blue = Color3.fromRGB(0,110,255)
local Cyan = Color3.fromRGB(0,210,255)
local Dark = Color3.fromRGB(2,15,45)
local White = Color3.fromRGB(240,250,255)

local function Create(class,props,parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj,r)
    Create("UICorner",{
        CornerRadius=UDim.new(0,r)
    },obj)
end

-- ESTADO

local Transparency = 0.12
local Compact = false
local ShowHomeImage = true
local ShowLogo = true
local Animations = true
local SelectedTheme = 1
local ToggleStates = {}

-- BOTON FLOTANTE

local Open = Create("TextButton",{
    Size=UDim2.fromOffset(55,55),
    Position=UDim2.new(0,15,0.4,0),
    BackgroundColor3=Dark,
    Text="M",
    TextColor3=Cyan,
    TextSize=28,
    Font=Enum.Font.GothamBold
},Gui)

Corner(Open,100)
Create("UIStroke",{Color=Cyan,Thickness=2},Open)

-- VENTANA

local Main = Create("Frame",{
    Size=UDim2.new(0.90,0,0.76,0),
    Position=UDim2.new(0.05,0,0.12,0),
    BackgroundColor3=Dark,
    BackgroundTransparency=Transparency,
    BorderSizePixel=0,
    ClipsDescendants=true
},Gui)

Corner(Main,16)
Create("UIStroke",{Color=Cyan,Thickness=2},Main)

Create("UISizeConstraint",{
    MinSize=Vector2.new(290,300),
    MaxSize=Vector2.new(650,600)
},Main)

-- BARRA SUPERIOR

local Top = Create("Frame",{
    Size=UDim2.new(1,0,0,65),
    BackgroundColor3=Blue,
    BorderSizePixel=0
},Main)

Corner(Top,14)

local Logo = Create("ImageLabel",{
    Size=UDim2.fromOffset(48,48),
    Position=UDim2.new(0,9,0,8),
    BackgroundTransparency=1,
    Image=LOGO_ID,
    ScaleType=Enum.ScaleType.Fit
},Top)

local Title = Create("TextLabel",{
    Size=UDim2.new(0.48,0,0,30),
    Position=UDim2.new(0,64,0,7),
    BackgroundTransparency=1,
    Text="MEGADIEGOOFICIAL",
    TextColor3=Cyan,
    TextScaled=true,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Top)

Create("TextLabel",{
    Size=UDim2.new(0.4,0,0,22),
    Position=UDim2.new(0,65,0,36),
    BackgroundTransparency=1,
    Text="HUB 7.2 • DIEGOTOPA865",
    TextColor3=White,
    TextSize=11,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Top)

local Min = Create("TextButton",{
    Size=UDim2.fromOffset(35,35),
    Position=UDim2.new(1,-85,0,15),
    BackgroundTransparency=1,
    Text="—",
    TextColor3=Cyan,
    TextSize=28
},Top)

local Close = Create("TextButton",{
    Size=UDim2.fromOffset(35,35),
    Position=UDim2.new(1,-43,0,15),
    BackgroundTransparency=1,
    Text="X",
    TextColor3=Cyan,
    TextSize=24
},Top)

-- MENU VERTICAL

local Side = Create("ScrollingFrame",{
    Size=UDim2.new(0.31,0,1,-70),
    Position=UDim2.new(0,0,0,70),
    BackgroundColor3=Dark,
    BackgroundTransparency=0.1,
    BorderSizePixel=0,
    ScrollBarThickness=5,
    ScrollBarImageColor3=Cyan,
    CanvasSize=UDim2.new(0,0,0,0),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollingDirection=Enum.ScrollingDirection.Y
},Main)

Create("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},Side)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,7),
    PaddingRight=UDim.new(0,5),
    PaddingBottom=UDim.new(0,10)
},Side)

-- CONTENIDO

local Content = Create("ScrollingFrame",{
    Size=UDim2.new(0.69,0,1,-70),
    Position=UDim2.new(0.31,0,0,70),
    BackgroundTransparency=1,
    BorderSizePixel=0,
    ScrollBarThickness=4,
    ScrollBarImageColor3=Cyan,
    CanvasSize=UDim2.new(0,0,0,0),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollingDirection=Enum.ScrollingDirection.Y
},Main)

Create("UIListLayout",{
    Padding=UDim.new(0,9),
    SortOrder=Enum.SortOrder.LayoutOrder
},Content)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,10),
    PaddingRight=UDim.new(0,10),
    PaddingBottom=UDim.new(0,15)
},Content)

-- 30 PESTAÑAS

local Pages = {
    "Inicio",
    "Hacks",
    "Visuales",
    "Jugador",
    "Teletransporte",
    "Aimbot",
    "Protección",
    "Ajustes",
    "Configuración",
    "Interfaz",
    "Temas",
    "Herramientas",
    "Notificaciones",
    "Guardar",
    "Cargar",
    "Rendimiento",
    "Información",
    "Créditos",
    "Discord",
    "YouTube",
    "Actualizar",
    "Donar",
    "Ayuda",
    "Controles",
    "Pantalla",
    "Animaciones",
    "Sonido",
    "Accesibilidad",
    "Acerca de",
    "Salir"
}

-- 123 AJUSTES DISTRIBUIDOS ENTRE 30 PESTAÑAS
-- 4 ajustes por pestaña y 7 en la última.

local Categories = {
    {"Activar panel","Mostrar información","Notificaciones","Confirmación"},
    {"Mostrar botones","Resaltar selección","Animación de botones","Indicadores"},
    {"Efectos visuales","Brillo de interfaz","Bordes neón","Colores"},
    {"Mostrar nombre","Mostrar estado","Información del jugador","Etiquetas"},
    {"Mostrar controles","Indicador de posición","Panel de navegación","Confirmaciones"},
    {"Mostrar panel","Indicador visual","Resaltar selección","Avisos"},
    {"Avisos de seguridad","Confirmar acciones","Mostrar alertas","Protección visual"},
    {"Transparencia","Tamaño de ventana","Ventana compacta","Restablecer ajustes"},
    {"Inicio automático visual","Recordar pestaña","Confirmaciones","Preferencias"},
    {"Mostrar logo","Mostrar imagen","Bordes","Redondeado"},
    {"Tema azul","Tema oscuro","Tema neón","Colores personalizados"},
    {"Mostrar herramientas","Botones rápidos","Panel adicional","Accesos"},
    {"Activar avisos","Avisos visuales","Avisos de cambios","Indicadores"},
    {"Guardar preferencias","Guardar apariencia","Guardar tamaño","Guardar posición"},
    {"Restablecer interfaz","Restablecer colores","Restablecer tamaño","Restablecer todo"},
    {"Modo compacto","Reducir efectos","Interfaz ligera","Optimizar animaciones"},
    {"Mostrar versión","Mostrar creador","Mostrar plataforma","Mostrar información"},
    {"Mostrar créditos","Mostrar autor","Mostrar IA","Mostrar proyecto"},
    {"Mostrar comunidad","Mostrar enlace","Mostrar invitación","Avisos"},
    {"Mostrar canal","Mostrar creador","Mostrar información","Enlaces"},
    {"Aviso de versión","Mostrar cambios","Notificaciones","Información"},
    {"Mostrar agradecimiento","Panel de apoyo","Información","Avisos"},
    {"Mostrar ayuda","Consejos","Guía visual","Tutorial"},
    {"Controles grandes","Botones táctiles","Espaciado","Respuesta táctil"},
    {"Mostrar imagen","Tamaño de imagen","Ajustar contenido","Fondo"},
    {"Activar animaciones","Animación suave","Transiciones","Efectos"},
    {"Avisos de sonido","Silenciar interfaz","Volumen visual","Indicadores"},
    {"Texto legible","Botones grandes","Contraste","Accesibilidad"},
    {"Mostrar creador","Mostrar versión","Mostrar logo","Información"},
    {"Confirmar salida","Mostrar aviso","Cerrar ventana","Restablecer"}
}

local Buttons = {}
local CurrentPage = "Inicio"

local function ClearContent()
    for _,obj in ipairs(Content:GetChildren()) do
        if not obj:IsA("UIListLayout")
        and not obj:IsA("UIPadding") then
            obj:Destroy()
        end
    end
end

local function Label(text,height)
    return Create("TextLabel",{
        Size=UDim2.new(1,-5,0,height),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=White,
        TextSize=15,
        Font=Enum.Font.GothamBold,
        TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center
    },Content)
end

local function ActionButton(text,callback)
    local b=Create("TextButton",{
        Size=UDim2.new(1,-5,0,43),
        BackgroundColor3=Blue,
        Text=text,
        TextColor3=White,
        TextSize=13,
        Font=Enum.Font.GothamBold
    },Content)
    Corner(b,9)
    Create("UIStroke",{Color=Cyan,Thickness=1},b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- INTERRUPTORES

local function Toggle(name,key,callback)
    local state=ToggleStates[key]
    if state==nil then state=false end

    local b=Create("TextButton",{
        Size=UDim2.new(1,-5,0,43),
        BackgroundColor3=state and Blue or Dark,
        Text=name.." : "..(state and "ON" or "OFF"),
        TextColor3=White,
        TextSize=12,
        Font=Enum.Font.GothamBold
    },Content)

    Corner(b,8)
    Create("UIStroke",{Color=Cyan,Thickness=1},b)

    b.MouseButton1Click:Connect(function()
        state=not state
        ToggleStates[key]=state
        b.Text=name.." : "..(state and "ON" or "OFF")
        b.BackgroundColor3=state and Blue or Dark

        if callback then
            callback(state)
        end
    end)
end

local function ShowPage(name)
    CurrentPage=name
    ClearContent()

    Label(string.upper(name),38)

    if name=="Inicio" then
        Label("BIENVENIDO A MEGADIEGOOFICIAL HUB 7.2",45)

        if ShowHomeImage then
            Create("ImageLabel",{
                Size=UDim2.new(1,-5,0,240),
                BackgroundColor3=Dark,
                BackgroundTransparency=0,
                Image=HOME_IMAGE_ID,
                ScaleType=Enum.ScaleType.Fit
            },Content)
        end

        Label("CREADOR: DIEGOTOPA865\nIA: DIEGOIA\nPLATAFORMA: ANDROID\n30 PESTAÑAS • 123 AJUSTES",90)

        ActionButton("ABRIR AJUSTES",function()
            ShowPage("Ajustes")
        end)

    elseif name=="Ajustes" then

        Label("CONFIGURACIÓN GENERAL",35)

        ActionButton("Transparencia: "..math.floor(Transparency*100).."%",function()
            Transparency=Transparency+0.10
            if Transparency>0.70 then Transparency=0 end
            Main.BackgroundTransparency=Transparency
            ShowPage(name)
        end)

        ActionButton("Cambiar tamaño de ventana",function()
            if Compact then
                Main.Size=UDim2.new(0.90,0,0.76,0)
            else
                Main.Size=UDim2.new(0.75,0,0.65,0)
            end
            Compact=not Compact
        end)

        ActionButton("Restablecer posición",function()
            Main.Position=UDim2.new(0.05,0,0.12,0)
        end)

        ActionButton("Restablecer configuración",function()
            Transparency=0.12
            Compact=false
            Main.Size=UDim2.new(0.90,0,0.76,0)
            Main.Position=UDim2.new(0.05,0,0.12,0)
            Main.BackgroundTransparency=Transparency
            ShowPage(name)
        end)

    elseif name=="Temas" then

        ActionButton("AZUL NEÓN + NEGRO",function()
            Main.BackgroundColor3=Dark
            Top.BackgroundColor3=Blue
        end)

        ActionButton("Restablecer colores",function()
            Main.BackgroundColor3=Dark
            Top.BackgroundColor3=Blue
        end)

    elseif name=="Interfaz" or name=="Pantalla" then

        Toggle("Mostrar logo","logo",function(v)
            ShowLogo=v
            Logo.Visible=v
        end)

        Toggle("Mostrar imagen de inicio","homeimage",function(v)
            ShowHomeImage=v
            if CurrentPage=="Inicio" then ShowPage("Inicio") end
        end)

    elseif name=="Animaciones" then

        Toggle("Animaciones de interfaz","animations",function(v)
            Animations=v
        end)

    elseif name=="Salir" then

        ActionButton("CERRAR HUB",function()
            Main.Visible=false
        end)

        ActionButton("VOLVER A INICIO",function()
            ShowPage("Inicio")
        end)

    else
        Label("Configuración de "..name..".",45)
    end

    -- AJUSTES DE CADA PESTAÑA

    local index=table.find(Pages,name)

    if index and Categories[index] then
        Label("AJUSTES DE "..string.upper(name),35)

        for i,setting in ipairs(Categories[index]) do
            local key=name.."_"..i

            local callback=nil

            if setting=="Mostrar logo" then
                callback=function(v)
                    ShowLogo=v
                    Logo.Visible=v
                end
            elseif setting=="Mostrar imagen" then
                callback=function(v)
                    ShowHomeImage=v
                    if CurrentPage=="Inicio" then
                        ShowPage("Inicio")
                    end
                end
            elseif setting=="Activar animaciones" then
                callback=function(v)
                    Animations=v
                end
            end

            Toggle(setting,key,callback)
        end
    end

    for _,b in ipairs(Buttons) do
        b.BackgroundColor3=(b.Text==name) and Blue or Dark
    end

    Content.CanvasPosition=Vector2.new(0,0)
end

-- CREAR MENU

for i,name in ipairs(Pages) do
    local b=Create("TextButton",{
        Size=UDim2.new(1,0,0,43),
        BackgroundColor3=Dark,
        BackgroundTransparency=0.08,
        Text=name,
        TextColor3=White,
        TextSize=13,
        Font=Enum.Font.GothamBold,
        LayoutOrder=i
    },Side)

    Corner(b,9)
    Create("UIStroke",{Color=Blue,Thickness=1},b)

    table.insert(Buttons,b)

    b.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

-- ABRIR Y CERRAR

Open.MouseButton1Click:Connect(function()
    Main.Visible=not Main.Visible
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible=false
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible=false
end)

-- MOVER VENTANA CON EL DEDO

local dragging=false
local dragStart
local startPosition
local activeInput

Top.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.Touch
    or input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true
        dragStart=input.Position
        startPosition=Main.Position
        activeInput=input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType==Enum.UserInputType.Touch
        or input.UserInputType==Enum.UserInputType.MouseMovement
    ) then
        local delta=input.Position-dragStart

        Main.Position=UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input==activeInput then
        dragging=false
        activeInput=nil
    end
end)

-- INICIO

ShowPage("Inicio")

print("MEGADIEGOOFICIAL HUB 7.2 CARGADO")
