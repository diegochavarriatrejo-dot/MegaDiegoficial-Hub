
--[[
    MEGADIEGOOFICIAL HUB 6.4
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ANDROID + PC
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ELIMINAR VERSION ANTERIOR
local old = playerGui:FindFirstChild("MegaDiegoOficial")
if old then old:Destroy() end

-- CONFIGURACION
local darkTheme = true
local minimized = false
local loadingSpeed = 0.3
local progress = 0

local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoOficial"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 340, 0, 410)
main.Position = UDim2.new(0.5, -170, 0.5, -205)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(90, 90, 150)
stroke.Thickness = 1.5
stroke.Parent = main

-- TITULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 0, 38)
title.Position = UDim2.new(0, 10, 0, 5)
title.BackgroundTransparency = 1
title.Text = "MEGADIEGOOFICIAL HUB 6.4"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- BOTON MINIMIZAR
local mini = Instance.new("TextButton")
mini.Size = UDim2.new(0, 32, 0, 30)
mini.Position = UDim2.new(1, -75, 0, 8)
mini.Text = "-"
mini.TextSize = 22
mini.Font = Enum.Font.GothamBold
mini.BackgroundColor3 = Color3.fromRGB(65, 65, 90)
mini.TextColor3 = Color3.new(1, 1, 1)
mini.Parent = main
Instance.new("UICorner", mini).CornerRadius = UDim.new(0, 7)

-- BOTON CERRAR
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 32, 0, 30)
close.Position = UDim2.new(1, -38, 0, 8)
close.Text = "X"
close.TextSize = 15
close.Font = Enum.Font.GothamBold
close.BackgroundColor3 = Color3.fromRGB(170, 45, 55)
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = main
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

-- BARRA DE CARGA
local loadText = Instance.new("TextLabel")
loadText.Size = UDim2.new(1, -20, 0, 18)
loadText.Position = UDim2.new(0, 10, 0, 43)
loadText.BackgroundTransparency = 1
loadText.Text = "CARGANDO... 0.0%"
loadText.TextColor3 = Color3.fromRGB(100, 200, 255)
loadText.TextSize = 11
loadText.Font = Enum.Font.GothamBold
loadText.TextXAlignment = Enum.TextXAlignment.Left
loadText.Parent = main

local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(1, -20, 0, 8)
barBack.Position = UDim2.new(0, 10, 0, 64)
barBack.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
barBack.BorderSizePixel = 0
barBack.Parent = main
Instance.new("UICorner", barBack).CornerRadius = UDim.new(1, 0)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
bar.BorderSizePixel = 0
bar.Parent = barBack
Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

-- PESTAÑAS
local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -20, 0, 38)
tabs.Position = UDim2.new(0, 10, 0, 82)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.Padding = UDim.new(0, 5)
tabLayout.Parent = tabs

-- CONTENIDO
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -20, 1, -135)
content.Position = UDim2.new(0, 10, 0, 125)
content.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = content

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 15)
end)

local function clearContent()
    for _, item in ipairs(content:GetChildren()) do
        if item:IsA("TextButton") or item:IsA("TextLabel") then
            item:Destroy()
        end
    end
end

local function makeLabel(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -14, 0, 34)
    label.BackgroundColor3 = Color3.fromRGB(48, 48, 65)
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Text = text
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.Parent = content
    Instance.new("UICorner", label).CornerRadius = UDim.new(0, 7)
    return label
end

local function makeButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -14, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(65, 75, 115)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = text
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function showHome()
    clearContent()
    makeLabel("¡Bienvenido a MEGADIEGOOFICIAL!")
    makeLabel("Creador: DIEGOTOPA865")
    makeLabel("Asistente: DIEGOIA")
    makeLabel("Version: 6.4")
    makeLabel("Plataforma: Android + PC")
    makeLabel("Selecciona una pestaña para continuar.")
end

