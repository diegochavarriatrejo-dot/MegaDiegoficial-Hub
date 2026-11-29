
-- MEGADIEGOOFICIAL HUB v4.0
-- DIEGOTOPA865 + DIEGOIA
-- ANDROID | DELTA X

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MegaDiegoOficial"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(280, 190)
main.Position = UDim2.new(0.5, -140, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
title.Text = "MEGADIEGOOFICIAL HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(40, 35)
close.Position = UDim2.new(1, -45, 0, 5)
close.Text = "X"
close.Parent = main

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 65)
info.Position = UDim2.fromOffset(10, 65)
info.BackgroundTransparency = 1
info.Text = "¡Bienvenido, Diego!\nDIEGOIA HUB iniciado."
info.TextColor3 = Color3.new(1, 1, 1)
info.TextScaled = true
info.Parent = main

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 40)
button.Position = UDim2.fromOffset(15, 140)
button.Text = "CERRAR"
button.Parent = main

button.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

print("MEGADIEGOOFICIAL HUB iniciado")
