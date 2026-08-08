-- [[ 🌙 LUN4R GUI - ULTIMATE MIDNIGHT EDITION (v3 - Dynamic Binds & Overhauled Shatter) ]]
local Success, Err = pcall(function()
	local Players = game:GetService("Players")
	local CoreGui = game:GetService("CoreGui")
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local Lighting = game:GetService("Lighting")

	local LocalPlayer = Players.LocalPlayer
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

	if PlayerGui:FindFirstChild("Lun4rMenu") then
		PlayerGui.Lun4rMenu:Destroy()
	end

	-- ScreenGui Setup
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "Lun4rMenu"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = PlayerGui

	-- ==========================================
	-- BOOT SEQUENCE / LOADING SCREEN
	-- ==========================================
	local LoaderFrame = Instance.new("Frame")
	LoaderFrame.Size = UDim2.new(0, 350, 0, 120)
	LoaderFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	LoaderFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	LoaderFrame.BackgroundColor3 = Color3.fromRGB(8, 12, 18)
	LoaderFrame.BorderSizePixel = 0
	LoaderFrame.ClipsDescendants = true
	LoaderFrame.Parent = ScreenGui
	Instance.new("UICorner", LoaderFrame).CornerRadius = UDim.new(0, 8)

	local LoaderStroke = Instance.new("UIStroke")
	LoaderStroke.Color = Color3.fromRGB(0, 150, 255)
	LoaderStroke.Thickness = 1.5
	LoaderStroke.Transparency = 0.5
	LoaderStroke.Parent = LoaderFrame

	local LoaderTitle = Instance.new("TextLabel")
	LoaderTitle.Size = UDim2.new(1, 0, 0, 30)
	LoaderTitle.Position = UDim2.new(0, 0, 0, 15)
	LoaderTitle.Text = "LUN4R INITIALIZING"
	LoaderTitle.TextColor3 = Color3.fromRGB(240, 245, 255)
	LoaderTitle.TextSize = 16
	LoaderTitle.Font = Enum.Font.GothamBold
	LoaderTitle.BackgroundTransparency = 1
	LoaderTitle.Parent = LoaderFrame

	local LoaderStatus = Instance.new("TextLabel")
	LoaderStatus.Size = UDim2.new(1, -40, 0, 20)
	LoaderStatus.Position = UDim2.new(0, 20, 0, 50)
	LoaderStatus.Text = "Starting up..."
	LoaderStatus.TextColor3 = Color3.fromRGB(150, 180, 210)
	LoaderStatus.TextSize = 12
	LoaderStatus.Font = Enum.Font.Gotham
	LoaderStatus.TextXAlignment = Enum.TextXAlignment.Left
	LoaderStatus.BackgroundTransparency = 1
	LoaderStatus.Parent = LoaderFrame

	local LoaderPercent = Instance.new("TextLabel")
	LoaderPercent.Size = UDim2.new(1, -40, 0, 20)
	LoaderPercent.Position = UDim2.new(0, 20, 0, 50)
	LoaderPercent.Text = "0%"
	LoaderPercent.TextColor3 = Color3.fromRGB(0, 220, 255)
	LoaderPercent.TextSize = 12
	LoaderPercent.Font = Enum.Font.GothamBold
	LoaderPercent.TextXAlignment = Enum.TextXAlignment.Right
	LoaderPercent.BackgroundTransparency = 1
	LoaderPercent.Parent = LoaderFrame

	local BarBg = Instance.new("Frame")
	BarBg.Size = UDim2.new(1, -40, 0, 6)
	BarBg.Position = UDim2.new(0, 20, 0, 80)
	BarBg.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	BarBg.BorderSizePixel = 0
	BarBg.Parent = LoaderFrame
	Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

	local BarFill = Instance.new("Frame")
	BarFill.Size = UDim2.new(0, 0, 1, 0)
	BarFill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
	BarFill.BorderSizePixel = 0
	BarFill.Parent = BarBg
	Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

	-- ==========================================
	-- MAIN WINDOW (HIDDEN INITIALLY)
	-- ==========================================
	local GlowFrame = Instance.new("Frame")
	GlowFrame.Size = UDim2.new(0, 0, 0, 0)
	GlowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	GlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	GlowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	GlowFrame.BackgroundTransparency = 1
	GlowFrame.Visible = false
	GlowFrame.Parent = ScreenGui
	Instance.new("UICorner", GlowFrame).CornerRadius = UDim.new(0, 10)

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainFrame"
	MainFrame.Size = UDim2.new(1, 0, 1, 0)
	MainFrame.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
	MainFrame.BorderSizePixel = 0
	MainFrame.Active = true
	MainFrame.Draggable = true
	MainFrame.ClipsDescendants = true
	MainFrame.Parent = GlowFrame
	Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

	local MainOutline = Instance.new("UIStroke")
	MainOutline.Thickness = 2
	MainOutline.Color = Color3.fromRGB(255, 255, 255)
	MainOutline.Parent = MainFrame
	local OutlineGradient = Instance.new("UIGradient")
	OutlineGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 30, 60)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 255))
	})
	OutlineGradient.Rotation = 45
	OutlineGradient.Parent = MainOutline

	-- ==========================================
	-- AMBIENT ICY GLOW & SNOW ANIMATION
	-- ==========================================
	local AmbientGlow = Instance.new("Frame")
	AmbientGlow.Size = UDim2.new(1, 0, 1, 0)
	AmbientGlow.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	AmbientGlow.BackgroundTransparency = 0.85
	AmbientGlow.ZIndex = 0
	AmbientGlow.Parent = MainFrame
	Instance.new("UICorner", AmbientGlow).CornerRadius = UDim.new(0, 10)
	
	local SnowContainer = Instance.new("Frame")
	SnowContainer.Size = UDim2.new(1, 0, 1, 0)
	SnowContainer.BackgroundTransparency = 1
	SnowContainer.ZIndex = 0
	SnowContainer.ClipsDescendants = true
	SnowContainer.Parent = MainFrame
	
	task.spawn(function()
		while true do
			TweenService:Create(AmbientGlow, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.95}):Play()
			task.wait(3)
			TweenService:Create(AmbientGlow, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.85}):Play()
			task.wait(3)
		end
	end)

	task.spawn(function()
		while true do
			local flake = Instance.new("Frame")
			flake.Size = UDim2.new(0, math.random(2, 5), 0, math.random(2, 5))
			flake.Position = UDim2.new(math.random(0, 100)/100, 0, 1.1, 0)
			flake.BackgroundColor3 = Color3.fromRGB(200, 240, 255)
			flake.BackgroundTransparency = math.random(40, 80)/100
			flake.BorderSizePixel = 0
			flake.ZIndex = 1
			flake.Parent = SnowContainer
			Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)
			
			local duration = math.random(6, 12)
			local targetX = flake.Position.X.Scale + math.random(-20, 20)/100
			
			local tween = TweenService:Create(flake, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
				Position = UDim2.new(targetX, 0, -0.1, 0),
				BackgroundTransparency = 1
			})
			tween:Play()
			tween.Completed:Connect(function() flake:Destroy() end)
			task.wait(math.random(2, 6) / 10)
		end
	end)

	-- ==========================================
	-- OVERHAULED ICY SHATTER CLOSE EFFECT
	-- ==========================================
	local function PlayIcyShatterEffect(onComplete)
		-- 1. Freeze Over Phase
		local FrostOverlay = Instance.new("Frame")
		FrostOverlay.Size = UDim2.new(1, 0, 1, 0)
		FrostOverlay.BackgroundColor3 = Color3.fromRGB(220, 255, 255)
		FrostOverlay.BackgroundTransparency = 1
		FrostOverlay.ZIndex = 100
		FrostOverlay.Parent = MainFrame
		Instance.new("UICorner", FrostOverlay).CornerRadius = UDim.new(0, 10)

		TweenService:Create(FrostOverlay, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0
		}):Play()
		TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundColor3 = Color3.fromRGB(150, 220, 255)
		}):Play()
		
		task.wait(0.35)
		MainFrame.Visible = false

		-- 2. Visual Effects Containers
		local FXContainer = Instance.new("Frame")
		FXContainer.Size = GlowFrame.Size
		FXContainer.Position = GlowFrame.Position
		FXContainer.AnchorPoint = GlowFrame.AnchorPoint
		FXContainer.BackgroundTransparency = 1
		FXContainer.Parent = ScreenGui

		-- Central Flash
		local Flash = Instance.new("Frame")
		Flash.Size = UDim2.new(0, 0, 0, 0)
		Flash.Position = UDim2.new(0.5, 0, 0.5, 0)
		Flash.AnchorPoint = Vector2.new(0.5, 0.5)
		Flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Flash.Parent = FXContainer
		Instance.new("UICorner", Flash).CornerRadius = UDim.new(1, 0)
		
		-- Expanding Shockwave
		local Shockwave = Instance.new("Frame")
		Shockwave.Size = UDim2.new(0, 0, 0, 0)
		Shockwave.Position = UDim2.new(0.5, 0, 0.5, 0)
		Shockwave.AnchorPoint = Vector2.new(0.5, 0.5)
		Shockwave.BackgroundTransparency = 1
		Shockwave.Parent = FXContainer
		Instance.new("UICorner", Shockwave).CornerRadius = UDim.new(1, 0)
		local SWStroke = Instance.new("UIStroke", Shockwave)
		SWStroke.Color = Color3.fromRGB(0, 255, 255)
		SWStroke.Thickness = 4

		-- Animate Flash & Shockwave
		TweenService:Create(Flash, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(1.2, 0, 1.2, 0), BackgroundTransparency = 1
		}):Play()
		TweenService:Create(Shockwave, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			Size = UDim2.new(1.8, 0, 1.8, 0)
		}):Play()
		TweenService:Create(SWStroke, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			Transparency = 1, Thickness = 0
		}):Play()

		-- 3. Dynamic Shatter Phase (Radial Burst)
		local shardCount = 45
		local colors = {Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 220, 255), Color3.fromRGB(0, 180, 255), Color3.fromRGB(50, 100, 150)}
		
		for i = 1, shardCount do
			local shard = Instance.new("Frame")
			local isSplinter = math.random(1, 3) == 1
			-- Varied shapes (splinters vs chunks)
			if isSplinter then
				shard.Size = UDim2.new(0, math.random(4, 10), 0, math.random(30, 80))
			else
				local s = math.random(15, 45)
				shard.Size = UDim2.new(0, s, 0, s)
			end
			
			shard.Position = UDim2.new(0.5, 0, 0.5, 0)
			shard.AnchorPoint = Vector2.new(0.5, 0.5)
			shard.Rotation = math.random(-180, 180)
			shard.BackgroundColor3 = colors[math.random(1, #colors)]
			shard.BackgroundTransparency = 0.1
			shard.BorderSizePixel = 0
			shard.ZIndex = 100
			shard.Parent = FXContainer
			
			local shardGlow = Instance.new("UIStroke", shard)
			shardGlow.Color = Color3.fromRGB(0, 255, 255)
			shardGlow.Thickness = 1
			shardGlow.Transparency = 0.2
			
			-- Radial trajectory math
			local angle = math.rad(math.random(0, 360))
			local distance = math.random(200, 800)
			local targetX = 0.5 + (math.cos(angle) * (distance / GlowFrame.AbsoluteSize.X))
			local targetY = 0.5 + (math.sin(angle) * (distance / GlowFrame.AbsoluteSize.Y))
			
			local duration = math.random(60, 140) / 100
			local targetRot = shard.Rotation + (math.random(-720, 720))
			
			TweenService:Create(shard, TweenInfo.new(duration, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Position = UDim2.new(targetX, 0, targetY, 0),
				Rotation = targetRot,
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 0, 0, 0) -- Shrink as they fly
			}):Play()
			
			TweenService:Create(shardGlow, TweenInfo.new(duration * 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Transparency = 1
			}):Play()
		end

		task.wait(1.5)
		if onComplete then onComplete() end
	end

	-- ==========================================
	-- FLOATING MINIMIZED WIDGET
	-- ==========================================
	local FloatingL = Instance.new("TextButton")
	FloatingL.Size = UDim2.new(0, 0, 0, 0)
	FloatingL.Position = UDim2.new(0, 30, 0, 30)
	FloatingL.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
	FloatingL.Text = "L"
	FloatingL.TextColor3 = Color3.fromRGB(0, 220, 255)
	FloatingL.Font = Enum.Font.GothamBold
	FloatingL.TextSize = 28
	FloatingL.AutoButtonColor = false
	FloatingL.Draggable = true
	FloatingL.Visible = false
	FloatingL.Parent = ScreenGui
	Instance.new("UICorner", FloatingL).CornerRadius = UDim.new(1, 0)
	local FloatGlow = Instance.new("UIStroke")
	FloatGlow.Color = Color3.fromRGB(0, 220, 255)
	FloatGlow.Thickness = 2
	FloatGlow.Transparency = 0.2
	FloatGlow.Parent = FloatingL

	-- ==========================================
	-- TOP RIGHT CONTROLS & WARNING
	-- ==========================================
	local TopControls = Instance.new("Frame")
	TopControls.Size = UDim2.new(0, 100, 0, 24)
	TopControls.Position = UDim2.new(1, -110, 0, 12)
	TopControls.BackgroundTransparency = 1
	TopControls.ZIndex = 5
	TopControls.Parent = MainFrame

	local function CreateTopBtn(name, text, posOffset, hoverColor)
		local btn = Instance.new("TextButton")
		btn.Name = name
		btn.Size = UDim2.new(0, 24, 0, 24)
		btn.Position = UDim2.new(0, posOffset, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 25, 35)
		btn.BackgroundTransparency = 0.5
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(180, 200, 220)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.AutoButtonColor = false
		btn.ZIndex = 5
		btn.Parent = TopControls
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local strk = Instance.new("UIStroke", btn)
		strk.Color = Color3.fromRGB(255,255,255)
		strk.Transparency = 0.9
		btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor, TextColor3 = Color3.fromRGB(255,255,255), BackgroundTransparency = 0}):Play() end)
		btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 25, 35), TextColor3 = Color3.fromRGB(180, 200, 220), BackgroundTransparency = 0.5}):Play() end)
		return btn
	end

	local MinBtn = CreateTopBtn("MinBtn", "-", 0, Color3.fromRGB(0, 150, 255))
	local MaxBtn = CreateTopBtn("MaxBtn", "□", 34, Color3.fromRGB(0, 220, 255))
	local CloseBtn = CreateTopBtn("CloseBtn", "X", 68, Color3.fromRGB(255, 50, 50))

	local WarningOverlay = Instance.new("Frame")
	WarningOverlay.Size = UDim2.new(1, 0, 1, 0)
	WarningOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	WarningOverlay.BackgroundTransparency = 1
	WarningOverlay.ZIndex = 10
	WarningOverlay.Visible = false
	WarningOverlay.Parent = MainFrame

	local WarningBox = Instance.new("Frame")
	WarningBox.Size = UDim2.new(0, 0, 0, 0)
	WarningBox.Position = UDim2.new(0.5, 0, 0.5, 0)
	WarningBox.AnchorPoint = Vector2.new(0.5, 0.5)
	WarningBox.BackgroundColor3 = Color3.fromRGB(10, 14, 22)
	WarningBox.ZIndex = 11
	WarningBox.Parent = WarningOverlay
	Instance.new("UICorner", WarningBox).CornerRadius = UDim.new(0, 8)
	local WarnBoxStroke = Instance.new("UIStroke", WarningBox)
	WarnBoxStroke.Color = Color3.fromRGB(255, 60, 60)
	WarnBoxStroke.Thickness = 2

	local WarnTitle = Instance.new("TextLabel")
	WarnTitle.Size = UDim2.new(1, 0, 0, 40)
	WarnTitle.Position = UDim2.new(0, 0, 0, 10)
	WarnTitle.Text = "WARNING"
	WarnTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
	WarnTitle.Font = Enum.Font.GothamBold
	WarnTitle.TextSize = 22
	WarnTitle.BackgroundTransparency = 1
	WarnTitle.ZIndex = 12
	WarnTitle.Parent = WarningBox

	local WarnText = Instance.new("TextLabel")
	WarnText.Size = UDim2.new(1, -40, 0, 40)
	WarnText.Position = UDim2.new(0, 20, 0, 50)
	WarnText.Text = "Are you sure you want to close LUN4R? All unsaved settings may be lost."
	WarnText.TextColor3 = Color3.fromRGB(200, 210, 220)
	WarnText.Font = Enum.Font.GothamMedium
	WarnText.TextSize = 13
	WarnText.TextWrapped = true
	WarnText.BackgroundTransparency = 1
	WarnText.ZIndex = 12
	WarnText.Parent = WarningBox

	local CancelBtn = Instance.new("TextButton")
	CancelBtn.Size = UDim2.new(0, 110, 0, 35)
	CancelBtn.Position = UDim2.new(0, 30, 0, 105)
	CancelBtn.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
	CancelBtn.Text = "Cancel"
	CancelBtn.TextColor3 = Color3.fromRGB(180, 200, 220)
	CancelBtn.Font = Enum.Font.GothamBold
	CancelBtn.TextSize = 14
	CancelBtn.ZIndex = 12
	CancelBtn.AutoButtonColor = false
	CancelBtn.Parent = WarningBox
	Instance.new("UICorner", CancelBtn).CornerRadius = UDim.new(0, 6)
	
	local ConfirmCloseBtn = Instance.new("TextButton")
	ConfirmCloseBtn.Size = UDim2.new(0, 110, 0, 35)
	ConfirmCloseBtn.Position = UDim2.new(1, -140, 0, 105)
	ConfirmCloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	ConfirmCloseBtn.Text = "CLOSE"
	ConfirmCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	ConfirmCloseBtn.Font = Enum.Font.GothamBlack
	ConfirmCloseBtn.TextSize = 14
	ConfirmCloseBtn.ZIndex = 12
	ConfirmCloseBtn.AutoButtonColor = false
	ConfirmCloseBtn.Parent = WarningBox
	Instance.new("UICorner", ConfirmCloseBtn).CornerRadius = UDim.new(0, 6)
	local ConfirmStroke = Instance.new("UIStroke", ConfirmCloseBtn)
	ConfirmStroke.Color = Color3.fromRGB(255, 150, 150)
	ConfirmStroke.Thickness = 2
	
	CancelBtn.MouseEnter:Connect(function() TweenService:Create(CancelBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 45, 65)}):Play() end)
	CancelBtn.MouseLeave:Connect(function() TweenService:Create(CancelBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(20, 30, 45)}):Play() end)
	ConfirmCloseBtn.MouseEnter:Connect(function() TweenService:Create(ConfirmCloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 40, 40)}):Play() end)
	ConfirmCloseBtn.MouseLeave:Connect(function() TweenService:Create(ConfirmCloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 50, 50)}):Play() end)

	-- ==========================================
	-- SIDEBAR & BRANDING 
	-- ==========================================
	local Sidebar = Instance.new("Frame")
	Sidebar.Size = UDim2.new(0, 210, 1, 0)
	Sidebar.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	Sidebar.BackgroundTransparency = 0.4
	Sidebar.BorderSizePixel = 0
	Sidebar.ZIndex = 2
	Sidebar.Parent = MainFrame
	Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

	local BrandContainer = Instance.new("Frame")
	BrandContainer.Size = UDim2.new(1, 0, 0, 80)
	BrandContainer.Position = UDim2.new(0, 0, 0, 15)
	BrandContainer.BackgroundTransparency = 1
	BrandContainer.Parent = Sidebar

	local CrescentBody = Instance.new("Frame")
	CrescentBody.Size = UDim2.new(0, 40, 0, 40)
	CrescentBody.Position = UDim2.new(0.5, -20, 0.5, -20)
	CrescentBody.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	CrescentBody.BackgroundTransparency = 0.6 
	CrescentBody.ZIndex = 1
	CrescentBody.Parent = BrandContainer
	Instance.new("UICorner", CrescentBody).CornerRadius = UDim.new(1, 0)

	local CrescentCutout = Instance.new("Frame")
	CrescentCutout.Size = UDim2.new(0, 32, 0, 32)
	CrescentCutout.Position = UDim2.new(0, 12, 0, -4)
	CrescentCutout.BackgroundColor3 = Color3.fromRGB(8, 12, 18)
	CrescentCutout.BorderSizePixel = 0
	CrescentCutout.ZIndex = 1
	CrescentCutout.Parent = CrescentBody
	Instance.new("UICorner", CrescentCutout).CornerRadius = UDim.new(1, 0)

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(1, 0, 1, 0)
	TitleLabel.Position = UDim2.new(0, 0, 0, 0)
	TitleLabel.Text = "LUN4R"
	TitleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
	TitleLabel.TextSize = 22
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.ZIndex = 2
	TitleLabel.Parent = BrandContainer
	Instance.new("UIStroke", TitleLabel).Color = Color3.fromRGB(0, 220, 255)
	TitleLabel.UIStroke.Thickness = 1
	TitleLabel.UIStroke.Transparency = 0.5

	local TitleSub = Instance.new("Frame")
	TitleSub.Size = UDim2.new(0, 150, 0, 2)
	TitleSub.Position = UDim2.new(0.5, -75, 1, 5)
	TitleSub.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
	TitleSub.BorderSizePixel = 0
	TitleSub.Parent = BrandContainer
	Instance.new("UIStroke", TitleSub).Color = Color3.fromRGB(0, 220, 255)
	TitleSub.UIStroke.Thickness = 2
	TitleSub.UIStroke.Transparency = 0.7

	local NavList = Instance.new("ScrollingFrame")
	NavList.Size = UDim2.new(1, 0, 1, -110)
	NavList.Position = UDim2.new(0, 0, 0, 110)
	NavList.BackgroundTransparency = 1
	NavList.BorderSizePixel = 0
	NavList.CanvasSize = UDim2.new(0, 0, 0, 0)
	NavList.ScrollBarThickness = 3
	NavList.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
	NavList.Parent = Sidebar
	local NavLayout = Instance.new("UIListLayout")
	NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
	NavLayout.Padding = UDim.new(0, 6)
	NavLayout.Parent = NavList
	NavLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		NavList.CanvasSize = UDim2.new(0, 0, 0, NavLayout.AbsoluteContentSize.Y + 10)
	end)

	-- ==========================================
	-- CONTENT AREA & PAGES
	-- ==========================================
	local ContentArea = Instance.new("Frame")
	ContentArea.Size = UDim2.new(1, -220, 1, -20)
	ContentArea.Position = UDim2.new(0, 215, 0, 10)
	ContentArea.BackgroundTransparency = 1
	ContentArea.ClipsDescendants = true
	ContentArea.ZIndex = 2
	ContentArea.Parent = MainFrame

	local PageTitle = Instance.new("TextLabel")
	PageTitle.Size = UDim2.new(1, 0, 0, 35)
	PageTitle.Position = UDim2.new(0, 0, 0, 0)
	PageTitle.Text = "Aimbot"
	PageTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	PageTitle.TextSize = 24
	PageTitle.Font = Enum.Font.GothamBold
	PageTitle.TextXAlignment = Enum.TextXAlignment.Left
	PageTitle.BackgroundTransparency = 1
	PageTitle.Parent = ContentArea

	local Pages = {}
	local function CreatePageContainer()
		local container = Instance.new("ScrollingFrame")
		container.Size = UDim2.new(1, 0, 1, -55)
		container.Position = UDim2.new(0, 40, 0, 55) 
		container.BackgroundTransparency = 1
		container.BorderSizePixel = 0
		container.Visible = false
		container.CanvasSize = UDim2.new(0, 0, 0, 0)
		container.ScrollBarThickness = 4
		container.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
		container.Parent = ContentArea

		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 12)
		layout.Parent = container
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			container.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
		end)
		return container
	end

	Pages["Aimbot"] = CreatePageContainer()
	Pages["Triggerbot"] = CreatePageContainer()
	Pages["Visuals"] = CreatePageContainer()
	Pages["Player list"] = CreatePageContainer()
	Pages["Miscellaneous"] = CreatePageContainer()
	Pages["Credits"] = CreatePageContainer()

	Pages["Aimbot"].Visible = true
	Pages["Aimbot"].Position = UDim2.new(0, 0, 0, 55)

	-- ==========================================
	-- COMPONENT FACTORIES (TOGGLES, SLIDERS, KEYBINDS)
	-- ==========================================
	local function CreateToggle(parent, titleText, callback)
		local toggled = false
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, -10, 0, 45)
		frame.BackgroundColor3 = Color3.fromRGB(12, 20, 32)
		frame.Parent = parent
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
		Instance.new("UIStroke", frame).Color = Color3.fromRGB(25, 45, 70)

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -60, 1, 0)
		label.Position = UDim2.new(0, 15, 0, 0)
		label.BackgroundTransparency = 1
		label.Text = titleText
		label.TextColor3 = Color3.fromRGB(220, 230, 245)
		label.TextSize = 14
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = frame

		local box = Instance.new("TextButton")
		box.Size = UDim2.new(0, 22, 0, 22)
		box.Position = UDim2.new(1, -35, 0.5, -11)
		box.BackgroundColor3 = Color3.fromRGB(18, 30, 48)
		box.Text = ""
		box.AutoButtonColor = false
		box.Parent = frame
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
		local boxStroke = Instance.new("UIStroke", box)
		boxStroke.Color = Color3.fromRGB(0, 150, 255)
		boxStroke.Thickness = 1.5

		local check = Instance.new("Frame")
		check.Size = UDim2.new(0, 12, 0, 12)
		check.Position = UDim2.new(0.5, -6, 0.5, -6)
		check.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
		check.BackgroundTransparency = 1
		check.BorderSizePixel = 0
		check.Parent = box
		Instance.new("UICorner", check).CornerRadius = UDim.new(0, 2)

		box.MouseButton1Click:Connect(function()
			toggled = not toggled
			TweenService:Create(check, TweenInfo.new(0.2), {BackgroundTransparency = toggled and 0 or 1}):Play()
			TweenService:Create(box, TweenInfo.new(0.2), {BackgroundColor3 = toggled and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(18, 30, 48)}):Play()
			if callback then callback(toggled) end
		end)
	end

	-- KEYBIND COMPONENT
	local function CreateKeybind(parent, titleText, defaultKey, callback)
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, -10, 0, 45)
		frame.BackgroundColor3 = Color3.fromRGB(12, 20, 32)
		frame.Parent = parent
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
		Instance.new("UIStroke", frame).Color = Color3.fromRGB(25, 45, 70)

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -100, 1, 0)
		label.Position = UDim2.new(0, 15, 0, 0)
		label.BackgroundTransparency = 1
		label.Text = titleText .. " Bind"
		label.TextColor3 = Color3.fromRGB(180, 200, 220)
		label.TextSize = 13
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = frame

		local bindBtn = Instance.new("TextButton")
		bindBtn.Size = UDim2.new(0, 70, 0, 24)
		bindBtn.Position = UDim2.new(1, -85, 0.5, -12)
		bindBtn.BackgroundColor3 = Color3.fromRGB(20, 35, 55)
		bindBtn.Text = typeof(defaultKey) == "EnumItem" and defaultKey.Name or tostring(defaultKey)
		bindBtn.TextColor3 = Color3.fromRGB(0, 220, 255)
		bindBtn.Font = Enum.Font.GothamBold
		bindBtn.TextSize = 12
		bindBtn.AutoButtonColor = false
		bindBtn.Parent = frame
		Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 4)
		Instance.new("UIStroke", bindBtn).Color = Color3.fromRGB(0, 150, 255)

		local isBinding = false
		local connection = nil

		bindBtn.MouseButton1Click:Connect(function()
			if isBinding then return end
			isBinding = true
			bindBtn.Text = "..."
			bindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
			
			connection = UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Keyboard then
					local key = input.KeyCode
					bindBtn.Text = key.Name
					bindBtn.TextColor3 = Color3.fromRGB(0, 220, 255)
					if callback then callback(key) end
					
					isBinding = false
					connection:Disconnect()
				end
			end)
		end)
	end

	local function CreateSlider(parent, titleText, minVal, maxVal, defaultVal, callback)
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, -10, 0, 60)
		frame.BackgroundColor3 = Color3.fromRGB(12, 20, 32)
		frame.Parent = parent
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
		Instance.new("UIStroke", frame).Color = Color3.fromRGB(25, 45, 70)

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -70, 0, 25)
		label.Position = UDim2.new(0, 15, 0, 5)
		label.BackgroundTransparency = 1
		label.Text = titleText
		label.TextColor3 = Color3.fromRGB(220, 230, 245)
		label.TextSize = 14
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = frame

		local valLabel = Instance.new("TextLabel")
		valLabel.Size = UDim2.new(0, 50, 0, 25)
		valLabel.Position = UDim2.new(1, -65, 0, 5)
		valLabel.BackgroundTransparency = 1
		valLabel.Text = tostring(defaultVal)
		valLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
		valLabel.TextSize = 14
		valLabel.Font = Enum.Font.GothamBold
		valLabel.TextXAlignment = Enum.TextXAlignment.Right
		valLabel.Parent = frame

		local sliderBg = Instance.new("Frame")
		sliderBg.Size = UDim2.new(1, -30, 0, 6)
		sliderBg.Position = UDim2.new(0, 15, 0, 40)
		sliderBg.BackgroundColor3 = Color3.fromRGB(18, 30, 48)
		sliderBg.BorderSizePixel = 0
		sliderBg.Parent = frame
		Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1, 0)

		local sliderFill = Instance.new("Frame")
		sliderFill.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
		sliderFill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
		sliderFill.BorderSizePixel = 0
		sliderFill.Parent = sliderBg
		Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)

		local dragging = false
		local function updateSlider(input)
			local pos = math.clamp((input.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
			local val = math.floor(minVal + ((maxVal - minVal) * pos))
			sliderFill.Size = UDim2.new(pos, 0, 1, 0)
			valLabel.Text = tostring(val)
			if callback then callback(val) end
		end

		sliderBg.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				updateSlider(input)
			end
		end)

		RunService.RenderStepped:Connect(function()
			if dragging then
				local mouse = UserInputService:GetMouseLocation()
				local pos = math.clamp((mouse.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
				local val = math.floor(minVal + ((maxVal - minVal) * pos))
				sliderFill.Size = UDim2.new(pos, 0, 1, 0)
				valLabel.Text = tostring(val)
				if callback then callback(val) end
			end
		end)

		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
			end
		end)
	end

	-- ==========================================
	-- POPULATE SECTIONS (WITH NEW BINDS & SLIDERS)
	-- ==========================================
	-- AIMBOT
	CreateToggle(Pages["Aimbot"], "Enable Aimbot", function(v) end)
	CreateKeybind(Pages["Aimbot"], "Aimbot Toggle", Enum.KeyCode.F, function(key) end)

	CreateToggle(Pages["Aimbot"], "Silent Aim", function(v) end)
	CreateKeybind(Pages["Aimbot"], "Silent Aim Toggle", Enum.KeyCode.G, function(key) end)

	CreateToggle(Pages["Aimbot"], "Show FOV", function(v) end)
	CreateKeybind(Pages["Aimbot"], "Show FOV Toggle", Enum.KeyCode.H, function(key) end)

	CreateToggle(Pages["Aimbot"], "Enable Prediction", function(v) end)
	CreateKeybind(Pages["Aimbot"], "Prediction Toggle", Enum.KeyCode.J, function(key) end)

	CreateSlider(Pages["Aimbot"], "FOV Size (Big/Small)", 10, 500, 120, function(v) end)
	CreateSlider(Pages["Aimbot"], "Smoothing (Weak/Strong)", 1, 20, 5, function(v) end)
	CreateSlider(Pages["Aimbot"], "Prediction Amount", 1, 100, 15, function(v) end)

	-- TRIGGERBOT
	CreateToggle(Pages["Triggerbot"], "Enable Triggerbot", function(v) end)
	CreateKeybind(Pages["Triggerbot"], "Triggerbot Toggle", Enum.KeyCode.T, function(key) end)
	CreateSlider(Pages["Triggerbot"], "Shot Delay (ms)", 0, 1000, 50, function(v) end)

	-- VISUALS
	CreateToggle(Pages["Visuals"], "Player ESP Box", function(v) end)
	CreateToggle(Pages["Visuals"], "Health Bars", function(v) end)
	CreateToggle(Pages["Visuals"], "Name Tags", function(v) end)
	CreateToggle(Pages["Visuals"], "Distance ESP", function(v) end)
	CreateToggle(Pages["Visuals"], "Weapon ESP", function(v) end)
	CreateToggle(Pages["Visuals"], "Chams / Fill", function(v) end)

	-- PLAYER LIST
	CreateToggle(Pages["Player list"], "Highlight Target Players", function(v) end)
	CreateToggle(Pages["Player list"], "Auto-Spectate Mode", function(v) end)

	-- MISCELLANEOUS
	CreateToggle(Pages["Miscellaneous"], "Auto Bunnyhop", function(v) end)
	CreateToggle(Pages["Miscellaneous"], "Infinite Jump", function(v) end)
	CreateSlider(Pages["Miscellaneous"], "Walkspeed Multiplier", 1, 5, 1, function(v) end)

	-- CREDITS
	local function CreateCreditText(parent, text, isMain)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 25)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = isMain and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 200, 220)
		lbl.TextSize = isMain and 16 or 14
		lbl.Font = isMain and Enum.Font.GothamBold or Enum.Font.Gotham
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = parent
		return lbl
	end
	CreateCreditText(Pages["Credits"], "Lead Developer & Visionary: SimonTheGreat", true)
	CreateCreditText(Pages["Credits"], "MT: Built & Upgraded the GUI (v3)", true)
	CreateCreditText(Pages["Credits"], "----------------------------------------", false)
	CreateCreditText(Pages["Credits"], "Make sure to support me or check me out on:", false)

	local CreditsLink = Instance.new("TextBox")
	CreditsLink.Size = UDim2.new(1, -20, 0, 35)
	CreditsLink.BackgroundColor3 = Color3.fromRGB(15, 25, 35)
	CreditsLink.Text = "https://rscripts.net/@SimonTheGreat"
	CreditsLink.TextColor3 = Color3.fromRGB(0, 220, 255)
	CreditsLink.TextSize = 14
	CreditsLink.Font = Enum.Font.GothamMedium
	CreditsLink.TextEditable = false
	CreditsLink.ClearTextOnFocus = false
	CreditsLink.TextXAlignment = Enum.TextXAlignment.Center
	CreditsLink.Parent = Pages["Credits"]
	Instance.new("UICorner", CreditsLink).CornerRadius = UDim.new(0, 6)
	Instance.new("UIStroke", CreditsLink).Color = Color3.fromRGB(0, 150, 255)

	-- ==========================================
	-- UI FACTORY (SIDEBAR NAVIGATION)
	-- ==========================================
	local activeNavItem = nil
	local navItemsTable = {}
	local isSwitchesLocked = false

	local function CreateNavItem(name, subtext, order, isActive, iconType)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -16, 0, 50)
		btn.Position = UDim2.new(0, 8, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 30, 50)
		btn.BackgroundTransparency = isActive and 0.4 or 1
		btn.Text = ""
		btn.LayoutOrder = order
		btn.AutoButtonColor = false
		btn.Parent = NavList
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		
		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -45, 0, 18)
		title.Position = UDim2.new(0, 42, 0, 10)
		title.Text = name
		title.TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 180, 200)
		title.TextSize = 14
		title.Font = Enum.Font.GothamMedium
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.BackgroundTransparency = 1
		title.Parent = btn
		
		local desc = Instance.new("TextLabel")
		desc.Size = UDim2.new(1, -45, 0, 14)
		desc.Position = UDim2.new(0, 42, 0, 28)
		desc.Text = subtext
		desc.TextColor3 = isActive and Color3.fromRGB(150, 200, 240) or Color3.fromRGB(100, 130, 160)
		desc.TextSize = 11
		desc.Font = Enum.Font.Gotham
		desc.TextXAlignment = Enum.TextXAlignment.Left
		desc.BackgroundTransparency = 1
		desc.Parent = btn

		local iconHolder = Instance.new("Frame")
		iconHolder.Size = UDim2.new(0, 24, 0, 24)
		iconHolder.Position = UDim2.new(0, 10, 0.5, -12)
		iconHolder.BackgroundTransparency = 1
		iconHolder.Parent = btn

		local colorToUse = isActive and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(100, 130, 160)
		
		if iconType == "aimbot" then
			local outer = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			outer.Parent.Size = UDim2.new(0, 16, 0, 16) outer.Parent.Position = UDim2.new(0.5, -8, 0.5, -8) outer.Parent.BackgroundTransparency = 1
			outer.Color = colorToUse outer.Thickness = isActive and 2 or 1.5
			Instance.new("UICorner", outer.Parent).CornerRadius = UDim.new(1, 0)
			local dot = Instance.new("Frame", outer.Parent)
			dot.Size = UDim2.new(0, 4, 0, 4) dot.Position = UDim2.new(0.5, -2, 0.5, -2) dot.BackgroundColor3 = colorToUse
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
		elseif iconType == "trigger" then
			local circle = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			circle.Parent.Size = UDim2.new(0, 16, 0, 16) circle.Parent.Position = UDim2.new(0.5, -8, 0.5, -8) circle.Parent.BackgroundTransparency = 1
			circle.Color = colorToUse circle.Thickness = isActive and 2 or 1.5
			Instance.new("UICorner", circle.Parent).CornerRadius = UDim.new(1, 0)
			local cross1 = Instance.new("Frame", circle.Parent) cross1.Size = UDim2.new(1, 0, 0, 2) cross1.Position = UDim2.new(0, 0, 0.5, -1) cross1.BackgroundColor3 = colorToUse
			local cross2 = Instance.new("Frame", circle.Parent) cross2.Size = UDim2.new(0, 2, 1, 0) cross2.Position = UDim2.new(0.5, -1, 0, 0) cross2.BackgroundColor3 = colorToUse
		elseif iconType == "visuals" then
			local box = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			box.Parent.Size = UDim2.new(0, 14, 0, 18) box.Parent.Position = UDim2.new(0.5, -7, 0.5, -9) box.Parent.BackgroundTransparency = 1
			box.Color = colorToUse box.Thickness = isActive and 2 or 1.5
			Instance.new("UICorner", box.Parent).CornerRadius = UDim.new(0, 3)
		elseif iconType == "players" then
			local head = Instance.new("Frame", iconHolder) head.Size = UDim2.new(0, 8, 0, 8) head.Position = UDim2.new(0.5, -4, 0, 2) head.BackgroundColor3 = colorToUse
			Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)
			local body = Instance.new("Frame", iconHolder) body.Size = UDim2.new(0, 16, 0, 8) body.Position = UDim2.new(0.5, -8, 0, 12) body.BackgroundColor3 = colorToUse
			Instance.new("UICorner", body).CornerRadius = UDim.new(0, 4)
		else
			for i = -1, 1 do
				local dot = Instance.new("Frame", iconHolder)
				dot.Size = UDim2.new(0, 3, 0, 3)
				dot.Position = UDim2.new(0.5 + (i*5) - 1, 0, 0.5, -1)
				dot.BackgroundColor3 = colorToUse
				Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
			end
		end

		local itemData = { Button = btn, Title = title, Desc = desc, IconHolder = iconHolder }
		table.insert(navItemsTable, itemData)
		if isActive then activeNavItem = itemData end

		btn.MouseEnter:Connect(function()
			if activeNavItem ~= itemData then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.7}):Play() end
		end)
		btn.MouseLeave:Connect(function()
			if activeNavItem ~= itemData then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play() end
		end)

		btn.MouseButton1Click:Connect(function()
			if isSwitchesLocked or activeNavItem == itemData then return end
			isSwitchesLocked = true

			local oldPage = nil
			for pageName, pageContainer in pairs(Pages) do
				if pageContainer.Visible and pageContainer ~= Pages[name] then
					oldPage = pageContainer
					break
				end
			end

			local newPage = Pages[name]
			PageTitle.Text = name

			if oldPage then
				TweenService:Create(oldPage, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
					Position = UDim2.new(0, -50, 0, 55)
				}):Play()
				task.wait(0.12)
				oldPage.Visible = false
			end

			newPage.Position = UDim2.new(0, 50, 0, 55)
			newPage.Visible = true
			TweenService:Create(newPage, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Position = UDim2.new(0, 0, 0, 55)
			}):Play()

			for _, nav in ipairs(navItemsTable) do
				local isTarget = (nav == itemData)
				local targetCol = isTarget and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(100, 130, 160)
				
				TweenService:Create(nav.Button, TweenInfo.new(0.25), {BackgroundTransparency = isTarget and 0.4 or 1}):Play()
				nav.Title.TextColor3 = isTarget and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 180, 200)
				nav.Desc.TextColor3 = isTarget and Color3.fromRGB(150, 200, 240) or Color3.fromRGB(100, 130, 160)

				for _, descendant in ipairs(nav.IconHolder:GetDescendants()) do
					if descendant:IsA("Frame") then descendant.BackgroundColor3 = targetCol
					elseif descendant:IsA("UIStroke") then descendant.Color = targetCol end
				end
			end

			activeNavItem = itemData
			task.wait(0.25)
			isSwitchesLocked = false
		end)
	end

	CreateNavItem("Aimbot", "Binds, settings", 1, true, "aimbot")
	CreateNavItem("Triggerbot", "Delay, binds", 2, false, "trigger")
	CreateNavItem("Visuals", "World info, esp", 3, false, "visuals")
	CreateNavItem("Player list", "Name, information", 4, false, "players")
	CreateNavItem("Miscellaneous", "Auto hop, speeds", 5, false, "misc")
	CreateNavItem("Credits", "Authors and info", 6, false, "players")

	-- ==========================================
	-- WINDOW LOGIC & ANIMATIONS
	-- ==========================================
	local isMaximized = false
	local normalSize = UDim2.new(0, 680, 0, 440)
	local maxSize = UDim2.new(0.95, 0, 0.95, 0)

	MaxBtn.MouseButton1Click:Connect(function()
		isMaximized = not isMaximized
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	MinBtn.MouseButton1Click:Connect(function()
		TweenService:Create(GlowFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.2)
		GlowFrame.Visible = false
		FloatingL.Visible = true
		TweenService:Create(FloatingL, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 50, 0, 50)}):Play()
	end)

	FloatingL.MouseButton1Click:Connect(function()
		TweenService:Create(FloatingL, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.15)
		FloatingL.Visible = false
		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	CloseBtn.MouseButton1Click:Connect(function()
		WarningOverlay.Visible = true
		TweenService:Create(WarningOverlay, TweenInfo.new(0.25), {BackgroundTransparency = 0.6}):Play()
		TweenService:Create(WarningBox, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 320, 0, 160)}):Play()
	end)
	
	CancelBtn.MouseButton1Click:Connect(function()
		TweenService:Create(WarningOverlay, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		local tw = TweenService:Create(WarningBox, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
		tw:Play()
		tw.Completed:Connect(function() WarningOverlay.Visible = false end)
	end)

	ConfirmCloseBtn.MouseButton1Click:Connect(function()
		TweenService:Create(WarningOverlay, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		TweenService:Create(WarningBox, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.15)
		PlayIcyShatterEffect(function()
			ScreenGui:Destroy()
		end)
	end)

	-- RENDERSTEPPED ANIMATIONS
	local originalBrandY = BrandContainer.Position.Y.Offset
	local originalPageTitleY = PageTitle.Position.Y.Offset

	RunService.RenderStepped:Connect(function()
		if not ScreenGui.Parent then return end
		local t = tick()
		BrandContainer.Position = UDim2.new(0, 0, 0, originalBrandY + (math.sin(t * 1.5) * 4))
		PageTitle.Position = UDim2.new(0, 0, 0, originalPageTitleY + (math.cos(t * 1.2) * 3))
		if OutlineGradient then OutlineGradient.Rotation = (t * 60) % 360 end
	end)

	-- ==========================================
	-- BOOT SEQUENCE EXECUTION
	-- ==========================================
	task.spawn(function()
		local loadPhases = {
			{target = 25, text = "Injecting core modules...", time = 0.8},{target = 55, text = "Configuring aimbot environment...", time = 1.2},
			{target = 85, text = "Loading miscellaneous modules...", time = 1.0},
			{target = 100, text = "Establishing secure connection...", time = 0.6}
		}

		local currentPercent = 0
		for _, phase in ipairs(loadPhases) do
			LoaderStatus.Text = phase.text
			TweenService:Create(BarFill, TweenInfo.new(phase.time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(phase.target / 100, 0, 1, 0)
			}):Play()
			
			local steps = 20
			local waitTime = phase.time / steps
			local stepAmount = (phase.target - currentPercent) / steps
			
			for i = 1, steps do
				currentPercent = currentPercent + stepAmount
				LoaderPercent.Text = math.floor(currentPercent) .. "%"
				task.wait(waitTime)
			end
			currentPercent = phase.target
			LoaderPercent.Text = phase.target .. "%"
		end
		
		LoaderStatus.Text = "Welcome to Lun4r."
		task.wait(0.5)
		
		TweenService:Create(LoaderFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.4)
		LoaderFrame:Destroy()
		
		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = normalSize}):Play()
	end)

	task.spawn(function()
		while true do
			TweenService:Create(FloatGlow, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 5, Transparency = 0.5}):Play()
			task.wait(1.8)
			TweenService:Create(FloatGlow, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 2, Transparency = 0.2}):Play()
			task.wait(1.8)
		end
	end)
end)

if not Success then
	warn("Lun4r GUI Error: " .. tostring(Err))
end
