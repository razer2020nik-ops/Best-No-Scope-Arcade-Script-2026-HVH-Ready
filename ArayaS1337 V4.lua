-- ArayaS1337 V4 | ULTIMATE EDITION
-- ВСЁ ИСПРАВЛЕНО + КУЧА НОВЫХ ФУНКЦИЙ
-- HVH READY | PREMIUM QUALITY

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

-- ============================================
-- НАСТРОЙКИ
-- ============================================
local Settings = {
    -- Combat
    Aimbot = false,
    AimbotKey = Enum.KeyCode.E,
    FOV = 120,
    Smooth = 3,
    AimPart = "Head", -- Head, Torso, HumanoidRootPart
    Prediction = true,
    PredictionAmount = 0.13,
    SmartShoot = true,
    AutoShoot = false,
    TriggerBot = false,
    SilentAim = false,
    
    -- Visuals
    ESP = false,
    ESPBox = true,
    ESPName = true,
    ESPDistance = true,
    ESPHealth = true,
    ESPTracer = false,
    ESPSkeleton = false,
    ESPChams = false,
    Rainbow = false,
    FOVCircle = true,
    Crosshair = true,
    
    -- Player
    Speed = 16,
    SpeedEnabled = false,
    Jump = 50,
    JumpEnabled = false,
    InfiniteJump = false,
    Fly = false,
    FlySpeed = 100,
    NoClip = false,
    
    -- World
    Fullbright = false,
    NoFog = false,
    CustomSky = false,
    SkyColor = Color3.fromRGB(0, 150, 255),
    Ambient = false,
    AmbientColor = Color3.fromRGB(255, 255, 255),
    
    -- HVH
    AntiAim = false,
    FakeLag = false,
    SpinBot = false,
    SpinSpeed = 20,
    Desync = false,
    
    -- Misc
    HitSound = false,
    HitSoundID = "rbxassetid://5952120301", -- Skeet sound
    HitMarker = false,
    KillSound = false,
    Notifications = true,
}

-- ============================================
-- УТИЛИТЫ
-- ============================================
local function Notify(title, text, duration)
    if not Settings.Notifications then return end
    game.StarterGui:SetCore("SendNotification", {
        Title = title or "ArayaS1337",
        Text = text or "",
        Duration = duration or 3,
    })
end

local function GetRainbow()
    return Color3.fromHSV(tick() % 5 / 5, 1, 1)
end

-- ============================================
-- GUI СОЗДАНИЕ
-- ============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ArayaS1337V4"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if gethui then
    ScreenGui.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game.CoreGui
else
    ScreenGui.Parent = game.CoreGui
end

-- Main Frame
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 600, 0, 650)
Main.Position = UDim2.new(0.5, -300, 0.5, -325)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 50, 150)
MainStroke.Thickness = 2
MainStroke.Parent = Main

-- Shadow
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.new(0, -20, 0, -20)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.3
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(100, 100, 100, 100)
Shadow.ZIndex = 0
Shadow.Parent = Main

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 50)
TopBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local TopGradient = Instance.new("UIGradient")
TopGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 150)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 255))
}
TopGradient.Rotation = 90
TopGradient.Parent = TopBar

-- Title
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ArayaS1337 V4 | ULTIMATE"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- Version Label
local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0, 100, 0, 20)
Version.Position = UDim2.new(0, 20, 0, 30)
Version.BackgroundTransparency = 1
Version.Text = "HVH READY"
Version.TextColor3 = Color3.fromRGB(0, 255, 150)
Version.TextSize = 12
Version.Font = Enum.Font.GothamBold
Version.TextXAlignment = Enum.TextXAlignment.Left
Version.Parent = TopBar

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "Close"
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Position = UDim2.new(1, -45, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 28
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TopBar

local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 8)
CloseBtnCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Tab Container
local TabContainer = Instance.new("Frame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, 0, 0, 50)
TabContainer.Position = UDim2.new(0, 0, 0, 50)
TabContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TabContainer.BorderSizePixel = 0
TabContainer.Parent = Main

-- Content Area
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -20, 1, -150)
Content.Position = UDim2.new(0, 10, 0, 110)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- Unload Button
local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Size = UDim2.new(1, -20, 0, 40)
UnloadBtn.Position = UDim2.new(0, 10, 1, -50)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
UnloadBtn.Text = "🗑️ UNLOAD SCRIPT"
UnloadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
UnloadBtn.TextSize = 16
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.Parent = Main

local UnloadCorner = Instance.new("UICorner")
UnloadCorner.CornerRadius = UDim.new(0, 8)
UnloadCorner.Parent = UnloadBtn

-- ============================================
-- TAB SYSTEM
-- ============================================
local Tabs = {}
local CurrentTab = nil

