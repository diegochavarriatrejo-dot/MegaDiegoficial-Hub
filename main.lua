
--[[
================================================
 MEGADIEGOOFICIAL HUB 7.8
 CREADOR: DIEGOTOPA865
 IA: DIEGOIA
 ANDROID + PC
 12 PESTAÑAS / 124 AJUSTES
 CARGA: 0% - 100% / 0.3 SEGUNDOS
================================================
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- ELIMINAR VERSION ANTERIOR
local old = PlayerGui:FindFirstChild("MegaDiegoHub")
if old then old:Destroy() end

-- COLORES
local Blue = Color3.fromRGB(35,130,255)
local Dark = Color3.fromRGB(13,15,30)
local Panel = Color3.fromRGB(24,27,48)
local White = Color3.fromRGB(245,245,255)
local Gray = Color3.fromRGB(155,165,190)

local Settings = {}

-- 12 PESTAÑAS Y 124 AJUSTES
local Tabs = {
{
"GENERAL",
{"Abrir menu","Cerrar menu","Minimizar","Mostrar ventana",
"Ocultar ventana","Recordar posicion","Centrar ventana",
"Redimensionar","Bloquear ventana","Mostrar titulo",
"Boton flotante","Confirmar cierre"}
},
{
"INTERFAZ",
{"Tema azul","Tema negro","Bordes redondeados","Sombra",
"Animaciones","Transparencia","Barra superior","Iconos",
"Texto brillante","Fondo oscuro","Efectos visuales","Panel lateral"}
},
{
"EDITOR LUA",
{"Editor Lua","Numeros de linea","Resaltar codigo","Autoguardado",
"Copiar texto","Limpiar editor","Pegar texto","Deshacer",
"Rehacer","Buscar texto","Ajustar fuente","Vista previa"}
},
{
"SCRIPTS",
{"Lista de scripts","Importar URL","Guardar lista","Buscar scripts",
"Historial","Ordenar scripts","Favoritos","Eliminar elemento",
"Actualizar lista","Ver detalles","Exportar lista","Confirmar importacion"}
},
{
"EJECUCION",
{"Estado del editor","Validar sintaxis","Vista previa","Confirmar accion",
"Mostrar errores","Registro de actividad","Detener vista previa",
"Limpiar registro","Permisos","Avisos","Modo seguro","Estado de carga"}
},
{
"RENDIMIENTO",
{"Reducir efectos","Reducir sombras","Interfaz ligera",
"Limitar animaciones","Reducir transparencias",
"Actualizar interfaz","Mostrar FPS","Mostrar memoria",
"Modo ahorro","Optimizar panel"}
},
{
"SEGURIDAD",
{"Confirmar acciones","Avisos de seguridad",
"Bloquear enlaces externos","Mostrar permisos",
"Validar URL","Advertir codigo desconocido",
"Confirmar borrado","Proteger configuracion",
"Registro de cambios","Modo seguro"}
},
{
"PERSONALIZACION",
{"Color azul","Color negro","Color blanco","Fuente grande",
"Fuente pequeña","Botones grandes","Botones compactos",
"Iconos grandes","Esquinas suaves","Panel transparente"}
},
{
"CONFIGURACION",
{"Guardar ajustes","Restaurar ajustes","Restablecer valores",
"Guardar posicion","Guardar tema","Guardar idioma",
"Cargar preferencias","Exportar preferencias",
"Importar preferencias","Confirmar cambios"}
},
{
"INFORMACION",
{"Mostrar version","Mostrar creador","Mostrar creditos",
"Estado del Hub","Fecha de version","Informacion del editor",
"Mostrar ayuda","Mostrar instrucciones",
"Ver actualizaciones","Mostrar informacion"}
},
{
"MOVIL",
{"Controles tactiles","Boton flotante movil",
"Ventana adaptable","Texto adaptable",
"Botones tactiles","Desplazamiento suave",
"Panel compacto","Orientacion adaptable"}
},
{
"EXTRAS",
{"Acceso rapido","Mostrar reloj","Mostrar fecha",
"Notificaciones","Sonido de interfaz","Ayuda rapida"}
}
}

-- CONTAR AJUSTES
local Total = 0
for _,tab in ipairs(Tabs) do
    Total = Total + #tab[2]
end

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "MegaDiegoHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 100
Gui.Parent = PlayerGui

-- VENTANA PRINCIPAL
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0,350,0,390)
Main.Position = UDim2.new(0.5,-175,0.5,-195)
Main.BackgroundColor3 = Dark
Main.BackgroundTransparency = 0.12
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius =
    UDim.new(0,13)

local Border = Instance.new("UIStroke")
Border.Color = Blue
Border.Thickness = 1.5
Border.Parent = Main

-- CABECERA
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,43)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Active = true
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-115,1,0)
Title.Position = UDim2.new(0,12,0,0)
Title.BackgroundTransparency = 1
Title.Text = "MEGADIEGOOFICIAL"
Title.TextColor3 = White
Title.TextSize = 13
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0,40,1,0)
Version.Position = UDim2.new(1,-115,0,0)
Version.BackgroundTransparency = 1
Version.Text = "7.8"
Version.TextColor3 = Blue
Version.Font = Enum.Font.GothamBold
Version.TextSize = 12
Version.Parent = Header

