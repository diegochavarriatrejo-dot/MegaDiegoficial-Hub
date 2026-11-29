
--[[
    MEGADIEGOOFICIAL HUB 5.5
    DIEGOTOPA865 + DIEGOIA
    ANDROID + PC | DELTA X

    CHAT API:
    https://diegoia-chat.onrender.com/chat
]]

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local VERSION = "5.5"

local VERSION_URL =
    "https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/version.txt"

local API_URL = "https://diegoia-chat.onrender.com/chat"

--==================================================
-- CONFIGURACION
--==================================================

local Settings = {
    Theme = "Dark",
    Language = "ES",
    Accent = "Red",
    Device = "Auto"
}

local Themes = {
    Dark = {
        Background = Color3.fromRGB(20, 20, 25),
        Panel = Color3.fromRGB(31, 31, 38),
        Secondary = Color3.fromRGB(43, 43, 52),
        Text = Color3.fromRGB(255, 255, 255),
        Muted = Color3.fromRGB(170, 170, 180)
    },

    White = {
        Background = Color3.fromRGB(240, 240, 245),
        Panel = Color3.fromRGB(255, 255, 255),
        Secondary = Color3.fromRGB(225, 225, 232),
        Text = Color3.fromRGB(25, 25, 30),
        Muted = Color3.fromRGB(90, 90, 100)
    }
}

local Accents = {
    Red = Color3.fromRGB(220, 35, 45),
    Blue = Color3.fromRGB(35, 120, 230),
    Green = Color3.fromRGB(30, 175, 95)
}

local Texts = {
    ES = {
        subtitle = "DIEGOTOPA865 + DIEGOIA",
        settings = "AJUSTES",
        chat = "CHAT DIEGOIA",
        theme = "Cambiar tema",
        accent = "Cambiar color",
        language = "Cambiar idioma",
        device = "Modo de pantalla",
        version = "Comprobar versión",
        open = "ABRIR HUB",
        close = "CERRAR",
        placeholder = "Escribe tu mensaje...",
        send = "ENVIAR",
        clear = "LIMPIAR CHAT",
        connected = "Servidor: listo para conectar",
        connecting = "Conectando...",
        offline = "No se pudo conectar",
        checking = "Comprobando versión...",
        current = "Tu versión está actualizada",
        newer = "Hay una versión diferente",
        error = "Error al enviar el mensaje",
        empty = "Escribe un mensaje primero",
        you = "Tú",
        bot = "DIEGOIA"
    },

    EN = {
        subtitle = "DIEGOTOPA865 + DIEGOIA",
        settings = "SETTINGS",
        chat = "DIEGOIA CHAT",
        theme = "Change theme",
        accent = "Change color",
        language = "Change language",
        device = "Screen mode",
        version = "Check version",
        open = "OPEN HUB",
        close = "CLOSE",
        placeholder = "Write your message...",
        send = "SEND",
        clear = "CLEAR CHAT",
        connected = "Server: ready to connect",
        connecting = "Connecting...",
        offline = "Connection failed",
        checking = "Checking version...",
        current = "Your version is up to date",
        newer = "A different version is available",
        error = "Failed to send message",
        empty = "Write a message first",
        you = "You",
        bot = "DIEGOIA"
    }
}

local function T(key)
    return Texts[Settings.Language][key] or key
end

local function getTheme()
    return Themes[Settings.Theme]
end

local function getAccent()
    return Accents[Settings.Accent]
end

--==================================================
-- SISTEMA HTTP
--==================================================

local function getRequest()
    if type(request) == "function" then
        return request
    end

    if type(http_request) == "function" then
        return http_request
    end

    if syn and type(syn.request) == "function" then
        return syn.request
    end

    return nil
end

