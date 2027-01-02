local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PerfCard"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(184, 48)
card.Position = UDim2.fromOffset(16, 16)
card.BackgroundColor3 = Color3.fromRGB(20, 15, 26)
card.BackgroundTransparency = 0.12
card.BorderSizePixel = 0
card.Parent = gui

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke")
stroke.Thickness = 2.2
stroke.Transparency = 0
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Parent = card

local strokeGrad = Instance.new("UIGradient")
strokeGrad.Rotation = 0
strokeGrad.Parent = stroke

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.fromOffset(34, 34)
avatar.Position = UDim2.fromOffset(8, 7)
avatar.BackgroundTransparency = 1
avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=48&h=48"
avatar.ScaleType = Enum.ScaleType.Crop
avatar.Parent = card

Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.fromOffset(128, 16)
nameLabel.Position = UDim2.fromOffset(48, 5)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = player.DisplayName
nameLabel.Font = Enum.Font.GothamMedium
nameLabel.TextSize = 12
nameLabel.TextColor3 = Color3.fromRGB(245, 240, 248)
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
nameLabel.Parent = card

local statLabel = Instance.new("TextLabel")
statLabel.Size = UDim2.fromOffset(128, 14)
statLabel.Position = UDim2.fromOffset(48, 24)
statLabel.BackgroundTransparency = 1
statLabel.Font = Enum.Font.Gotham
statLabel.TextSize = 10
statLabel.TextColor3 = Color3.fromRGB(205, 175, 198)
statLabel.TextXAlignment = Enum.TextXAlignment.Left
statLabel.Text = "FPS --  |  -- 毫秒"
statLabel.Parent = card

local pink = Color3.fromRGB(255, 95, 220)
local purple = Color3.fromRGB(160, 110, 255)
local blue = Color3.fromRGB(95, 175, 255)

local frames, acc = 0, 0
local lastPing = 0

RunService.RenderStepped:Connect(function(dt)
	local t = os.clock()

	local wave = math.sin(t * 0.85) * 0.5 + 0.5
	strokeGrad.Rotation = math.sin(t * 0.6) * 22
	strokeGrad.Offset = Vector2.new(math.sin(t * 0.7) * 0.08, math.cos(t * 0.5) * 0.05)
	strokeGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, pink:Lerp(purple, wave * 0.25)),
		ColorSequenceKeypoint.new(0.5, purple:Lerp(blue, wave * 0.3)),
		ColorSequenceKeypoint.new(1, blue:Lerp(pink, (1 - wave) * 0.2))
	})

	frames += 1
	acc += dt
	if acc >= 0.5 then
		local fps = math.round(frames / acc)
		local ok, ping = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if ok and ping then
			lastPing = math.round(ping)
		end
		statLabel.Text = string.format("FPS %d  |  %d 毫秒", fps, lastPing)
		frames, acc = 0, 0
	end
end)
