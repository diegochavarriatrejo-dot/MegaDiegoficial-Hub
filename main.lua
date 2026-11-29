
--[[
    MEGADIEGOOFICIAL HUB 6.3
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    PLATAFORMA: ANDROID + PC
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- COLORES
local Azul = Color3.fromRGB(0, 110, 255)
local Negro = Color3.fromRGB(10, 10, 16)
local Blanco = Color3.fromRGB(255, 255, 255)

-- GUI
local Screen = Instance.new("ScreenGui")
Screen.Name = "MegaDiegooficialHub"
Screen.ResetOnSpawn = false
Screen.Parent = PlayerGui

-- CARGA
local Loading = Instance.new("Frame")
Loading.Size = UDim2.new(0, 280, 0, 115)
Loading.Position = UDim2.new(0.5, -140, 0.5, -57)
Loading.BackgroundColor3 = Negro
Loading.Parent = Screen

Instance.new("UICorner", Loading).CornerRadius =
    UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "MEGADIEGOOFICIAL HUB"
Title.TextColor3 = Azul
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Loading

local BackgroundBar = Instance.new("Frame")
BackgroundBar.Size = UDim2.new(0.85, 0, 0, 13)
BackgroundBar.Position = UDim2.new(0.075, 0, 0.58, 0)
BackgroundBar.BackgroundColor3 = Color3.fromRGB(35,35,45)
BackgroundBar.Parent = Loading

Instance.new("UICorner", BackgroundBar)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0, 0, 1, 0)
Bar.BackgroundColor3 = Azul
Bar.Parent = BackgroundBar

Instance.new("UICorner", Bar)

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1, 0, 0, 25)
Percent.Position = UDim2.new(0, 0, 0.72, 0)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = Blanco
Percent.TextSize = 15
Percent.Parent = Loading

-- MENU PRINCIPAL
local Menu = Instance.new("Frame")
Menu.Size = UDim2.new(0, 340, 0, 250)
Menu.Position = UDim2.new(0.5, -170, 0.5, -125)
Menu.BackgroundColor3 = Negro
Menu.Visible = false
Menu.Parent = Screen

Instance.new("UICorner", Menu).CornerRadius =
    UDim.new(0, 12)

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Azul
Header.Text = "MEGADIEGOOFICIAL HUB 6.3"
Header.TextColor3 = Blanco
Header.Font = Enum.Font.GothamBold
Header.TextSize = 15
Header.Parent = Menu

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 35, 0, 35)
Close.Position = UDim2.new(1, -38, 0, 3)
Close.BackgroundColor3 = Negro
Close.Text = "X"
Close.TextColor3 = Blanco
Close.Parent = Menu

local Content = Instance.new("TextLabel")
Content.Size = UDim2.new(0.65, 0, 0.75, 0)
Content.Position = UDim2.new(0.32, 0, 0.2, 0)
Content.BackgroundTransparency = 1
Content.Text = "BIENVENIDO\n\nMEGADIEGOOFICIAL\n\nVersión 6.3"
Content.TextColor3 = Blanco
Content.TextSize = 16
Content.Parent = Menu

-- BOTON ABRIR
local Open = Instance.new("TextButton")
Open.Size = UDim2.new(0, 100, 0, 35)
Open.Position = UDim2.new(0, 15, 0.5, 0)
Open.BackgroundColor3 = Azul
Open.Text = "ABRIR HUB"
Open.TextColor3 = Blanco
Open.Visible = false
Open.Parent = Screen

Instance.new("UICorner", Open)

-- CARGA 0 A 100
for i = 0, 100 do
    Bar.Size = UDim2.new(i / 100, 0, 1, 0)
    Percent.Text = i .. "%"
    task.wait(0.03)
end

task.wait(0.5)

-- OCULTAR CARGA Y ABRIR MENU
Loading:Destroy()
Menu.Visible = true

-- CERRAR Y ABRIR
Close.MouseButton1Click:Connect(function()
    Menu.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Menu.Visible = true
    Open.Visible = false
end)

mostrarInicio()

print("MEGADIEGOOFICIAL HUB 6.3 CARGADO")
