--[[
    Home.lua - Home tab features
--]]

return function(Lib, Players)
    local LP = Players.LocalPlayer

    Lib:Section("Home", "General")
    Lib:Button("Home", "Join Discord Server", function()
        print("[Bloxy Hub] Discord")
    end)
    Lib:OutlineButton("Home", "Rejoin Server", function()
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
    end)
    Lib:Label("Home", "Welcome to Bloxy Hub.")
end
