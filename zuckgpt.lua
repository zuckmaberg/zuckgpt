local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer


local ESPEnabled = true
local XrayEnabled = false
local LightEnabled = false
local JumpEnabled = false
local NoclipEnabled = false
local SpeedEnabled = false

local SpeedValue = 16


local ESP = {}
local SavedCollision = {}


local OldLight = {
Brightness = Lighting.Brightness,
ClockTime = Lighting.ClockTime,
FogEnd = Lighting.FogEnd,
GlobalShadows = Lighting.GlobalShadows,
Ambient = Lighting.Ambient,
OutdoorAmbient = Lighting.OutdoorAmbient
}
local function fullOn()

	Lighting.Brightness = 5
	Lighting.ClockTime = 14
	Lighting.FogEnd = 1000000
	Lighting.GlobalShadows = false

	Lighting.Ambient = Color3.new(1,1,1)
	Lighting.OutdoorAmbient = Color3.new(1,1,1)


	for _,v in ipairs(Lighting:GetChildren()) do

		if v:IsA("Atmosphere")
		or v:IsA("BloomEffect")
		or v:IsA("ColorCorrectionEffect")
		or v:IsA("SunRaysEffect")
		or v:IsA("BlurEffect") then

			v.Enabled = false

		end

	end

end



local function fullOff()

	Lighting.Brightness = OldLight.Brightness
	Lighting.ClockTime = OldLight.ClockTime
	Lighting.FogEnd = OldLight.FogEnd
	Lighting.GlobalShadows = OldLight.GlobalShadows
	Lighting.Ambient = OldLight.Ambient
	Lighting.OutdoorAmbient = OldLight.OutdoorAmbient


	for _,v in ipairs(Lighting:GetChildren()) do

		if v:IsA("Atmosphere")
		or v:IsA("BloomEffect")
		or v:IsA("ColorCorrectionEffect")
		or v:IsA("SunRaysEffect")
		or v:IsA("BlurEffect") then

			v.Enabled = true

		end

	end

end



task.spawn(function()

	while task.wait(.3) do

		if LightEnabled then
			fullOn()
		end

	end

end)
local gui = Instance.new("ScreenGui")
gui.Name="MiniPanel"
gui.ResetOnSpawn=false
gui.Parent=game.CoreGui



local frame=Instance.new("Frame")

frame.Size=UDim2.new(0,220,0,260)
frame.Position=UDim2.new(0,20,.5,-130)

frame.BackgroundColor3=Color3.new(0,0,0)
frame.BackgroundTransparency=.25

frame.Active=true
frame.Draggable=true
frame.Parent=gui


Instance.new("UICorner",frame).CornerRadius=
UDim.new(0,15)



local layout=Instance.new("UIListLayout")

layout.Padding=UDim.new(0,8)

layout.HorizontalAlignment=
Enum.HorizontalAlignment.Center

layout.Parent=frame



local pad=Instance.new("UIPadding")

pad.PaddingTop=UDim.new(0,12)
pad.PaddingBottom=UDim.new(0,12)
pad.PaddingLeft=UDim.new(0,12)
pad.PaddingRight=UDim.new(0,12)

pad.Parent=frame




local function btn(t)

	local b=Instance.new("TextButton")

	b.Size=UDim2.new(1,0,0,30)

	b.Text=t

	b.TextSize=13

	b.TextColor3=Color3.new(1,1,1)

	b.BackgroundColor3=
	Color3.fromRGB(25,25,25)

	b.Parent=frame


	Instance.new("UICorner",b).CornerRadius=
	UDim.new(0,8)


	return b

end



local espBtn=btn("ESP ON")
local xrayBtn=btn("XRAY OFF")
local lightBtn=btn("LIGHT OFF")
local jumpBtn=btn("JUMP OFF")
local noclipBtn=btn("NOCLIP OFF")
local speedBtn=btn("SPEED OFF")
local speedBox=Instance.new("TextBox")

speedBox.Size=
UDim2.new(1,0,0,30)

speedBox.Text="16"

speedBox.TextSize=13

speedBox.TextColor3=
Color3.new(1,1,1)

speedBox.BackgroundColor3=
Color3.fromRGB(25,25,25)

speedBox.Parent=frame



Instance.new("UICorner",speedBox).CornerRadius=
UDim.new(0,8)



local hideBtn=btn("HIDE UI")



local open=Instance.new("TextButton")

open.Size=
UDim2.new(0,70,0,30)

open.Position=
UDim2.new(0,20,.8,0)

open.Text="OPEN"

open.Visible=false

open.Parent=gui
local function xray(state)

	for _,v in ipairs(workspace:GetDescendants()) do

		if v:IsA("BasePart") then


			if not (LocalPlayer.Character
			and v:IsDescendantOf(LocalPlayer.Character))
			then

				v.LocalTransparencyModifier =
				state and .65 or 0

			end

		end

	end

end




local function clearESP(char)

	for _,v in ipairs(char:GetChildren()) do

		if v.Name=="ESP_H" then
			v:Destroy()
		end

	end


	local root =
	char:FindFirstChild("HumanoidRootPart")


	if root then

		for _,v in ipairs(root:GetChildren()) do

			if v.Name=="ESP_B" then
				v:Destroy()
			end

		end

	end