local function CreateTab(name, icon)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Name = name
    TabBtn.Size = UDim2.new(0, 95, 0, 40)
    TabBtn.Position = UDim2.new(0, 5 + (#Tabs * 100), 0, 5)
    TabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    TabBtn.Text = (icon or "") .. " " .. name
    TabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabBtn.TextSize = 13
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.Parent = TabContainer
    
    local TabBtnCorner = Instance.new("UICorner")
    TabBtnCorner.CornerRadius = UDim.new(0, 8)
    TabBtnCorner.Parent = TabBtn
    
    local TabContent = Instance.new("ScrollingFrame")
    TabContent.Name = name .. "Content"
    TabContent.Size = UDim2.new(1, 0, 1, 0)
    TabContent.BackgroundTransparency = 1
    TabContent.BorderSizePixel = 0
    TabContent.ScrollBarThickness = 6
    TabContent.ScrollBarImageColor3 = Color3.fromRGB(255, 50, 150)
    TabContent.Visible = false
    TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabContent.Parent = Content
    
    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0, 8)
    Layout.Parent = TabContent
    
    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        TabContent.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 10)
    end)
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, tab in pairs(Tabs) do
            tab.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            tab.Button.TextColor3 = Color3.fromRGB(200, 200, 200)
            tab.Content.Visible = false
        end
        TabBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 150)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        TabContent.Visible = true
        CurrentTab = TabContent
    end)
    
    local Tab = {
        Button = TabBtn,
        Content = TabContent,
    }
    
    table.insert(Tabs, Tab)
    
    if #Tabs == 1 then
        TabBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 150)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        TabContent.Visible = true
        CurrentTab = TabContent
    end
    
    local yOffset = 0
    
    -- Section Creator
    local function CreateSection(name)
        local Section = Instance.new("Frame")
        Section.Name = name
        Section.Size = UDim2.new(1, 0, 0, 30)
        Section.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
        Section.BorderSizePixel = 0
        Section.Parent = TabContent
        
        local SectionCorner = Instance.new("UICorner")
        SectionCorner.CornerRadius = UDim.new(0, 6)
        SectionCorner.Parent = Section
        
        local SectionLabel = Instance.new("TextLabel")
        SectionLabel.Size = UDim2.new(1, -10, 1, 0)
        SectionLabel.Position = UDim2.new(0, 10, 0, 0)
        SectionLabel.BackgroundTransparency = 1
        SectionLabel.Text = name
        SectionLabel.TextColor3 = Color3.fromRGB(255, 50, 150)
        SectionLabel.TextSize = 14
        SectionLabel.Font = Enum.Font.GothamBold
        SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
        SectionLabel.Parent = Section
        
        return Section
    end
    
    -- Toggle Creator
    local function CreateToggle(text, default, callback)
        local Toggle = Instance.new("Frame")
        Toggle.Size = UDim2.new(1, 0, 0, 40)
        Toggle.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
        Toggle.Parent = TabContent
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(0, 6)
        ToggleCorner.Parent = Toggle
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Position = UDim2.new(0, 12, 0, 0)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(230, 230, 230)
        Label.TextSize = 13
        Label.Font = Enum.Font.Gotham
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Toggle
        
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(0, 60, 0, 28)
        Button.Position = UDim2.new(1, -70, 0.5, -14)
        Button.BackgroundColor3 = default and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(150, 50, 50)
        Button.Text = default and "ON" or "OFF"
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextSize = 12
        Button.Font = Enum.Font.GothamBold
        Button.Parent = Toggle
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 5)
        ButtonCorner.Parent = Button
        
        local state = default
        Button.MouseButton1Click:Connect(function()
            state = not state
            Button.Text = state and "ON" or "OFF"
            TweenService:Create(Button, TweenInfo.new(0.2), {
                BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(150, 50, 50)
            }):Play()
            callback(state)
        end)
        
        return Toggle
    end
    
    -- Slider Creator
    local function CreateSlider(text, min, max, default, callback)
        local Slider = Instance.new("Frame")
        Slider.Size = UDim2.new(1, 0, 0, 55)
        Slider.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
        Slider.Parent = TabContent
        
        local SliderCorner = Instance.new("UICorner")
        SliderCorner.CornerRadius = UDim.new(0, 6)
        SliderCorner.Parent = Slider
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -20, 0, 20)
        Label.Position = UDim2.new(0, 10, 0, 5)
        Label.BackgroundTransparency = 1
        Label.Text = text .. ": " .. default
        Label.TextColor3 = Color3.fromRGB(230, 230, 230)
        Label.TextSize = 13
        Label.Font = Enum.Font.Gotham
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Slider
        
        local SliderBar = Instance.new("Frame")
        SliderBar.Size = UDim2.new(0.95, 0, 0, 8)
        SliderBar.Position = UDim2.new(0.025, 0, 0, 33)
        SliderBar.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
        SliderBar.Parent = Slider
        
        local BarCorner = Instance.new("UICorner")
        BarCorner.CornerRadius = UDim.new(1, 0)
        BarCorner.Parent = SliderBar
        
        local Fill = Instance.new("Frame")
        Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        Fill.BackgroundColor3 = Color3.fromRGB(255, 50, 150)
        Fill.BorderSizePixel = 0
        Fill.Parent = SliderBar
        
        local FillCorner = Instance.new("UICorner")
        FillCorner.CornerRadius = UDim.new(1, 0)
        FillCorner.Parent = Fill
        
        local Dragging = false
        
        SliderBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                Dragging = true
            end
        end)
        
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                Dragging = false
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local MousePos = UserInputService:GetMouseLocation().X
                local SliderPos = SliderBar.AbsolutePosition.X
                local SliderSize = SliderBar.AbsoluteSize.X
                local Relative = math.clamp(MousePos - SliderPos, 0, SliderSize)
                local Percent = Relative / SliderSize
                local Value = math.floor(min + (max - min) * Percent)
                
                TweenService:Create(Fill, TweenInfo.new(0.1), {
                    Size = UDim2.new(Percent, 0, 1, 0)
                }):Play()
                
                Label.Text = text .. ": " .. Value
                callback(Value)
            end
        end)
        
        return Slider
    end
    
    -- Dropdown Creator
    local function CreateDropdown(text, options, default, callback)
        local Dropdown = Instance.new("Frame")
        Dropdown.Size = UDim2.new(1, 0, 0, 40)
        Dropdown.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
        Dropdown.Parent = TabContent
        
        local DropdownCorner = Instance.new("UICorner")
        DropdownCorner.CornerRadius = UDim.new(0, 6)
        DropdownCorner.Parent = Dropdown
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.5, 0, 1, 0)
        Label.Position = UDim2.new(0, 12, 0, 0)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(230, 230, 230)
        Label.TextSize = 13
        Label.Font = Enum.Font.Gotham
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Dropdown
        
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(0.4, 0, 0, 28)
        Button.Position = UDim2.new(0.58, 0, 0.5, -14)
        Button.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
        Button.Text = default
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextSize = 12
        Button.Font = Enum.Font.Gotham
        Button.Parent = Dropdown
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 5)
        ButtonCorner.Parent = Button
        
        local DropdownList = Instance.new("Frame")
        DropdownList.Size = UDim2.new(0.4, 0, 0, #options * 30)
        DropdownList.Position = UDim2.new(0.58, 0, 1, 5)
        DropdownList.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
        DropdownList.Visible = false
        DropdownList.ZIndex = 10
        DropdownList.Parent = Dropdown
        
        local ListCorner = Instance.new("UICorner")
        ListCorner.CornerRadius = UDim.new(0, 5)
        ListCorner.Parent = DropdownList
        
        local ListLayout = Instance.new("UIListLayout")
        ListLayout.Parent = DropdownList
        
        Button.MouseButton1Click:Connect(function()
            DropdownList.Visible = not DropdownList.Visible
        end)
        
        for _, option in ipairs(options) do
            local OptionBtn = Instance.new("TextButton")
            OptionBtn.Size = UDim2.new(1, 0, 0, 30)
            OptionBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            OptionBtn.Text = option
            OptionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            OptionBtn.TextSize = 11
            OptionBtn.Font = Enum.Font.Gotham
            OptionBtn.Parent = DropdownList
            
            OptionBtn.MouseButton1Click:Connect(function()
                Button.Text = option
                DropdownList.Visible = false
                callback(option)
            end)
        end
        
        return Dropdown
    end
    
    -- Button Creator
    local function CreateButton(text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 0, 40)
        Button.BackgroundColor3 = Color3.fromRGB(255, 50, 150)
        Button.Text = text
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextSize = 14
        Button.Font = Enum.Font.GothamBold
        Button.Parent = TabContent
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 6)
        ButtonCorner.Parent = Button
        
        Button.MouseButton1Click:Connect(function()
            TweenService:Create(Button, TweenInfo.new(0.1), {
                BackgroundColor3 = Color3.fromRGB(200, 30, 120)
            }):Play()
            wait(0.1)
            TweenService:Create(Button, TweenInfo.new(0.1), {
                BackgroundColor3 = Color3.fromRGB(255, 50, 150)
            }):Play()
            callback()
        end)
        
        return Button
    end
    
    return {
        Section = CreateSection,
        Toggle = CreateToggle,
        Slider = CreateSlider,
        Dropdown = CreateDropdown,
        Button = CreateButton,
    }