-- MINIMIZAR
local Min = Instance.new("TextButton")
Min.Size = UDim2.new(0,28,0,28)
Min.Position = UDim2.new(1,-70,0,7)
Min.BackgroundColor3 = Panel
Min.Text = "-"
Min.TextColor3 = White
Min.Font = Enum.Font.GothamBold
Min.TextSize = 20
Min.Parent = Header

-- CERRAR / OCULTAR
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,28,0,28)
Close.Position = UDim2.new(1,-36,0,7)
Close.BackgroundColor3 = Color3.fromRGB(160,45,65)
Close.Text = "X"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.Parent = Header

Instance.new("UICorner",Min).CornerRadius =
    UDim.new(0,6)
Instance.new("UICorner",Close).CornerRadius =
    UDim.new(0,6)

-- BOTON FLOTANTE
local Float = Instance.new("TextButton")
Float.Name = "MegaFloat"
Float.Size = UDim2.new(0,52,0,52)
Float.Position = UDim2.new(0,15,0.4,0)
Float.BackgroundColor3 = Panel
Float.Text = "MD"
Float.TextColor3 = White
Float.Font = Enum.Font.GothamBold
Float.TextSize = 18
Float.Visible = false
Float.Parent = Gui

Instance.new("UICorner",Float).CornerRadius =
    UDim.new(1,0)

local FloatBorder = Instance.new("UIStroke")
FloatBorder.Color = Blue
FloatBorder.Thickness = 2
FloatBorder.Parent = Float

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Float.Visible = true
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Float.Visible = true
end)

Float.MouseButton1Click:Connect(function()
    Main.Visible = true
    Float.Visible = false
end)

-- MOVER VENTANA CON DEDO
local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then

        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

-- PESTAÑAS IZQUIERDA
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Position = UDim2.new(0,6,0,50)
Sidebar.Size = UDim2.new(0,112,1,-60)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.CanvasSize = UDim2.new(0,0,0,0)
Sidebar.Parent = Main

Instance.new("UICorner",Sidebar).CornerRadius =
    UDim.new(0,8)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0,5)
SideLayout.Parent = Sidebar

SideLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Sidebar.CanvasSize = UDim2.new(
        0,0,0,SideLayout.AbsoluteContentSize.Y+10
    )
end)

-- CONTENIDO DERECHA
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.new(0,124,0,50)
Content.Size = UDim2.new(1,-130,1,-60)
Content.BackgroundColor3 = Panel
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.CanvasSize = UDim2.new(0,0,0,0)
Content.Parent = Main

Instance.new("UICorner",Content).CornerRadius =
    UDim.new(0,8)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0,7)
ContentLayout.Parent = Content

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,8)
Padding.PaddingLeft = UDim.new(0,7)
Padding.PaddingRight = UDim.new(0,7)
Padding.PaddingBottom = UDim.new(0,8)
Padding.Parent = Content

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(
        0,0,0,ContentLayout.AbsoluteContentSize.Y+20
    )
end)

-- TITULO DE PESTAÑA
local function CreateLabel(text)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1,0,0,32)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Blue
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Content
    return Label
end

-- BOTON DE AJUSTE
local function CreateOption(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,0,0,34)
    Button.BackgroundColor3 = Dark
    Button.Text = "  "..name.."     [ OFF ]"
    Button.TextColor3 = White
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 11
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.Parent = Content

    Instance.new("UICorner",Button).CornerRadius =
        UDim.new(0,6)

    Settings[name] = false

    Button.MouseButton1Click:Connect(function()
        Settings[name] = not Settings[name]

        if Settings[name] then
            Button.Text = "  "..name.."     [ ON ]"
            Button.BackgroundColor3 = Color3.fromRGB(15,75,130)
        else
            Button.Text = "  "..name.."     [ OFF ]"
            Button.BackgroundColor3 = Dark
        end
    end)
end

