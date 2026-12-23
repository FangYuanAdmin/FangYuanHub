
--==================================================
-- FANGYUANHUB v1.0
-- Standalone UI Base
-- Roblox Studio LocalScript
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Old = PlayerGui:FindFirstChild("FangYuanHub")
if Old then
    Old:Destroy()
end

local Theme = {
    Background = Color3.fromRGB(17, 14, 25),
    Panel = Color3.fromRGB(28, 23, 39),
    Sidebar = Color3.fromRGB(22, 18, 31),
    Accent = Color3.fromRGB(145, 91, 230),
    Selected = Color3.fromRGB(77, 48, 111),
    Text = Color3.fromRGB(240, 233, 255),
    Muted = Color3.fromRGB(155, 144, 174)
}

local function Create(class, properties, parent)
    local object = Instance.new(class)

    for property, value in pairs(properties) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function Round(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = object
end

-- GUI ROOT

local GUI = Create("ScreenGui", {
    Name = "FangYuanHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true
}, PlayerGui)

-- MAIN WINDOW

local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(650, 420),
    Position = UDim2.new(0.5, -325, 0.5, -210),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0
}, GUI)

Round(Main, 12)

local Border = Create("UIStroke", {
    Color = Theme.Accent,
    Transparency = 0.45,
    Thickness = 1.3
}, Main)

-- HEADER

local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

Round(Header, 12)

local Title = Create("TextLabel", {
    Size = UDim2.new(1, -100, 1, 0),
    Position = UDim2.fromOffset(18, 0),
    BackgroundTransparency = 1,
    Text = "✦ FANGYUAN HUB",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -45, 0, 10),
    BackgroundColor3 = Theme.Selected,
    Text = "×",
    TextColor3 = Theme.Text,
    TextSize = 24,
    Font = Enum.Font.GothamBold
}, Header)

Round(Close, 8)

-- SIDEBAR

local Sidebar = Create("Frame", {
    Size = UDim2.new(0, 155, 1, -55),
    Position = UDim2.fromOffset(0, 55),
    BackgroundColor3 = Theme.Sidebar,
    BorderSizePixel = 0
}, Main)

local SideLayout = Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 18),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10)
}, Sidebar)

-- CONTENT

local Content = Create("Frame", {
    Size = UDim2.new(1, -175, 1, -75),
    Position = UDim2.fromOffset(165, 65),
    BackgroundTransparency = 1
}, Main)

local Pages = {}
local SelectedButton

local function CreatePage(name)
    local Page = Create("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Accent,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        Visible = false
    }, Content)

    Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, Page)

    Create("UIPadding", {
        PaddingRight = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 10)
    }, Page)

    Pages[name] = Page
    return Page
end

local function AddInfo(Page, message)
    local Label = Create("TextLabel", {
        Size = UDim2.new(1, -5, 0, 65),
        BackgroundColor3 = Theme.Panel,
        Text = "   " .. message,
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 13,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Page)

    Round(Label, 8)
end

local function AddHeading(Page, message)
    Create("TextLabel", {
        Size = UDim2.new(1, -5, 0, 40),
        BackgroundTransparency = 1,
        Text = message,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Page)
end

-- TAB SYSTEM

local Tabs = {
    "Home",
    "Combat",
    "Farming",
    "World",
    "Settings"
}

local function SwitchTab(name, button)
    for _, Page in pairs(Pages) do
        Page.Visible = false
    end

    Pages[name].Visible = true

    if SelectedButton then
        SelectedButton.BackgroundColor3 = Theme.Panel
    end

    SelectedButton = button
    button.BackgroundColor3 = Theme.Selected
end

for index, name in ipairs(Tabs) do
    local Page = CreatePage(name)

    local Button = Create("TextButton", {
    Name = name,
    Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Theme.Panel,
        Text = "   " .. name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamMedium,
        LayoutOrder = index
    }, Sidebar)

    Round(Button, 7)

    Button.Activated:Connect(function()
        SwitchTab(name, Button)
    end)

    AddHeading(Page, name)

    if name == "Home" then
        AddInfo(Page, "Welcome to FangYuanHub.")
        AddInfo(Page, "Version: 1.0")
        AddInfo(Page, "Interface status: Loaded")

    elseif name == "Combat" then
        AddInfo(Page, "Combat interface placeholder.")

    elseif name == "Farming" then
        AddInfo(Page, "Farming interface placeholder.")

    elseif name == "World" then
        AddInfo(Page, "World interface placeholder.")

    elseif name == "Settings" then
        AddInfo(Page, "Interface settings placeholder.")
    end
end

SwitchTab("Home", Sidebar:FindFirstChild("Home"))

-- WINDOW DRAGGING

local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = false
    end
end)

-- CLOSE BUTTON

Close.Activated:Connect(function()
    GUI:Destroy()
end)

print("[FangYuanHub] UI Loaded")