end

-- ============================================
-- СОЗДАНИЕ ТАБОВ
-- ============================================
local CombatTab = CreateTab("Combat", "🎯")
local VisualTab = CreateTab("Visual", "👁️")
local PlayerTab = CreateTab("Player", "🏃")
local WorldTab = CreateTab("World", "🌍")
local HVHTab = CreateTab("HVH", "⚔️")
local MiscTab = CreateTab("Misc", "⚙️")

-- ============================================
-- COMBAT TAB
-- ============================================
CombatTab.Section("Aimbot")

CombatTab.Toggle("Enable Aimbot", false, function(v)
    Settings.Aimbot = v
end)

CombatTab.Slider("Aimbot FOV", 50, 400, 120, function(v)
    Settings.FOV = v
end)

CombatTab.Slider("Smoothness", 1, 20, 3, function(v)
    Settings.Smooth = v
end)

CombatTab.Dropdown("Aim Part", {"Head", "Torso", "HumanoidRootPart"}, "Head", function(v)
    Settings.AimPart = v
end)

CombatTab.Toggle("Prediction", true, function(v)
    Settings.Prediction = v
end)

CombatTab.Slider("Prediction Amount", 0.05, 0.3, 0.13, function(v)
    Settings.PredictionAmount = v
end)

CombatTab.Section("Shooting")