end





local function createESP(p)

	if p==LocalPlayer then return end


	local function setup(char)

		task.wait(.5)


		local root =
		char:FindFirstChild("HumanoidRootPart")


		if not root then return end


		clearESP(char)



		local h=Instance.new("Highlight")

		h.Name="ESP_H"

		h.Adornee=char

		h.FillTransparency=.5

		h.Parent=char




		local b=Instance.new("BillboardGui")

		b.Name="ESP_B"

		b.Size=UDim2.new(0,120,0,30)

		b.StudsOffset=Vector3.new(0,3,0)

		b.AlwaysOnTop=true

		b.Parent=root




		local t=Instance.new("TextLabel")

		t.Size=UDim2.new(1,0,1,0)

		t.BackgroundTransparency=1

		t.TextSize=11

		t.TextColor3=
		Color3.new(1,0,0)

		t.Parent=b



		ESP[p]={
			Root=root,
			Text=t,
			Bill=b,
			Highlight=h
		}

	end


	if p.Character then
		setup(p.Character)
	end


	p.CharacterAdded:Connect(setup)

end



for _,p in ipairs(Players:GetPlayers()) do
	createESP(p)
end


Players.PlayerAdded:Connect(createESP)
RunService.RenderStepped:Connect(function()

	local char=LocalPlayer.Character

	local root=
	char and char:FindFirstChild("HumanoidRootPart")


	if not root then return end



	for p,d in pairs(ESP) do

		if d.Root and d.Root.Parent then


			d.Bill.Enabled=
			ESPEnabled


			d.Highlight.Enabled=
			ESPEnabled



			local dist=
			(root.Position-d.Root.Position).Magnitude



			d.Text.Text=
			p.Name..
			"\n["..
			math.floor(dist)..
			"]"


		end

	end

end)




UIS.JumpRequest:Connect(function()

	if JumpEnabled then

		local c=LocalPlayer.Character

		local h=
		c and c:FindFirstChildOfClass("Humanoid")


		if h then

			h:ChangeState(
			Enum.HumanoidStateType.Jumping)

		end

	end

end)




local function noclip(state)

	local c=LocalPlayer.Character

	if not c then return end



	for _,v in ipairs(c:GetDescendants()) do


		if v:IsA("BasePart") then


			if state then


				if SavedCollision[v]==nil then

					SavedCollision[v]=v.CanCollide

				end


				v.CanCollide=false



			else


				if SavedCollision[v]~=nil then

					v.CanCollide=
					SavedCollision[v]

					SavedCollision[v]=nil

				end


			end


		end

	end

end



RunService.Stepped:Connect(function()

	if NoclipEnabled then

		noclip(true)

	end

end)



speedBox.FocusLost:Connect(function()

	local n=tonumber(speedBox.Text)


	if n then

		if n<16 then n=16 end

		if n>350 then n=350 end


		SpeedValue=n

		speedBox.Text=tostring(n)

	end


end)
local function speed()

	local c=LocalPlayer.Character

	local h=
	c and c:FindFirstChildOfClass("Humanoid")


	if h then

		h.WalkSpeed =
		SpeedEnabled and SpeedValue or 16

	end

end



task.spawn(function()

	while task.wait(.2) do

		if SpeedEnabled then

			speed()

		end

	end

end)




espBtn.MouseButton1Click:Connect(function()

	ESPEnabled=not ESPEnabled

	espBtn.Text=
	ESPEnabled and "ESP ON" or "ESP OFF"

end)



xrayBtn.MouseButton1Click:Connect(function()

	XrayEnabled=not XrayEnabled

	xrayBtn.Text=
	XrayEnabled and "XRAY ON" or "XRAY OFF"

	xray(XrayEnabled)

end)



lightBtn.MouseButton1Click:Connect(function()

	LightEnabled=not LightEnabled

	lightBtn.Text=
	LightEnabled and "LIGHT ON" or "LIGHT OFF"


	if LightEnabled then

		fullOn()

	else

		fullOff()

	end

end)



jumpBtn.MouseButton1Click:Connect(function()

	JumpEnabled=not JumpEnabled

	jumpBtn.Text=
	JumpEnabled and "JUMP ON" or "JUMP OFF"

end)



noclipBtn.MouseButton1Click:Connect(function()

	NoclipEnabled=not NoclipEnabled


	noclipBtn.Text=
	NoclipEnabled and "NOCLIP ON" or "NOCLIP OFF"


	noclip(NoclipEnabled)

end)



speedBtn.MouseButton1Click:Connect(function()

	SpeedEnabled=not SpeedEnabled


	speedBtn.Text=
	SpeedEnabled and "SPEED ON" or "SPEED OFF"


	speed()

end)



hideBtn.MouseButton1Click:Connect(function()

	frame.Visible=false
	open.Visible=true

end)



open.MouseButton1Click:Connect(function()

	frame.Visible=true
	open.Visible=false

end)



LocalPlayer.CharacterAdded:Connect(function()

	task.wait(1)

	speed()

	SavedCollision={}

end)



task.spawn(function()

	while task.wait(1) do

		for _,p in ipairs(Players:GetPlayers()) do

			if not ESP[p] then

				createESP(p)

			end

		end

	end

end)



print("LOADED")
