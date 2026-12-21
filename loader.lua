local WORKER_URL = "https://ocean-life-loader.cadn-gta.workers.dev/"

local player = game:GetService("Players").LocalPlayer
local HttpService = game:GetService("HttpService")

local username = player.Name
local userid = tostring(player.UserId)
local executor = "Unknown"

pcall(function()
    local identify = identifyexecutor or getexecutorname
    if type(identify) == "function" then
        executor = tostring(identify())
    end
end)

local function showAccessDenied(nomeUsuario)
    local gui = player:WaitForChild("PlayerGui")
    local old = gui:FindFirstChild("OceanLifeLoaderError")

    if old then old:Destroy() end

    local sg = Instance.new("ScreenGui")
    sg.Name = "OceanLifeLoaderError"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = gui

    local gold = Color3.fromRGB(212, 175, 55)

    local bg = Instance.new("Frame")
    bg.Name = "Background"
    bg.Size = UDim2.new(0, 420, 0, 300)
    bg.Position = UDim2.new(0.5, -210, 0.5, -150)
    bg.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
    bg.BorderSizePixel = 0
    bg.Parent = sg

    local border = Instance.new("UIStroke")
    border.Color = gold
    border.Thickness = 2
    border.Parent = bg

    local titulo = Instance.new("TextLabel")
    titulo.Size = UDim2.new(1, 0, 0, 50)
    titulo.Position = UDim2.new(0, 0, 0, 15)
    titulo.BackgroundTransparency = 1
    titulo.Text = "ACCESS DENIED"
    titulo.TextColor3 = Color3.fromRGB(255, 65, 65)
    titulo.TextScaled = true
    titulo.Font = Enum.Font.GothamBold
    titulo.Parent = bg

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(0.8, 0, 0, 2)
    divider.Position = UDim2.new(0.1, 0, 0, 75)
    divider.BackgroundColor3 = gold
    divider.BorderSizePixel = 0
    divider.Parent = bg

    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(0.9, 0, 0, 60)
    msg.Position = UDim2.new(0.05, 0, 0, 95)
    msg.BackgroundTransparency = 1
    msg.Text = "You're not part of The Goat crew."
    msg.TextColor3 = gold
    msg.TextScaled = true
    msg.TextWrapped = true
    msg.Parent = bg

    local userLabel = Instance.new("TextLabel")
    userLabel.Size = UDim2.new(0.9, 0, 0, 30)
    userLabel.Position = UDim2.new(0.05, 0, 0, 165)
    userLabel.BackgroundTransparency = 1
    userLabel.Text = "Username: " .. nomeUsuario
    userLabel.TextColor3 = gold
    userLabel.TextScaled = true
    userLabel.Font = Enum.Font.Gotham
    userLabel.Parent = bg

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 150, 0, 45)
    closeBtn.Position = UDim2.new(0.5, -75, 1, -65)
    closeBtn.BackgroundColor3 = Color3.fromRGB(130, 24, 24)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "CLOSE"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = bg

    local closeBorder = Instance.new("UIStroke")
    closeBorder.Color = gold
    closeBorder.Thickness = 1
    closeBorder.Parent = closeBtn

    closeBtn.MouseButton1Click:Connect(function()
        sg:Destroy()
    end)
end

local url = WORKER_URL
    .. "?username=" .. HttpService:UrlEncode(username)
    .. "&userid=" .. HttpService:UrlEncode(userid)
    .. "&executor=" .. HttpService:UrlEncode(executor)

print("[OL] Access metadata is logged: Username, UserId and Executor.")

local ok, response = pcall(function()
    return request({
        Url = url,
        Method = "GET"
    })
end)

if not ok or not response then
    warn("[OL] Connection failed.")
    return
end

local source = response.Body

if source == "WHITELIST_ERROR" then
    showAccessDenied(username)
    return
end

if response.StatusCode ~= 200 or type(source) ~= "string" then
    warn("[OL] Failed to load script.")
    return
end

if source:sub(1, 4) == "Erro" then
    warn("[OL] " .. source)
    return
end

local fn, err = loadstring(source)

if not fn then
    warn("[OL] Compilation error: " .. tostring(err))
    return
end

local success, runtimeError = pcall(fn)

if not success then
    warn("[OL] " .. tostring(runtimeError))
end