CombatTab.Toggle("Smart Shoot (Only Visible)", true, function(v)
    Settings.SmartShoot = v
end)

CombatTab.Toggle("Auto Shoot", false, function(v)
    Settings.AutoShoot = v
end)

CombatTab.Toggle("Trigger Bot", false, function(v)
    Settings.TriggerBot = v
end)

CombatTab.Toggle("Silent Aim", false, function(v)
    Settings.SilentAim = v
end)

-- ============================================
-- VISUAL TAB
-- ============================================
VisualTab.Section("ESP")

VisualTab.Toggle("Enable ESP", false, function(v)
    Settings.ESP = v
end)

VisualTab.Toggle("Boxes", true, function(v)
    Settings.ESPBox = v
end)

VisualTab.Toggle("Names", true, function(v)
    Settings.ESPName = v
end)

VisualTab.Toggle("Distance", true, function(v)
    Settings.ESPDistance = v
end)

VisualTab.Toggle("Health Bar", true, function(v)
    Settings.ESPHealth = v
end)

VisualTab.Toggle("Tracers", false, function(v)
    Settings.ESPTracer = v
end)

VisualTab.Toggle("Skeleton", false, function(v)
    Settings.ESPSkeleton = v
end)

VisualTab.Toggle("Chams", false, function(v)
    Settings.ESPChams = v
end)

VisualTab.Toggle("Rainbow Mode", false, function(v)
    Settings.Rainbow = v
end)

VisualTab.Section("Other")

VisualTab.Toggle("FOV Circle", true, function(v)
    Settings.FOVCircle = v
end)

VisualTab.Toggle("Crosshair", true, function(v)
    Settings.Crosshair = v
end)

-- ============================================
-- PLAYER TAB
-- ============================================
PlayerTab.Section("Movement")

PlayerTab.Toggle("Speed Hack", false, function(v)
    Settings.SpeedEnabled = v
end)

PlayerTab.Slider("Walk Speed", 16, 500, 100, function(v)
    Settings.Speed = v
end)

PlayerTab.Toggle("Jump Hack", false, function(v)
    Settings.JumpEnabled = v
end)

PlayerTab.Slider("Jump Power", 50, 500, 150, function(v)
    Settings.Jump = v
end)

PlayerTab.Toggle("Infinite Jump", false, function(v)
    Settings.InfiniteJump = v
end)

PlayerTab.Section("Flight")

PlayerTab.Toggle("Fly (Hold SPACE)", false, function(v)
    Settings.Fly = v
end)

PlayerTab.Slider("Fly Speed", 50, 300, 100, function(v)
    Settings.FlySpeed = v
end)

PlayerTab.Section("Other")

PlayerTab.Toggle("NoClip (Hold Q)", false, function(v)
    Settings.NoClip = v
end)

-- ============================================
-- WORLD TAB
-- ============================================
WorldTab.Section("Lighting")

WorldTab.Toggle("Fullbright", false, function(v)
    Settings.Fullbright = v
    if v then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    end
end)

WorldTab.Toggle("No Fog", false, function(v)
    Settings.NoFog = v
    if v then
        Lighting.FogEnd = 100000
        Lighting.FogStart = 0
    end
end)

WorldTab.Toggle("Custom Ambient", false, function(v)
    Settings.Ambient = v
    if v then
        Lighting.Ambient = Settings.AmbientColor
    else
        Lighting.Ambient = Color3.fromRGB(0, 0, 0)
    end
end)

WorldTab.Section("Skybox")

WorldTab.Toggle("Custom Sky", false, function(v)
    Settings.CustomSky = v
    if v then
        local Sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)
        Sky.SkyboxBk = "rbxassetid://12064107"
        Sky.SkyboxDn = "rbxassetid://12064152"
        Sky.SkyboxFt = "rbxassetid://12064107"
        Sky.SkyboxLf = "rbxassetid://12064107"
        Sky.SkyboxRt = "rbxassetid://12064107"
        Sky.SkyboxUp = "rbxassetid://12064152"
        Sky.StarCount = 3000
        Sky.SunAngularSize = 21
    else
        local Sky = Lighting:FindFirstChildOfClass("Sky")
        if Sky then Sky:Destroy() end
    end
end)

WorldTab.Button("Rainbow Sky", function()
    spawn(function()
        while Settings.CustomSky do
            local Sky = Lighting:FindFirstChildOfClass("Sky")
            if Sky then
                Sky.SkyboxBk = "rbxassetid://12064107"
                Sky.SkyboxDn = "rbxassetid://12064152"
                Sky.SkyboxFt = "rbxassetid://12064107"
                Sky.SkyboxLf = "rbxassetid://12064107"
                Sky.SkyboxRt = "rbxassetid://12064107"
                Sky.SkyboxUp = "rbxassetid://12064152"
            end
            wait(1)
        end
    end)
end)

-- ============================================
-- HVH TAB
-- ============================================
HVHTab.Section("Anti-Aim")

HVHTab.Toggle("Enable Anti-Aim", false, function(v)
    Settings.AntiAim = v
end)

HVHTab.Toggle("Spin Bot", false, function(v)
    Settings.SpinBot = v
end)

