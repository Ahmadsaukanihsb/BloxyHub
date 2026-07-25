--[[
    Teleport.lua - Teleport tab features
--]]

return function(Lib, Players)
    Lib:Section("Teleport", "Fast Travel")
    Lib:Dropdown("Teleport", "Location", { "Spawn", "Farm Area", "Shop", "Trading", "Secret Area" }, function(s)
        print("[Bloxy Hub] Teleport:", s)
    end)
    Lib:Button("Teleport", "Teleport to Player", function()
        print("[Bloxy Hub] TP to player")
    end)
end
