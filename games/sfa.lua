--// Snipe For Animals — v1 placeholder
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleSFA"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 9998
gui.Parent = pg

local f = Instance.new("Frame")
f.Size = UDim2.fromOffset(230, 96)
f.Position = UDim2.new(0, 70, 0.5, -48)
f.BackgroundColor3 = Color3.fromRGB(8, 7, 6)
f.BorderSizePixel = 0
f.Parent = gui
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 12)
local s = Instance.new("UIStroke")
s.Color = Color3.fromRGB(58, 48, 28)
s.Parent = f

local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, -20, 1, -20)
l.Position = UDim2.new(0, 10, 0, 10)
l.BackgroundTransparency = 1
l.Font = Enum.Font.GothamMedium
l.TextSize = 12
l.TextWrapped = true
l.TextColor3 = Color3.fromRGB(243, 217, 139)
l.Text = "Snipe For Animals\nmodule loaded — v1 pending\nplace " .. tostring(game.PlaceId)
l.Parent = f

print("CizzleHUB/sfa: module ran, place " .. tostring(game.PlaceId))