HVHTab.Slider("Spin Speed", 1, 50, 20, function(v)
    Settings.SpinSpeed = v
end)

HVHTab.Toggle("Desync", false, function(v)
    Settings.Desync = v
end)

HVHTab.Toggle("Fake Lag", false, function(v)
    Settings.FakeLag = v
end)

HVHTab.Section("Exploits")

HVHTab.Button("Kill Aura (Soon)", function()
    Notify("HVH", "Kill Aura coming soon!", 2)
end)

HVHTab.Button("Auto Parry (Soon)", function()
    Notify("HVH", "Auto Parry coming soon!", 2)
end)

-- ============================================
-- MISC TAB
-- ============================================
MiscTab.Section("Sounds")

MiscTab.Toggle("Hit Sound", false, function(v)
    Settings.HitSound = v
end)

MiscTab.Toggle("Hit Marker", false, function(v)
    Settings.HitMarker = v
end)

MiscTab.Toggle("Kill Sound", false, function(v)
    Settings.KillSound = v
end)

MiscTab.Button("Change Hit Sound", function()
    Settings.HitSoundID = "rbxassetid://5952120301" -- Skeet
    Notify("Sounds", "Hit sound changed to Skeet!", 2)
end)

MiscTab.Section("Utilities")

MiscTab.Button("Anti-AFK", function()
    local VirtualUser = game:GetService("VirtualUser")
    LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
    Notify("Misc", "Anti-AFK Enabled!", 2)
end)

