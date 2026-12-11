return function(hub)
    local plr = game:GetService("Players").LocalPlayer
    local gui = Instance.new("ScreenGui")
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.Parent = plr:WaitForChild("PlayerGui")

    local f = Instance.new("Frame")
    f.Size = UDim2.fromOffset(210, 80)
    f.Position = UDim2.new(0, 70, 0.5, -40)
    f.BackgroundColor3 = Color3.fromRGB(8, 7, 6)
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
    l.Text = "Snipe For Animals\nmodule loaded — v1 pending"
    l.Parent = f

    hub.toast("sfa.lua loaded")
end
