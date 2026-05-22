local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local player = game:GetService("Players").LocalPlayer

local nowe = false
local speeds = 1
local tpwalking = false

-- ตัวแปรจัดการระบบสี
local RainbowEnabled = false
local SelectedColor = Color3.fromRGB(0, 120, 255) 

-- ==========================================
-- MODERN UI CREATION (WackShop Style)
-- ==========================================
local main = Instance.new("ScreenGui")
main.Name = "WackShop_Fly_v3"
main.IgnoreGuiInset = true
main.ResetOnSpawn = false
main.Parent = CoreGui
main.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- หน้าต่างเมนูหลัก
local Frame = Instance.new("Frame", main)
Frame.Size = UDim2.fromOffset(260, 195)
Frame.AnchorPoint = Vector2.new(1, 0.5)
Frame.Position = UDim2.new(1, -20, 0.5, 0)
Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Frame.BorderSizePixel = 0
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", Frame)
MainStroke.Thickness = 1.5

local TextLabel = Instance.new("TextLabel", Frame)
TextLabel.Size = UDim2.new(1, 0, 0, 35)
TextLabel.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
TextLabel.Text = "🚀 FLY ENGINE [WACK SHOP]"
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 12
Instance.new("UICorner", TextLabel).CornerRadius = UDim.new(0, 10)

-- ==========================================
-- BUTTON: PERMANENT CLOSE SCRIPT (RED BACKGROUND, WHITE X)
-- ==========================================
local closeBtn = Instance.new("TextButton", Frame)
closeBtn.Size = UDim2.fromOffset(22, 22) 
closeBtn.Position = UDim2.new(1, -29, 0, 6) 
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50) -- [ปรับใหม่] พื้นหลังสีแดงสดตั้งแต่เริ่ม
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X" 
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255) -- [ปรับใหม่] ตัวอักษร X สีขาวล้วนชัดเจน
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.ZIndex = 4

-- ขอบปุ่มโค้งมนมน (กึ่งมนกึ่งเหลี่ยมสไตล์โมเดิร์น)
local closeCorner = Instance.new("UICorner", closeBtn)
closeCorner.CornerRadius = UDim.new(0, 4) 

-- เส้นขอบรอบปุ่ม X
local closeStroke = Instance.new("UIStroke", closeBtn)
closeStroke.Thickness = 1
closeStroke.Color = Color3.fromRGB(255, 100, 100) -- เส้นขอบสว่างกว่าพื้นหลังนิดหน่อยให้ดูมีมิติ
closeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- เอฟเฟกต์ Hover เมื่อเมาส์ชี้ (ปุ่มจะขยายและสีแดงจะสว่างขึ้นอีกเล็กน้อย)
closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.fromRGB(255, 80, 80),
        Size = UDim2.fromOffset(24, 24),
        Position = UDim2.new(1, -30, 0, 5)
    }):Play()
    TweenService:Create(closeStroke, TweenInfo.new(0.12), {Color = Color3.fromRGB(255, 180, 180)}):Play()
end)

closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.fromRGB(255, 50, 50), -- กลับมาเป็นสีแดงปกติ
        Size = UDim2.fromOffset(22, 22),
        Position = UDim2.new(1, -29, 0, 6)
    }):Play()
    TweenService:Create(closeStroke, TweenInfo.new(0.12), {Color = Color3.fromRGB(255, 100, 100)}):Play()
end)

-- ฟังก์ชันปิดสคริปต์ถาวร
closeBtn.MouseButton1Click:Connect(function()
    nowe = false
    tpwalking = false
    
    local chr = player.Character
    local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
    if hum then
        hum.PlatformStand = false
        if chr:FindFirstChild("Animate") then chr.Animate.Disabled = false end
        
        hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
        hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
    end
    
    if CoreGui:FindFirstChild("FlyRGB_Highlight") then
        CoreGui.FlyRGB_Highlight:Destroy()
    end
    
    main:Destroy()
end)

-- ==========================================
-- CONTROL BUTTONS
-- ==========================================
local onof = Instance.new("TextButton", Frame)
onof.Size = UDim2.new(0, 110, 0, 45)
onof.Position = UDim2.new(0, 15, 0, 50)
onof.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
onof.Text = "🔘 เปิดระบบบิน"
onof.TextColor3 = Color3.fromRGB(255, 255, 255)
onof.Font = Enum.Font.GothamBold
onof.TextSize = 12
Instance.new("UICorner", onof).CornerRadius = UDim.new(0, 6)

local FlyRGBStroke = Instance.new("UIStroke", onof)
FlyRGBStroke.Thickness = 2
FlyRGBStroke.Enabled = false

local plus = Instance.new("TextButton", Frame)
plus.Size = UDim2.fromOffset(35, 30)
plus.Position = UDim2.new(0, 15, 0, 110)
plus.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
plus.Text = "+"
plus.TextColor3 = Color3.new(1, 1, 1)
plus.Font = Enum.Font.GothamBold
plus.TextSize = 16
Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 5)