MiscTab.Button("Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)

MiscTab.Button("Server Hop", function()
    local servers = {}
    local req = game:HttpGetAsync("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
    local body = game:GetService("HttpService"):JSONDecode(req)
    
    if body and body.data then
        for i, v in next, body.data do
            if type(v) == "table" and tonumber(v.playing) and tonumber(v.maxPlayers) and v.playing < v.maxPlayers and v.id ~= game.JobId then
                table.insert(servers, v.id)
            end
        end
    end
    
    if #servers > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[math.random(1, #servers)], LocalPlayer)
    end
end)

MiscTab.Toggle("Notifications", true, function(v)
    Settings.Notifications = v
end)

-- ============================================
-- ESP SYSTEM (ОПТИМИЗИРОВАННЫЙ)
-- ============================================
local ESPObjects = {}
local ESPCache = {}

local function CreateESP(player)
    if player == LocalPlayer or ESPObjects[player] then return end
    
    local esp = {
        Box = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        Distance = Drawing.new("Text"),
        HealthBar = Drawing.new("Line"),
        HealthBarBG = Drawing.new("Line"),
        Tracer = Drawing.new("Line"),
    }
    
    esp.Box.Thickness = 2
    esp.Box.Filled = false
    esp.Box.Transparency = 1
    esp.Box.Visible = false
    esp.Box.Color = Color3.fromRGB(255, 0, 150)
    
    esp.Name.Size = 13
    esp.Name.Center = true
    esp.Name.Outline = true
    esp.Name.Visible = false
    esp.Name.Color = Color3.fromRGB(255, 255, 255)
    esp.Name.Font = 2
    
    esp.Distance.Size = 12
    esp.Distance.Center = true
    esp.Distance.Outline = true
    esp.Distance.Visible = false
    esp.Distance.Color = Color3.fromRGB(255, 255, 255)
    esp.Distance.Font = 2
    
    esp.HealthBar.Thickness = 3
    esp.HealthBar.Visible = false
    
    esp.HealthBarBG.Thickness = 3
    esp.HealthBarBG.Color = Color3.fromRGB(0, 0, 0)
    esp.HealthBarBG.Visible = false
    
    esp.Tracer.Thickness = 2
    esp.Tracer.Transparency = 0.5
    esp.Tracer.Visible = false
    
    ESPObjects[player] = esp
end

local lastESPUpdate = tick()
local function UpdateESP()
    if tick() - lastESPUpdate < 0.016 then return end -- 60 FPS cap
    lastESPUpdate = tick()
    
    for player, esp in pairs(ESPObjects) do
        pcall(function()
            if not player or not player.Parent or not player.Character or not Settings.ESP then
                esp.Box.Visible = false
                esp.Name.Visible = false
                esp.Distance.Visible = false
                esp.HealthBar.Visible = false
                esp.HealthBarBG.Visible = false
                esp.Tracer.Visible = false
                return
            end
            
            local character = player.Character
            local hrp = character:FindFirstChild("HumanoidRootPart")
            local head = character:FindFirstChild("Head")
            local hum = character:FindFirstChild("Humanoid")
            
            if not hrp or not head or not hum or hum.Health <= 0 then
                esp.Box.Visible = false
                esp.Name.Visible = false
                esp.Distance.Visible = false
                esp.HealthBar.Visible = false
                esp.HealthBarBG.Visible = false
                esp.Tracer.Visible = false
                return
            end
            
            local headPos, headOnScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
            local legPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
            local rootPos, rootOnScreen = Camera:WorldToViewportPoint(hrp.Position)
            
            if not rootOnScreen then
                esp.Box.Visible = false
                esp.Name.Visible = false
                esp.Distance.Visible = false
                esp.HealthBar.Visible = false
                esp.HealthBarBG.Visible = false
                esp.Tracer.Visible = false
                return
            end
            
            local height = math.abs(headPos.Y - legPos.Y)
            local width = height / 2
            local color = Settings.Rainbow and GetRainbow() or Color3.fromRGB(255, 0, 150)
            
            -- Box
            if Settings.ESPBox then
                esp.Box.Size = Vector2.new(width, height)
                esp.Box.Position = Vector2.new(rootPos.X - width / 2, rootPos.Y - height / 2)
                esp.Box.Color = color
                esp.Box.Visible = true
            else
                esp.Box.Visible = false
            end
            
            -- Name
            if Settings.ESPName then
                esp.Name.Text = player.Name
                esp.Name.Position = Vector2.new(rootPos.X, headPos.Y - 18)
                esp.Name.Color = color
                esp.Name.Visible = true
            else
                esp.Name.Visible = false
            end
            
            -- Distance
            if Settings.ESPDistance then
                local dist = math.floor((hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude)
                esp.Distance.Text = dist .. "m"
                esp.Distance.Position = Vector2.new(rootPos.X, legPos.Y + 5)
                esp.Distance.Color = color
                esp.Distance.Visible = true
            else
                esp.Distance.Visible = false
            end
            
            -- Health Bar
            if Settings.ESPHealth then
                local healthPercent = hum.Health / hum.MaxHealth
                esp.HealthBarBG.From = Vector2.new(rootPos.X - width / 2 - 7, rootPos.Y - height / 2)
                esp.HealthBarBG.To = Vector2.new(rootPos.X - width / 2 - 7, rootPos.Y + height / 2)
                esp.HealthBarBG.Visible = true
                
                esp.HealthBar.From = Vector2.new(rootPos.X - width / 2 - 7, rootPos.Y + height / 2)
                esp.HealthBar.To = Vector2.new(rootPos.X - width / 2 - 7, rootPos.Y + height / 2 - height * healthPercent)
                esp.HealthBar.Color = Color3.fromRGB(255 * (1 - healthPercent), 255 * healthPercent, 0)
                esp.HealthBar.Visible = true
            else
                esp.HealthBar.Visible = false
                esp.HealthBarBG.Visible = false
            end
            
            -- Tracer
            if Settings.ESPTracer then
                esp.Tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                esp.Tracer.To = Vector2.new(rootPos.X, rootPos.Y)
                esp.Tracer.Color = color
                esp.Tracer.Visible = true
            else
                esp.Tracer.Visible = false
            end
        end)
    end
end

-- Chams System
local function CreateChams(player)
    if not Settings.ESPChams or player == LocalPlayer then return end
    
    local function addChams(character)
        wait(0.1)
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                local highlight = Instance.new("Highlight")
                highlight.Name = "ArayaChams"
                highlight.FillColor = Settings.Rainbow and GetRainbow() or Color3.fromRGB(255, 0, 150)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.5
                highlight.OutlineTransparency = 0
                highlight.Parent = part
            end
        end
    end
    
    if player.Character then
        addChams(player.Character)
    end
    
    player.CharacterAdded:Connect(addChams)
end

-- Initialize ESP
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        CreateESP(player)
        if Settings.ESPChams then CreateChams(player) end
    end
end

Players.PlayerAdded:Connect(function(player)
    CreateESP(player)
    if Settings.ESPChams then CreateChams(player) end
end)

Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        for _, drawing in pairs(ESPObjects[player]) do
            drawing:Remove()
        end
        ESPObjects[player] = nil
    end
end)

-- ============================================
-- FOV CIRCLE & CROSSHAIR
-- ============================================
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.NumSides = 100
FOVCircle.Radius = Settings.FOV
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.Transparency = 1
FOVCircle.Color = Color3.fromRGB(255, 255, 255)

local CrosshairH = Drawing.new("Line")
CrosshairH.Thickness = 2
CrosshairH.Visible = false
CrosshairH.Color = Color3.fromRGB(0, 255, 0)

local CrosshairV = Drawing.new("Line")
CrosshairV.Thickness = 2
CrosshairV.Visible = false
CrosshairV.Color = Color3.fromRGB(0, 255, 0)

-- ============================================
-- AIMBOT (УЛУЧШЕННЫЙ)
-- ============================================
local function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = Settings.FOV
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local targetPart = player.Character:FindFirstChild(Settings.AimPart)
            if targetPart then
                local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                
                if onScreen then
                    local mousePos = UserInputService:GetMouseLocation()
                    local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    
                    if distance < shortestDistance then
                        closestPlayer = player
                        shortestDistance = distance
                    end
                end
            end
        end
    end
    
    return closestPlayer
end

local function IsVisible(targetPlayer)
    if not targetPlayer or not targetPlayer.Character then return false end
    
    local targetPart = targetPlayer.Character:FindFirstChild(Settings.AimPart)
    if not targetPart then return false end
    
    local origin = Camera.CFrame.Position
    local direction = (targetPart.Position - origin).Unit * 1000
    
    local ray = Ray.new(origin, direction)
    local hit, pos = Workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character, Camera})
    
    if hit and hit:IsDescendantOf(targetPlayer.Character) then
        return true
    end
    
    return false
