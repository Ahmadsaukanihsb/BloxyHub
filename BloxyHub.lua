--[[
    ╔══════════════════════════════════════════╗
    ║           BLOXY HUB v1.0                 ║
    ║       Script Hub · WindUI Style          ║
    ║                                          ║
    ║  Modular - loads from executor workspace ║
    ║                                          ║
    ║  Copy folder "BloxyHub/" to your         ║
    ║  executor workspace folder, then run     ║
    ║  this script from executor.             ║
    ║                                          ║
    ║  BloxyHub/                               ║
    ║  ├── Config.lua                          ║
    ║  ├── Library.lua                         ║
    ║  ├── Core.lua                            ║
    ║  └── Features/                           ║
    ║      ├── Home.lua                        ║
    ║      ├── Farm.lua                        ║
    ║      ├── Teleport.lua                    ║
    ║      ├── Misc.lua                        ║
    ║      └── Settings.lua                    ║
    ╚══════════════════════════════════════════╝
--]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local LP = Players.LocalPlayer

if CoreGui:FindFirstChild("BloxyHub") then
    CoreGui:FindFirstChild("BloxyHub"):Destroy()
end

-- ═══════════════════════════════════════════
-- MODULE LOADER
-- ═══════════════════════════════════════════
local function loadModule(path)
    local ok, result = pcall(function()
        return loadstring(readfile(path))()
    end)
    if ok and result then return result end
    warn("[Bloxy Hub] Failed to load: " .. path)
    return nil
end

-- Try multiple root paths
local function findModule(path)
    -- Try workspace relative paths
    local roots = {
        "BloxyHub/" .. path,
        "bloxyhub/" .. path,
        "BloxyHub\\" .. path,
        -- Absolute fallback (uncomment and edit if needed)
        -- "C:\\Users\\Administrator\\Desktop\\Scripts\\Grow A Garden 2\\BloxyHub\\" .. path,
    }
    for _, root in ipairs(roots) do
        local ok, content = pcall(readfile, root)
        if ok and content then
            return loadstring(content)()
        end
    end
    return nil
end

-- ═══════════════════════════════════════════
-- HELPERS
-- ═══════════════════════════════════════════
local function New(class, props, children)
    local i = Instance.new(class)
    for k, v in pairs(props or {}) do i[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = i end
    return i
end

local function Tween(obj, props, dur)
    local t = TS:Create(obj, TweenInfo.new(dur or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

-- ═══════════════════════════════════════════
-- CONFIG
-- ═══════════════════════════════════════════
local Config = findModule("Config.lua")
if not Config then
    warn("[Bloxy Hub] Config.lua not found, using defaults")
    Config = {
        HubName = "Bloxy Hub", Version = "1.0", ToggleKey = Enum.KeyCode.RightControl,
        BG = Color3.fromRGB(15, 15, 20), Surface = Color3.fromRGB(20, 20, 28),
        Card = Color3.fromRGB(24, 24, 32), CardHover = Color3.fromRGB(30, 30, 40),
        Elevated = Color3.fromRGB(28, 28, 38), Border = Color3.fromRGB(40, 40, 55),
        BorderLight = Color3.fromRGB(55, 55, 70), Text = Color3.fromRGB(235, 235, 245),
        SubText = Color3.fromRGB(140, 140, 160), Muted = Color3.fromRGB(90, 90, 110),
        Accent = Color3.fromRGB(56, 189, 248), AccentDark = Color3.fromRGB(34, 160, 220),
        Green = Color3.fromRGB(52, 211, 153), Red = Color3.fromRGB(248, 113, 113),
        ToggleOff = Color3.fromRGB(50, 50, 65), ToggleOn = Color3.fromRGB(56, 189, 248),
        Sidebar = Color3.fromRGB(18, 18, 24), SidebarItem = Color3.fromRGB(22, 22, 30),
        SidebarActive = Color3.fromRGB(28, 28, 38), Font = Enum.Font.Gotham,
        FontBold = Enum.Font.GothamBold, Radius = 10, RadiusSm = 6,
        Tabs = {
            { Name = "Home", Icon = "🏠" }, { Name = "Farm", Icon = "🌱" },
            { Name = "Teleport", Icon = "⚡" }, { Name = "Misc", Icon = "⚙" },
            { Name = "Settings", Icon = "🔧" },
        },
    }
end
local C = Config

-- ═══════════════════════════════════════════
-- SCREEN GUI
-- ═══════════════════════════════════════════
local Gui = New("ScreenGui", {
    Name = "BloxyHub", Parent = CoreGui,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, ResetOnSpawn = false,
})

local ToggleBtn = New("TextButton", {
    Parent = Gui, AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.new(0, 40, 0, 40),
    BackgroundColor3 = C.Accent, Text = "B", Font = C.FontBold,
    TextColor3 = Color3.new(1, 1, 1), TextSize = 15, AutoButtonColor = false, ZIndex = 100,
}, { New("UICorner", { CornerRadius = UDim.new(0, 10) }) })

local Main = New("Frame", {
    Parent = Gui, AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 660, 0, 420),
    BackgroundColor3 = C.BG, BorderSizePixel = 0, ClipsDescendants = true,
}, {
    New("UICorner", { CornerRadius = UDim.new(0, C.Radius) }),
    New("UIStroke", { Color = C.Border, Thickness = 1 }),
})

-- Title Bar
local TitleBar = New("Frame", {
    Parent = Main, Size = UDim2.new(1, 0, 0, 44),
    BackgroundColor3 = C.Surface, BorderSizePixel = 0,
}, { New("UICorner", { CornerRadius = UDim.new(0, C.Radius) }) })

New("Frame", { Parent = TitleBar, AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, 0, 0, 14), BackgroundColor3 = C.Surface, BorderSizePixel = 0 })
New("Frame", { Parent = TitleBar, AnchorPoint = Vector2.new(0, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = C.Border, BackgroundTransparency = 0.5, BorderSizePixel = 0 })
New("Frame", { Parent = TitleBar, Position = UDim2.new(0, 16, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Accent }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
New("TextLabel", { Parent = TitleBar, Position = UDim2.new(0, 32, 0, 0), Size = UDim2.new(0, 120, 1, 0), BackgroundTransparency = 1, Text = C.HubName, Font = C.FontBold, TextColor3 = C.Text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left })
New("TextLabel", { Parent = TitleBar, Position = UDim2.new(0, 130, 0, 0), Size = UDim2.new(0, 30, 1, 0), BackgroundTransparency = 1, Text = "v" .. C.Version, Font = C.Font, TextColor3 = C.Muted, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left })

local CloseBtn = New("TextButton", { Parent = TitleBar, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 28, 0, 28), BackgroundColor3 = C.Red, Text = "X", Font = C.FontBold, TextColor3 = Color3.new(1, 1, 1), TextSize = 11, AutoButtonColor = false }, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })
local MinBtn = New("TextButton", { Parent = TitleBar, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -48, 0.5, 0), Size = UDim2.new(0, 28, 0, 28), BackgroundColor3 = C.Card, Text = "-", Font = C.FontBold, TextColor3 = C.SubText, TextSize = 14, AutoButtonColor = false }, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

-- Sidebar
local Sidebar = New("Frame", { Parent = Main, Position = UDim2.new(0, 0, 0, 44), Size = UDim2.new(0, 160, 1, -44), BackgroundColor3 = C.Sidebar, BorderSizePixel = 0 })
New("Frame", { Parent = Sidebar, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = C.Border, BackgroundTransparency = 0.5, BorderSizePixel = 0 })
New("TextLabel", { Parent = Sidebar, Position = UDim2.new(0, 14, 0, 12), Size = UDim2.new(1, -14, 0, 20), BackgroundTransparency = 1, Text = "NAVIGATION", Font = C.FontBold, TextColor3 = C.Muted, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left })

-- Content
local Content = New("Frame", { Parent = Main, Position = UDim2.new(0, 160, 0, 44), Size = UDim2.new(1, -160, 1, -44), BackgroundColor3 = C.BG, BorderSizePixel = 0 }, {
    New("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
})

-- ═══════════════════════════════════════════
-- TABS
-- ═══════════════════════════════════════════
local Pages = {}
local ActiveTab = nil
local Container = New("Frame", { Parent = Content, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 })

for i, tab in ipairs(C.Tabs) do
    local Page = New("ScrollingFrame", {
        Name = tab.Name, Parent = Container, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ScrollBarThickness = 2, ScrollBarImageColor3 = C.BorderLight, BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = (i == 1),
    }, {
        New("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
        New("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }),
    })
    Pages[tab.Name] = Page

    local Btn = New("TextButton", {
        Parent = Sidebar, Position = UDim2.new(0, 8, 0, 38 + (i - 1) * 36), Size = UDim2.new(1, -16, 0, 32),
        BackgroundColor3 = (i == 1) and C.SidebarActive or C.SidebarItem, BackgroundTransparency = (i == 1) and 0 or 0.5,
        Text = "  " .. tab.Icon .. "  " .. tab.Name, Font = C.Font, TextColor3 = (i == 1) and C.Text or C.SubText,
        TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false,
    }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

    local Bar = New("Frame", {
        Parent = Btn, Position = UDim2.new(0, 0, 0.25, 0), Size = UDim2.new(0, 3, 0.5, 0),
        BackgroundColor3 = C.Accent, BackgroundTransparency = (i == 1) and 0 or 1,
    }, { New("UICorner", { CornerRadius = UDim.new(0, 2) }) })

    Btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        for _, b in ipairs(Sidebar:GetChildren()) do
            if b:IsA("TextButton") then
                local bar = b:FindFirstChildOfClass("Frame")
                if bar then Tween(bar, { BackgroundTransparency = 1 }, 0.15) end
                Tween(b, { BackgroundColor3 = C.SidebarItem, BackgroundTransparency = 0.5, TextColor3 = C.SubText }, 0.15)
            end
        end
        Pages[tab.Name].Visible = true
        Tween(Btn, { BackgroundColor3 = C.SidebarActive, BackgroundTransparency = 0, TextColor3 = C.Text }, 0.15)
        Tween(Bar, { BackgroundTransparency = 0 }, 0.15)
        ActiveTab = tab.Name
    end)
    Btn.MouseEnter:Connect(function() if ActiveTab ~= tab.Name then Tween(Btn, { BackgroundTransparency = 0.2 }, 0.1) end end)
    Btn.MouseLeave:Connect(function() if ActiveTab ~= tab.Name then Tween(Btn, { BackgroundTransparency = 0.5 }, 0.1) end end)
    if i == 1 then ActiveTab = tab.Name end
end

-- ═══════════════════════════════════════════
-- LIBRARY
-- ═══════════════════════════════════════════
local Lib = {}
function Lib:Section(tab, title)
    local Page = Pages[tab]; if not Page then return end
    New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 })
    New("TextLabel", { Parent = Page, Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "  " .. string.upper(title), Font = C.FontBold, TextColor3 = C.SubText, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left })
end

function Lib:Button(tab, text, callback)
    local Page = Pages[tab]; if not Page then return end
    local Btn = New("TextButton", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Accent, Text = "  " .. text, Font = C.Font, TextColor3 = Color3.new(1, 1, 1), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })
    New("TextLabel", { Parent = Btn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), BackgroundTransparency = 1, Text = ">", Font = C.FontBold, TextColor3 = Color3.new(1, 1, 1), TextSize = 14 })
    Btn.MouseButton1Click:Connect(function() Tween(Btn, { BackgroundColor3 = C.AccentDark }, 0.08); task.wait(0.08); Tween(Btn, { BackgroundColor3 = C.Accent }, 0.15); if callback then callback() end end)
    Btn.MouseEnter:Connect(function() Tween(Btn, { BackgroundColor3 = Color3.fromRGB(70, 200, 255) }, 0.1) end)
    Btn.MouseLeave:Connect(function() Tween(Btn, { BackgroundColor3 = C.Accent }, 0.1) end)
end

function Lib:OutlineButton(tab, text, callback)
    local Page = Pages[tab]; if not Page then return end
    local Btn = New("TextButton", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Card, Text = "  " .. text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }), New("UIStroke", { Color = C.Border, Thickness = 1 }) })
    New("TextLabel", { Parent = Btn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), BackgroundTransparency = 1, Text = ">", Font = C.FontBold, TextColor3 = C.SubText, TextSize = 14 })
    Btn.MouseButton1Click:Connect(function() if callback then callback() end end)
    Btn.MouseEnter:Connect(function() Tween(Btn, { BackgroundColor3 = C.CardHover }, 0.1) end)
    Btn.MouseLeave:Connect(function() Tween(Btn, { BackgroundColor3 = C.Card }, 0.1) end)
