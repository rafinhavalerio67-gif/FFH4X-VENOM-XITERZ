
-- FFH4X @VENOM XITERZ
-- LocalScript - StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")
local Cam = workspace.CurrentCamera

local ESP_DISTANCE = 30000
local COLORS = {
    Vermelho = Color3.fromRGB(235, 25, 30),
    Verde = Color3.fromRGB(0, 200, 90),
    Azul = Color3.fromRGB(35, 125, 255),
    Roxo = Color3.fromRGB(155, 65, 255)
}

local Theme = COLORS.Vermelho
local BG = Color3.fromRGB(12, 12, 15)
local PANEL = Color3.fromRGB(20, 20, 24)
local ELEMENT = Color3.fromRGB(31, 31, 36)
local WHITE = Color3.fromRGB(245, 245, 245)
local GRAY = Color3.fromRGB(145, 145, 155)

local C = {
    Aim = false,
    AimMode = "RAGE",
    AimVisibility = "Visible",
    FOV = 120,
    ShowFOV = false,

    ESPEnabled = false,
    Line = false,
    LineStyle = "CIMA",
    Name = false,
    Health = false,
    Box = false,
    BoxStyle = "NORMAL",
    Skeleton = false,
    Counter = false,

    ClickOpen = true
}

local function Ally(p)
    return p ~= LP
        and LP.Team ~= nil
        and p.Team ~= nil
        and p.Team == LP.Team
end

local old = PG:FindFirstChild("FFH4X_Venom")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "FFH4X_Venom"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.DisplayOrder = 1000
GUI.Parent = PG

local function Make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    Make("UICorner", {
        CornerRadius = UDim.new(0, radius or 5)
    }, obj)
end

local function Stroke(obj, color, thickness)
    return Make("UIStroke", {
        Color = color or Theme,
        Thickness = thickness or 1
    }, obj)
end

-- BOTÃO DE ABRIR MENU

local OpenButton = Make("TextButton", {
    Name = "AbrirMenu",
    Position = UDim2.new(0, 20, 0.45, 0),
    Size = UDim2.fromOffset(125, 38),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Text = "ABRIR MENU",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    Visible = false,
    AutoButtonColor = false
}, GUI)

Corner(OpenButton, 6)
local OpenStroke = Stroke(OpenButton, Theme, 1.5)

-- PAINEL PRINCIPAL

local Main = Make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(460, 310),
    Position = UDim2.new(0.5, -230, 0.5, -155),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Visible = false
}, GUI)

Corner(Main, 8)
local MainStroke = Stroke(Main, Theme, 1.5)