local function sendToServer(message)
    local http = getRequest()

    if not http then
        return false, "Tu ejecutor no ofrece una función HTTP compatible."
    end

    local success, response = pcall(function()
        return http({
            Url = API_URL,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
                ["Accept"] = "application/json"
            },
            Body = HttpService:JSONEncode({
                message = message,
                player = Player.Name
            })
        })
    end)

    if not success then
        return false, tostring(response)
    end

    if type(response) ~= "table" then
        return false, "Respuesta inválida del servidor."
    end

    local body = response.Body or response.body

    if type(body) ~= "string" or body == "" then
        return false, "El servidor no devolvió una respuesta."
    end

    local decodedSuccess, decoded = pcall(function()
        return HttpService:JSONDecode(body)
    end)

    if not decodedSuccess or type(decoded) ~= "table" then
        return false, "La respuesta del servidor no es JSON válido."
    end

    local reply = decoded.reply or decoded.response or decoded.message

    if type(reply) ~= "string" or reply == "" then
        return false, "No se encontró el texto de respuesta."
    end

    return true, reply
end

--==================================================
-- INTERFAZ
--==================================================

local oldGui = PlayerGui:FindFirstChild("MegaDiegoOficial55")
if oldGui then
    oldGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaDiegoOficial55"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.90, 0, 0.80, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = getTheme().Background
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = getAccent()
MainStroke.Thickness = 2
MainStroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = getTheme().Panel
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -65, 0, 27)
Title.Position = UDim2.new(0, 12, 0, 3)
Title.BackgroundTransparency = 1
Title.Text = "MEGADIEGOOFICIAL HUB"
Title.TextColor3 = getAccent()
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -65, 0, 18)
Subtitle.Position = UDim2.new(0, 12, 0, 29)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = T("subtitle")
Subtitle.TextColor3 = getTheme().Muted
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 11
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 42, 0, 38)
CloseButton.Position = UDim2.new(1, -48, 0, 8)
CloseButton.BackgroundColor3 = getAccent()
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 18
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.new(0, 10, 0, 65)
Content.Size = UDim2.new(1, -20, 1, -75)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingBottom = UDim.new(0, 10)
ContentPadding.Parent = Content

--==================================================
-- FUNCIONES DE INTERFAZ
--==================================================

local function createButton(text, parent, height)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, height or 42)
    button.BackgroundColor3 = getTheme().Secondary
    button.Text = text
    button.TextColor3 = getTheme().Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.BorderSizePixel = 0
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    return button
end

local function createLabel(text, parent, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height or 30)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = getTheme().Text
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
    label.Parent = parent

    return label
end

local function refreshTheme()
    local theme = getTheme()
    local accent = getAccent()

    Main.BackgroundColor3 = theme.Background
    MainStroke.Color = accent
    Header.BackgroundColor3 = theme.Panel
    Title.TextColor3 = accent
    Subtitle.TextColor3 = theme.Muted
    CloseButton.BackgroundColor3 = accent

    for _, object in ipairs(Content:GetDescendants()) do
        if object:IsA("TextLabel") then
            object.TextColor3 = theme.Text

            if object.Name == "ChatMessage" then
                object.BackgroundColor3 = theme.Panel
            end

        elseif object:IsA("TextBox") then
            object.BackgroundColor3 = theme.Secondary
            object.TextColor3 = theme.Text
            object.PlaceholderColor3 = theme.Muted

        elseif object:IsA("TextButton") then
            object.BackgroundColor3 = theme.Secondary
            object.TextColor3 = theme.Text
        end
    end

    SendButton.BackgroundColor3 = accent
    ClearButton.BackgroundColor3 = accent
    CloseButton.BackgroundColor3 = accent
    Title.TextColor3 = accent
end

--==================================================
-- AJUSTES
--==================================================

local SettingsTitle = createLabel(T("settings"), Content, 30)

local ThemeButton = createButton(T("theme") .. ": " .. Settings.Theme, Content)

local AccentButton = createButton(T("accent") .. ": " .. Settings.Accent, Content)

local LanguageButton = createButton(T("language") .. ": " .. Settings.Language, Content)

local DeviceButton = createButton(T("device") .. ": " .. Settings.Device, Content)

local VersionButton = createButton(T("version"), Content)

local VersionStatus = createLabel("", Content, 25)
VersionStatus.TextColor3 = getTheme().Muted

--==================================================
-- CHAT DIEGOIA
--==================================================

local ChatTitle = createLabel(T("chat"), Content, 30)

local ConnectionStatus = createLabel(T("connected"), Content, 25)
ConnectionStatus.TextColor3 = getTheme().Muted

