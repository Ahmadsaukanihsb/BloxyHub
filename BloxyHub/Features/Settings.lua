--[[
    Settings.lua - Settings tab features
--]]

return function(Lib, Config)
    Lib:Section("Settings", "Configuration")
    Lib:Toggle("Settings", "Notifications", true, function(s) print("[Bloxy Hub] Notif:", s) end)
    Lib:Toggle("Settings", "Sound Effects", false, function(s) print("[Bloxy Hub] Sound:", s) end)
    Lib:Textbox("Settings", "Custom Key", "Enter key...", function(t) print("[Bloxy Hub] Key:", t) end)
    Lib:Keybind("Settings", "Toggle Key", Config.ToggleKey, function(k)
        Config.ToggleKey = k
        print("[Bloxy Hub] Bind:", k.Name)
    end)
    Lib:Button("Settings", "Reset All Settings", function() print("[Bloxy Hub] Reset!") end)
end
