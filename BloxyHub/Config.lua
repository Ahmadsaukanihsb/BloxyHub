--[[
    Config.lua - Theme & Settings
    Bloxy Hub · WindUI Style
--]]

return {
    HubName  = "Bloxy Hub",
    Version  = "1.0",
    ToggleKey = Enum.KeyCode.RightControl,

    -- Backgrounds
    BG          = Color3.fromRGB(15, 15, 20),
    Surface     = Color3.fromRGB(20, 20, 28),
    Card        = Color3.fromRGB(24, 24, 32),
    CardHover   = Color3.fromRGB(30, 30, 40),
    Elevated    = Color3.fromRGB(28, 28, 38),

    -- Borders
    Border      = Color3.fromRGB(40, 40, 55),
    BorderLight = Color3.fromRGB(55, 55, 70),

    -- Text
    Text        = Color3.fromRGB(235, 235, 245),
    SubText     = Color3.fromRGB(140, 140, 160),
    Muted       = Color3.fromRGB(90, 90, 110),

    -- Accent
    Accent      = Color3.fromRGB(56, 189, 248),
    AccentDark  = Color3.fromRGB(34, 160, 220),
    Green       = Color3.fromRGB(52, 211, 153),
    Red         = Color3.fromRGB(248, 113, 113),

    -- Toggle
    ToggleOff   = Color3.fromRGB(50, 50, 65),
    ToggleOn    = Color3.fromRGB(56, 189, 248),

    -- Sidebar
    Sidebar       = Color3.fromRGB(18, 18, 24),
    SidebarItem   = Color3.fromRGB(22, 22, 30),
    SidebarActive = Color3.fromRGB(28, 28, 38),

    -- Fonts
    Font     = Enum.Font.Gotham,
    FontBold = Enum.Font.GothamBold,

    -- Misc
    Radius   = 10,
    RadiusSm = 6,

    -- Tab definitions
    Tabs = {
        { Name = "Home",     Icon = "🏠" },
        { Name = "Farm",     Icon = "🌱" },
        { Name = "Teleport", Icon = "⚡" },
        { Name = "Misc",     Icon = "⚙" },
        { Name = "Settings", Icon = "🔧" },
    },
}
