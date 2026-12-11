--// CizzleHUB · Snipe For Animals — panel shell v3.0 (features stubbed)
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = hub and hub.version or "3.0"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"

local VOID    = Color3.fromRGB(5, 5, 5)
local CARD    = Color3.fromRGB(8, 7, 6)
local PLATE   = Color3.fromRGB(14, 13, 11)
local BORDER  = Color3.fromRGB(58, 48, 28)
local GOLD_HI = Color3.fromRGB(255, 246, 214)
local GOLD_A  = Color3.fromRGB(243, 217, 139)
local GOLD_B  = Color3.fromRGB(184, 137, 42)
local TEXT    = Color3.fromRGB(240, 236, 226)
local MUTED   = Color3.fromRGB(150, 143, 126)
local INK     = Color3.fromRGB(20, 16, 6)

if pg:FindFirstChild("CizzleSFA") then pg.CizzleSFA:Destroy() end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function goldGradient(parent)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, GOLD_B),
        ColorSequenceKeypoint.new(0.42, GOLD_A),
        ColorSequenceKeypoint.new(0.50, GOLD_HI),
        ColorSequenceKeypoint.new(0.58, GOLD_A),
        ColorSequenceKeypoint.new(1.00, GOLD_B),
    })
    g.Rotation = 90
    g.Parent = parent
    return g
end

local function sheen(g)
    task.spawn(function()
        while g.Parent and g.Parent.Parent do
            g.Offset = Vector2.new(0, -0.55)
            local t = TS:Create(g, TweenInfo.new(3.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(0, 0.55) })
            t:Play()
            local ok = pcall(function() t.Completed:Wait() end)
            if not ok then break end
            task.wait(2.6)
        end
    end)
end

local function toast(msg)
    if hub and hub.toast then return hub.toast(msg) end
    local t = Instance.new("TextLabel")
    t.Size = UDim2.fromOffset(280, 42)
    t.Position = UDim2.new(0.5, -140, 0.85, 0)
    t.BackgroundColor3 = CARD
    t.TextColor3 = GOLD_A
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 13
    t.Text = msg
    t.Parent = pg
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Color = BORDER
    s.Transparency = 0.2
    s.Parent = t
    task.delay(3, function() t:Destroy() end)
end

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleSFA"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 9998
gui.Parent = pg

--// panel
local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(300, 0)
card.AutomaticSize = Enum.AutomaticSize.Y
card.Position = UDim2.new(0, 16, 0.5, -190)
card.BackgroundColor3 = CARD
card.BorderSizePixel = 0
card.Parent = gui
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

local stroke = Instance.new("UIStroke")
stroke.Color = BORDER
stroke.Thickness = 1
stroke.Transparency = 0.3
stroke.Parent = card

local pad = Instance.new("UIPadding")
pad.PaddingLeft = UDim.new(0, 16)
pad.PaddingRight = UDim.new(0, 16)
pad.PaddingTop = UDim.new(0, 14)
pad.PaddingBottom = UDim.new(0, 14)
pad.Parent = card

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = card

--// header
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 46)
head.BackgroundTransparency = 1
head.Active = true
head.LayoutOrder = 1
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromOffset(40, 40)
mark.BackgroundColor3 = PLATE
mark.BorderSizePixel = 0
mark.Parent = head
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 9)
local mstroke = Instance.new("UIStroke")
mstroke.Color = BORDER
mstroke.Thickness = 1
mstroke.Transparency = 0.4
mstroke.Parent = mark

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 0, 22)
title.Position = UDim2.new(0, 48, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Garamond
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = GOLD_A
title.Text = "CizzleHUB"
title.Parent = title.Parent or head
sheen(goldGradient(title))

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -100, 0, 14)
sub.Position = UDim2.new(0, 48, 0, 22)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 9
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextColor3 = MUTED
sub.Text = "SNIPE FOR ANIMALS"
sub.Parent = head

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(26, 26)
closeBtn.Position = UDim2.new(1, -26, 0, 10)
closeBtn.BackgroundColor3 = PLATE
closeBtn.TextColor3 = GOLD_A
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.Parent = head
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)
local cstroke = Instance.new("UIStroke")
cstroke.Color = BORDER
cstroke.Transparency = 0.4
cstroke.Parent = closeBtn

--// rule
local rule = Instance.new("Frame")
rule.Size = UDim2.new(1, 0, 0, 1)
rule.BackgroundColor3 = BORDER
rule.BorderSizePixel = 0
rule.BackgroundTransparency = 0.35
rule.LayoutOrder = 2
rule.Parent = card

--// reopen bubble
local bubble = Instance.new("ImageButton")
bubble.Image = LOGO
bubble.ScaleType = Enum.ScaleType.Fit
bubble.Size = UDim2.fromOffset(42, 42)
bubble.Position = UDim2.new(0, 16, 0.5, -21)
bubble.BackgroundColor3 = PLATE
bubble.BorderSizePixel = 0
bubble.AutoButtonColor = false
bubble.Visible = false
bubble.Parent = gui
Instance.new("UICorner", bubble).CornerRadius = UDim.new(0, 12)
local bstroke = Instance.new("UIStroke")
bstroke.Color = BORDER
bstroke.Transparency = 0.35
bstroke.Parent = bubble