local ChatOutput = Instance.new("ScrollingFrame")
ChatOutput.Name = "ChatOutput"
ChatOutput.Size = UDim2.new(1, 0, 0, 190)
ChatOutput.BackgroundColor3 = getTheme().Panel
ChatOutput.BorderSizePixel = 0
ChatOutput.ScrollBarThickness = 4
ChatOutput.CanvasSize = UDim2.new(0, 0, 0, 0)
ChatOutput.AutomaticCanvasSize = Enum.AutomaticSize.Y
ChatOutput.Parent = Content

local ChatCorner = Instance.new("UICorner")
ChatCorner.CornerRadius = UDim.new(0, 8)
ChatCorner.Parent = ChatOutput

local ChatLayout = Instance.new("UIListLayout")
ChatLayout.Padding = UDim.new(0, 6)
ChatLayout.SortOrder = Enum.SortOrder.LayoutOrder
ChatLayout.Parent = ChatOutput

local ChatPadding = Instance.new("UIPadding")
ChatPadding.PaddingTop = UDim.new(0, 8)
ChatPadding.PaddingBottom = UDim.new(0, 8)
ChatPadding.PaddingLeft = UDim.new(0, 8)
ChatPadding.PaddingRight = UDim.new(0, 8)
ChatPadding.Parent = ChatOutput

local function addMessage(author, message)
    local label = Instance.new("TextLabel")
    label.Name = "ChatMessage"
    label.Size = UDim2.new(1, -4, 0, 0)
    label.AutomaticSize = Enum.AutomaticSize.Y
    label.BackgroundColor3 = getTheme().Panel
    label.TextColor3 = getTheme().Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.BorderSizePixel = 0
    label.Text = author .. ": " .. message
    label.Parent = ChatOutput

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 7)
    padding.PaddingBottom = UDim.new(0, 7)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.PaddingRight = UDim.new(0, 8)
    padding.Parent = label

    task.defer(function()
        ChatOutput.CanvasPosition = Vector2.new(
            0,
            math.max(0, ChatOutput.AbsoluteCanvasSize.Y)
        )
    end)
end

local MessageBox = Instance.new("TextBox")
MessageBox.Size = UDim2.new(1, 0, 0, 42)
MessageBox.BackgroundColor3 = getTheme().Secondary
MessageBox.TextColor3 = getTheme().Text
MessageBox.PlaceholderColor3 = getTheme().Muted
MessageBox.PlaceholderText = T("placeholder")
MessageBox.Text = ""
MessageBox.ClearTextOnFocus = false
MessageBox.Font = Enum.Font.Gotham
MessageBox.TextSize = 14
MessageBox.TextXAlignment = Enum.TextXAlignment.Left
MessageBox.BorderSizePixel = 0
MessageBox.Parent = Content

local MessageCorner = Instance.new("UICorner")
MessageCorner.CornerRadius = UDim.new(0, 8)
MessageCorner.Parent = MessageBox

local MessagePadding = Instance.new("UIPadding")
MessagePadding.PaddingLeft = UDim.new(0, 10)
MessagePadding.PaddingRight = UDim.new(0, 10)
MessagePadding.Parent = MessageBox

local SendButton = createButton(T("send"), Content, 42)
SendButton.BackgroundColor3 = getAccent()

local ClearButton = createButton(T("clear"), Content, 38)
ClearButton.BackgroundColor3 = getAccent()

--==================================================
-- ENVIAR MENSAJES
--==================================================

local sending = false

local function sendMessage()
    if sending then
        return
    end

    local message = MessageBox.Text
    message = message:match("^%s*(.-)%s*$")

    if message == "" then
        ConnectionStatus.Text = T("empty")
        return
    end

    sending = true
    MessageBox.Text = ""

    addMessage(T("you"), message)
    ConnectionStatus.Text = T("connecting")
    SendButton.Text = T("connecting")
    SendButton.Active = false

    task.spawn(function()
        local success, result = sendToServer(message)

        if success then
            addMessage(T("bot"), result)
            ConnectionStatus.Text = T("connected")
        else
            ConnectionStatus.Text = T("offline")
            addMessage(T("bot"), T("error") .. ": " .. tostring(result))
        end

        sending = false
        SendButton.Active = true
        SendButton.Text = T("send")
    end)
end

SendButton.MouseButton1Click:Connect(sendMessage)

MessageBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        sendMessage()
    end
end)

ClearButton.MouseButton1Click:Connect(function()
    for _, object in ipairs(ChatOutput:GetChildren()) do
        if object:IsA("TextLabel") then
            object:Destroy()
        end
    end
end)

--==================================================
-- BOTONES DE AJUSTES
--==================================================

ThemeButton.MouseButton1Click:Connect(function()
    Settings.Theme = Settings.Theme == "Dark" and "White" or "Dark"
    ThemeButton.Text = T("theme") .. ": " .. Settings.Theme
    refreshTheme()
end)

AccentButton.MouseButton1Click:Connect(function()
    if Settings.Accent == "Red" then
        Settings.Accent = "Blue"
    elseif Settings.Accent == "Blue" then
        Settings.Accent = "Green"
    else
        Settings.Accent = "Red"
    end

    AccentButton.Text = T("accent") .. ": " .. Settings.Accent
    refreshTheme()
end)

LanguageButton.MouseButton1Click:Connect(function()
    Settings.Language = Settings.Language == "ES" and "EN" or "ES"

    SettingsTitle.Text = T("settings")
    ChatTitle.Text = T("chat")
    ThemeButton.Text = T("theme") .. ": " .. Settings.Theme
    AccentButton.Text = T("accent") .. ": " .. Settings.Accent
    LanguageButton.Text = T("language") .. ": " .. Settings.Language
    DeviceButton.Text = T("device") .. ": " .. Settings.Device
    VersionButton.Text = T("version")
    MessageBox.PlaceholderText = T("placeholder")
    SendButton.Text = T("send")
    ClearButton.Text = T("clear")
    Subtitle.Text = T("subtitle")
    ConnectionStatus.Text = T("connected")
    CloseButton.Text = "X"
end)

DeviceButton.MouseButton1Click:Connect(function()
    if Settings.Device == "Auto" then
        Settings.Device = "Mobile"
    elseif Settings.Device == "Mobile" then
        Settings.Device = "PC"
    else
        Settings.Device = "Auto"
    end

    DeviceButton.Text = T("device") .. ": " .. Settings.Device

    if Settings.Device == "Mobile" then
        Main.Size = UDim2.new(0.96, 0, 0.85, 0)
    elseif Settings.Device == "PC" then
        Main.Size = UDim2.new(0.65, 0, 0.80, 0)
    else
        Main.Size = UDim2.new(0.90, 0, 0.80, 0)
    end
end)

--==================================================
-- COMPROBAR VERSION
--==================================================

VersionButton.MouseButton1Click:Connect(function()
    VersionStatus.Text = T("checking")

    task.spawn(function()
        local success, result = pcall(function()
            local http = getRequest()

            if http then
                local response = http({
                    Url = VERSION_URL,
                    Method = "GET"
                })

                return response.Body or response.body
            end

            return game:HttpGet(VERSION_URL)
        end)

        if success and type(result) == "string" then
            local onlineVersion = result:match("%S+")

            if onlineVersion == VERSION then
                VersionStatus.Text = T("current") .. " (" .. VERSION .. ")"
            else
                VersionStatus.Text = T("newer") .. ": " .. tostring(onlineVersion)
            end
        else
            VersionStatus.Text = "No se pudo comprobar la versión."
        end
    end)
end)

--==================================================
-- ABRIR Y CERRAR
--==================================================

local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenHub"
OpenButton.Size = UDim2.new(0, 145, 0, 42)
OpenButton.Position = UDim2.new(0, 15, 0.5, 0)
OpenButton.BackgroundColor3 = getAccent()
OpenButton.Text = T("open")
OpenButton.TextColor3 = Color3.new(1, 1, 1)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.TextSize = 13
OpenButton.BorderSizePixel = 0
OpenButton.Visible = false
OpenButton.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 8)
OpenCorner.Parent = OpenButton

CloseButton.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenButton.Visible = false
end)

--==================================================
-- MOVER VENTANA CON MOUSE O TACTIL
--==================================================

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(
function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then
        return
    end

    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

print("================================")
print("MEGADIEGOOFICIAL HUB " .. VERSION)
print("DIEGOTOPA865 + DIEGOIA")
print("Sistema iniciado correctamente")
print("================================")
