--[[
    MEGADIEGOOFICIAL HUB 5.9
    CREADOR: DIEGOTOPA865
    IA: DIEGOIA
    ACTUALIZADOR AUTOMATICO
]]

local BASE_URL =
"https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/"

local VERSION_URL = BASE_URL .. "version.txt"
local HUB_URL = BASE_URL .. "hub.lua"

print("CARGANDO MEGADIEGOOFICIAL...")

local function descargar(url)
    local ok, resultado = pcall(function()
        return game:HttpGet(url)
    end)

    if not ok then
        return nil
    end

    return resultado
end

local version = descargar(VERSION_URL)

if version then
    print("VERSION DISPONIBLE: " .. version)
end

local codigo = descargar(HUB_URL)

if not codigo or codigo == "" then
    warn("ERROR: No se pudo descargar hub.lua")
    return
end

local funcion, errorCarga = loadstring(codigo)

if not funcion then
    warn("ERROR DE SCRIPT: " .. tostring(errorCarga))
    return
end

local ok, errorEjecucion = pcall(funcion)

if not ok then
    warn("ERROR AL EJECUTAR: " .. tostring(errorEjecucion))
endlocal url = "https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"

local success, result = pcall(function()
    local source = game:HttpGet(url)
    assert(#source > 0, "El archivo está vacío")
    local scriptFunction = loadstring(source)
    assert(scriptFunction, "Error al compilar Lua")
    scriptFunction()
end)

if not success then
    warn("ERROR MEGADIEGOOFICIAL: " .. tostring(result))
end
-- MEGADIEGOOFICIAL HUB 5.9
-- DIEGOTOPA865 + DIEGOIA
-- SISTEMA DE CARGA 0% - 100%

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoLoading"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 120)
frame.Position = UDim2.new(0.5, -150, 0.5, -60)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "MEGADIEGOOFICIAL HUB"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local percent = Instance.new("TextLabel")
percent.Size = UDim2.new(1, 0, 0, 25)
percent.Position = UDim2.new(0, 0, 0, 40)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = Color3.new(1, 1, 1)
percent.TextSize = 16
percent.Parent = frame

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0.85, 0, 0, 12)
bar.Position = UDim2.new(0.075, 0, 0, 78)
bar.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
bar.Parent = frame

Instance.new("UICorner", bar)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
fill.Parent = bar

Instance.new("UICorner", fill)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 98)
status.BackgroundTransparency = 1
status.Text = "Preparando..."
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.TextSize = 11
status.Parent = frame

for i = 0, 100 do
    percent.Text = i .. "%"
    fill.Size = UDim2.new(i / 100, 0, 1, 0)

    if i < 30 then
        status.Text = "Preparando sistema..."
    elseif i < 60 then
        status.Text = "Cargando interfaz..."
    elseif i < 90 then
        status.Text = "Cargando ajustes..."
    else
        status.Text = "Finalizando carga..."
    end

    task.wait(0.025)
end

status.Text = "¡MEGADIEGOOFICIAL LISTO!"
task.wait(1.5)

-- AQUÍ DEBE INICIARSE EL CÓDIGO PRINCIPAL DEL HUB