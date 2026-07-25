--[[
    Farm.lua - Farm tab features
--]]

return function(Lib, Players)
    Lib:Section("Farm", "Automation")
    Lib:Toggle("Farm", "Auto Farm", false, function(s) print("[Bloxy Hub] Auto Farm:", s) end)
    Lib:Toggle("Farm", "Auto Collect", false, function(s) print("[Bloxy Hub] Auto Collect:", s) end)
    Lib:Toggle("Farm", "Auto Plant", false, function(s) print("[Bloxy Hub] Auto Plant:", s) end)
    Lib:Slider("Farm", "Farm Speed", 1, 10, 1, function(v) print("[Bloxy Hub] Speed:", v) end)
end
