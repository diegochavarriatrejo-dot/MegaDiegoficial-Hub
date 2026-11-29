
--[[
 MEGADIEGOOFICIAL HUB 7.1
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 PLATAFORMA: ANDROID
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local LOGO_ID = "rbxassetid://112543"

local Old = PlayerGui:FindFirstChild("MegaDiegoHub")
if Old then Old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "MegaDiegoHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = PlayerGui

local Blue = Color3.fromRGB(0,110,255)
local Cyan = Color3.fromRGB(0,210,255)
local Dark = Color3.fromRGB(2,20,65)
local White = Color3.fromRGB(240,250,255)

local function Create(class,props,parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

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

Create("UICorner",{CornerRadius=UDim.new(1,0)},Open)
Create("UIStroke",{Color=Cyan,Thickness=2},Open)

-- VENTANA PRINCIPAL

local Main = Create("Frame",{
    Size=UDim2.new(0.90,0,0.76,0),
    Position=UDim2.new(0.05,0,0.12,0),
    BackgroundColor3=Dark,
    BackgroundTransparency=0.16,
    BorderSizePixel=0,
    Visible=true,
    ClipsDescendants=true
},Gui)

Create("UICorner",{CornerRadius=UDim.new(0,16)},Main)
Create("UIStroke",{Color=Cyan,Thickness=2},Main)

Create("UISizeConstraint",{
    MinSize=Vector2.new(290,300),
    MaxSize=Vector2.new(650,600)
},Main)

-- BARRA SUPERIOR

local Top = Create("Frame",{
    Size=UDim2.new(1,0,0,65),
    BackgroundColor3=Blue,
    BackgroundTransparency=0.2,
    BorderSizePixel=0
},Main)

Create("UICorner",{CornerRadius=UDim.new(0,14)},Top)

Create("ImageLabel",{
    Size=UDim2.fromOffset(48,48),
    Position=UDim2.new(0,10,0,8),
    BackgroundTransparency=1,
    Image=LOGO_ID,
    ScaleType=Enum.ScaleType.Fit
},Top)

Create("TextLabel",{
    Size=UDim2.new(0.48,0,0,30),
    Position=UDim2.new(0,65,0,7),
    BackgroundTransparency=1,
    Text="MEGADIEGOOFICIAL HUB",
    TextColor3=Cyan,
    TextScaled=true,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Top)

Create("TextLabel",{
    Size=UDim2.new(0.4,0,0,22),
    Position=UDim2.new(0,66,0,36),
    BackgroundTransparency=1,
    Text="Diegotopa865",
    TextColor3=White,
    TextSize=14,
    Font=Enum.Font.Gotham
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

-- PANEL IZQUIERDO DESPLAZABLE

local Side = Create("ScrollingFrame",{
    Size=UDim2.new(0.31,0,1,-70),
    Position=UDim2.new(0,0,0,70),
    BackgroundColor3=Dark,
    BackgroundTransparency=0.15,
    BorderSizePixel=0,
    ScrollBarThickness=5,
    ScrollBarImageColor3=Cyan,
    CanvasSize=UDim2.new(0,0,0,0),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollingDirection=Enum.ScrollingDirection.Y
},Main)

local Menu = Create("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},Side)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,7),
    PaddingRight=UDim.new(0,5),
    PaddingBottom=UDim.new(0,10)
},Side)

-- PANEL DERECHO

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

local ContentLayout = Create("UIListLayout",{
    Padding=UDim.new(0,10),
    SortOrder=Enum.SortOrder.LayoutOrder
},Content)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,10),
    PaddingRight=UDim.new(0,10),
    PaddingBottom=UDim.new(0,15)
},Content)

local Buttons = {}
local CurrentPage = "Inicio"
local WindowTransparency = 0.16
local AnimationSpeed = 0.25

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

local Descriptions = {
    ["Inicio"]="Bienvenido a MEGADIEGOOFICIAL HUB 7.1\n\nCreador: DIEGOTOPA865\nIA: DIEGOIA\nPlataforma: Android\n\n¡Gracias por utilizar el Hub!",
    ["Hacks"]="Panel de funciones.\nAquí puedes organizar opciones compatibles con cada experiencia.",
    ["Visuales"]="Configuraciones visuales de la interfaz.",
    ["Jugador"]="Opciones de información y configuración del jugador.",
    ["Teletransporte"]="Espacio para funciones de navegación permitidas por la experiencia.",
    ["Aimbot"]="Panel de configuración. No contiene automatización de apuntado.",
    ["Protección"]="Información y opciones de seguridad de interfaz.",
    ["Ajustes"]="Personaliza el tamaño, transparencia y animaciones del Hub.",
    ["Configuración"]="Configuración general de MEGADIEGOOFICIAL.",
    ["Interfaz"]="Opciones de apariencia de la ventana.",
    ["Temas"]="Tema azul neón y negro.",
    ["Herramientas"]="Herramientas de interfaz.",
    ["Notificaciones"]="Panel de notificaciones.",
    ["Guardar"]="Las preferencias de esta sesión se mantienen mientras el Hub esté abierto.",
    ["Cargar"]="Opciones para restablecer la interfaz.",
    ["Rendimiento"]="Opciones de presentación de la interfaz.",
    ["Información"]="MEGADIEGOOFICIAL HUB 7.1",
    ["Créditos"]="Creador: DIEGOTOPA865\nIA: DIEGOIA",
    ["Discord"]="Comunidad MEGADIEGOOFICIAL.\nAgrega tu enlace de Discord.",
    ["YouTube"]="Canal: DIEGOTOPA865",
    ["Actualizar"]="Versión actual: 7.1",
    ["Donar"]="Gracias por apoyar el proyecto.",
    ["Ayuda"]="Selecciona una pestaña para ver su contenido.",
    ["Controles"]="Toca las pestañas para navegar.\nDesliza la lista para ver más.",
    ["Pantalla"]="Opciones de tamaño y transparencia.",
    ["Animaciones"]="Ajusta la velocidad de las animaciones.",
    ["Sonido"]="Panel de preferencias de sonido.",
    ["Accesibilidad"]="Interfaz preparada para controles táctiles.",
    ["Acerca de"]="MEGADIEGOOFICIAL HUB\nDIEGOTOPA865\nDIEGOIA",
    ["Salir"]="Usa el botón X para cerrar la ventana."
}

local function ClearContent()
    for _,obj in ipairs(Content:GetChildren()) do
        if not obj:IsA("UIListLayout") and not obj:IsA("UIPadding") then
            obj:Destroy()
        end
    end
end

local function AddLabel(text,height)
    local label = Create("TextLabel",{
        Size=UDim2.new(1,-5,0,height or 100),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=White,
        TextSize=15,
        Font=Enum.Font.Gotham,
        TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Top,
        LayoutOrder=1
    },Content)
    return label
end

local function AddButton(text,callback)
    local button = Create("TextButton",{
        Size=UDim2.new(1,-5,0,43),
        BackgroundColor3=Blue,
        BackgroundTransparency=0.12,
        Text=text,
        TextColor3=White,
        TextSize=14,
        Font=Enum.Font.GothamBold,
        LayoutOrder=2
    },Content)

    Create("UICorner",{CornerRadius=UDim.new(0,9)},button)
    Create("UIStroke",{Color=Cyan,Thickness=1},button)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function ShowPage(name)
    CurrentPage = name
    ClearContent()

    AddLabel(string.upper(name),40)
    AddLabel(Descriptions[name] or "Panel de configuración.",90)

    if name == "Ajustes" or name == "Interfaz"
    or name == "Pantalla" or name == "Configuración" then

        AddButton("Transparencia: "..math.floor(WindowTransparency*100).."%",function()
            WindowTransparency = WindowTransparency + 0.10
            if WindowTransparency > 0.60 then
                WindowTransparency = 0
            end
            Main.BackgroundTransparency = WindowTransparency
            ShowPage(name)
        end)

        AddButton("Tamaño: cambiar",function()
            if Main.Size.X.Scale > 0.85 then
                Main.Size = UDim2.new(0.78,0,0.68,0)
            else
                Main.Size = UDim2.new(0.90,0,0.76,0)
            end
        end)

        AddButton("Restablecer posición",function()
            Main.Position = UDim2.new(0.05,0,0.12,0)
        end)

        AddButton("Restablecer ajustes",function()
            WindowTransparency = 0.16
            AnimationSpeed = 0.25
            Main.BackgroundTransparency = WindowTransparency
            Main.Size = UDim2.new(0.90,0,0.76,0)
            Main.Position = UDim2.new(0.05,0,0.12,0)
            ShowPage(name)
        end)
    end

    if name == "Animaciones" then
        AddButton("Velocidad: "..AnimationSpeed.." segundos",function()
            AnimationSpeed = AnimationSpeed + 0.10
            if AnimationSpeed > 0.70 then
                AnimationSpeed = 0.10
            end
            ShowPage(name)
        end)
    end

    if name == "Temas" then
        AddButton("Tema azul y negro",function()
            Main.BackgroundColor3 = Dark
            Top.BackgroundColor3 = Blue
        end)
    end

    if name == "Cargar" or name == "Guardar" then
        AddButton("Restablecer interfaz",function()
            WindowTransparency = 0.16
            AnimationSpeed = 0.25
            Main.BackgroundTransparency = WindowTransparency
            Main.Size = UDim2.new(0.90,0,0.76,0)
            Main.Position = UDim2.new(0.05,0,0.12,0)
            ShowPage(name)
        end)
    end

    for _,button in ipairs(Buttons) do
        button.BackgroundColor3 =
            button.Text == name and Blue or Dark
    end

    Content.CanvasPosition = Vector2.new(0,0)
end

-- CREAR LAS 30 PESTAÑAS

for index,name in ipairs(Pages) do
    local Button = Create("TextButton",{
        Size=UDim2.new(1,0,0,43),
        BackgroundColor3=Dark,
        BackgroundTransparency=0.12,
        Text=name,
        TextColor3=White,
        TextSize=14,
        Font=Enum.Font.GothamBold,
        LayoutOrder=index,
        AutoButtonColor=true
    },Side)

    Create("UICorner",{CornerRadius=UDim.new(0,9)},Button)
    Create("UIStroke",{Color=Blue,Thickness=1},Button)

    Buttons[#Buttons+1] = Button

    Button.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

-- ABRIR / CERRAR / MINIMIZAR

Open.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- ARRASTRAR VENTANA CON EL DEDO

local dragging = false
local dragStart
local startPosition
local activeInput

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
        activeInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        if input.UserInputType == Enum.UserInputType.Touch
        or activeInput.UserInputType == Enum.UserInputType.MouseButton1 then
            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input == activeInput
    or input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        activeInput = nil
    end
end)

-- INICIAR

ShowPage("Inicio")

print("MEGADIEGOOFICIAL HUB 7.1 CARGADO")
