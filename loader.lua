-- OL_Loader.lua
-- Cola isso no executor. Ele baixa o script real do Worker.

local WORKER_URL = "https://ocean-life-loader.cadn-gta.workers.dev/?username="
local player = game:GetService("Players").LocalPlayer
local username = player.Name  -- ou player.DisplayName, ou player.UserId

local url = WORKER_URL .. "?username=" .. username

local ok, script = pcall(function()
    return game:HttpGet(url)
end)

if not ok then
    warn("[OL] Erro ao conectar no Worker: " .. tostring(script))
    return
end

if script == "WHITELIST_ERROR" then
    warn("[OL] Voce nao esta na whitelist.")
    return
elseif script:sub(1, 5) == "Erro" then
    warn("[OL] " .. script)
    return
end

local fn, err = loadstring(script)
if not fn then
    warn("[OL] Erro de sintaxe no script: " .. tostring(err))
    return
end

fn()
