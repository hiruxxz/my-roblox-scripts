local Config = {
    GuiName = "hiru's hub lib selector", -- GUI instance name
    Title = "hiru's hub", -- Header title
    Subtitle = "select your ui library", -- Header subtitle
    CloseOnSelect = true, -- Close on click
    CloseButtonText = "X", -- Close label
    WindowSize = UDim2.new(0, 320, 0, 300), -- Fixed size
    WindowPosition = UDim2.new(0.5, 0, 0.5, 0), -- Fixed center
    WindowCornerRadius = UDim.new(0, 10), -- Frame radius
    StrokeThickness = 1.5, -- Border width
    BgColor = Color3.fromRGB(18, 18, 22), -- Background
    TopBarColor = Color3.fromRGB(24, 24, 30), -- Header fill
    StrokeColor = Color3.fromRGB(55, 55, 70), -- Border color
    TitleColor = Color3.fromRGB(240, 240, 245), -- Title color
    SubtitleColor = Color3.fromRGB(150, 150, 165), -- Subtitle color
    BtnColor = Color3.fromRGB(30, 30, 38), -- Button fill
    BtnHoverColor = Color3.fromRGB(48, 48, 62), -- Button hover
    BtnTextColor = Color3.fromRGB(235, 235, 245), -- Button text
    BtnStrokeColor = Color3.fromRGB(60, 60, 78), -- Button border
    CloseColor = Color3.fromRGB(200, 70, 70), -- Close color
    CloseHoverColor = Color3.fromRGB(235, 85, 85), -- Close hover
    TitleFont = Enum.Font.GothamBold, -- Title font
    SubtitleFont = Enum.Font.Gotham, -- Subtitle font
    ButtonFont = Enum.Font.GothamMedium, -- Button font
    TitleSize = 18, -- Title size
    SubtitleSize = 12, -- Subtitle size
    ButtonTextSize = 14, -- Button size
    ButtonHeight = 38, -- Button height
    ButtonSpacing = 8, -- Button gap
    ButtonCornerRadius = UDim.new(0, 7), -- Button radius
    ListPadding = 12, -- List padding
    TweenTime = 0.15, -- Hover duration
}

local TweenService = game:GetService("TweenService") -- Tween service
local CoreGui = game:GetService("CoreGui") -- CoreGui service
local Players = game:GetService("Players") -- Players service

local function GetParent()
    if gethui then
        return gethui() -- Executor UI container
    end
    local ok, gui = pcall(function()
        return CoreGui
    end)
    if ok and gui then
        return gui
    end
    return Players.LocalPlayer:WaitForChild("PlayerGui") -- Fallback parent
end

local ParentGui = GetParent()

local Existing = ParentGui:FindFirstChild(Config.GuiName)
if Existing then
    Existing:Destroy() -- Remove old instance
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = Config.GuiName
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = ParentGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = Config.WindowSize
MainFrame.Position = Config.WindowPosition
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Config.BgColor
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = Config.WindowCornerRadius
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Config.StrokeColor
MainStroke.Thickness = Config.StrokeThickness
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainFrame

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 56)
Header.BackgroundColor3 = Config.TopBarColor
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = Config.WindowCornerRadius
HeaderCorner.Parent = Header

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 12)
HeaderFix.Position = UDim2.new(0, 0, 1, -12)
HeaderFix.BackgroundColor3 = Config.TopBarColor
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header -- Flatten bottom corners

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 0, 24)
TitleLabel.Position = UDim2.new(0, 14, 0, 8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Config.TitleFont
TitleLabel.Text = Config.Title
TitleLabel.TextColor3 = Config.TitleColor
TitleLabel.TextSize = Config.TitleSize
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(1, -50, 0, 16)
SubtitleLabel.Position = UDim2.new(0, 14, 0, 32)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Font = Config.SubtitleFont
SubtitleLabel.Text = Config.Subtitle
SubtitleLabel.TextColor3 = Config.SubtitleColor
SubtitleLabel.TextSize = Config.SubtitleSize
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubtitleLabel.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseButton"
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0, 14)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Font = Config.TitleFont
CloseBtn.Text = Config.CloseButtonText
CloseBtn.TextColor3 = Config.CloseColor
CloseBtn.TextSize = 16
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = Header

CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(Config.TweenTime), {
        TextColor3 = Config.CloseHoverColor
    }):Play()
end)

CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(Config.TweenTime), {
        TextColor3 = Config.CloseColor
    }):Play()
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy() -- Destroy GUI
end)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Name = "ButtonList"
Scroll.Size = UDim2.new(1, 0, 1, -56)
Scroll.Position = UDim2.new(0, 0, 0, 56)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.ScrollBarImageColor3 = Config.StrokeColor
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y -- Auto-resize list
Scroll.Parent = MainFrame

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, Config.ListPadding)
Padding.PaddingBottom = UDim.new(0, Config.ListPadding)
Padding.PaddingLeft = UDim.new(0, Config.ListPadding)
Padding.PaddingRight = UDim.new(0, Config.ListPadding)
Padding.Parent = Scroll

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, Config.ButtonSpacing)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Scroll

local function AddButton(text, callback) -- Add library button
    local Btn = Instance.new("TextButton")
    Btn.Name = text .. "_Btn"
    Btn.Size = UDim2.new(1, 0, 0, Config.ButtonHeight)
    Btn.BackgroundColor3 = Config.BtnColor
    Btn.BorderSizePixel = 0
    Btn.AutoButtonColor = false
    Btn.Font = Config.ButtonFont
    Btn.Text = text
    Btn.TextColor3 = Config.BtnTextColor
    Btn.TextSize = Config.ButtonTextSize
    Btn.Parent = Scroll

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = Config.ButtonCornerRadius
    Corner.Parent = Btn

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Config.BtnStrokeColor
    Stroke.Thickness = 1
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Parent = Btn

    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(Config.TweenTime), {
            BackgroundColor3 = Config.BtnHoverColor
        }):Play()
    end)

    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(Config.TweenTime), {
            BackgroundColor3 = Config.BtnColor
        }):Play()
    end)

    Btn.MouseButton1Click:Connect(function()
        if Config.CloseOnSelect then
            ScreenGui:Destroy()
        end
        if callback then
            task.spawn(callback) -- Run loader
        end
    end)

    return Btn
end

AddButton("Oblivion", function() -- Load Oblivion
    local ok, err = pcall(function() -- Safe run
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/oblivion.lua"))() -- Fetch and run
    end)
    if not ok then
        warn(err) -- Print error
    end
end)


AddButton("Mercury", function() -- Load Mercury
    local ok, err = pcall(function() -- Safe run
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/mercury.lua"))() -- Fetch and run
    end)
    if not ok then
        warn(err) -- Print error
    end
end)


AddButton("Oasis", function() -- Load Oasis
    local ok, err = pcall(function() -- Safe run
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/oasis.lua"))() -- Fetch and run
    end)
    if not ok then
        warn(err) -- Print error
    end
end)


AddButton("Vex", function() -- Load Vex
    local ok, err = pcall(function() -- Safe run
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/vex.lua"))() -- Fetch and run
    end)
    if not ok then
        warn(err) -- Print error
    end
end)
