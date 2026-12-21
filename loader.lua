local WORKER_URL = "https://ocean-life-loader.cadn-gta.workers.dev/"
local player = game:GetService("Players").LocalPlayer
local username = player.Name

local url = WORKER_URL .. "?username=" .. username

local ok, script = pcall(function()
    return game:HttpGet(url)
end)

if not ok then
    warn("[OL] Erro ao conectar no Worker: " .. tostring(script))
    return
end

-- ==============================
-- FUNÇÃO: Mostrar tela de ACCESS DENIED
-- ==============================
local function showAccessDenied(nomeUsuario)
    -- Remove tela anterior se existir
    local old = player:WaitForChild("PlayerGui"):FindFirstChild("OceanLifeLoaderError")
    if old then old:Destroy() end

    local sg = Instance.new("ScreenGui")
    sg.Name = "OceanLifeLoaderError"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = player:WaitForChild("PlayerGui")

    -- Fundo escuro
    local bg = Instance.new("Frame")
    bg.Name = "Background"
    bg.Size = UDim2.new(0, 420, 0, 300)
    bg.Position = UDim2.new(0.5, -210, 0.5, -150)
    bg.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
    bg.BorderSizePixel = 0
    bg.Parent = sg

    -- Borda dourada
    local border = Instance.new("UIStroke")
    border.Color = Color3.fromRGB(212, 175, 55)
    border.Thickness = 2
    border.Parent = bg

    -- Título
    local titulo = Instance.new("TextLabel")
    titulo.Name = "Title"
    titulo.Size = UDim2.new(1, 0, 0, 50)
    titulo.Position = UDim2.new(0, 0, 0, 15)
    titulo.BackgroundTransparency = 1
    titulo.Text = "ACCESS DENIED"
    titulo.TextColor3 = Color3.fromRGB(255, 65, 65)
    titulo.TextScaled = true
    titulo.Font = Enum.Font.GothamBold
    titulo.Parent = bg

    -- Divisor dourado
    local divider = Instance.new("Frame")
    divider.Name = "Divider"
    divider.Size = UDim2.new(0.8, 0, 0, 2)
    divider.Position = UDim2.new(0.1, 0, 0, 75)
    divider.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
    divider.BorderSizePixel = 0
    divider.Parent = bg

    -- Mensagem
    local msg = Instance.new("TextLabel")
    msg.Name = "Message"
    msg.Size = UDim2.new(0.9, 0, 0, 60)
    msg.Position = UDim2.new(0.05, 0, 0, 95)
    msg.BackgroundTransparency = 1
    msg.Text = "You're not part of The Goat crew."
    msg.TextColor3 = Color3.fromRGB(212, 175, 55)
    msg.TextScaled = true
    msg.Font = Enum.Font.GothamMedium
    msg.TextWrapped = true
    msg.Parent = bg

    -- Username
    local userLabel = Instance.new("TextLabel")
    userLabel.Name = "Username"
    userLabel.Size = UDim2.new(0.9, 0, 0, 30)
    userLabel.Position = UDim2.new(0.05, 0, 0, 165)
    userLabel.BackgroundTransparency = 1
    userLabel.Text = "Username: " .. nomeUsuario
    userLabel.TextColor3 = Color3.fromRGB(212, 175, 55)
    userLabel.TextScaled = true
    userLabel.Font = Enum.Font.Gotham
    userLabel.Parent = bg

    -- Botão CLOSE
    local closeBtn = Instance.new("TextButton")
    closeBtn.Name = "CloseButton"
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
    closeBorder.Color = Color3.fromRGB(212, 175, 55)
    closeBorder.Thickness = 1
    closeBorder.Parent = closeBtn

    closeBtn.MouseButton1Click:Connect(function()
        sg:Destroy()
    end)
end

-- ==============================
-- VERIFICAÇÃO
-- ==============================
if script == "WHITELIST_ERROR" then
    warn("[OL] Voce nao esta na whitelist.")
    showAccessDenied(username)
    return
elseif script:sub(1, 5) == "Erro" then
    warn("[OL] " .. script)
    return
end

local fn, err = loadstring(script)
if not fn then
    warn("[OL] Erro de sintaxe: " .. tostring(err))
    return
end

fn()