end

local aimTarget = nil

-- ============================================
-- HIT SOUND SYSTEM
-- ============================================
local lastHealth = {}

for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and player.Character then
        local hum = player.Character:FindFirstChild("Humanoid")
        if hum then
            lastHealth[player] = hum.Health
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        local hum = char:WaitForChild("Humanoid")
        lastHealth[player] = hum.Health
        
        hum.HealthChanged:Connect(function(health)
            if Settings.HitSound and lastHealth[player] and health < lastHealth[player] then
                local sound = Instance.new("Sound")
                sound.SoundId = Settings.HitSoundID
                sound.Volume = 0.5
                sound.Parent = SoundService
                sound:Play()
                sound.Ended:Connect(function()
                    sound:Destroy()
                end)
                
                if Settings.HitMarker then
                    Notify("Hit!", "Damage: " .. math.floor(lastHealth[player] - health), 1)
                end
            end
            lastHealth[player] = health
        end)
    end)
end)

-- ============================================
-- FLY SYSTEM (ИСПРАВЛЕННЫЙ)
-- ============================================
local Flying = false
local FlyVelocity = nil
local FlyGyro = nil
local FlyConnection = nil

local function StartFly()
    if Flying or not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    Flying = true
    local hrp = LocalPlayer.Character.HumanoidRootPart
    
    FlyVelocity = Instance.new("BodyVelocity")
    FlyVelocity.Name = "FlyVelocity"
    FlyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    FlyVelocity.Velocity = Vector3.new(0, 0, 0)
    FlyVelocity.Parent = hrp
    
    FlyGyro = Instance.new("BodyGyro")
    FlyGyro.Name = "FlyGyro"
    FlyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    FlyGyro.P = 9e4
    FlyGyro.Parent = hrp
    
    FlyConnection = RunService.Heartbeat:Connect(function()
        if not Flying or not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            StopFly()
            return
        end
        
        local cam = Camera.CFrame
        local direction = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            direction = direction + cam.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            direction = direction - cam.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            direction = direction - cam.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            direction = direction + cam.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            direction = direction + Vector3.new(0, 1, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            direction = direction - Vector3.new(0, 1, 0)
        end
        
        if FlyVelocity then
            FlyVelocity.Velocity = direction * Settings.FlySpeed
        end
        if FlyGyro then
            FlyGyro.CFrame = cam
        end
    end)
    
    Notify("Fly", "Enabled! Use WASD + Space/Shift", 2)
end

function StopFly()
    Flying = false
    
    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end
    
    if FlyVelocity then
        FlyVelocity:Destroy()
        FlyVelocity = nil
    end
    
    if FlyGyro then
        FlyGyro:Destroy()
        FlyGyro = nil
    end
    
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then
            hum.PlatformStand = false
        end
    end
end

-- ============================================
-- HVH SYSTEMS
-- ============================================
local SpinConnection = nil
local AntiAimConnection = nil

local function StartSpinBot()
    if SpinConnection then return end
    
    SpinConnection = RunService.Heartbeat:Connect(function()
        if Settings.SpinBot and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(Settings.SpinSpeed), 0)
        end
    end)
end

local function StartAntiAim()
    if AntiAimConnection then return end
    
    AntiAimConnection = RunService.Heartbeat:Connect(function()
        if Settings.AntiAim and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            -- Basic anti-aim - jitter
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(math.random(-180, 180)), 0)
        end
    end)
end

-- ============================================
-- MAIN LOOP (ОПТИМИЗИРОВАННЫЙ)
-- ============================================
local lastFrameTime = tick()

