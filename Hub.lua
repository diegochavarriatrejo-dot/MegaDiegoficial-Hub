local URL = "https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/hub.lua"

local success, result = pcall(function()
    return game:HttpGet(URL)
end)

if not success then
    warn("MEGADIEGOOFICIAL: Error al descargar hub.lua")
    return
end

local func, errorMessage = loadstring(result)

if not func then
    warn(errorMessage)
    return
end

func()