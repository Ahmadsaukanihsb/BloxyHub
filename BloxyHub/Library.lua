--[[
    Library.lua - UI Components
    Bloxy Hub · WindUI Style
--]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Library = {}
Library.__index = Library

function Library.new(C)
    local self = setmetatable({}, Library)
    self.C = C
    self.Pages = {}
    return self
end

function Library:Create(class, props, children)
    local i = Instance.new(class)
    for k, v in pairs(props or {}) do i[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = i end
    return i
end

function Library:Tween(obj, props, dur)
    local t = TweenService:Create(obj, TweenInfo.new(dur or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

function Library:Section(tab, title)
    local Page = self.Pages[tab]
    if not Page then return end

    self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
    })

    self:Create("TextLabel", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundTransparency = 1,
        Text = "  " .. string.upper(title),
        Font = self.C.FontBold,
        TextColor3 = self.C.SubText,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end

function Library:Button(tab, text, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C

    local Btn = self:Create("TextButton", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = C.Accent,
        Text = "  " .. text,
        Font = C.Font,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

    self:Create("TextLabel", {
        Parent = Btn,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.new(0, 16, 0, 16),
        BackgroundTransparency = 1,
        Text = ">",
        Font = C.FontBold,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 14,
    })

    Btn.MouseButton1Click:Connect(function()
        self:Tween(Btn, { BackgroundColor3 = C.AccentDark }, 0.08)
        task.wait(0.08)
        self:Tween(Btn, { BackgroundColor3 = C.Accent }, 0.15)
        if callback then callback() end
    end)
    Btn.MouseEnter:Connect(function() self:Tween(Btn, { BackgroundColor3 = Color3.fromRGB(70, 200, 255) }, 0.1) end)
    Btn.MouseLeave:Connect(function() self:Tween(Btn, { BackgroundColor3 = C.Accent }, 0.1) end)
end

function Library:OutlineButton(tab, text, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C

    local Btn = self:Create("TextButton", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = C.Card,
        Text = "  " .. text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
    }, {
        self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }),
        self:Create("UIStroke", { Color = C.Border, Thickness = 1 }),
    })

    self:Create("TextLabel", {
        Parent = Btn,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.new(0, 16, 0, 16),
        BackgroundTransparency = 1,
        Text = ">",
        Font = C.FontBold,
        TextColor3 = C.SubText,
        TextSize = 14,
    })

    Btn.MouseButton1Click:Connect(function() if callback then callback() end end)
    Btn.MouseEnter:Connect(function() self:Tween(Btn, { BackgroundColor3 = C.CardHover }, 0.1) end)
    Btn.MouseLeave:Connect(function() self:Tween(Btn, { BackgroundColor3 = C.Card }, 0.1) end)
end

function Library:Toggle(tab, text, default, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C
    local on = default or false

    local Frame = self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = C.Card,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

    self:Create("TextLabel", {
        Parent = Frame,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(0.7, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local ToggleBg = self:Create("Frame", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.new(0, 40, 0, 22),
        BackgroundColor3 = on and C.ToggleOn or C.ToggleOff,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    local Circle = self:Create("Frame", {
        Parent = ToggleBg,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, on and 20 or 3, 0.5, 0),
        Size = UDim2.new(0, 16, 0, 16),
        BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    self:Create("TextButton", {
        Parent = Frame,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
    }).MouseButton1Click:Connect(function()
        on = not on
        self:Tween(ToggleBg, { BackgroundColor3 = on and C.ToggleOn or C.ToggleOff }, 0.2)
        self:Tween(Circle, {
            Position = UDim2.new(0, on and 20 or 3, 0.5, 0),
            BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText,
        }, 0.2)
        if callback then callback(on) end
    end)

    return {
        Set = function(_, v)
            on = v
            self:Tween(ToggleBg, { BackgroundColor3 = on and C.ToggleOn or C.ToggleOff }, 0.2)
            self:Tween(Circle, {
                Position = UDim2.new(0, on and 20 or 3, 0.5, 0),
                BackgroundColor3 = on and Color3.new(1, 1, 1) or C.SubText,
            }, 0.2)
            if callback then callback(on) end
        end,
        Get = function() return on end,
    }
end

function Library:Slider(tab, text, min, max, default, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C
    local val = default or min

    local Frame = self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = C.Card,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

    self:Create("TextLabel", {
        Parent = Frame,
        Position = UDim2.new(0, 14, 0, 8),
        Size = UDim2.new(0.5, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local ValLabel = self:Create("TextLabel", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 8),
        Size = UDim2.new(0.3, 0, 0, 18),
        BackgroundTransparency = 1,
        Text = tostring(val),
        Font = C.FontBold,
        TextColor3 = C.Accent,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
    })

    local Track = self:Create("Frame", {
        Parent = Frame,
        Position = UDim2.new(0, 14, 1, -14),
        Size = UDim2.new(1, -28, 0, 6),
        BackgroundColor3 = C.ToggleOff,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    local pct = (val - min) / (max - min)
    local Fill = self:Create("Frame", {
        Parent = Track,
        Size = UDim2.new(pct, 0, 1, 0),
        BackgroundColor3 = C.Accent,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    local Knob = self:Create("Frame", {
        Parent = Track,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(pct, 0, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 14),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, { self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

    local dragging = false
    self:Create("TextButton", {
        Parent = Track,
        Size = UDim2.new(1, 12, 2, 0),
        Position = UDim2.new(0, -6, -0.5, 0),
        BackgroundTransparency = 1,
        Text = "",
    }).MouseButton1Down:Connect(function() dragging = true end)

    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)

    UserInputService.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
            local mp = UserInputService:GetMouseLocation()
            local p = math.clamp((mp.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
            val = math.floor(min + (max - min) * p)
            self:Tween(Fill, { Size = UDim2.new(p, 0, 1, 0) }, 0.06)
            self:Tween(Knob, { Position = UDim2.new(p, 0, 0.5, 0) }, 0.06)
            ValLabel.Text = tostring(val)
            if callback then callback(val) end
        end
    end)

    return {
        Set = function(_, v)
            val = math.clamp(v, min, max)
            local p = (val - min) / (max - min)
            Fill.Size = UDim2.new(p, 0, 1, 0)
            Knob.Position = UDim2.new(p, 0, 0.5, 0)
            ValLabel.Text = tostring(val)
            if callback then callback(val) end
        end,
        Get = function() return val end,
    }
end

function Library:Dropdown(tab, text, opts, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C
    local sel = opts[1] or "None"
    local open = false

    local Frame = self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = C.Card,
        ClipsDescendants = true,
    }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

    self:Create("TextLabel", {
        Parent = Frame,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(0.4, 0, 0, 40),
        BackgroundTransparency = 1,
        Text = text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local SelLabel = self:Create("TextLabel", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -36, 0, 0),
        Size = UDim2.new(0.4, 0, 0, 40),
        BackgroundTransparency = 1,
        Text = sel,
        Font = C.Font,
        TextColor3 = C.SubText,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    })

    local Arrow = self:Create("TextLabel", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 14),
        BackgroundTransparency = 1,
        Text = "v",
        Font = C.FontBold,
        TextColor3 = C.Muted,
        TextSize = 12,
    })

    local List = self:Create("Frame", {
        Parent = Frame,
        Position = UDim2.new(0, 8, 0, 40),
        Size = UDim2.new(1, -16, 0, #opts * 30),
        BackgroundTransparency = 1,
    }, {
        self:Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    for i, opt in ipairs(opts) do
        local OBtn = self:Create("TextButton", {
            Parent = List,
            Size = UDim2.new(1, 0, 0, 28),
            BackgroundColor3 = C.Elevated,
            Text = "  " .. opt,
            Font = C.Font,
            TextColor3 = C.Text,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
            LayoutOrder = i,
        }, { self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }) })

        OBtn.MouseEnter:Connect(function() self:Tween(OBtn, { BackgroundColor3 = C.CardHover }, 0.1) end)
        OBtn.MouseLeave:Connect(function() self:Tween(OBtn, { BackgroundColor3 = C.Elevated }, 0.1) end)
        OBtn.MouseButton1Click:Connect(function()
            sel = opt; SelLabel.Text = opt; open = false
            self:Tween(Frame, { Size = UDim2.new(1, 0, 0, 40) }, 0.2)
            if callback then callback(opt) end
        end)
    end

    self:Create("TextButton", {
        Parent = Frame,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Text = "",
    }).MouseButton1Click:Connect(function()
        open = not open
        self:Tween(Frame, { Size = UDim2.new(1, 0, 0, open and (40 + #opts * 30 + 8) or 40) }, 0.2)
        self:Tween(Arrow, { Rotation = open and 180 or 0 }, 0.2)
    end)

    return {
        Set = function(_, v) sel = v; SelLabel.Text = v end,
        Get = function() return sel end,
    }
end

function Library:Label(tab, text)
    local Page = self.Pages[tab]
    if not Page then return end
    return self:Create("TextLabel", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        Text = "  " .. text,
        Font = self.C.Font,
        TextColor3 = self.C.SubText,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end

function Library:Textbox(tab, text, placeholder, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C

    local Frame = self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
    })

    self:Create("TextLabel", {
        Parent = Frame,
        Size = UDim2.new(0.4, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "  " .. text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local Input = self:Create("TextBox", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0.5, 0, 0, 32),
        BackgroundColor3 = C.Card,
        PlaceholderText = placeholder or "...",
        PlaceholderColor3 = C.Muted,
        Text = "",
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 12,
        ClearTextOnFocus = false,
    }, {
        self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }),
        self:Create("UIStroke", { Color = C.Border, Thickness = 1 }),
    })

    Input.Focused:Connect(function() Input:FindFirstChildWhichIsA("UIStroke").Color = C.Accent end)
    Input.FocusLost:Connect(function()
        Input:FindFirstChildWhichIsA("UIStroke").Color = C.Border
        if callback then callback(Input.Text) end
    end)

    return {
        Set = function(_, v) Input.Text = v end,
        Get = function() return Input.Text end,
    }
end

function Library:Keybind(tab, text, default, callback)
    local Page = self.Pages[tab]
    if not Page then return end
    local C = self.C
    local key = default

    local Frame = self:Create("Frame", {
        Parent = Page,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
    })

    self:Create("TextLabel", {
        Parent = Frame,
        Size = UDim2.new(0.6, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "  " .. text,
        Font = C.Font,
        TextColor3 = C.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local BindBtn = self:Create("TextButton", {
        Parent = Frame,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 80, 0, 30),
        BackgroundColor3 = C.Card,
        Text = key and key.Name or "None",
        Font = C.Font,
        TextColor3 = C.SubText,
        TextSize = 11,
        AutoButtonColor = false,
    }, {
        self:Create("UICorner", { CornerRadius = UDim.new(0, C.RadiusSm) }),
        self:Create("UIStroke", { Color = C.Border, Thickness = 1 }),
    })

    local listening = false
    self:Create("TextButton", {
        Parent = Frame,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
    }).MouseButton1Click:Connect(function()
        listening = true
        BindBtn.Text = "..."
        self:Tween(BindBtn, { BackgroundColor3 = C.CardHover }, 0.1)
    end)

    UserInputService.InputBegan:Connect(function(i, gp)
        if gp then return end
        if listening and i.UserInputType == Enum.UserInputType.Keyboard then
            key = i.KeyCode; BindBtn.Text = i.KeyCode.Name
            self:Tween(BindBtn, { BackgroundColor3 = C.Card }, 0.1)
            listening = false
            if callback then callback(i.KeyCode) end
        end
    end)

    return {
        Set = function(_, k) key = k; BindBtn.Text = k and k.Name or "None" end,
        Get = function() return key end,
    }
end

return Library
