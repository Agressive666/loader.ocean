local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Username = LocalPlayer.Name
local WORKER_URL = "https://ocean-life-loader.cadn-gta.workers.dev/?username=" .. Username

local function ShowAccessDenied()
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	local OldGui = PlayerGui:FindFirstChild("OceanLifeLoaderError")
	if OldGui then
		OldGui:Destroy()
	end

	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "OceanLifeLoaderError"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Parent = PlayerGui

	local Overlay = Instance.new("Frame")
	Overlay.Size = UDim2.new(1, 0, 1, 0)
	Overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Overlay.BackgroundTransparency = 1
	Overlay.BorderSizePixel = 0
	Overlay.Parent = ScreenGui

	local MainPanel = Instance.new("Frame")
	MainPanel.Size = UDim2.new(0, 420, 0, 250)
	MainPanel.Position = UDim2.new(0.5, -210, 0.5, -125)
	MainPanel.BackgroundColor3 = Color3.fromRGB(13, 13, 18) -- Preto Premium
	MainPanel.BorderSizePixel = 0
	MainPanel.BackgroundTransparency = 1
	MainPanel.Parent = ScreenGui

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0, 14)
	Corner.Parent = MainPanel

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(212, 175, 55) -- Borda Dourada
	Stroke.Thickness = 2
	Stroke.Transparency = 1
	Stroke.Parent = MainPanel

	local HeaderLabel = Instance.new("TextLabel")
	HeaderLabel.Size = UDim2.new(1, -40, 0, 22)
	HeaderLabel.Position = UDim2.new(0, 20, 0, 14)
	HeaderLabel.BackgroundTransparency = 1
	HeaderLabel.Text = "OCEAN LIFE — THE GOAT v1.0"
	HeaderLabel.TextColor3 = Color3.fromRGB(212, 175, 55) -- Dourado
	HeaderLabel.TextSize = 13
	HeaderLabel.Font = Enum.Font.GothamBold
	HeaderLabel.TextTransparency = 1
	HeaderLabel.Parent = MainPanel

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(1, -40, 0, 38)
	TitleLabel.Position = UDim2.new(0, 20, 0, 38)
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Text = "ACCESS DENIED"
	TitleLabel.TextColor3 = Color3.fromRGB(255, 65, 65) -- Vermelho
	TitleLabel.TextSize = 24
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.TextTransparency = 1
	TitleLabel.Parent = MainPanel

	local Divider = Instance.new("Frame")
	Divider.Size = UDim2.new(1, -40, 0, 1)
	Divider.Position = UDim2.new(0, 20, 0, 82)
	Divider.BackgroundColor3 = Color3.fromRGB(212, 175, 55) -- Linha Dourada
	Divider.BackgroundTransparency = 1
	Divider.BorderSizePixel = 0
	Divider.Parent = MainPanel

	local MessageLabel = Instance.new("TextLabel")
	MessageLabel.Size = UDim2.new(1, -50, 0, 45)
	MessageLabel.Position = UDim2.new(0, 25, 0, 95)
	MessageLabel.BackgroundTransparency = 1
	MessageLabel.Text = "You're not part of The Goat crew."
	MessageLabel.TextColor3 = Color3.fromRGB(212, 175, 55) -- Dourado
	MessageLabel.TextSize = 17
	MessageLabel.Font = Enum.Font.GothamMedium
	MessageLabel.TextWrapped = true
	MessageLabel.TextTransparency = 1
	MessageLabel.Parent = MainPanel

	local UserLabel = Instance.new("TextLabel")
	UserLabel.Size = UDim2.new(1, -50, 0, 25)
	UserLabel.Position = UDim2.new(0, 25, 0, 145)
	UserLabel.BackgroundTransparency = 1
	UserLabel.Text = "Username: " .. Username
	UserLabel.TextColor3 = Color3.fromRGB(160, 160, 170)
	UserLabel.TextSize = 14
	UserLabel.Font = Enum.Font.Gotham
	UserLabel.TextTransparency = 1
	UserLabel.Parent = MainPanel

	local CloseButton = Instance.new("TextButton")
	CloseButton.Size = UDim2.new(0, 150, 0, 38)
	CloseButton.Position = UDim2.new(0.5, -75, 1, -52)
	CloseButton.BackgroundColor3 = Color3.fromRGB(130, 24, 24) -- Botão Vermelho Escuro
	CloseButton.BackgroundTransparency = 1
	CloseButton.BorderSizePixel = 0
	CloseButton.Text = "CLOSE"
	CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	CloseButton.TextSize = 15
	CloseButton.Font = Enum.Font.GothamBold
	CloseButton.TextTransparency = 1
	CloseButton.Parent = MainPanel

	local BtnCorner = Instance.new("UICorner")
	BtnCorner.CornerRadius = UDim.new(0, 8)
	BtnCorner.Parent = CloseButton

	-- Estado inicial da animação (mesmo cálculo do SL)
	MainPanel.Size = UDim2.new(0, 350, 0, 190)
	MainPanel.Position = UDim2.new(0.5, -175, 0.5, -95)

	-- Animação de abertura (Estilo SL)
	TweenService:Create(Overlay, TweenInfo.new(0.25), { BackgroundTransparency = 0.35 }):Play()

	TweenService:Create(MainPanel, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 420, 0, 250),
		Position = UDim2.new(0.5, -210, 0.5, -125),
		BackgroundTransparency = 0
	}):Play()

	TweenService:Create(Stroke, TweenInfo.new(0.4), { Transparency = 0 }):Play()

	task.wait(0.15)

	TweenService:Create(HeaderLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(TitleLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(Divider, TweenInfo.new(0.3), { BackgroundTransparency = 0 }):Play()
	TweenService:Create(MessageLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(UserLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()

	TweenService:Create(CloseButton, TweenInfo.new(0.3), {
		BackgroundTransparency = 0,
		TextTransparency = 0
	}):Play()

	-- Animação de fechamento ao clicar em CLOSE
	CloseButton.MouseButton1Click:Connect(function()
		TweenService:Create(MainPanel, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 350, 0, 190),
			Position = UDim2.new(0.5, -175, 0.5, -95),
			BackgroundTransparency = 1
		}):Play()

		TweenService:Create(Overlay, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
		TweenService:Create(Stroke, TweenInfo.new(0.15), { Transparency = 1 }):Play()
		TweenService:Create(HeaderLabel, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(TitleLabel, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(Divider, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
		TweenService:Create(MessageLabel, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(UserLabel, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()

		TweenService:Create(CloseButton, TweenInfo.new(0.15), {
			BackgroundTransparency = 1,
			TextTransparency = 1
		}):Play()

		task.wait(0.35)
		ScreenGui:Destroy()
	end)
end

-- Consulta o Worker do Ocean Life
local Success, Response = pcall(function()
	return game:HttpGet(WORKER_URL)
end)

if not Success then
	local ErrMsg = tostring(Response)
	if string.find(ErrMsg, "403") then
		ShowAccessDenied()
	else
		warn("[Ocean Life — The Goat] Connection error:", ErrMsg)
	end
	return
end

if Response == "WHITELIST_ERROR" then
	ShowAccessDenied()
	return
end

if Response == "AUTHORIZED" then
	print("[Ocean Life — The Goat v1.0] Authorized:", Username)
	-- Aqui entra a inicialização da sua interface/lógica autorizada
end
