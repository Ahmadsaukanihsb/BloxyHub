--[[
    Misc.lua - Misc tab features
--]]

return function(Lib, Players)
    local LP = Players.LocalPlayer

    Lib:Section("Misc", "Utilities")
    Lib:Toggle("Misc", "Speed Boost", false, function(s)
        LP.Character.Humanoid.WalkSpeed = s and 32 or 16
    end)
    Lib:Toggle("Misc", "Jump Boost", false, function(s)
        LP.Character.Humanoid.JumpPower = s and 100 or 50
    end)
    Lib:Slider("Misc", "FOV", 70, 120, 70, function(v)
        workspace.CurrentCamera.FieldOfView = v
    end)
end
