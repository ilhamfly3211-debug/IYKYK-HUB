
-- IYKYK HUB LOADER
-- Version 1.0

local URL = "https://raw.githubusercontent.com/ilhamfly3211-debug/IYKYK-HUB/main/main.lua"

local success, source = pcall(function()
    return game:HttpGet(URL)
end)

if not success then
    warn("[IYKYK] Failed to download GUI")
    return
end

local compile, result = pcall(function()
    return loadstring(source)
end)

if not compile or not result then
    warn("[IYKYK] Failed to compile GUI")
    return
end

local executed, err = pcall(result)

if not executed then
    warn("[IYKYK] Error: " .. tostring(err))
end
