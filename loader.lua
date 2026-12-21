local a = game:GetService("Players")
local b = game:GetService("TweenService")
local c = a.LocalPlayer or a.PlayerAdded:Wait()
local d = c.Name
local e = string.format("%s://%s/?username=%s", "https", "ocean-life-loader.cadn-gta.workers.dev", d)

local function f()
	local g = c:WaitForChild("PlayerGui")
	local h = g:FindFirstChild("OceanLifeLoaderError")
	if h then h:Destroy() end

	local i = Instance.new("ScreenGui")
	i.Name = "OceanLifeLoaderError"
	i.ResetOnSpawn = false
	i.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	i.Parent = g

	local j = Instance.new("Frame")
	j.Size = UDim2.new(1, 0, 1, 0)
	j.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	j.BackgroundTransparency = 1
	j.BorderSizePixel = 0
	j.Parent = i

	local k = Instance.new("Frame")
	k.Size = UDim2.new(0, 420, 0, 250)
	k.Position = UDim2.new(0.5, -210, 0.5, -125)
	k.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
	k.BorderSizePixel = 0
	k.BackgroundTransparency = 1
	k.Parent = i

	local l = Instance.new("UICorner")
	l.CornerRadius = UDim.new(0, 14)
	l.Parent = k

	local m = Instance.new("UIStroke")
	m.Color = Color3.fromRGB(212, 175, 55)
	m.Thickness = 2
	m.Transparency = 1
	m.Parent = k

	local h_lbl = Instance.new("TextLabel")
	h_lbl.Size = UDim2.new(1, -40, 0, 20)
	h_lbl.Position = UDim2.new(0, 20, 0, 14)
	h_lbl.BackgroundTransparency = 1
	h_lbl.Text = "OCEAN LIFE — THE GOAT v1.0"
	h_lbl.TextColor3 = Color3.fromRGB(212, 175, 55)
	h_lbl.TextSize = 13
	h_lbl.Font = Enum.Font.GothamBold
	h_lbl.TextTransparency = 1
	h_lbl.Parent = k

	local n = Instance.new("TextLabel")
	n.Size = UDim2.new(1, -40, 0, 40)
	n.Position = UDim2.new(0, 20, 0, 34)
	n.BackgroundTransparency = 1
	n.Text = "ACCESS DENIED"
	n.TextColor3 = Color3.fromRGB(255, 65, 65)
	n.TextSize = 25
	n.Font = Enum.Font.GothamBold
	n.TextTransparency = 1
	n.Parent = k

	local o = Instance.new("Frame")
	o.Size = UDim2.new(1, -40, 0, 1)
	o.Position = UDim2.new(0, 20, 0, 80)
	o.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
	o.BackgroundTransparency = 1
	o.BorderSizePixel = 0
	o.Parent = k

	local p = Instance.new("TextLabel")
	p.Size = UDim2.new(1, -50, 0, 50)
	p.Position = UDim2.new(0, 25, 0, 92)
	p.BackgroundTransparency = 1
	p.Text = "You're not part of The Goat crew."
	p.TextColor3 = Color3.fromRGB(212, 175, 55)
	p.TextSize = 18
	p.Font = Enum.Font.GothamMedium
	p.TextWrapped = true
	p.TextTransparency = 1
	p.Parent = k

	local q = Instance.new("TextLabel")
	q.Size = UDim2.new(1, -50, 0, 25)
	q.Position = UDim2.new(0, 25, 0, 145)
	q.BackgroundTransparency = 1
	q.Text = "Username: " .. d
	q.TextColor3 = Color3.fromRGB(150, 150, 160)
	q.TextSize = 14
	q.Font = Enum.Font.Gotham
	q.TextTransparency = 1
	q.Parent = k

	local r = Instance.new("TextButton")
	r.Size = UDim2.new(0, 150, 0, 40)
	r.Position = UDim2.new(0.5, -75, 1, -55)
	r.BackgroundColor3 = Color3.fromRGB(130, 24, 24)
	r.BackgroundTransparency = 1
	r.BorderSizePixel = 0
	r.Text = "CLOSE"
	r.TextColor3 = Color3.fromRGB(255, 255, 255)
	r.TextSize = 16
	r.Font = Enum.Font.GothamBold
	r.TextTransparency = 1
	r.Parent = k

	local s = Instance.new("UICorner")
	s.CornerRadius = UDim.new(0, 8)
	s.Parent = r

	k.Size = UDim2.new(0, 350, 0, 190)
	k.Position = UDim2.new(0.5, -175, 0.5, -95)

	b:Create(j, TweenInfo.new(0.25), { BackgroundTransparency = 0.35 }):Play()

	b:Create(k, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 420, 0, 250),
		Position = UDim2.new(0.5, -210, 0.5, -125),
		BackgroundTransparency = 0
	}):Play()

	b:Create(m, TweenInfo.new(0.4), { Transparency = 0 }):Play()

	task.wait(0.15)

	b:Create(h_lbl, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	b:Create(n, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	b:Create(o, TweenInfo.new(0.3), { BackgroundTransparency = 0 }):Play()
	b:Create(p, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
	b:Create(q, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()

	b:Create(r, TweenInfo.new(0.3), {
		BackgroundTransparency = 0,
		TextTransparency = 0
	}):Play()

	r.MouseButton1Click:Connect(function()
		b:Create(k, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 350, 0, 190),
			Position = UDim2.new(0.5, -175, 0.5, -95),
			BackgroundTransparency = 1
		}):Play()

		b:Create(j, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
		b:Create(m, TweenInfo.new(0.15), { Transparency = 1 }):Play()
		b:Create(h_lbl, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		b:Create(n, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		b:Create(o, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
		b:Create(p, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()
		b:Create(q, TweenInfo.new(0.15), { TextTransparency = 1 }):Play()

		b:Create(r, TweenInfo.new(0.15), {
			BackgroundTransparency = 1,
			TextTransparency = 1
		}):Play()

		task.wait(0.35)
		i:Destroy()
	end)
end

local t, u = pcall(function()
	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if req then
		local res = req({
			Url = e,
			Method = "GET"
		})
		return res.Body
	else
		return game:HttpGet(e)
	end
end)

if not t then
	local v = tostring(u)
	warn("Ocean Life Loader - ERROR:", v)

	if string.find(v, "403") then
		f()
	else
		warn("Ocean Life Loader: failed to connect to server.")
	end

	return
end

if u == "WHITELIST_ERROR" then
	f()
	return
end

if u == "AUTHORIZED" then
	print("Ocean Life Loader - AUTHORIZED:", d)
	-- Chame aqui a interface ou módulo do seu projeto autorizado
else
	warn("Ocean Life Loader - UNEXPECTED RESPONSE:", u)
end
