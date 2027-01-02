local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PerfCard"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(176, 46)
card.Position = UDim2.fromOffset(16, 16)
card.BackgroundColor3 = Color3.fromRGB(22, 12, 36)
card.BackgroundTransparency = 0.22
card.BorderSizePixel = 0
card.Parent = gui

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)

local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 22, 72)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(118, 42, 110)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 88, 96))
})
grad.Rotation = 12
grad.Parent = card

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(185, 115, 165)
stroke.Thickness = 1
stroke.Transparency = 0.45
stroke.Parent = card

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.fromOffset(32, 32)
avatar.Position = UDim2.fromOffset(7, 7)
avatar.BackgroundTransparency = 1
avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=48&h=48"
avatar.ScaleType = Enum.ScaleType.Crop
avatar.Parent = card

Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.fromOffset(124, 16)
nameLabel.Position = UDim2.fromOffset(45, 4)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = player.DisplayName
nameLabel.Font = Enum.Font.GothamMedium
nameLabel.TextSize = 11
nameLabel.TextColor3 = Color3.fromRGB(248, 228, 242)
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
nameLabel.Parent = card

local statLabel = Instance.new("TextLabel")
statLabel.Size = UDim2.fromOffset(124, 14)
statLabel.Position = UDim2.fromOffset(45, 22)
statLabel.BackgroundTransparency = 1
statLabel.Font = Enum.Font.Gotham
statLabel.TextSize = 10
statLabel.TextColor3 = Color3.fromRGB(232, 162, 170)
statLabel.TextXAlignment = Enum.TextXAlignment.Left
statLabel.Text = "FPS --  |  -- ms"
statLabel.Parent = card

local frames, acc = 0, 0
RunService.RenderStepped:Connect(function(dt)
	frames += 1
	acc += dt
	if acc >= 0.5 then
		local fps = math.round(frames / acc)
		local ok, ping = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		local ms = ok and math.round(ping) or 0
		statLabel.Text = string.format("FPS %d  |  %d ms", fps, ms)
		frames, acc = 0, 0
	end
end)
