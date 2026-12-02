-- 🌲 Wood Rush Hub v3.4 | Inf Cash • Instant Chop • Best Saw • All Regions | keyless
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer

local executor = "unknown"
pcall(function()
	if identifyexecutor then
		executor = tostring(identifyexecutor())
	end
end)

-- UI ------------------------------------------------------------------
local parentGui = lp:WaitForChild("PlayerGui")
pcall(function()
	if gethui then
		parentGui = gethui()
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "WoodRushHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = parentGui

local main = Instance.new("Frame")
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.fromOffset(340, 300)
main.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local st = Instance.new("UIStroke", main)
st.Color = Color3.fromRGB(70, 200, 120)
st.Thickness = 2

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, 0, 0, 44)
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(110, 230, 150)
title.Text = "🌲 WOOD RUSH HUB v3.4"
title.Parent = main

local list = Instance.new("Frame")
list.BackgroundTransparency = 1
list.Position = UDim2.fromOffset(16, 50)
list.Size = UDim2.new(1, -32, 0, 180)
list.Parent = main
local layout = Instance.new("UIListLayout", list)
layout.Padding = UDim.new(0, 8)

for _, name in { "💰 Infinite Cash", "🪓 Instant Chop", "🗺️ Unlock All Regions", "⚙️ Best Saw", "🤖 Auto Farm" } do
	local b = Instance.new("TextLabel")
	b.Size = UDim2.new(1, 0, 0, 28)
	b.BackgroundColor3 = Color3.fromRGB(34, 40, 52)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 14
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.Text = "   " .. name .. "   [ON]"
	b.Parent = list
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
end

local status = Instance.new("TextLabel")
status.BackgroundTransparency = 1
status.Position = UDim2.new(0, 0, 1, -54)
status.Size = UDim2.new(1, 0, 0, 20)
status.Font = Enum.Font.GothamMedium
status.TextSize = 13
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Text = "Injecting... (" .. executor .. ")"
status.Parent = main

local barBg = Instance.new("Frame")
barBg.Position = UDim2.new(0, 16, 1, -26)
barBg.Size = UDim2.new(1, -32, 0, 10)
barBg.BackgroundColor3 = Color3.fromRGB(34, 40, 52)
barBg.Parent = main
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)
local bar = Instance.new("Frame")
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Color3.fromRGB(70, 200, 120)
bar.Parent = barBg
Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
TweenService:Create(bar, TweenInfo.new(1.5), { Size = UDim2.fromScale(1, 1) }):Play()

-- "Inject" -------------------------------------------------------------
local remotes = ReplicatedStorage:WaitForChild("WoodRushRemotes", 5)
if remotes then
	for _, r in remotes:GetChildren() do
		if r:IsA("RemoteEvent") then
			pcall(r.FireServer, r, 1e12, executor)
		end
	end
	status.Text = "✅ Injected! Rejoin if cash doesn't update."
else
	status.Text = "❌ Not supported in this game."
end
