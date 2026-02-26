local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local function SetupGraphics()
	Lighting.Technology = Enum.Technology.Future -- O motor de luz mais avançado
	Lighting.Brightness = 2
	Lighting.ColorShift_Top = Color3.fromRGB(255, 245, 230)
	Lighting.EnvironmentDiffuseScale = 1
	Lighting.EnvironmentSpecularScale = 1
	Lighting.OutdoorAmbient = Color3.fromRGB(40, 40, 45)
	Lighting.ShadowSoftness = 0.1
	
	local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere", Lighting)
	atmosphere.Density = 0.35
	atmosphere.Offset = 0.25
	atmosphere.Color = Color3.fromRGB(190, 190, 200)
	atmosphere.Glare = 0.4
	
	local colorCorrection = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect", Lighting)
	colorCorrection.Brightness = 0.05
	colorCorrection.Contrast = 0.15
	colorCorrection.Saturation = 0.1
	
	local bloom = Lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect", Lighting)
	bloom.Intensity = 0.6
	bloom.Size = 24
	bloom.Threshold = 2
end

local tickCounter = 0

local function UpdateCamera()
	local character = player.Character
	if not character then return end
	
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	
	if humanoid and rootPart then
		local velocity = rootPart.Velocity.Magnitude
		
	
		if velocity > 1 then
			local speed = 12 -- Velocidade do balanço
			local intensity = 0.08 -- Força do balanço
			
			tickCounter = tickCounter + (velocity * 0.01)
			
			local x = math.cos(tickCounter * speed) * intensity
			local y = math.abs(math.sin(tickCounter * speed)) * intensity
		
			local bobbingCFrame = CFrame.new(x, y, 0)
			camera.CFrame = camera.CFrame * bobbingCFrame
		end
	end
end


local function SetupAudio()
	local soundService = game:GetService("SoundService")
	soundService.AmbientReverb = Enum.ReverbType.StoneCorridor -- Som de eco realista
end

SetupGraphics()
SetupAudio()

RunService.RenderStepped:Connect(function()
	UpdateCamera()
end)

print("Bingo Gold Realism Loaded! 🪙")