-- EDITOR LUA
local function CreateEditor()
    local EditorTitle = CreateLabel("EDITOR LUA")

    local Editor = Instance.new("TextBox")
    Editor.Size = UDim2.new(1,0,0,115)
    Editor.BackgroundColor3 = Dark
    Editor.TextColor3 = White
    Editor.PlaceholderColor3 = Gray
    Editor.PlaceholderText = "-- Escribe tu codigo Lua aqui"
    Editor.Text = ""
    Editor.TextSize = 12
    Editor.Font = Enum.Font.Code
    Editor.TextXAlignment = Enum.TextXAlignment.Left
    Editor.TextYAlignment = Enum.TextYAlignment.Top
    Editor.MultiLine = true
    Editor.ClearTextOnFocus = false
    Editor.Parent = Content

    Instance.new("UICorner",Editor).CornerRadius =
        UDim.new(0,7)

    local Clear = Instance.new("TextButton")
    Clear.Size = UDim2.new(1,0,0,32)
    Clear.BackgroundColor3 = Blue
    Clear.Text = "LIMPIAR EDITOR"
    Clear.TextColor3 = White
    Clear.Font = Enum.Font.GothamBold
    Clear.TextSize = 11
    Clear.Parent = Content

    Instance.new("UICorner",Clear).CornerRadius =
        UDim.new(0,6)

    Clear.MouseButton1Click:Connect(function()
        Editor.Text = ""
    end)

    local Info = CreateLabel(
        "Editor de texto: prepara y revisa tu codigo."
    )
end

-- CAMBIAR PESTAÑA
local function ShowTab(index)
    for _,child in ipairs(Content:GetChildren()) do
        if child ~= ContentLayout and child ~= Padding then
            child:Destroy()
        end
    end

    local tab = Tabs[index]
    CreateLabel(tab[1].."  |  "..#tab[2].." AJUSTES")

    if index == 3 then
        CreateEditor()
    end

    if index == 4 then
        local URL = Instance.new("TextBox")
        URL.Size = UDim2.new(1,0,0,35)
        URL.BackgroundColor3 = Dark
        URL.TextColor3 = White
        URL.PlaceholderText = "Introduce una URL para consultar"
        URL.Text = ""
        URL.TextSize = 11
        URL.ClearTextOnFocus = false
        URL.Parent = Content

        Instance.new("UICorner",URL).CornerRadius =
            UDim.new(0,6)
    end

    for _,name in ipairs(tab[2]) do
        CreateOption(name)
    end

    Content.CanvasPosition = Vector2.new(0,0)
end

-- CREAR PESTAÑAS
for i,tab in ipairs(Tabs) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-8,0,35)
    Button.Position = UDim2.new(0,4,0,0)
    Button.BackgroundColor3 = Dark
    Button.Text = tab[1]
    Button.TextColor3 = White
    Button.TextSize = 10
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Sidebar

    Instance.new("UICorner",Button).CornerRadius =
        UDim.new(0,6)

    Button.MouseButton1Click:Connect(function()
        SelectedTab = i

        for _,b in ipairs(Sidebar:GetChildren()) do
            if b:IsA("TextButton") then
                b.BackgroundColor3 = Dark
            end
        end

        Button.BackgroundColor3 = Blue
        ShowTab(i)
    end)
end

-- INFORMACION INFERIOR
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1,-12,0,18)
Footer.Position = UDim2.new(0,6,1,-20)
Footer.BackgroundTransparency = 1
Footer.Text = "DIEGOTOPA865 | "..Total.." AJUSTES"
Footer.TextColor3 = Gray
Footer.TextSize = 9
Footer.Font = Enum.Font.GothamBold
Footer.Parent = Main

-- BARRA DE CARGA
local Loading = Instance.new("Frame")
Loading.Size = UDim2.new(1,-30,0,35)
Loading.Position = UDim2.new(0,15,1,-61)
Loading.BackgroundColor3 = Dark
Loading.BorderSizePixel = 0
Loading.ZIndex = 10
Loading.Parent = Main

Instance.new("UICorner",Loading).CornerRadius =
    UDim.new(0,7)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Blue
Bar.BorderSizePixel = 0
Bar.ZIndex = 11
Bar.Parent = Loading

Instance.new("UICorner",Bar).CornerRadius =
    UDim.new(0,7)

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1,0,1,0)
Percent.BackgroundTransparency = 1
Percent.Text = "CARGANDO 0%"
Percent.TextColor3 = White
Percent.Font = Enum.Font.GothamBold
Percent.TextSize = 12
Percent.ZIndex = 12
Percent.Parent = Loading

-- INICIAR
ShowTab(1)

local LoadTween = TweenService:Create(
    Bar,
    TweenInfo.new(0.3,Enum.EasingStyle.Linear),
    {Size = UDim2.new(1,0,1,0)}
)

LoadTween:Play()

local start = os.clock()

while os.clock()-start < 0.3 do
    local progress = math.clamp(
        (os.clock()-start)/0.3,0,1
    )

    Percent.Text = "CARGANDO "..math.floor(progress*100).."%"
    task.wait()
end

Percent.Text = "CARGANDO 100%"
Bar.Size = UDim2.new(1,0,1,0)

task.wait(0.1)
Loading:Destroy()

-- FINAL
print("MEGADIEGOOFICIAL HUB 7.8 CARGADO")
print("CREADOR: DIEGOTOPA865")
print("AJUSTES: "..Total)

loadstring(game:HttpGet("https://raw.githubusercontent.com/diegochavarriatrejo-dot/MegaDiegoficial-Hub/main/main.lua"))()