end

function Lib:Toggle(tab, text, default, callback)
    local Page = Pages[tab]; if not Page then return end; local on = default or false
    local Frame = New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Card }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })
    New("TextLabel", { Parent = Frame, Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(0.7, 0, 1, 0), BackgroundTransparency = 1, Text = text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
    local ToggleBg = New("Frame", { Parent = Frame, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 40, 0, 22), BackgroundColor3 = on and C.ToggleOn or C.ToggleOff }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    local Circle = New("Frame", { Parent = ToggleBg, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, on and 20 or 3, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    New("TextButton", { Parent = Frame, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" }).MouseButton1Click:Connect(function()
        on = not on; Tween(ToggleBg, { BackgroundColor3 = on and C.ToggleOn or C.ToggleOff }, 0.2); Tween(Circle, { Position = UDim2.new(0, on and 20 or 3, 0.5, 0), BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText }, 0.2); if callback then callback(on) end
    end)
    return { Set = function(_, v) on = v; Tween(ToggleBg, { BackgroundColor3 = on and C.ToggleOn or C.ToggleOff }, 0.2); Tween(Circle, { Position = UDim2.new(0, on and 20 or 3, 0.5, 0), BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText }, 0.2); if callback then callback(on) end end, Get = function() return on end }
end

function Lib:Slider(tab, text, min, max, default, callback)
    local Page = Pages[tab]; if not Page then return end; local val = default or min
    local Frame = New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = C.Card }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })
    New("TextLabel", { Parent = Frame, Position = UDim2.new(0, 14, 0, 8), Size = UDim2.new(0.5, 0, 0, 18), BackgroundTransparency = 1, Text = text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
    local ValLabel = New("TextLabel", { Parent = Frame, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 8), Size = UDim2.new(0.3, 0, 0, 18), BackgroundTransparency = 1, Text = tostring(val), Font = C.FontBold, TextColor3 = C.Accent, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right })
    local Track = New("Frame", { Parent = Frame, Position = UDim2.new(0, 14, 1, -14), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = C.ToggleOff }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    local pct = (val - min) / (max - min)
    local Fill = New("Frame", { Parent = Track, Size = UDim2.new(pct, 0, 1, 0), BackgroundColor3 = C.Accent }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    local Knob = New("Frame", { Parent = Track, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(pct, 0, 0.5, 0), Size = UDim2.new(0, 14, 0, 14), BackgroundColor3 = Color3.new(1, 1, 1) }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    local dragging = false
    New("TextButton", { Parent = Track, Size = UDim2.new(1, 12, 2, 0), Position = UDim2.new(0, -6, -0.5, 0), BackgroundTransparency = 1, Text = "" }).MouseButton1Down:Connect(function() dragging = true end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
    UIS.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
            local mp = UIS:GetMouseLocation(); local p = math.clamp((mp.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
            val = math.floor(min + (max - min) * p); Tween(Fill, { Size = UDim2.new(p, 0, 1, 0) }, 0.06); Tween(Knob, { Position = UDim2.new(p, 0, 0.5, 0) }, 0.06); ValLabel.Text = tostring(val); if callback then callback(val) end
        end
    end)
    return { Set = function(_, v) val = math.clamp(v, min, max); local p = (val - min) / (max - min); Fill.Size = UDim2.new(p, 0, 1, 0); Knob.Position = UDim2.new(p, 0, 0.5, 0); ValLabel.Text = tostring(val); if callback then callback(val) end end, Get = function() return val end }
end

function Lib:Dropdown(tab, text, opts, callback)
    local Page = Pages[tab]; if not Page then return end; local sel = opts[1] or "None"; local open = false
    local Frame = New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Card, ClipsDescendants = true }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })
    New("TextLabel", { Parent = Frame, Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(0.4, 0, 0, 40), BackgroundTransparency = 1, Text = text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
    local SelLabel = New("TextLabel", { Parent = Frame, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 0), Size = UDim2.new(0.4, 0, 0, 40), BackgroundTransparency = 1, Text = sel, Font = C.Font, TextColor3 = C.SubText, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right })
    local Arrow = New("TextLabel", { Parent = Frame, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 14, 0, 14), BackgroundTransparency = 1, Text = "v", Font = C.FontBold, TextColor3 = C.Muted, TextSize = 12 })
    local List = New("Frame", { Parent = Frame, Position = UDim2.new(0, 8, 0, 40), Size = UDim2.new(1, -16, 0, #opts * 30), BackgroundTransparency = 1 }, { New("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }) })
    for i, opt in ipairs(opts) do
        local OBtn = New("TextButton", { Parent = List, Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.Elevated, Text = "  " .. opt, Font = C.Font, TextColor3 = C.Text, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, LayoutOrder = i }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })
        OBtn.MouseEnter:Connect(function() Tween(OBtn, { BackgroundColor3 = C.CardHover }, 0.1) end)
        OBtn.MouseLeave:Connect(function() Tween(OBtn, { BackgroundColor3 = C.Elevated }, 0.1) end)
        OBtn.MouseButton1Click:Connect(function() sel = opt; SelLabel.Text = opt; open = false; Tween(Frame, { Size = UDim2.new(1, 0, 0, 40) }, 0.2); if callback then callback(opt) end end)
    end
    New("TextButton", { Parent = Frame, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Text = "" }).MouseButton1Click:Connect(function() open = not open; Tween(Frame, { Size = UDim2.new(1, 0, 0, open and (40 + #opts * 30 + 8) or 40) }, 0.2); Tween(Arrow, { Rotation = open and 180 or 0 }, 0.2) end)
    return { Set = function(_, v) sel = v; SelLabel.Text = v end, Get = function() return sel end }
end

function Lib:Label(tab, text)
    local Page = Pages[tab]; if not Page then return end
    return New("TextLabel", { Parent = Page, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "  " .. text, Font = C.Font, TextColor3 = C.SubText, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left })
end

function Lib:Textbox(tab, text, placeholder, callback)
    local Page = Pages[tab]; if not Page then return end
    local Frame = New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 })
    New("TextLabel", { Parent = Frame, Size = UDim2.new(0.4, 0, 1, 0), BackgroundTransparency = 1, Text = "  " .. text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
    local Input = New("TextBox", { Parent = Frame, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.5, 0, 0, 32), BackgroundColor3 = C.Card, PlaceholderText = placeholder or "...", PlaceholderColor3 = C.Muted, Text = "", Font = C.Font, TextColor3 = C.Text, TextSize = 12, ClearTextOnFocus = false }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }), New("UIStroke", { Color = C.Border, Thickness = 1 }) })
    Input.Focused:Connect(function() Input:FindFirstChildWhichIsA("UIStroke").Color = C.Accent end)
    Input.FocusLost:Connect(function() Input:FindFirstChildWhichIsA("UIStroke").Color = C.Border; if callback then callback(Input.Text) end end)
    return { Set = function(_, v) Input.Text = v end, Get = function() return Input.Text end }
end

function Lib:Keybind(tab, text, default, callback)
    local Page = Pages[tab]; if not Page then return end; local key = default
    local Frame = New("Frame", { Parent = Page, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 })
    New("TextLabel", { Parent = Frame, Size = UDim2.new(0.6, 0, 1, 0), BackgroundTransparency = 1, Text = "  " .. text, Font = C.Font, TextColor3 = C.Text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
    local BindBtn = New("TextButton", { Parent = Frame, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 80, 0, 30), BackgroundColor3 = C.Card, Text = key and key.Name or "None", Font = C.Font, TextColor3 = C.SubText, TextSize = 11, AutoButtonColor = false }, { New("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }), New("UIStroke", { Color = C.Border, Thickness = 1 }) })
    local listening = false
    New("TextButton", { Parent = Frame, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" }).MouseButton1Click:Connect(function() listening = true; BindBtn.Text = "..."; Tween(BindBtn, { BackgroundColor3 = C.CardHover }, 0.1) end)
    UIS.InputBegan:Connect(function(i, gp) if gp then return end; if listening and i.UserInputType == Enum.UserInputType.Keyboard then key = i.KeyCode; BindBtn.Text = i.KeyCode.Name; Tween(BindBtn, { BackgroundColor3 = C.Card }, 0.1); listening = false; if callback then callback(i.KeyCode) end end end)
    return { Set = function(_, k) key = k; BindBtn.Text = k and k.Name or "None" end, Get = function() return key end }
end

-- ═══════════════════════════════════════════
-- FEATURES (inline)
-- ═══════════════════════════════════════════

-- Try loading from modules, fallback to inline
local featureModules = { "Home", "Farm", "Teleport", "Misc", "Settings" }
local featuresLoaded = false

for _, name in ipairs(featureModules) do
    local feature = findModule("Features/" .. name .. ".lua")
    if feature then
        pcall(function() feature(Lib, Players, Config) end)
        featuresLoaded = true
    end
end

if not featuresLoaded then
    -- Inline features fallback
    Lib:Section("Home", "General")
    Lib:Button("Home", "Join Discord Server", function() print("[Bloxy Hub] Discord") end)
    Lib:OutlineButton("Home", "Rejoin Server", function()
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
    end)
    Lib:Label("Home", "Welcome to Bloxy Hub.")

    Lib:Section("Farm", "Automation")
    Lib:Toggle("Farm", "Auto Farm", false, function(s) print("[Bloxy Hub] Auto Farm:", s) end)
    Lib:Toggle("Farm", "Auto Collect", false, function(s) print("[Bloxy Hub] Auto Collect:", s) end)
    Lib:Toggle("Farm", "Auto Plant", false, function(s) print("[Bloxy Hub] Auto Plant:", s) end)
    Lib:Slider("Farm", "Farm Speed", 1, 10, 1, function(v) print("[Bloxy Hub] Speed:", v) end)

    Lib:Section("Teleport", "Fast Travel")
    Lib:Dropdown("Teleport", "Location", { "Spawn", "Farm Area", "Shop", "Trading", "Secret Area" }, function(s) print("[Bloxy Hub] TP:", s) end)
    Lib:Button("Teleport", "Teleport to Player", function() print("[Bloxy Hub] TP to player") end)

    Lib:Section("Misc", "Utilities")
    Lib:Toggle("Misc", "Speed Boost", false, function(s) LP.Character.Humanoid.WalkSpeed = s and 32 or 16 end)
    Lib:Toggle("Misc", "Jump Boost", false, function(s) LP.Character.Humanoid.JumpPower = s and 100 or 50 end)
    Lib:Slider("Misc", "FOV", 70, 120, 70, function(v) workspace.CurrentCamera.FieldOfView = v end)

    Lib:Section("Settings", "Configuration")
    Lib:Toggle("Settings", "Notifications", true, function(s) print("[Bloxy Hub] Notif:", s) end)
    Lib:Toggle("Settings", "Sound Effects", false, function(s) print("[Bloxy Hub] Sound:", s) end)
    Lib:Textbox("Settings", "Custom Key", "Enter key...", function(t) print("[Bloxy Hub] Key:", t) end)
    Lib:Keybind("Settings", "Toggle Key", Config.ToggleKey, function(k) Config.ToggleKey = k; print("[Bloxy Hub] Bind:", k.Name) end)
    Lib:Button("Settings", "Reset All Settings", function() print("[Bloxy Hub] Reset!") end)
end

-- ═══════════════════════════════════════════
-- DRAGGING
-- ═══════════════════════════════════════════
local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; dragStart = i.Position; startPos = Main.Position end
end)
TitleBar.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)
UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dragStart; Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ═══════════════════════════════════════════
-- TOGGLE / CLOSE
-- ═══════════════════════════════════════════
local HubOpen = true
local function ToggleHub()
    HubOpen = not HubOpen
    if HubOpen then Main.Visible = true; Main.Size = UDim2.new(0, 0, 0, 0); Main.Position = UDim2.new(0.5, 0, 0.5, 0); Tween(Main, { Size = UDim2.new(0, 660, 0, 420) }, 0.35, Enum.EasingStyle.Back)
    else Tween(Main, { Size = UDim2.new(0, 0, 0, 0) }, 0.2); task.wait(0.2); Main.Visible = false end
end
local function CloseHub() HubOpen = false; Tween(Main, { Size = UDim2.new(0, 0, 0, 0) }, 0.2); task.wait(0.2); Main.Visible = false end

ToggleBtn.MouseButton1Click:Connect(ToggleHub)
CloseBtn.MouseButton1Click:Connect(CloseHub)
MinBtn.MouseButton1Click:Connect(CloseHub)
UIS.InputBegan:Connect(function(i, gp) if not gp and i.KeyCode == Config.ToggleKey then ToggleHub() end end)

-- Open animation
Main.Size = UDim2.new(0, 0, 0, 0); Main.Position = UDim2.new(0.5, 0, 0.5, 0)
task.wait(0.1)
Tween(Main, { Size = UDim2.new(0, 660, 0, 420) }, 0.4, Enum.EasingStyle.Back)

print("═══════════════════════════════════════")
print("  Bloxy Hub v1.0 (WindUI Style)")
print("  Toggle: RightControl")
print("═══════════════════════════════════════")