local speed = Instance.new("TextLabel", Frame)
speed.Size = UDim2.fromOffset(40, 30)
speed.Position = UDim2.new(0, 50, 0, 110)
speed.BackgroundTransparency = 1
speed.Text = "1"
speed.TextColor3 = Color3.new(1, 1, 1)
speed.Font = Enum.Font.GothamBold
speed.TextSize = 14

local mine = Instance.new("TextButton", Frame)
mine.Size = UDim2.fromOffset(35, 30)
mine.Position = UDim2.new(0, 90, 0, 110)
mine.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mine.Text = "-"
mine.TextColor3 = Color3.new(1, 1, 1)
mine.Font = Enum.Font.GothamBold
mine.TextSize = 16
Instance.new("UICorner", mine).CornerRadius = UDim.new(0, 5)

local up = Instance.new("TextButton", Frame)
up.Size = UDim2.fromOffset(100, 45)
up.Position = UDim2.new(1, -115, 0, 50)
up.BackgroundColor3 = Color3.fromRGB(25, 35, 25)
up.Text = "▲ บินขึ้น (UP)"
up.TextColor3 = Color3.fromRGB(150, 255, 150)
up.Font = Enum.Font.GothamBold
up.TextSize = 11
Instance.new("UICorner", up).CornerRadius = UDim.new(0, 6)

local down = Instance.new("TextButton", Frame)
down.Size = UDim2.fromOffset(100, 45)
down.Position = UDim2.new(1, -115, 0, 105)
down.BackgroundColor3 = Color3.fromRGB(35, 25, 25)
down.Text = "▼ บินลง (DOWN)"
down.TextColor3 = Color3.fromRGB(255, 150, 150)
down.Font = Enum.Font.GothamBold
down.TextSize = 11
Instance.new("UICorner", down).CornerRadius = UDim.new(0, 6)

local mini2 = Instance.new("TextButton", main)
mini2.Size = UDim2.fromOffset(45, 45)
mini2.AnchorPoint = Vector2.new(0, 0.5)
mini2.Position = UDim2.new(0, 10, 0.5, 0)
mini2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mini2.Text = "W"
mini2.TextColor3 = Color3.new(1, 1, 1)
mini2.Font = Enum.Font.GothamBold
mini2.TextSize = 18
mini2.Visible = true
Instance.new("UICorner", mini2).CornerRadius = UDim.new(1, 0)
local FloatStroke = Instance.new("UIStroke", mini2)
FloatStroke.Thickness = 2

-- ==========================================
-- COLOR SELECTION SYSTEM
-- ==========================================
local colorLabel = Instance.new("TextLabel", Frame)
colorLabel.Size = UDim2.fromOffset(60, 30)
colorLabel.Position = UDim2.new(0, 15, 0, 152)
colorLabel.BackgroundTransparency = 1
colorLabel.Text = "🎨 เลือกสี:"
colorLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
colorLabel.Font = Enum.Font.GothamBold
colorLabel.TextSize = 12
colorLabel.TextXAlignment = Enum.TextXAlignment.Left

local function createColorBtn(posX, color, isRGB, text)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.fromOffset(36, 26)
    btn.Position = UDim2.new(0, posX, 0, 154)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    if isRGB then
        btn.Text = text
        btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        local btnStroke = Instance.new("UIStroke", btn)
        btnStroke.Thickness = 1
        RunService.RenderStepped:Connect(function()
            if main.Parent then
                btnStroke.Color = Color3.fromHSV((os.clock() * 0.2) % 1, 1, 1)
            end
        end)
    else
        btn.Text = ""
        btn.BackgroundColor3 = color
    end

    btn.MouseButton1Click:Connect(function()
        RainbowEnabled = isRGB
        if not isRGB then SelectedColor = color end
    end)
end

createColorBtn(75,  nil, true, "RGB")
createColorBtn(120, Color3.fromRGB(0, 120, 255), false)
createColorBtn(165, Color3.fromRGB(255, 50, 50), false)
createColorBtn(210, Color3.fromRGB(50, 255, 50), false)

-- ==========================================
-- RGB SYSTEM & CHARACTER HIGHLIGHT
-- ==========================================
local CharacterHighlight = Instance.new("Highlight")
CharacterHighlight.Name = "FlyRGB_Highlight"
CharacterHighlight.FillTransparency = 0.8
CharacterHighlight.OutlineTransparency = 0
CharacterHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
CharacterHighlight.Enabled = false
CharacterHighlight.Parent = CoreGui

local function GetRGB()
	local t = tick()
	return Color3.new((math.sin(t*2.5)+1)/2, (math.sin(t*2.5+2)+1)/2, (math.sin(t*2.5+4)+1)/2)
end

RunService.RenderStepped:Connect(function()
    if not main.Parent then return end
	local currentColor = RainbowEnabled and GetRGB() or SelectedColor

	MainStroke.Color = currentColor
	FloatStroke.Color = currentColor
	mini2.TextColor3 = currentColor
	TextLabel.TextColor3 = currentColor
	
	if FlyRGBStroke.Enabled then FlyRGBStroke.Color = currentColor end

	if nowe and player.Character then
		CharacterHighlight.Adornee = player.Character
		CharacterHighlight.FillColor = currentColor
		CharacterHighlight.OutlineColor = currentColor
		CharacterHighlight.Enabled = true
	else
		CharacterHighlight.Enabled = false
		CharacterHighlight.Adornee = nil
	end
end)