local Header = Make("Frame", {
    Size = UDim2.new(1, 0, 0, 42),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, Main)
Corner(Header, 8)

Make("TextLabel", {
    Position = UDim2.fromOffset(13, 3),
    Size = UDim2.new(1, -65, 0, 24),
    BackgroundTransparency = 1,
    Text = "FFH4X @VENOM XITERZ",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

Make("TextLabel", {
    Position = UDim2.fromOffset(14, 25),
    Size = UDim2.new(1, -70, 0, 12),
    BackgroundTransparency = 1,
    Text = "AIMBOT  /  ESP  /  SETTINGS",
    TextColor3 = Theme,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Min = Make("TextButton", {
    Position = UDim2.new(1, -34, 0, 7),
    Size = UDim2.fromOffset(25, 25),
    BackgroundColor3 = ELEMENT,
    BorderSizePixel = 0,
    Text = "—",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 17
}, Header)
Corner(Min, 4)

-- ARRASTAR PAINEL

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- NAVEGAÇÃO

local Sidebar = Make("Frame", {
    Position = UDim2.fromOffset(0, 48),
    Size = UDim2.new(0, 75, 1, -48),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, Main)
Corner(Sidebar, 6)

local Content = Make("Frame", {
    Position = UDim2.fromOffset(85, 52),
    Size = UDim2.new(1, -95, 1, -62),
    BackgroundTransparency = 1
}, Main)

local Pages = {}

local function NewPage(name)
    local page = Make("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme,
        CanvasSize = UDim2.fromOffset(0, 0),
        Visible = false
    }, Content)

    local layout = Make("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(
            0,
            layout.AbsoluteContentSize.Y + 12
        )
    end)

    Pages[name] = page
    return page
end

local function SelectPage(name)
    for n, page in pairs(Pages) do
        page.Visible = n == name
    end

    for _, button in ipairs(Sidebar:GetChildren()) do
        if button:IsA("TextButton") then
            button.BackgroundColor3 =
                button.Name == name and Theme or ELEMENT
        end
    end
end

local function Tab(name, label, order)
    local button = Make("TextButton", {
        Name = name,
        Position = UDim2.fromOffset(5, 8 + (order - 1) * 43),
        Size = UDim2.new(1, -10, 0, 36),
        BackgroundColor3 = ELEMENT,
        BorderSizePixel = 0,
        Text = label,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 10
    }, Sidebar)

    Corner(button, 5)

    button.Activated:Connect(function()
        SelectPage(name)
    end)
end

Tab("AIM", "AIM", 1)
Tab("ESP", "ESP", 2)
Tab("CONFIG", "CONFIG", 3)

local AimPage = NewPage("AIM")
local ESPPage = NewPage("ESP")
local ConfigPage = NewPage("CONFIG")

-- COMPONENTES

local function Section(page, title)
    return Make("TextLabel", {
        Size = UDim2.new(1, -8, 0, 23),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    }, page)
end

local function Row(page, title, order)
    local row = Make("Frame", {
        LayoutOrder = order,
        Size = UDim2.new(1, -8, 0, 32),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0
    }, page)

    Corner(row, 4)

    Make("TextLabel", {
        Position = UDim2.fromOffset(9, 0),
        Size = UDim2.new(1, -100, 1, 0),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    return row
end

local function Toggle(page, title, key, order, callback)
    local row = Row(page, title, order)

    local button = Make("TextButton", {
        Position = UDim2.new(1, -34, 0.5, -8),
        Size = UDim2.fromOffset(24, 16),
        BackgroundColor3 = C[key] and Theme or ELEMENT,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false
    }, row)

    Corner(button, 8)

    local indicator = Make("Frame", {
        Position = C[key]
            and UDim2.new(1, -14, 0, 2)
            or UDim2.fromOffset(2, 2),
        Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0
    }, button)
    Corner(indicator, 8)

    button.Activated:Connect(function()
        C[key] = not C[key]

        button.BackgroundColor3 = C[key] and Theme or ELEMENT
        indicator.Position = C[key]
            and UDim2.new(1, -14, 0, 2)
            or UDim2.fromOffset(2, 2)

        if callback then callback(C[key]) end
    end)

    return row
end

local function Choice(page, title, key, choices, order, callback)
    local row = Row(page, title, order)

    local button = Make("TextButton", {
        Position = UDim2.new(1, -135, 0.5, -11),
        Size = UDim2.fromOffset(125, 22),
        BackgroundColor3 = ELEMENT,
        BorderSizePixel = 0,
        Text = tostring(C[key]) .. "  ▼",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 10
    }, row)
    Corner(button, 4)

    local popup = Make("Frame", {
        Position = UDim2.new(1, -135, 1, 2),
        Size = UDim2.fromOffset(125, #choices * 27),
        BackgroundColor3 = BG,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 20
    }, row)
    Corner(popup, 4)
    Stroke(popup, Theme, 1)

    for i, value in ipairs(choices) do
        local option = Make("TextButton", {
            Position = UDim2.fromOffset(3, (i - 1) * 27 + 2),
            Size = UDim2.new(1, -6, 0, 24),
            BackgroundColor3 = ELEMENT,
            BorderSizePixel = 0,
            Text = value,
            TextColor3 = WHITE,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            ZIndex = 21
        }, popup)
        Corner(option, 3)

        option.Activated:Connect(function()
            C[key] = value
            button.Text = value .. "  ▼"
            popup.Visible = false
            if callback then callback(value) end
        end)
    end

    button.Activated:Connect(function()
        popup.Visible = not popup.Visible
    end)

    return row
end

-- AIM

Section(AimPage, "AIMBOT")

Toggle(AimPage, "ATIVAR AIMBOT", "Aim", 2)

Choice(
    AimPage,
    "TIPO DE MIRA",
    "AimMode",
    {"RAGE", "PRECISION"},
    3
)

Choice(
    AimPage,
    "VISIBILIDADE",
    "AimVisibility",
    {"Visible", "Walls"},
    4
)

Toggle(AimPage, "MOSTRAR FOV", "ShowFOV", 5)

local FOVRow = Row(AimPage, "FOV: 120", 6)
local FOVLabel = FOVRow:FindFirstChildOfClass("TextLabel")

local Slider = Make("Frame", {
    Position = UDim2.new(0, 9, 1, -8),
    Size = UDim2.new(1, -18, 0, 4),
    BackgroundColor3 = ELEMENT,
    BorderSizePixel = 0
}, FOVRow)
Corner(Slider, 4)

local SliderFill = Make("Frame", {
    Size = UDim2.new((C.FOV - 30) / 370, 0, 1, 0),
    BackgroundColor3 = Theme,
    BorderSizePixel = 0
}, Slider)
Corner(SliderFill, 4)

local sliding = false

local function SetFOV(x)
    local alpha = math.clamp(
        (x - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X,
        0, 1
    )

    C.FOV = math.floor(30 + alpha * 370)
    SliderFill.Size = UDim2.new((C.FOV - 30) / 370, 0, 1, 0)
    FOVLabel.Text = "FOV: " .. C.FOV
end

Slider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        sliding = true
        SetFOV(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)
    if sliding and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        SetFOV(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        sliding = false
    end
end)

-- ESP

Section(ESPPage, "ESP SETTINGS")

Toggle(ESPPage, "ATIVAR ESP", "ESPEnabled", 2)

local ESPOptions = {}

local function SetESPOptionsVisible()
    for _, obj in ipairs(ESPOptions) do
        obj.Visible = C.ESPEnabled
    end
end

local master = ESPPage:FindFirstChild("ATIVAR ESP")
-- As opções individuais só aparecem depois da ativação geral.

local function ESPToggle(title, key, order, callback)
    local row = Toggle(ESPPage, title, key, order, callback)
    row.Visible = C.ESPEnabled
    table.insert(ESPOptions, row)
    return row
end

local function ESPChoice(title, key, values, order)
    local row = Choice(ESPPage, title, key, values, order)
    row.Visible = C.ESPEnabled
    table.insert(ESPOptions, row)
    return row
end

ESPToggle("ESP LINE", "Line", 3)
ESPChoice("ESTILO DA LINE", "LineStyle", {"CIMA", "BAIXO"}, 4)
ESPToggle("ESP NOME", "Name", 5)
ESPToggle("ESP VIDA", "Health", 6)
ESPToggle("ESP BOX", "Box", 7)
ESPChoice("ESTILO DA BOX", "BoxStyle", {"NORMAL", "PREENCHIDA"}, 8)
ESPToggle("ESP ESQUELETO", "Skeleton", 9)
ESPToggle("ESP CONTADOR", "Counter", 10)

local espMasterButton
for _, child in ipairs(ESPPage:GetChildren()) do
    if child:IsA("Frame") then
        local label = child:FindFirstChildOfClass("TextLabel")
        if label and label.Text == "ATIVAR ESP" then
            espMasterButton = child
            break
        end
    end
end

-- CONFIGURAÇÕES

Section(ConfigPage, "CONFIGURAÇÕES")

Toggle(ConfigPage, "ABRIR POR CLIQUES", "ClickOpen", 2)

local ColorRow = Row(ConfigPage, "COR DO PAINEL", 3)

local ColorButton = Make("TextButton", {
    Position = UDim2.new(1, -135, 0.5, -11),
    Size = UDim2.fromOffset(125, 22),
    BackgroundColor3 = ELEMENT,
    BorderSizePixel = 0,
    Text = "ESCOLHER COR ▼",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 10
}, ColorRow)
Corner(ColorButton, 4)

local ColorPopup = Make("Frame", {
    Position = UDim2.new(1, -135, 1, 2),
    Size = UDim2.fromOffset(125, 112),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 20
}, ColorRow)
Corner(ColorPopup, 4)
Stroke(ColorPopup, Theme)

local function ApplyTheme(color)
    Theme = color
    MainStroke.Color = color
    OpenStroke.Color = color
    Header:FindFirstChildWhichIsA("TextLabel").TextColor3 = color

    for _, obj in ipairs(GUI:GetDescendants()) do
        if obj:IsA("UIStroke") then
            obj.Color = color
        end
        if obj:IsA("ScrollingFrame") then
            obj.ScrollBarImageColor3 = color
        end
    end

    FOVCircleStroke.Color = color
end

for i, name in ipairs({"Vermelho", "Verde", "Azul", "Roxo"}) do
    local option = Make("TextButton", {
        Position = UDim2.fromOffset(4, (i - 1) * 27 + 2),
        Size = UDim2.new(1, -8, 0, 24),
        BackgroundColor3 = COLORS[name],
        BorderSizePixel = 0,
        Text = name:upper(),
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ZIndex = 21
    }, ColorPopup)
    Corner(option, 3)

    option.Activated:Connect(function()
        ApplyTheme(COLORS[name])
        ColorPopup.Visible = false
    end)
end

ColorButton.Activated:Connect(function()
    ColorPopup.Visible = not ColorPopup.Visible
end)

-- CÍRCULO FOV

local FOVCircle = Make("Frame", {
    Name = "FOVCircle",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(C.FOV * 2, C.FOV * 2),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false
}, GUI)

Corner(FOVCircle, 300)
Make("UIAspectRatioConstraint", {AspectRatio = 1}, FOVCircle)
FOVCircleStroke = Stroke(FOVCircle, Theme, 1.5)

-- CONTADOR

local Counter = Make("TextLabel", {
    Name = "ESP_COUNTER",
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 12),
    Size = UDim2.fromOffset(170, 26),
    BackgroundColor3 = BG,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Text = "JOGADORES: 0",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    Visible = false
}, GUI)
Corner(Counter, 4)
Stroke(Counter, Theme, 1)

-- DESENHO ESP

local Drawings = {}

local SkeletonParts = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"},
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"}
}

local function NewESP(player)
    local folder = Make("Frame", {
        Name = "ESP_" .. player.UserId,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1
    }, GUI)

    local box = Make("Frame", {
        BackgroundColor3 = Theme,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false
    }, folder)
    local boxStroke = Stroke(box, WHITE, 1.3)

    local healthBG = Make("Frame", {
        BackgroundColor3 = Color3.fromRGB(15, 15, 15),
        BorderSizePixel = 0,
        Visible = false
    }, folder)

    local health = Make("Frame", {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 255, 80),
        BorderSizePixel = 0
    }, healthBG)

    local name = Make("TextLabel", {
        BackgroundTransparency = 1,
        TextColor3 = WHITE,
        TextStrokeTransparency = 0.2,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        Visible = false
    }, folder)

    local line = Make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
        Visible = false
    }, folder)

    local bones = {}
    for i = 1, #SkeletonParts do
        bones[i] = Make("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = WHITE,
            BorderSizePixel = 0,
            Visible = false
        }, folder)
    end

    Drawings[player] = {
        Folder = folder,
        Box = box,
        BoxStroke = boxStroke,
        HealthBG = healthBG,
        Health = health,
        Name = name,
        Line = line,
        Bones = bones
    }
end

local function HideESP(d)
    d.Box.Visible = false
    d.HealthBG.Visible = false
    d.Name.Visible = false
    d.Line.Visible = false

    for _, bone in ipairs(d.Bones) do
        bone.Visible = false
    end
end

local function GetBounds(character)
    local cf, size = character:GetBoundingBox()
    local top = Cam:WorldToViewportPoint(
        cf.Position + Vector3.new(0, size.Y / 2, 0)
    )
    local bottom = Cam:WorldToViewportPoint(
        cf.Position - Vector3.new(0, size.Y / 2, 0)
    )

    if top.Z <= 0 or bottom.Z <= 0 then
        return nil
    end

    local height = bottom.Y - top.Y
    if height <= 2 then return nil end

    local width = height * 0.55
    local x = top.X - width / 2
    local y = top.Y

    local viewport = Cam.ViewportSize

    if x + width < 0 or y + height < 0
    or x > viewport.X or y > viewport.Y then
        return nil
    end

    local x1 = math.clamp(x, 0, viewport.X)
    local y1 = math.clamp(y, 0, viewport.Y)
    local x2 = math.clamp(x + width, 0, viewport.X)
    local y2 = math.clamp(y + height, 0, viewport.Y)

    if x2 - x1 < 2 or y2 - y1 < 2 then
        return nil
    end

    return x1, y1, x2 - x1, y2 - y1
end

local function UpdateSkeleton(character, bones)
    for i, pair in ipairs(SkeletonParts) do
        local a = character:FindFirstChild(pair[1])
       
