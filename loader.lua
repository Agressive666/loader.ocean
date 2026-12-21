local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local URL = "https://ocean-life-loader.cadn-gta.workers.dev/"

local function authorize(player)
    local success, response = pcall(function()
        return HttpService:RequestAsync({
            Url = URL .. "?username=" ..
                HttpService:UrlEncode(player.Name),
            Method = "GET"
        })
    end)

    if not success then
        player:SetAttribute("OceanLifeAccess", "SERVER_ERROR")
        return
    end

    if response.StatusCode == 200
        and response.Body == "AUTHORIZED" then

        player:SetAttribute("OceanLifeAccess", "AUTHORIZED")
        print("[THE GOAT] Authorized:", player.Name)

    elseif response.StatusCode == 403 then

        player:SetAttribute("OceanLifeAccess", "DENIED")
        warn("[THE GOAT] Access denied:", player.Name)

    else
        player:SetAttribute("OceanLifeAccess", "SERVER_ERROR")
    end
end

Players.PlayerAdded:Connect(authorize)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(authorize, player)
end
