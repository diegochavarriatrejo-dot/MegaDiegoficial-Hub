
--[[
 MEGADIEGOOFICIAL HUB 7.0
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 ANDROID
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

local Blue = Color3.fromRGB(0, 110, 255)
local Cyan = Color3.fromRGB(0, 210, 255)
local Dark = Color3.fromRGB(2, 20, 65)
local White = Color3.fromRGB(240, 250, 255)

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- BOTON FLOTANTE
local Open = Create("TextButton", {
    Size = UDim2.fromOffset(55,55),
    Position = UDim2.new(0,15,0.4,0),
    BackgroundColor3 = Dark,
    Text = "M",
    TextColor3 = Cyan,
    TextSize = 28,
    Font = Enum.Font.GothamBold
}, Gui)

Create("UICorner",{CornerRadius=UDim.new(1,0)},Open)
Create("UIStroke",{Color=Cyan,Thickness=2},Open)

-- VENTANA PRINCIPAL
local Main = Create("Frame", {
    Size = UDim2.new(0.88,0,0.72,0),
    Position = UDim2.new(0.06,0,0.14,0),
    BackgroundColor3 = Dark,
    BackgroundTransparency = 0.16,
    BorderSizePixel = 0,
    Visible = true
}, Gui)

Create("UICorner",{CornerRadius=UDim.new(0,16)},Main)
Create("UIStroke",{Color=Cyan,Thickness=2},Main)

-- ESCALA PARA CELULAR
Create("UISizeConstraint",{
    MinSize=Vector2.new(290,300),
    MaxSize=Vector2.new(650,520)
},Main)

-- BARRA SUPERIOR
local Top = Create("Frame",{
    Size=UDim2.new(1,0,0,65),
    BackgroundColor3=Blue,
    BackgroundTransparency=0.2,
    BorderSizePixel=0
},Main)

Create("UICorner",{CornerRadius=UDim.new(0,14)},Top)

local Logo = Create("ImageLabel",{
    Size=UDim2.fromOffset(48,48),
    Position=UDim2.new(0,10,0,8),
    BackgroundTransparency=1,
    Image=LOGO_ID,
    ScaleType=Enum.ScaleType.Fit
},Top)

local Title = Create("TextLabel",{
    Size=UDim2.new(0.48,0,0,30),
    Position=UDim2.new(0,65,0,7),
    BackgroundTransparency=1,
    Text="MEGADIEGOOFICIAL HUB",
    TextColor3=Cyan,
    TextScaled=true,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Top)

local User = Create("TextLabel",{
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

-- MENU IZQUIERDO
local Side = Create("Frame",{
    Size=UDim2.new(0.30,0,1,-70),
    Position=UDim2.new(0,0,0,70),
    BackgroundColor3=Dark,
    BackgroundTransparency=0.25,
    BorderSizePixel=0
},Main)

local Menu = Create("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},Side)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,7),
    PaddingRight=UDim.new(0,5)
},Side)

-- CONTENIDO DERECHO
local Content = Create("Frame",{
    Size=UDim2.new(0.70,0,1,-70),
    Position=UDim2.new(0.30,0,0,70),
    BackgroundTransparency=1
},Main)

local PageTitle = Create("TextLabel",{
    Size=UDim2.new(1,-20,0,40),
    Position=UDim2.new(0,10,0,8),
    BackgroundTransparency=1,
    Text="INICIO",
    TextColor3=Cyan,
    TextSize=22,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Content)

local Description = Create("TextLabel",{
    Size=UDim2.new(1,-25,0,100),
    Position=UDim2.new(0,12,0,55),
    BackgroundTransparency=1,
    Text="Bienvenido a MEGADIEGOOFICIAL HUB 7.0\n\nCreador: DIEGOTOPA865\nPlataforma: Android",
    TextColor3=White,
    TextSize=15,
    Font=Enum.Font.Gotham,
    TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},Content)

local Status = Create("TextLabel",{
    Size=UDim2.new(1,-20,0,35),
    Position=UDim2.new(0,10,1,-45),
    BackgroundTransparency=1,
    Text="MEGADIEGOOFICIAL • 7.0",
    TextColor3=Cyan,
    TextSize=12,
    Font=Enum.Font.GothamBold
},Content)

local Pages = {
    "Inicio",
    "Hacks",
    "Discord",
    "Actualizar",
    "Donar",
    "Ajustes",
    "Acerca de"
}

local Buttons = {}

local function ShowPage(name)
    PageTitle.Text = string.upper(name)
    Description.Text = name == "Inicio"
        and "Bienvenido a MEGADIEGOOFICIAL HUB 7.0\n\nCreador: DIEGOTOPA865\nPlataforma: Android"
        or name == "Hacks"
        and "Panel de opciones visuales.\nLas funciones de juego deben configurarse de forma compatible y permitida."
        or name == "Discord"
        and "Comunidad MEGADIEGOOFICIAL\nAgrega aquí tu enlace de Discord."
        or name == "Actualizar"
        and "MEGADIEGOOFICIAL HUB\nVersión actual: 7.0"
        or name == "Donar"
        and "Gracias por apoyar el proyecto."
        or name == "Ajustes"
        and "Ajustes de interfaz\nTema: Azul neón\nTransparencia: 16%"
        or "MEGADIEGOOFICIAL HUB\nCreador: DIEGOTOPA865\nIA: DIEGOIA"

    for _,button in pairs(Buttons) do
        button.BackgroundColor3 =
            button.Text == name and Blue or Dark
    end
end

for _,name in ipairs(Pages) do
    local Button = Create("TextButton",{
        Size=UDim2.new(1,0,0,43),
        BackgroundColor3=Dark,
        BackgroundTransparency=0.12,
        Text=name,
        TextColor3=White,
        TextSize=14,
        Font=Enum.Font.GothamBold
    },Side)

    Create("UICorner",{CornerRadius=UDim.new(0,9)},Button)
    Create("UIStroke",{Color=Blue,Thickness=1},Button)

    Buttons[#Buttons+1]=Button

    Button.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

-- ABRIR Y CERRAR
Open.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- MOVER VENTANA CON EL DEDO
local dragging = false
local dragStart
local startPosition

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

ShowPage("Inicio")

print("MEGADIEGOOFICIAL HUB 7.0 CARGADO")