RunService.RenderStepped:Connect(function()
    local deltaTime = tick() - lastFrameTime
    lastFrameTime = tick()
    
    -- Update ESP
    UpdateESP()
    
    -- FOV Circle
    if Settings.FOVCircle then
        FOVCircle.Visible = true
        FOVCircle.Position = UserInputService:GetMouseLocation()
        FOVCircle.Radius = Settings.FOV
        FOVCircle.Color = Settings.Rainbow and GetRainbow() or Color3.fromRGB(255, 255, 255)
    else
        FOVCircle.Visible = false
    end
    
    -- Crosshair
    if Settings.Crosshair then
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        local size = 8
        
        CrosshairH.From = Vector2.new(center.X - size, center.Y)
        CrosshairH.To = Vector2.new(center.X + size, center.Y)
        CrosshairH.Visible = true
        CrosshairH.Color = Settings.Rainbow and GetRainbow() or Color3.fromRGB(0, 255, 0)
        
        CrosshairV.From = Vector2.new(center.X, center.Y - size)
        CrosshairV.To = Vector2.new(center.X, center.Y + size)
        CrosshairV.Visible = true
        CrosshairV.Color = Settings.Rainbow and GetRainbow() or Color3.fromRGB(0, 255, 0)
    else
        CrosshairH.Visible = false
        CrosshairV.Visible = false
    end
    
    -- Aimbot
    if Settings.Aimbot and UserInputService:IsKeyDown(Settings.AimbotKey) then
        local target = GetClosestPlayer()
        
        if target and target.Character then
            local targetPart = target.Character:FindFirstChild(Settings.AimPart)
            if targetPart then
                local aimPos = targetPart.Position
                
                -- Prediction
                if Settings.Prediction then
                    local velocity = targetPart.AssemblyLinearVelocity
                    aimPos = aimPos + (velocity * Settings.PredictionAmount)
                end
                
                -- Smooth aim
                local currentCFrame = Camera.CFrame
                local targetCFrame = CFrame.new(currentCFrame.Position, aimPos)
                Camera.CFrame = currentCFrame:Lerp(targetCFrame, 1 / Settings.Smooth)
                
                aimTarget = target
                
                -- Smart Shoot
                if Settings.AutoShoot then
                    if Settings.SmartShoot then
                        if IsVisible(target) then
                            mouse1click()
                        end
                    else
                        mouse1click()
                    end
                end
            end
        else
            aimTarget = nil
        end
    else
        aimTarget = nil
    end
    
    -- Trigger Bot
    if Settings.TriggerBot then
        local mouseTarget = Mouse.Target
        if mouseTarget then
            local targetPlayer = Players:GetPlayerFromCharacter(mouseTarget.Parent)
            if targetPlayer and targetPlayer ~= LocalPlayer then
                mouse1click()
            end
        end
    end
    
    -- Speed & Jump
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then
            if Settings.SpeedEnabled then
                hum.WalkSpeed = Settings.Speed
            end
            if Settings.JumpEnabled then
                hum.JumpPower = Settings.Jump
            end
        end
    end
    
    -- NoClip
    if Settings.NoClip and UserInputService:IsKeyDown(Enum.KeyCode.Q) and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    -- Fly
    if Settings.Fly and UserInputService:IsKeyDown(Enum.KeyCode.Space) and not Flying then
        StartFly()
    elseif (not Settings.Fly or not UserInputService:IsKeyDown(Enum.KeyCode.Space)) and Flying then
        StopFly()
    end
    
    -- HVH Systems
    if Settings.SpinBot and not SpinConnection then
        StartSpinBot()
    elseif not Settings.SpinBot and SpinConnection then
        SpinConnection:Disconnect()
        SpinConnection = nil
    end
    
    if Settings.AntiAim and not AntiAimConnection then
        StartAntiAim()
    elseif not Settings.AntiAim and AntiAimConnection then
        AntiAimConnection:Disconnect()
        AntiAimConnection = nil
    end
    
    -- Chams update for rainbow
    if Settings.ESPChams and Settings.Rainbow then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part:FindFirstChild("ArayaChams") then
                        part.ArayaChams.FillColor = GetRainbow()
                    end
                end
            end
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if Settings.InfiniteJump and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- ============================================
-- RAINBOW TITLE ANIMATION
-- ============================================
spawn(function()
    while wait(0.05) do
        if Settings.Rainbow then
            Title.TextColor3 = GetRainbow()
            TopGradient.Color = ColorSequence.new{
                ColorSequenceKeypoint.new(0, GetRainbow()),
                ColorSequenceKeypoint.new(1, Color3.fromHSV((tick() + 2) % 5 / 5, 1, 1))
            }
            MainStroke.Color = GetRainbow()
        else
            MainStroke.Color = Color3.fromRGB(255, 50, 150)
        end
    end
end)

-- ============================================
-- UNLOAD FUNCTION
-- ============================================
UnloadBtn.MouseButton1Click:Connect(function()
    -- Stop all systems
    Settings.Aimbot = false
    Settings.ESP = false
    Settings.Fly = false
    Settings.NoClip = false
    Settings.SpinBot = false
    Settings.AntiAim = false
    
    StopFly()
    
    if SpinConnection then SpinConnection:Disconnect() end
    if AntiAimConnection then AntiAimConnection:Disconnect() end
    
    -- Remove ESP
    for player, esp in pairs(ESPObjects) do
        for _, drawing in pairs(esp) do
            pcall(function() drawing:Remove() end)
        end
    end
    
    -- Remove Chams
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            for _, part in pairs(player.Character:GetDescendants()) do
                if part:FindFirstChild("ArayaChams") then
                    part.ArayaChams:Destroy()
                end
            end
        end
    end
    
    -- Remove drawings
    FOVCircle:Remove()
    CrosshairH:Remove()
    CrosshairV:Remove()
    
    -- Reset character
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
        end
        
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
    
    -- Destroy GUI
    ScreenGui:Destroy()
    
    Notify("ArayaS1337", "Script successfully unloaded!", 3)
    print("✅ ArayaS1337 V4 UNLOADED")
end)

-- ============================================
-- FINAL NOTIFICATION
-- ============================================
Notify("ArayaS1337 V4", "ULTIMATE Edition loaded!", 4)
Notify("Keybinds", "Aimbot: E | NoClip: Q | Fly: SPACE", 5)
print("✅ ArayaS1337 V4 - ULTIMATE EDITION LOADED")
print("📌 Features: Aimbot, ESP, Fly, HVH, Hit Sounds, Custom Sky")
print("🎯 Made with ❤️ by ArayaS1337")
