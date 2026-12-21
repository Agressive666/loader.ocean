local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Username = LocalPlayer.Name

local Domain = "ocean-life-loader.cadn-gta.workers.dev"
local WorkerUrl = "https://" .. Domain .. "/?username=" .. Username

local function ShowAccessDenied()
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	local OldGui = PlayerGui:FindFirstChild("OceanLifeLoaderError")
	if OldGui then OldGui:Destroy() end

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

	local MainFrame = Instance.new("Frame")
	MainFrame.Size = UDim2.new(0, 420, 0, 250)
	MainFrame.Position = UDim2.new(0.5, -210, 0.5, -125)
	MainFrame.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
	MainFrame.BorderSizePixel = 0
	MainFrame.BackgroundTransparency = 1
	MainFrame.Parent = ScreenGui

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0, 14)
	Corner.Parent = MainFrame

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(212, 175, 55)
	Stroke.Thickness = 2
	Stroke.Transparency = 1
	Stroke.Parent = MainFrame

	local Header = Instance.new("TextLabel")
	Header.Size = UDim2.new(1, -40, 0, 20)
	Header.Position = UDim2.new(0, 20, 0, 14)
	Header.BackgroundTransparency = 1
	Header.Text = "OCEAN LIFE — THE GOAT v1.0"
	Header.TextColor3 = Color3.fromRGB(212, 175, 55)
	Header.TextSize = 13
	Header.Font = Enum.Font.GothamBold
	Header.TextTransparency = 1
	Header.Parent = MainFrame

	local Title = Instance.new("TextLabel")
	Title.Size = UDim2.new(1, -40, 0, 40)
	Title.Position = UDim2.new(0, 20, 0, 34)
	Title.BackgroundTransparency = 1
	Title.Text = "ACCESS DENIED"
	Title.TextColor3 = Color3.fromRGB(255, 65, 65)
	Title.TextSize = 25
	Title.Font = Enum.Font.GothamBold
	Title.TextTransparency = 1
	Title.Parent = MainFrame

	local Line = Instance.new("Frame")
	Line.Size = UDim2.new(1, -40, 0, 1)
	Line.Position = UDim2.new(0, 20, 0, 80)
	Line.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
	Line.BackgroundTransparency = 1
	Line.BorderSizePixel = 0
	Line.Parent = MainFrame

	local Message = Instance.new("TextLabel")
	Message.Size = UDim2.new(1, -50, 0, 50)
	Message.Position = UDim2.new(0, 25, 0, 92)
	Message.BackgroundTransparency = 1
	Message.Text = "You're not part of The Goat crew."
	Message.TextColor3 = Color3.fromRGB(212, 175, 55)
	Message.TextSize = 18
	Message.Font = Enum.Font.GothamMedium
	Message.TextWrapped = true
	Message.TextTransparency = 1
	Message.Parent = MainFrame

	local UserLabel = Instance.new("TextLabel")
	UserLabel.Size = UDim2.new(1, -50, 0, 25)
	UserLabel.Position = UDim2.new(0, 25, 0, 145)
	UserLabel.BackgroundTransparency = 1
	UserLabel.Text = "Username: " .. Username
	UserLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
	UserLabel.TextSize = 14
	UserLabel.Font = Enum.Font.Gotham
	UserLabel.TextTransparency = 1
	UserLabel.Parent = MainFrame

	local CloseBtn = Instance.new("TextButton")
	CloseBtn.Size = UDim2.new(0, 150, 0, 40)
	CloseBtn.Position = UDim2.new(0.5, -75, 1, -55)
	CloseBtn.BackgroundColor3 = Color3.fromRGB(130, 24, 24)
	CloseBtn.BackgroundTransparency = 1
	CloseBtn.BorderSizePixel = 0
	CloseBtn.Text = "CLOSE"
	CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	CloseBtn.TextSize = 16
	CloseBtn.Font = Enum.Font.GothamBold
	CloseBtn.TextTransparency = 1
	CloseBtn.Parent = MainFrame

	local BtnCorner = Instance.new("UICorner")
	BtnCorner.CornerRadius = UDim.new(0, 8)
	BtnCorner.Parent = CloseBtn

	MainFrame.Size = UDim2.new(0, 350, 0, 190)
	MainFrame.Position = UDim2.new(0.5, -175, 0.5, -95)

	TweenService:Create(Overlay, TweenInfo.new(0.25), { BackgroundTransparency = 0.35 }):Play()
	TweenService:Create(MainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 420, 0, 250),
		Position = UDim2.new(0.5, -210, 0.5, -125),
		BackgroundTransparency = 0
	}):Play()
	TweenService:Create(Stroke, TweenInfo.new(0.4), { Transparency = 0 }):Play()

	task.wait(0.15)

	TweenService:Create(Header, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(Title, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(Line, TweenInfo.new(0.3), { BackgroundTransparency = 0 }):Play()
	TweenService:Create(Message, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(UserLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	TweenService:Create(CloseBtn, TweenInfo.new(0.3), { BackgroundTransparency = 0, TextTransparency = 0 }):Play()

	CloseBtn.MouseButton1Click:Connect(function()
		TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 350, 0, 190),
			Position = UDim2.new(0.5, -175, 0.5, -95),
			BackgroundTransparency = 1
		}):Play()

		TweenService:Create(Overlay, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
		TweenService:Create(Stroke, TweenInfo.new(0.15), { Transparency = 1 }):Play()
		TweenService:Create(Header, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(Title, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(Line, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
		TweenService:Create(Message, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(UserLabel, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		TweenService:Create(CloseBtn, TweenInfo.new(0.15), { BackgroundTransparency = 1, TextTransparency = 1 }):Play()

		task.wait(0.35)
		ScreenGui:Destroy()
	end)
end

local Success, Response = pcall(function()
	local Req = (syn and syn.request) or (http and http.request) or http_request or request
	if Req then
		return Req({ Url = WorkerUrl, Method = "GET" }).Body
	end
	return game:HttpGet(WorkerUrl)
end)

if not Success then
	if string.find(tostring(Response), "403") then
		ShowAccessDenied()
	else
		warn("[Ocean Life — The Goat] Connection error:", Response)
	end
	return
end

if Response == "WHITELIST_ERROR" then
	ShowAccessDenied()
	return
end

if Response == "AUTHORIZED" then
	print("[Ocean Life — The Goat v1.0] Authorized:", Username)
	-- Interface ou módulo próprio autorizado aqui
end