local function Draggable(clickTarget, moveTarget)
	local dragging, dragStart, startPos
	clickTarget.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; dragStart = input.Position; startPos = moveTarget.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			moveTarget.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
end
Draggable(TextLabel, Frame)
Draggable(mini2, mini2)

-- ==========================================
-- SINGLE FLYING LOOP SYSTEM
-- ==========================================
task.spawn(function()
	local hb = game:GetService("RunService").Heartbeat
	while main.Parent do
		hb:Wait()
		if nowe and tpwalking and player.Character and player.Character:FindFirstChildWhichIsA("Humanoid") then
			local hum = player.Character:FindFirstChildWhichIsA("Humanoid")
			if hum.MoveDirection.Magnitude > 0 then
				player.Character:TranslateBy(hum.MoveDirection * (speeds * 0.35))
			end
		end
	end
end)

-- ==========================================
-- CORE FUNCTION
-- ==========================================
onof.MouseButton1Down:connect(function()
	local chr = player.Character
	local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
	if not hum then return end

	if nowe == true then
		nowe = false
		tpwalking = false
		onof.Text = "🔘 เปิดระบบบิน"
		onof.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		FlyRGBStroke.Enabled = false 

		hum:SetStateEnabled(Enum.HumanoidStateType.Climbing,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Flying,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Freefall,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Landed,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Physics,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Running,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Seated,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Swimming,true)
		hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
	else 
		nowe = true
		tpwalking = true
		onof.Text = "🟢 กำลังบินอยู่"
		onof.BackgroundColor3 = Color3.fromRGB(40, 90, 40)
		FlyRGBStroke.Enabled = true 
		
		if chr:FindFirstChild("Animate") then chr.Animate.Disabled = true end
		for i,v in next, hum:GetPlayingAnimationTracks() do
			v:AdjustSpeed(0)
		end
		
		hum:SetStateEnabled(Enum.HumanoidStateType.Climbing,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Flying,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Freefall,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Landed,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Physics,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Running,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Seated,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Swimming,false)
		hum:ChangeState(Enum.HumanoidStateType.Swimming)
	end

	if hum.RigType == Enum.HumanoidRigType.R6 then
		local torso = chr:FindFirstChild("Torso")
		if not torso then return end
		local bg = Instance.new("BodyGyro", torso)
		bg.P = 9e4
		bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
		bg.cframe = torso.CFrame
		local bv = Instance.new("BodyVelocity", torso)
		bv.velocity = Vector3.new(0,0.1,0)
		bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
		if nowe == true then hum.PlatformStand = true end
		
		while nowe == true or hum.Health == 0 do
			game:GetService("RunService").RenderStepped:Wait()
            if not main.Parent then break end
			bv.velocity = Vector3.new(0,0.1,0) 
			bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame
		end
		bg:Destroy()
		bv:Destroy()
		hum.PlatformStand = false
		if chr:FindFirstChild("Animate") then chr.Animate.Disabled = false end
	else
		local UpperTorso = chr:FindFirstChild("UpperTorso")
		if not UpperTorso then return end
		local bg = Instance.new("BodyGyro", UpperTorso)
		bg.P = 9e4
		bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
		bg.cframe = UpperTorso.CFrame
		local bv = Instance.new("BodyVelocity", UpperTorso)
		bv.velocity = Vector3.new(0,0.1,0)
		bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
		if nowe == true then hum.PlatformStand = true end
		
		while nowe == true or hum.Health == 0 do
			task.wait()
            if not main.Parent then break end
			bv.velocity = Vector3.new(0,0.1,0)
			bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame
		end
		bg:Destroy()
		bv:Destroy()
		hum.PlatformStand = false
		if chr:FindFirstChild("Animate") then chr.Animate.Disabled = false end
	end
end)

local tis
up.MouseButton1Down:connect(function()
	tis = up.MouseEnter:connect(function()
		while tis do
			task.wait()
			if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0,1,0)
			end
		end
	end)
end)

up.MouseLeave:connect(function()
	if tis then tis:Disconnect() tis = nil end
end)

local dis
down.MouseButton1Down:connect(function()
	dis = down.MouseEnter:connect(function()
		while dis do
			task.wait()
			if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0,-1,0)
			end
		end
	end)
end)

down.MouseLeave:connect(function()
	if dis then dis:Disconnect() dis = nil end
end)

player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid", 5)
	if hum then
		task.wait(0.7)
		hum.PlatformStand = false
		if char:FindFirstChild("Animate") then char.Animate.Disabled = false end
	end
end)

plus.MouseButton1Down:connect(function()
	speeds = speeds + 1
	speed.Text = tostring(speeds)
end)

mine.MouseButton1Down:connect(function()
	if speeds > 1 then
		speeds = speeds - 1
		speed.Text = tostring(speeds)
	end
end)

mini2.MouseButton1Click:Connect(function()
	Frame.Visible = not Frame.Visible
end)