local function showPanel(state)
    card.Visible = state
    bubble.Visible = not state
end

--// section + toggle builders
local function section(text, order)
    local s = Instance.new("TextLabel")
    s.Size = UDim2.new(1, 0, 0, 16)
    s.BackgroundTransparency = 1
    s.Font = Enum.Font.GothamBold
    s.TextSize = 9
    s.TextXAlignment = Enum.TextXAlignment.Left
    s.TextColor3 = Color3.fromRGB(122, 112, 88)
    s.Text = text
    s.LayoutOrder = order
    s.Parent = card
    return s
end

local state = {}
getgenv().CizzleSFA = state

local function toggleRow(text, key, order)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 34)
    row.BackgroundTransparency = 1
    row.LayoutOrder = order
    row.Parent = card

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -52, 1, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TEXT
    l.Text = text
    l.Parent = row

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.fromOffset(42, 22)
    sw.Position = UDim2.new(1, -42, 0.5, -11)
    sw.BackgroundColor3 = PLATE
    sw.AutoButtonColor = false
    sw.Text = ""
    sw.Parent = row
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
    local sws = Instance.new("UIStroke")
    sws.Color = BORDER
    sws.Transparency = 0.3
    sws.Parent = sw

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.Position = UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(120, 114, 100)
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = false
    state[key] = false

    local function paint(animate)
        local target = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        if animate then
            tween(knob, { Position = target }, 0.16)
            tween(sw, { BackgroundColor3 = on and GOLD_A or PLATE }, 0.16)
            tween(knob, { BackgroundColor3 = on and INK or Color3.fromRGB(120, 114, 100) }, 0.16)
        else
            knob.Position = target
            sw.BackgroundColor3 = on and GOLD_A or PLATE
            knob.BackgroundColor3 = on and INK or Color3.fromRGB(120, 114, 100)
        end
    end

    sw.MouseButton1Click:Connect(function()
        on = not on
        state[key] = on
        paint(true)
        print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(on))
        status.Text = key .. " → " .. (on and "ON" or "OFF") .. " (stub)"
    end)

    return row
end

--// sections
section("TARGETING", 3)
toggleRow("Auto Aim", "autoAim", 4)
toggleRow("Auto Shoot", "autoShoot", 5)
toggleRow("Prediction", "prediction", 6)

section("AUTOMATION", 7)
toggleRow("Auto Train", "autoTrain", 8)
toggleRow("Auto Sell", "autoSell", 9)
toggleRow("Respawn Guard", "respawnGuard", 10)

section("MISC", 11)
toggleRow("Anti AFK", "antiAfk", 12)

--// footer
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 14)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 10
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = GOLD_B
status.Text = "shell only — features not wired"
status.LayoutOrder = 13
status.Parent = card

local foot = Instance.new("TextLabel")
foot.Size = UDim2.new(1, 0, 0, 12)
foot.BackgroundTransparency = 1
foot.Font = Enum.Font.Gotham
foot.TextSize = 9
foot.TextXAlignment = Enum.TextXAlignment.Left
foot.TextColor3 = Color3.fromRGB(96, 91, 80)
foot.Text = "v" .. VERSION .. "  ·  place " .. tostring(game.PlaceId)
foot.LayoutOrder = 14
foot.Parent = card

--// close / reopen
closeBtn.MouseButton1Click:Connect(function() showPanel(false) end)
bubble.MouseButton1Click:Connect(function() showPanel(true) end)

--// drag by header
local pressing, pressFrom, moved, wasDrag, grabOff, activeTouch = false, nil, 0, false, Vector2.zero, nil

head.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        pressing = true
        pressFrom = input.Position
        moved = 0
        wasDrag = false
        activeTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
        grabOff = Vector2.new(input.Position.X - card.AbsolutePosition.X, input.Position.Y - card.AbsolutePosition.Y)
    end
end)

UIS.InputChanged:Connect(function(input)
    if not pressing then return end
    local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
    local isTouch = input.UserInputType == Enum.UserInputType.Touch and activeTouch ~= nil and input == activeTouch
    if not isMouse and not isTouch then return end

    moved = (input.Position - pressFrom).Magnitude
    if not wasDrag and moved > 22 then
        wasDrag = true
        grabOff = Vector2.new(input.Position.X - card.AbsolutePosition.X, input.Position.Y - card.AbsolutePosition.Y)
    end
    if wasDrag then
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local sz = card.AbsoluteSize
        card.Position = UDim2.fromOffset(
            math.clamp(input.Position.X - grabOff.X, 0, math.max(vp.X - sz.X, 0)),
            math.clamp(input.Position.Y - grabOff.Y, 0, math.max(vp.Y - sz.Y, 0))
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if not pressing then return end
    local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
    local isTouch = input.UserInputType == Enum.UserInputType.Touch and activeTouch ~= nil and input == activeTouch
    if not isMouse and not isTouch then return end
    pressing = false
    activeTouch = nil
end)

showPanel(true)
toast("Snipe For Animals · shell loaded")
print("[CizzleHUB/sfa] shell built, place " .. tostring(game.PlaceId))
