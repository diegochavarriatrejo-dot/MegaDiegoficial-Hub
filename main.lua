
--[[
 MEGADIEGOOFICIAL HUB 7.5
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 PLATAFORMA: ANDROID
 32 PESTAÑAS / 123 AJUSTES
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local LOGO_ID = "rbxassetid://112543"
local HOME_IMAGE_ID = "rbxassetid://225732"
local API_URL = "https://diegoia-online.onrender.com/api/chat"

local old = PlayerGui:FindFirstChild("MegaDiegoHub")
if old then old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "MegaDiegoHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999
Gui.Parent = PlayerGui

local Blue = Color3.fromRGB(0,110,255)
local Cyan = Color3.fromRGB(0,210,255)
local Dark = Color3.fromRGB(2,15,45)
local White = Color3.fromRGB(240,250,255)

local function Create(class,props,parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj,r)
    Create("UICorner",{
        CornerRadius=UDim.new(0,r)
    },obj)
end

local function Stroke(obj,color,thickness)
    Create("UIStroke",{
        Color=color or Cyan,
        Thickness=thickness or 1
    },obj)
end

-- ESTADO

local Transparency = 0.12
local Compact = false
local ShowHomeImage = true
local ShowLogo = true
local Animations = true
local Loading = false
local ToggleStates = {}
local CurrentPage = "Inicio"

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

Corner(Open,100)
Stroke(Open,Cyan,2)

-- VENTANA

local Main = Create("Frame",{
    Size=UDim2.new(0.90,0,0.76,0),
    Position=UDim2.new(0.05,0,0.12,0),
    BackgroundColor3=Dark,
    BackgroundTransparency=Transparency,
    BorderSizePixel=0,
    ClipsDescendants=true
},Gui)

Corner(Main,16)
Stroke(Main,Cyan,2)

Create("UISizeConstraint",{
    MinSize=Vector2.new(290,300),
    MaxSize=Vector2.new(650,600)
},Main)

-- BARRA SUPERIOR

local Top = Create("Frame",{
    Size=UDim2.new(1,0,0,65),
    BackgroundColor3=Blue,
    BorderSizePixel=0
},Main)

Corner(Top,14)

local Logo = Create("ImageLabel",{
    Size=UDim2.fromOffset(48,48),
    Position=UDim2.new(0,9,0,8),
    BackgroundTransparency=1,
    Image=LOGO_ID,
    ScaleType=Enum.ScaleType.Fit
},Top)

local Title = Create("TextLabel",{
    Size=UDim2.new(0.48,0,0,30),
    Position=UDim2.new(0,64,0,7),
    BackgroundTransparency=1,
    Text="MEGADIEGOOFICIAL",
    TextColor3=Cyan,
    TextScaled=true,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
},Top)

Create("TextLabel",{
    Size=UDim2.new(0.4,0,0,22),
    Position=UDim2.new(0,65,0,36),
    BackgroundTransparency=1,
    Text="HUB 7.5 • DIEGOTOPA865",
    TextColor3=White,
    TextSize=11,
    Font=Enum.Font.GothamBold,
    TextXAlignment=Enum.TextXAlignment.Left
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

-- MENU VERTICAL

local Side = Create("ScrollingFrame",{
    Size=UDim2.new(0.31,0,1,-70),
    Position=UDim2.new(0,0,0,70),
    BackgroundColor3=Dark,
    BackgroundTransparency=0.1,
    BorderSizePixel=0,
    ScrollBarThickness=5,
    ScrollBarImageColor3=Cyan,
    CanvasSize=UDim2.new(0,0,0,0),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollingDirection=Enum.ScrollingDirection.Y
},Main)

Create("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},Side)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,7),
    PaddingRight=UDim.new(0,5),
    PaddingBottom=UDim.new(0,10)
},Side)

-- CONTENIDO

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

Create("UIListLayout",{
    Padding=UDim.new(0,9),
    SortOrder=Enum.SortOrder.LayoutOrder
},Content)

Create("UIPadding",{
    PaddingTop=UDim.new(0,10),
    PaddingLeft=UDim.new(0,10),
    PaddingRight=UDim.new(0,10),
    PaddingBottom=UDim.new(0,15)
},Content)

-- PESTAÑAS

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
    "DIEGOIA CHAT",
    "JUEGOS",
    "Salir"
}

-- 123 AJUSTES ORIGINALES

local Categories = {
    {"Activar panel","Mostrar información","Notificaciones","Confirmación"},
    {"Mostrar botones","Resaltar selección","Animación de botones","Indicadores"},
    {"Efectos visuales","Brillo de interfaz","Bordes neón","Colores"},
    {"Mostrar nombre","Mostrar estado","Información del jugador","Etiquetas"},
    {"Mostrar controles","Indicador de posición","Panel de navegación","Confirmaciones"},
    {"Mostrar panel","Indicador visual","Resaltar selección","Avisos"},
    {"Avisos de seguridad","Confirmar acciones","Mostrar alertas","Protección visual"},
    {"Transparencia","Tamaño de ventana","Ventana compacta","Restablecer ajustes"},
    {"Inicio automático visual","Recordar pestaña","Confirmaciones","Preferencias"},
    {"Mostrar logo","Mostrar imagen","Bordes","Redondeado"},
    {"Tema azul","Tema oscuro","Tema neón","Colores personalizados"},
    {"Mostrar herramientas","Botones rápidos","Panel adicional","Accesos"},
    {"Activar avisos","Avisos visuales","Avisos de cambios","Indicadores"},
    {"Guardar preferencias","Guardar apariencia","Guardar tamaño","Guardar posición"},
    {"Restablecer interfaz","Restablecer colores","Restablecer tamaño","Restablecer todo"},
    {"Modo compacto","Reducir efectos","Interfaz ligera","Optimizar animaciones"},
    {"Mostrar versión","Mostrar creador","Mostrar plataforma","Mostrar información"},
    {"Mostrar créditos","Mostrar autor","Mostrar IA","Mostrar proyecto"},
    {"Mostrar comunidad","Mostrar enlace","Mostrar invitación","Avisos"},
    {"Mostrar canal","Mostrar creador","Mostrar información","Enlaces"},
    {"Aviso de versión","Mostrar cambios","Notificaciones","Información"},
    {"Mostrar agradecimiento","Panel de apoyo","Información","Avisos"},
    {"Mostrar ayuda","Consejos","Guía visual","Tutorial"},
    {"Controles grandes","Botones táctiles","Espaciado","Respuesta táctil"},
    {"Mostrar imagen","Tamaño de imagen","Ajustar contenido","Fondo"},
    {"Activar animaciones","Animación suave","Transiciones","Efectos"},
    {"Avisos de sonido","Silenciar interfaz","Volumen visual","Indicadores"},
    {"Texto legible","Botones grandes","Contraste","Accesibilidad"},
    {"Mostrar creador","Mostrar versión","Mostrar logo","Información"},
    {"Confirmar salida","Mostrar aviso","Cerrar ventana","Restablecer"}
}

local Buttons = {}

-- FUNCIONES DE INTERFAZ

local function ClearContent()
    for _,obj in ipairs(Content:GetChildren()) do
        if not obj:IsA("UIListLayout")
        and not obj:IsA("UIPadding") then
            obj:Destroy()
        end
    end
end

local function Label(text,height)
    return Create("TextLabel",{
        Size=UDim2.new(1,-5,0,height),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=White,
        TextSize=15,
        Font=Enum.Font.GothamBold,
        TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center
    },Content)
end

local function ActionButton(text,callback)
    local b=Create("TextButton",{
        Size=UDim2.new(1,-5,0,43),
        BackgroundColor3=Blue,
        Text=text,
        TextColor3=White,
        TextSize=13,
        Font=Enum.Font.GothamBold
    },Content)

    Corner(b,9)
    Stroke(b,Cyan,1)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function Toggle(name,key,callback)
    local state=ToggleStates[key]
    if state==nil then state=false end

    local b=Create("TextButton",{
        Size=UDim2.new(1,-5,0,43),
        BackgroundColor3=state and Blue or Dark,
        Text=name.." : "..(state and "ON" or "OFF"),
        TextColor3=White,
        TextSize=12,
        Font=Enum.Font.GothamBold
    },Content)

    Corner(b,8)
    Stroke(b,Cyan,1)

    b.MouseButton1Click:Connect(function()
        state=not state
        ToggleStates[key]=state
        b.Text=name.." : "..(state and "ON" or "OFF")
        b.BackgroundColor3=state and Blue or Dark

        if callback then
            callback(state)
        end
    end)

    return b
end

-- CHAT DIEGOIA

local function SendToDiegoIA(message)
    local httpRequest = request or http_request
    if not httpRequest and syn then
        httpRequest = syn.request
    end

    if not httpRequest then
        return nil,"Este ejecutor no permite solicitudes HTTP."
    end

    local success,response=pcall(function()
        return httpRequest({
            Url=API_URL,
            Method="POST",
            Headers={
                ["Content-Type"]="application/json"
            },
            Body=HttpService:JSONEncode({
                message=message
            })
        })
    end)

    if not success then
        return nil,tostring(response)
    end

    local status=response.StatusCode or 0
    if response.Success==false or status<200 or status>=300 then
        return nil,"Error HTTP: "..tostring(status)
    end

    local decodedSuccess,data=pcall(function()
        return HttpService:JSONDecode(response.Body)
    end)

    if not decodedSuccess or type(data)~="table" then
        return nil,"Respuesta del servidor no válida."
    end

    local answer=data.reply or data.response or data.message

    if type(answer)~="string" then
        return nil,"El servidor no devolvió reply, response o message."
    end

    return answer
end

local function ShowChat()
    Label("🤖 DIEGOIA - ASISTENTE",35)
    Label("Conectado a tu servidor de chat.",35)

    local ChatBox=Create("ScrollingFrame",{
        Size=UDim2.new(1,-5,0,250),
        BackgroundColor3=Color3.fromRGB(3,25,65),
        BorderSizePixel=0,
        ScrollBarThickness=4,
        ScrollBarImageColor3=Cyan,
        CanvasSize=UDim2.new(0,0,0,0),
        AutomaticCanvasSize=Enum.AutomaticSize.Y
    },Content)

    Corner(ChatBox,10)

    Create("UIListLayout",{
        Padding=UDim.new(0,7),
        SortOrder=Enum.SortOrder.LayoutOrder
    },ChatBox)

    Create("UIPadding",{
        PaddingTop=UDim.new(0,8),
        PaddingLeft=UDim.new(0,8),
        PaddingRight=UDim.new(0,8),
        PaddingBottom=UDim.new(0,8)
    },ChatBox)

    local function AddMessage(author,message)
        local label=Create("TextLabel",{
            Size=UDim2.new(1,-5,0,0),
            AutomaticSize=Enum.AutomaticSize.Y,
            BackgroundColor3=Dark,
            Text=author..": "..tostring(message),
            TextColor3=White,
            TextSize=13,
            Font=Enum.Font.Gotham,
            TextWrapped=true,
            TextXAlignment=Enum.TextXAlignment.Left,
            TextYAlignment=Enum.TextYAlignment.Center
        },ChatBox)

        Corner(label,8)

        Create("UIPadding",{
            PaddingTop=UDim.new(0,7),
            PaddingBottom=UDim.new(0,7),
            PaddingLeft=UDim.new(0,7),
            PaddingRight=UDim.new(0,7)
        },label)

        task.defer(function()
            ChatBox.CanvasPosition=Vector2.new(
                0,ChatBox.AbsoluteCanvasSize.Y
            )
        end)

        return label
    end

    AddMessage("DIEGOIA","¡Hola! Soy DIEGOIA. ¿En qué puedo ayudarte?")

    local MessageBox=Create("TextBox",{
        Size=UDim2.new(1,-5,0,45),
        BackgroundColor3=Color3.fromRGB(5,35,80),
        Text="",
        PlaceholderText="Escribe tu mensaje...",
        PlaceholderColor3=Cyan,
        TextColor3=White,
        TextSize=14,
        Font=Enum.Font.Gotham,
        ClearTextOnFocus=false
    },Content)

    Corner(MessageBox,9)

    local Sending=false

    ActionButton("ENVIAR MENSAJE",function()
        if Sending then return end

        local message=MessageBox.Text
        if message=="" then return end

        Sending=true
        MessageBox.Text=""

        AddMessage("TÚ",message)
        local waiting=AddMessage("DIEGOIA","Escribiendo...")

        task.spawn(function()
            local answer,err=SendToDiegoIA(message)

            if waiting and waiting.Parent then
                waiting:Destroy()
            end

            if answer then
                AddMessage("DIEGOIA",answer)
            else
                AddMessage("ERROR",err)
            end

            Sending=false
        end)
    end)

    Label("Servidor: diegoia-online.onrender.com",35)
end

-- LISTA DE JUEGOS

local Games = {
    "Brookhaven 🏡RP",
    "Blox Fruits",
    "Adopt Me!",
    "Grow a Garden",
    "Murder Mystery 2",
    "RIVALS",
    "DOORS",
    "Dress To Impress",
    "Blade Ball",
    "Natural Disaster Survival"
}

local function ShowGames()
    Label("JUEGOS POPULARES",35)
    Label("Lista orientativa; el orden puede cambiar.",35)

    local Search=Create("TextBox",{
        Size=UDim2.new(1,-5,0,42),
        BackgroundColor3=Dark,
        Text="",
        PlaceholderText="Buscar juego...",
        TextColor3=White,
        PlaceholderColor3=Cyan,
        TextSize=14,
        ClearTextOnFocus=false
    },Content)

    Corner(Search,8)
    Stroke(Search,Cyan,1)

    local Results=Create("Frame",{
        Size=UDim2.new(1,-5,0,0),
        BackgroundTransparency=1,
        AutomaticSize=Enum.AutomaticSize.Y
    },Content)

    Create("UIListLayout",{
        Padding=UDim.new(0,6),
        SortOrder=Enum.SortOrder.LayoutOrder
    },Results)

    local function RefreshGames()
        for _,v in ipairs(Results:GetChildren()) do
            if v:IsA("TextButton") then
                v:Destroy()
            end
        end

        for _,gameName in ipairs(Games) do
            if Search.Text=="" or string.find(
                string.lower(gameName),
                string.lower(Search.Text),
                1,true
            ) then
                local b=Create("TextButton",{
                    Size=UDim2.new(1,0,0,40),
                    BackgroundColor3=Dark,
                    Text=gameName,
                    TextColor3=White,
                    TextSize=13,
                    Font=Enum.Font.GothamBold
                },Results)

                Corner(b,8)
                Stroke(b,Blue,1)
            end
        end
    end

    Search:GetPropertyChangedSignal("Text"):Connect(RefreshGames)
    RefreshGames()

    Label("JUEGO ACTUAL",30)
    Label("Nombre: "..game.Name,35)
    Label("PlaceId: "..tostring(game.PlaceId),35)
end

-- BARRA DE CARGA

local function ShowLoading()
    Label("CARGA DEL HUB",35)
    Label("Progreso de 0% a 100%.",30)

    local Background=Create("Frame",{
        Size=UDim2.new(1,-5,0,25),
        BackgroundColor3=Color3.fromRGB(1,8,25),
        BorderSizePixel=0
    },Content)

    Corner(Background,8)

    local Fill=Create("Frame",{
        Size=UDim2.new(0,0,1,0),
        BackgroundColor3=Cyan,
        BorderSizePixel=0
    },Background)

    Corner(Fill,8)

    local Percent=Label("0%",30)
    local Status=Label("Esperando...",30)

    ActionButton("INICIAR CARGA",function()
        if Loading then return end
        Loading=true

        task.spawn(function()
            for i=0,100 do
                if not Gui.Parent then break end

                Fill.Size=UDim2.new(i/100,0,1,0)
                Percent.Text=tostring(i).."%"
                Status.Text=(i==100) and "Carga terminada." or "Cargando..."

                task.wait(0.1)
            end

            Loading=false
        end)
    end)
end

-- PÁGINAS

local function ShowPage(name)
    CurrentPage=name
    ClearContent()

    Label(string.upper(name),38)

    if name=="Inicio" then
        Label("BIENVENIDO A MEGADIEGOOFICIAL HUB 7.5",45)

        if ShowHomeImage then
            Create("ImageLabel",{
                Size=UDim2.new(1,-5,0,220),
                BackgroundColor3=Dark,
                BackgroundTransparency=0,
                Image=HOME_IMAGE_ID,
                ScaleType=Enum.ScaleType.Fit
            },Content)
        end

        Label(
            "CREADOR: DIEGOTOPA865\nIA: DIEGOIA\nPLATAFORMA: ANDROID\n32 PESTAÑAS • 123 AJUSTES",
            90
        )

        ActionButton("ABRIR AJUSTES",function()
            ShowPage("Ajustes")
        end)

        ActionButton("ABRIR DIEGOIA CHAT",function()
            ShowPage("DIEGOIA CHAT")
        end)

        ActionButton("VER JUEGOS",function()
            ShowPage("JUEGOS")
        end)

    elseif name=="Ajustes" then
        Label("CONFIGURACIÓN GENERAL",35)

        ActionButton("Transparencia: "..math.floor(Transparency*100).."%",function()
            Transparency=Transparency+0.10
            if Transparency>0.70 then
                Transparency=0
            end
            Main.BackgroundTransparency=Transparency
            ShowPage(name)
        end)

        ActionButton("Cambiar tamaño de ventana",function()
            if Compact then
                Main.Size=UDim2.new(0.90,0,0.76,0)
            else
                Main.Size=UDim2.new(0.75,0,0.65,0)
            end
            Compact=not Compact
        end)

        ActionButton("Restablecer posición",function()
            Main.Position=UDim2.new(0.05,0,0.12,0)
        end)

        ActionButton("Restablecer configuración",function()
            Transparency=0.12
            Compact=false
            Main.Size=UDim2.new(0.90,0,0.76,0)
            Main.Position=UDim2.new(0.05,0,0.12,0)
            Main.BackgroundTransparency=Transparency
            ShowPage(name)
        end)

    elseif name=="Temas" then
        ActionButton("AZUL NEÓN + NEGRO",function()
            Main.BackgroundColor3=Dark
            Top.BackgroundColor3=Blue
        end)

        ActionButton("TEMA OSCURO",function()
            Main.BackgroundColor3=Color3.fromRGB(0,0,0)
            Top.BackgroundColor3=Color3.fromRGB(15,15,25)
        end)

        ActionButton("RESTABLECER TEMA",function()
            Main.BackgroundColor3=Dark
            Top.BackgroundColor3=Blue
        end)

    elseif name=="Interfaz" or name=="Pantalla" then
        Toggle("Mostrar logo","logo",function(v)
            ShowLogo=v
            Logo.Visible=v
        end)

        Toggle("Mostrar imagen de inicio","homeimage",function(v)
            ShowHomeImage=v
            if CurrentPage=="Inicio" then
                ShowPage("Inicio")
            end
        end)

    elseif name=="Animaciones" then
        Toggle("Animaciones de interfaz","animations",function(v)
            Animations=v
        end)

    elseif name=="Cargar" then
        ShowLoading()

    elseif name=="DIEGOIA CHAT" then
        ShowChat()

    elseif name=="JUEGOS" then
        ShowGames()

    elseif name=="Información" or name=="Acerca de" then
        Label("MEGADIEGOOFICIAL HUB 7.5",35)

mostrarInicio()
        
Label("CREADOR: DIEGOTOPA865",30)
        Label(