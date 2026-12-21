local username = game:GetService("Players").LocalPlayer.Name

local response = request({
    Url = "https://ocean-life-loader.cadn-gta.workers.dev/?username=" .. username,
    Method = "GET"
})

if response.StatusCode == 200 then
    local func, err = loadstring(response.Body)

    if func then
        local success, runtimeError = pcall(func)
        if not success then
            warn(runtimeError)
        end
    else
        warn(err)
    end
elseif response.StatusCode == 403 then
    warn("WHITELIST_ERROR")
else
    warn("SERVER_ERROR: " .. tostring(response.StatusCode))
end