local function showTools()
    clearContent()
    makeLabel("HERRAMIENTAS")
    local fpsLabel = makeLabel("FPS: calculando...")
    local coordLabel = makeLabel("Coordenadas: esperando personaje...")

    task.spawn(function()
        while fpsLabel.Parent and gui.Parent do
            local fps = math.floor(1 / math.max(RunService.RenderStepped:Wait(), 0.001))
            fpsLabel.Text = "FPS: " .. tostring(fps)
        end
    end)

    task.spawn(function()
        while coordLabel.Parent and gui.Parent do
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if root then
                local p = root.Position
                coordLabel.Text = string.format(
                    "X: %.1f | Y: %.1f | Z: %.1f",
                    p.X, p.Y, p.Z
                )
            else
                coordLabel.Text = "Coordenadas: esperando personaje..."
            end
            task.wait(0.5)
        end
    end)

    makeButton("REAPARECER", function()
        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Health = 0
        end
    end)

    makeLabel("Las funciones de juego deben estar autorizadas por el servidor.")
end

local function showSettings()
    clearContent()
    makeLabel("AJUSTES DEL HUB")

    makeButton("CAMBIAR TEMA: OSCURO / CLARO", function()
        darkTheme = not darkTheme
        if darkTheme then
            main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
            content.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
        else
            main.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
            content.BackgroundColor3 = Color3.fromRGB(240, 240, 250)
        end
    end)

    makeButton("VELOCIDAD DE CARGA: 0.3 SEGUNDOS", function()
        loadingSpeed = 0.3
    end)

    makeButton("VELOCIDAD DE CARGA: 0.4 SEGUNDOS", function()
        loadingSpeed = 0.4
    end)

    makeButton("RESTAURAR AJUSTES", function()
        darkTheme = true
        loadingSpeed = 0.3
        main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        content.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    end)

    makeLabel("La barra avanza de 0.1% en 0.1%.")
    makeLabel("El tiempo total depende de la velocidad elegida.")
end

local function showInfo()
    clearContent()
    makeLabel("INFORMACION")
    makeLabel("MEGADIEGOOFICIAL HUB 6.4")
    makeLabel("Creado por: DIEGOTOPA865")
    makeLabel("Asistente: DIEGOIA")
    makeLabel("Gracias por utilizar el hub.")
end

local function createTab(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 75, 0, 34)
    button.BackgroundColor3 = Color3.fromRGB(65, 75, 115)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = tabs
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    button.MouseButton1Click:Connect(callback)
end

createTab("INICIO", showHome)
createTab("HERRAM.", showTools)
createTab("AJUSTES", showSettings)
createTab("INFO", showInfo)

showHome()

-- MINIMIZAR Y RESTAURAR
local reopen = Instance.new("TextButton")
reopen.Size = UDim2.new(0, 115, 0, 38)
reopen.Position = UDim2.new(0, 15, 0.5, 0)
reopen.BackgroundColor3 = Color3.fromRGB(30, 100, 190)
reopen.TextColor3 = Color3.new(1, 1, 1)
reopen.Text = "ABRIR HUB"
reopen.TextSize = 13
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen).CornerRadius = UDim.new(0, 8)

mini.MouseButton1Click:Connect(function()
    minimized = true
    main.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    minimized = false
    main.Visible = true
    reopen.Visible = false
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- MOVER VENTANA CON DEDO O MOUSE
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- CARGA: 0.0% HASTA 100.0%
task.spawn(function()
    while progress < 100 do
        progress = math.min(100, progress + 0.1)
        loadText.Text = string.format("CARGANDO... %.1f%%", progress)

        TweenService:Create(
            bar,
            TweenInfo.new(loadingSpeed, Enum.EasingStyle.Linear),
            {Size = UDim2.new(progress / 100, 0, 1, 0)}
        ):Play()

        task.wait(loadingSpeed)
    end

    loadText.Text = "¡MEGADIEGOOFICIAL HUB 6.4 LISTO!"
end)

mostrarInicio()

print("MEGADIEGOOFICIAL HUB 6.4 CARGADO")
