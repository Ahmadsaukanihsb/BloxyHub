--[[
    build.lua - Gabung semua module jadi 1 file
    Run this from workspace root: lua build.lua
    
    Output: BloxyHub_build.lua
--]]

local ROOT = "BloxyHub/"
local OUTPUT = "BloxyHub_build.lua"

local files = {
    "Config.lua",
    "Library.lua",
    "Core.lua",
}

local features = {
    "Features/Home.lua",
    "Features/Farm.lua",
    "Features/Teleport.lua",
    "Features/Misc.lua",
    "Features/Settings.lua",
}

local header = [==[
--[[
    ╔══════════════════════════════════════════╗
    ║           BLOXY HUB v1.0                 ║
    ║       Script Hub · WindUI Style          ║
    ║          Auto-built from modules         ║
    ╚══════════════════════════════════════════╝
--]]
]==]

local output = header .. "\n"

-- Wrap each module in its own scope
for _, file in ipairs(files) do
    local f = io.open(ROOT .. file, "r")
    if f then
        local content = f:read("*a")
        f:close()
        -- Remove the return statement at the end since we inline
        content = content:gsub("%-%-.*return%s+Library%s*$", "")
        content = content:gsub("%-%-.*return%s+Core%s*$", "")
        content = content:gsub("%-%-.*return%s+Config%s*$", "")
        content = content:gsub("^return%s+", "")
        output = output .. "\n-- ═══ MODULE: " .. file .. " ═══\n"
        output = output .. "do\n"
        output = output .. content .. "\n"
        output = output .. "end\n"
    else
        print("[Build] WARNING: Could not read " .. file)
    end
end

print("[Build] Done! Output: " .. OUTPUT)
