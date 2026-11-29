
--[[
 MEGADIEGOOFICIAL HUB 6.4
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 ANDROID + PC
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local Azul = Color3.fromRGB(0,110,255)
local Negro = Color3.fromRGB(10,10,16)
local Blanco = Color3.fromRGB(255,255,255)

-- EVITAR DUPLICADOS
if gui:FindFirstChild("MegaDiegooficialHub") then
    gui.MegaDiegooficialHub:Destroy()
end

local Screen = Instance.new("ScreenGui")
Screen.Name = "MegaDiegooficialHub"
Screen.ResetOnSpawn = false
Screen.Parent = gui

-- FUNCION DE CREACION
local function Crear(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Redondear(obj)
    Crear("UICorner", {
        CornerRadius = UDim.new(0,8)
    }, obj)
end

-- CARGA
local Loading = Crear("Frame", {
    Size = UDim2.fromOffset(270,110),
    Position = UDim2.new(.5,-135,.5,-55),
    BackgroundColor3 = Negro
}, Screen)
Redondear(Loading)

Crear("TextLabel", {
    Size = UDim2.new(1,0,0,40),
    BackgroundTransparency = 1,
    Text = "MEGADIEGOOFICIAL HUB",
    TextColor3 = Azul,
    Font = Enum.Font.GothamBold,
    TextSize = 17
}, Loading)

local FondoBarra = Crear("Frame", {
    Size = UDim2.new(.85,0,0,13),
    Position = UDim2.new(.075,0,.55,0),
    BackgroundColor3 = Color3.fromRGB(40,40,50)
}, Loading)
Redondear(FondoBarra)

local Barra = Crear("Frame", {
    Size = UDim2.new(0,0,1,0),
    BackgroundColor3 = Azul
}, FondoBarra)
Redondear(Barra)

local Porcentaje = Crear("TextLabel", {
    Size = UDim2.new(1,0,0,25),
    Position = UDim2.new(0,0,.73,0),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = Blanco,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, Loading)

-- MENU
local Menu = Crear("Frame", {
    Size = UDim2.new(.9,0,0,300),
    Position = UDim2.new(.05,0,.5,-150),
    BackgroundColor3 = Negro,
    Visible = false
}, Screen)
Redondear(Menu)

Crear("UISizeConstraint", {
    MaxSize = Vector2.new(420,350),
    MinSize = Vector2.new(280,250)
}, Menu)

local Header = Crear("TextLabel", {
    Size = UDim2.new(1,0,0,40),
    BackgroundColor3 = Azul,
    Text = "MEGADIEGOOFICIAL HUB 6.4",
    TextColor3 = Blanco,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, Menu)

local Close = Crear("TextButton", {
    Size = UDim2.fromOffset(35,35),
    Position = UDim2.new(1,-38,0,2),
    BackgroundColor3 = Negro,
    Text = "X",
    TextColor3 = Blanco,
    Font = Enum.Font.GothamBold,
    TextSize = 17
}, Menu)
Redondear(Close)

-- PESTAÑAS
local Tabs = Crear("Frame", {
    Size = UDim2.new(.32,0,1,-48),
    Position = UDim2.new(0,0,0,45),
    BackgroundColor3 = Color3.fromRGB(17,19,29)
}, Menu)

local TabLayout = Crear("UIListLayout", {
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Tabs)

local Panel = Crear("ScrollingFrame", {
    Size = UDim2.new(.65,0,1,-50),
    Position = UDim2.new(.34,0,0,45),
    BackgroundColor3 = Negro,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.new(0,0,0,0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Menu)

Crear("UIListLayout", {
    Padding = UDim.new(0,8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Panel)

Crear("UIPadding", {
    PaddingTop = UDim.new(0,8),
    PaddingLeft = UDim.new(0,6),
    PaddingRight = UDim.new(0,6),
    PaddingBottom = UDim.new(0,8)
}, Panel)

local function Limpiar()
    for _,v in ipairs(Panel:GetChildren()) do
        if v:IsA("GuiObject") and not v:IsA("UIListLayout")
            and not v:IsA("UIPadding") then
            v:Destroy()
        end
    end
end

local function Etiqueta(texto)
    Crear("TextLabel", {
        Size = UDim2.new(1,0,0,35),
        BackgroundTransparency = 1,
        Text = texto,
        TextColor3 = Blanco,
        Font = Enum.Font.GothamBold,
        TextSize = 14
    }, Panel)
end

local function Boton(texto, callback)
    local b = Crear("TextButton", {
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Color3.fromRGB(25,30,45),
        Text = texto,
        TextColor3 = Blanco,
        Font = Enum.Font.Gotham,
        TextSize = 13
    }, Panel)
    Redondear(b)
    b.MouseButton1Click:Connect(callback)
end

local function Mostrar(nombre)
    Limpiar()
    Etiqueta(nombre)

    if nombre == "INICIO" then
        Etiqueta("BIENVENIDO")
        Etiqueta("MEGADIEGOOFICIAL")
        Etiqueta("VERSION 6.4")
        Etiqueta("CREADOR: DIEGOTOPA865")

    elseif nombre == "JUGADOR" then
        Etiqueta("CONFIGURACION DEL JUGADOR")
        Etiqueta("Velocidad de movimiento")
        Boton("Velocidad normal", function()
            local hum = player.Character and
                player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
        Boton("Salto normal", function()
            local hum = player.Character and
                player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = 50 end
        end)

    elseif nombre == "MOVIMIENTO" then
        Etiqueta("MOVIMIENTO")
        Boton("Activar salto", function()
            local hum = player.Character and
                player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Jump = true end
        end)

    elseif nombre == "VISUAL" then
        Etiqueta("VISUAL")
        Etiqueta("Configuracion visual disponible para ampliar")

    elseif nombre == "MISC" then
        Etiqueta("OTRAS OPCIONES")
        Boton("Reiniciar personaje", function()
            local hum = player.Character and
                player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = 0 end
        end)

    elseif nombre == "AJUSTES" then
        Etiqueta("AJUSTES")
        Boton("Restablecer velocidad", function()
            local hum = player.Character and
                player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
        Boton("Cerrar menú", function()
            Menu.Visible = false
            Open.Visible = true
        end)
    end
end

local nombres = {
    "INICIO",
    "JUGADOR",
    "MOVIMIENTO",
    "VISUAL",
    "MISC",
    "AJUSTES"
}

for i,nombre in ipairs(nombres) do
    local b = Crear("TextButton", {
        Size = UDim2.new(1,-8,0,37),
        BackgroundColor3 = Color3.fromRGB(25,30,45),
        Text = nombre,
        TextColor3 = Blanco,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        LayoutOrder = i
    }, Tabs)
    Redondear(b)
    b.MouseButton1Click:Connect(function()
        Mostrar(nombre)
    end)
end

-- ABRIR
local Open = Crear("TextButton", {
    Size = UDim2.fromOffset(105,38),
    Position = UDim2.new(0,12,.5,0),
    BackgroundColor3 = Azul,
    Text = "ABRIR HUB",
    TextColor3 = Blanco,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    Visible = false
}, Screen)
Redondear(Open)

Close.MouseButton1Click:Connect(function()
    Menu.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Menu.Visible = true
    Open.Visible = false
end)

-- CARGA 0 A 100
for i = 0,100 do
    Barra.Size = UDim2.new(i/100,0,1,0)
    Porcentaje.Text = i.."%"
    task.wait(.03)
end

Loading:Destroy()
Menu.Visible = true
Mostrar("INICIO")

print("MEGADIEGOOFICIAL HUB 6.4 CARGADO")
