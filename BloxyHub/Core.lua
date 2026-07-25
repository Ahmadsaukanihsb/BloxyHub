--[[
    Core.lua - Main Frame, Sidebar & Tab System
    Bloxy Hub · WindUI Style
--]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Core = {}
Core.__index = Core

function Core.new(C)
    local self = setmetatable({}, Core)
    self.C = C
    self.Pages = {}
    self.ActiveTab = nil
    self.HubOpen = true
    return self
end

function Core:Create(class, props, children)
    local i = Instance.new(class)
    for k, v in pairs(props or {}) do i[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = i end
    return i
end

function Core:Tween(obj, props, dur)
    local t = TweenService:Create(obj, TweenInfo.new(dur or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

function Core:Init()
    local C = self.C

    -- Destroy old
    if CoreGui:FindFirstChild("BloxyHub") then
        CoreGui:FindFirstChild("BloxyHub"):Destroy()
    end

    -- ScreenGui
    self.Gui = self:Create("ScreenGui", {
        Name = "BloxyHub",
        Parent = CoreGui,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false,
    })

    -- Toggle Button
    self.ToggleBtn = self:Create("TextButton", {
        Parent = self.Gui,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 12, 0.5, 0),
        Size = UDim2.new(0, 40, 0, 40),
        BackgroundColor3 = C.Accent,
        Text = "B",
        Font = C.FontBold,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 15,
        AutoButtonColor = false,
        ZIndex = 100,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })

    -- Main Frame
    self.Main = self:Create("Frame", {
        Parent = self.Gui,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 660, 0, 420),
        BackgroundColor3 = C.BG,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, {
        self:Create("UICorner", { CornerRadius = UDim.new(0, C.Radius) }),
        self:Create("UIStroke", { Color = C.Border, Thickness = 1 }),
    })

    -- Title Bar
    local TitleBar = self:Create("Frame", {
        Parent = self.Main,
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = C.Surface,
        BorderSizePixel = 0,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.Radius) }) })

    self:Create("Frame", {
        Parent = TitleBar,
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundColor3 = C.Surface,
        BorderSizePixel = 0,
    })

    self:Create("Frame", {
        Parent = TitleBar,
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = C.Border,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
    })

    -- Logo dot
    self:Create("Frame", {
        Parent = TitleBar,
        Position = UDim2.new(0, 16, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 8, 0, 8),
        BackgroundColor3 = C.Accent,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    self:Create("TextLabel", {
        Parent = TitleBar,
        Position = UDim2.new(0, 32, 0, 0),
        Size = UDim2.new(0, 120, 1, 0),
        BackgroundTransparency = 1,
        Text = C.HubName,
        Font = C.FontBold,
        TextColor3 = C.Text,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    self:Create("TextLabel", {
        Parent = TitleBar,
        Position = UDim2.new(0, 130, 0, 0),
        Size = UDim2.new(0, 30, 1, 0),
        BackgroundTransparency = 1,
        Text = "v" .. C.Version,
        Font = C.Font,
        TextColor3 = C.Muted,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    -- Close btn
    self.CloseBtn = self:Create("TextButton", {
        Parent = TitleBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.new(0, 28, 0, 28),
        BackgroundColor3 = C.Red,
        Text = "X",
        Font = C.FontBold,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 11,
        AutoButtonColor = false,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, 8) }) })

    -- Min btn
    self.MinBtn = self:Create("TextButton", {
        Parent = TitleBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -48, 0.5, 0),
        Size = UDim2.new(0, 28, 0, 28),
        BackgroundColor3 = C.Card,
        Text = "-",
        Font = C.FontBold,
        TextColor3 = C.SubText,
        TextSize = 14,
        AutoButtonColor = false,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, 8) }) })

    -- Sidebar
    self.Sidebar = self:Create("Frame", {
        Parent = self.Main,
        Position = UDim2.new(0, 0, 0, 44),
        Size = UDim2.new(0, 160, 1, -44),
        BackgroundColor3 = C.Sidebar,
        BorderSizePixel = 0,
    })

    self:Create("Frame", {
        Parent = self.Sidebar,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        BackgroundColor3 = C.Border,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
    })

    self:Create("TextLabel", {
        Parent = self.Sidebar,
        Position = UDim2.new(0, 14, 0, 12),
        Size = UDim2.new(1, -14, 0, 20),
        BackgroundTransparency = 1,
        Text = "NAVIGATION",
        Font = C.FontBold,
        TextColor3 = C.Muted,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    -- Content
    self.Content = self:Create("Frame", {
        Parent = self.Main,
        Position = UDim2.new(0, 160, 0, 44),
        Size = UDim2.new(1, -160, 1, -44),
        BackgroundColor3 = C.BG,
        BorderSizePixel = 0,
    }, {
        self:Create("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
        }),
    })

    -- Build tabs
    local Container = self:Create("Frame", {
        Parent = self.Content,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
    })

    for i, tab in ipairs(C.Tabs) do
        local Page = self:Create("ScrollingFrame", {
            Name = tab.Name,
            Parent = Container,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = C.BorderLight,
            BorderSizePixel = 0,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            Visible = (i == 1),
        }, {
            self:Create("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
            self:Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }),
        })
        self.Pages[tab.Name] = Page

        local Btn = self:Create("TextButton", {
            Parent = self.Sidebar,
            Position = UDim2.new(0, 8, 0, 38 + (i - 1) * 36),
            Size = UDim2.new(1, -16, 0, 32),
            BackgroundColor3 = (i == 1) and C.SidebarActive or C.SidebarItem,
            BackgroundTransparency = (i == 1) and 0 or 0.5,
            Text = "  " .. tab.Icon .. "  " .. tab.Name,
            Font = C.Font,
            TextColor3 = (i == 1) and C.Text or C.SubText,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
        }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

        local Bar = self:Create("Frame", {
            Parent = Btn,
            Position = UDim2.new(0, 0, 0.25, 0),
            Size = UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = C.Accent,
            BackgroundTransparency = (i == 1) and 0 or 1,
        }, { self:Create("UICorner", { CornerRadius = UDim.new(0, 2) }) })

        Btn.MouseButton1Click:Connect(function()
            for _, p in pairs(self.Pages) do p.Visible = false end
            for _, b in ipairs(self.Sidebar:GetChildren()) do
                if b:IsA("TextButton") then
                    local bar = b:FindFirstChildOfClass("Frame")
                    if bar then self:Tween(bar, { BackgroundTransparency = 1 }, 0.15) end
                    self:Tween(b, { BackgroundColor3 = C.SidebarItem, BackgroundTransparency = 0.5, TextColor3 = C.SubText }, 0.15)
                end
            end
            self.Pages[tab.Name].Visible = true
            self:Tween(Btn, { BackgroundColor3 = C.SidebarActive, BackgroundTransparency = 0, TextColor3 = C.Text }, 0.15)
            self:Tween(Bar, { BackgroundTransparency = 0 }, 0.15)
            self.ActiveTab = tab.Name
        end)

        Btn.MouseEnter:Connect(function()
            if self.ActiveTab ~= tab.Name then self:Tween(Btn, { BackgroundTransparency = 0.2 }, 0.1) end
        end)
        Btn.MouseLeave:Connect(function()
            if self.ActiveTab ~= tab.Name then self:Tween(Btn, { BackgroundTransparency = 0.5 }, 0.1) end
        end)

        if i == 1 then self.ActiveTab = tab.Name end
    end

    -- Dragging
    local dragging, dragStart, startPos
    TitleBar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = i.Position; startPos = self.Main.Position
        end
    end)
    TitleBar.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - dragStart
            self.Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)

    -- Toggle / Close
    self.ToggleBtn.MouseButton1Click:Connect(function() self:ToggleHub() end)
    self.CloseBtn.MouseButton1Click:Connect(function() self:CloseHub() end)
    self.MinBtn.MouseButton1Click:Connect(function() self:CloseHub() end)
    UserInputService.InputBegan:Connect(function(i, gp)
        if not gp and i.KeyCode == C.ToggleKey then self:ToggleHub() end
    end)

    return self
end

function Core:ToggleHub()
    self.HubOpen = not self.HubOpen
    if self.HubOpen then
        self.Main.Visible = true
        self.Main.Size = UDim2.new(0, 0, 0, 0)
        self.Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        self:Tween(self.Main, { Size = UDim2.new(0, 660, 0, 420) }, 0.35, Enum.EasingStyle.Back)
    else
        self:Tween(self.Main, { Size = UDim2.new(0, 0, 0, 0) }, 0.2)
        task.wait(0.2)
        self.Main.Visible = false
    end
end

function Core:CloseHub()
    self.HubOpen = false
    self:Tween(self.Main, { Size = UDim2.new(0, 0, 0, 0) }, 0.2)
    task.wait(0.2)
    self.Main.Visible = false
end

function Core:OpenAnimation()
    self.Main.Size = UDim2.new(0, 0, 0, 0)
    self.Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    task.wait(0.1)
    self:Tween(self.Main, { Size = UDim2.new(0, 660, 0, 420) }, 0.4, Enum.EasingStyle.Back)
end

return Core
