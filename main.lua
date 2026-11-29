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