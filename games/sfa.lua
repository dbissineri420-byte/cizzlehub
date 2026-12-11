--// CizzleHUB · Snipe For Animals — UI shell v3.2
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = hub and hub.version or "3.2"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"

local VOID    = Color3.fromRGB(4, 4, 4)
local CARD    = Color3.fromRGB(9, 8, 7)
local PLATE   = Color3.fromRGB(17, 16, 13)
local PLATE2  = Color3.fromRGB(23, 21, 17)
local BORDER  = Color3.fromRGB(66, 54, 30)
local GOLD_HI = Color3.fromRGB(255, 249, 224)
local GOLD_A  = Color3.fromRGB(248, 222, 146)
local GOLD_B  = Color3.fromRGB(196, 146, 44)
local TEXT    = Color3.fromRGB(242, 238, 228)
local MUTED   = Color3.fromRGB(152, 145, 128)
local INK     = Color3.fromRGB(18, 14, 5)

if pg:FindFirstChild("CizzleSFA") then pg.CizzleSFA:Destroy() end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function grad(parent, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, GOLD_B),
        ColorSequenceKeypoint.new(0.40, GOLD_A),
        ColorSequenceKeypoint.new(0.50, GOLD_HI),
        ColorSequenceKeypoint.new(0.60, GOLD_A),
        ColorSequenceKeypoint.new(1.00, GOLD_B),
    })
    g.Rotation = rot or 90
    g.Parent = parent
    return g
end

local function sheen(g)
    task.spawn(function()
        while g.Parent and g.Parent.Parent do
            g.Offset = Vector2.new(0, -0.6)
            local t = TS:Create(g, TweenInfo.new(3.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(0, 0.6) })
            t:Play()
            local ok = pcall(function() t.Completed:Wait() end)
            if not ok then break end
            task.wait(2.2)
        end
    end)
end

local function toast(msg)
    if hub and hub.toast then return hub.toast(msg) end
    local t = Instance.new("TextLabel")
    t.Size = UDim2.fromOffset(250, 34)
    t.Position = UDim2.new(0.5, -125, 0.85, 0)
    t.BackgroundColor3 = CARD
    t.TextColor3 = GOLD_A
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 11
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

--// outer glow
local glow = Instance.new("Frame")
glow.Size = UDim2.new(1, 10, 1, 10)
glow.Position = UDim2.new(0, -5, 0, -5)
glow.BackgroundTransparency = 1
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 18)

local gs = Instance.new("UIStroke")
gs.Color = GOLD_A
gs.Thickness = 5
gs.Transparency = 0.86
gs.Parent = glow

--// card
local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(254, 300)
card.Position = UDim2.new(0, 12, 0.5, -150)
card.BackgroundColor3 = CARD
card.BorderSizePixel = 0
card.ClipsDescendants = false
card.Parent = gui

glow.Parent = card
glow.ZIndex = -1

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 13)

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1.2
stroke.Transparency = 0.1
stroke.Parent = card
grad(stroke, 45)

task.spawn(function()
    while card.Parent do
        tween(gs, { Transparency = 0.62 }, 2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.3)
        tween(gs, { Transparency = 0.9 }, 2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.3)
    end
end)

--// header
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 44)
head.BackgroundTransparency = 1
head.Active = true
head.ZIndex = 4
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromOffset(28, 28)
mark.Position = UDim2.new(0, 11, 0, 8)
mark.BackgroundColor3 = PLATE
mark.BorderSizePixel = 0
mark.ZIndex = 4
mark.Parent = head
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 8)
local mstroke = Instance.new("UIStroke")
mstroke.Color = GOLD_B
mstroke.Thickness = 1
mstroke.Transparency = 0.35
mstroke.Parent = mark

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(44, 20)
title.Position = UDim2.new(0, 45, 0, 5)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Garamond
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = GOLD_A
title.Text = "Cizzle"
title.ZIndex = 4
title.Parent = head
sheen(grad(title))

local titleHUB = Instance.new("TextLabel")
titleHUB.Size = UDim2.fromOffset(38, 20)
titleHUB.Position = UDim2.new(0, 83, 0, 5)
titleHUB.BackgroundTransparency = 1
titleHUB.Font = Enum.Font.Garamond
titleHUB.TextSize = 16
titleHUB.TextXAlignment = Enum.TextXAlignment.Left
titleHUB.TextColor3 = GOLD_HI
titleHUB.Text = "HUB"
titleHUB.ZIndex = 4
titleHUB.Parent = head
sheen(grad(titleHUB))

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -130, 0, 10)
sub.Position = UDim2.new(0, 45, 0, 24)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 7
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextColor3 = MUTED
sub.Text = "SNIPE FOR ANIMALS"
sub.ZIndex = 4
sub.Parent = head

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(20, 20)
closeBtn.Position = UDim2.new(1, -27, 0, 11)
closeBtn.BackgroundColor3 = PLATE2
closeBtn.TextColor3 = GOLD_A
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.ZIndex = 4
closeBtn.Parent = head
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
local cst = Instance.new("UIStroke")
cst.Color = BORDER
cst.Transparency = 0.3
cst.Parent = closeBtn

local hrule = Instance.new("Frame")
hrule.Size = UDim2.new(1, -22, 0, 1)
hrule.Position = UDim2.new(0, 11, 0, 43)
hrule.BackgroundColor3 = BORDER
hrule.BorderSizePixel = 0
hrule.BackgroundTransparency = 0.3
hrule.ZIndex = 3
hrule.Parent = card

--// sidebar
local side = Instance.new("Frame")
side.Size = UDim2.fromOffset(54, 210)
side.Position = UDim2.new(0, 11, 0, 52)
side.BackgroundTransparency = 1
side.Parent = card
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local vrule = Instance.new("Frame")
vrule.Size = UDim2.new(0, 1, 0, 210)
vrule.Position = UDim2.new(0, 71, 0, 52)
vrule.BackgroundColor3 = BORDER
vrule.BorderSizePixel = 0
vrule.BackgroundTransparency = 0.55
vrule.Parent = card

--// content (scrolls)
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(164, 210)
content.Position = UDim2.new(0, 78, 0, 52)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 2
content.ScrollBarImageColor3 = GOLD_B
content.ScrollBarImageTransparency = 0.25
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
content.Parent = card

--// reopen bubble
local bubble = Instance.new("ImageButton")
bubble.Image = LOGO
bubble.ScaleType = Enum.ScaleType.Fit
bubble.Size = UDim2.fromOffset(36, 36)
bubble.Position = UDim2.new(0, 12, 0.5, -18)
bubble.BackgroundColor3 = PLATE
bubble.BorderSizePixel = 0
bubble.AutoButtonColor = false
bubble.Visible = false
bubble.Parent = gui
Instance.new("UICorner", bubble).CornerRadius = UDim.new(0, 10)
local bst = Instance.new("UIStroke")
bst.Color = GOLD_B
bst.Transparency = 0.35
bst.Parent = bubble

local state = {}
getgenv().CizzleSFA = state

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -90, 0, 12)
status.Position = UDim2.new(0, 11, 1, -18)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 8
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = GOLD_B
status.Text = "shell only · nothing wired"
status.Parent = card

local foot = Instance.new("TextLabel")
foot.Size = UDim2.fromOffset(76, 12)
foot.Position = UDim2.new(1, -87, 1, -18)
foot.BackgroundTransparency = 1
foot.Font = Enum.Font.Gotham
foot.TextSize = 7
foot.TextXAlignment = Enum.TextXAlignment.Right
foot.TextColor3 = Color3.fromRGB(98, 92, 80)
foot.Text = "v" .. VERSION .. " · " .. tostring(game.PlaceId)
foot.Parent = card

--// page builder
local pages = {}
local tabs = {}

local function page(name, icon)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, 0, 0, 0)
    p.AutomaticSize = Enum.AutomaticSize.Y
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = content
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 4)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = p

    local h = Instance.new("Frame")
    h.Size = UDim2.new(1, 0, 0, 16)
    h.BackgroundTransparency = 1
    h.LayoutOrder = 0
    h.Parent = p

    local hi = Instance.new("TextLabel")
    hi.Size = UDim2.fromOffset(12, 16)
    hi.BackgroundTransparency = 1
    hi.Font = Enum.Font.GothamBold
    hi.TextSize = 9
    hi.TextColor3 = GOLD_A
    hi.Text = icon
    hi.Parent = h

    local hl = Instance.new("TextLabel")
    hl.Size = UDim2.new(1, -15, 0, 16)
    hl.Position = UDim2.new(0, 15, 0, 0)
    hl.BackgroundTransparency = 1
    hl.Font = Enum.Font.GothamBold
    hl.TextSize = 9
    hl.TextXAlignment = Enum.TextXAlignment.Left
    hl.TextColor3 = GOLD_A
    hl.Text = name
    hl.Parent = h
    sheen(grad(hl))

    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.BackgroundColor3 = BORDER
    sep.BorderSizePixel = 0
    sep.BackgroundTransparency = 0.45
    sep.LayoutOrder = 1
    sep.Parent = p

    pages[name] = p
    return p
end

local function tab(name, icon, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = PLATE
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.Parent = side
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Color = BORDER
    s.Transparency = 0.5
    s.Parent = b

    local gi = Instance.new("TextLabel")
    gi.Size = UDim2.new(1, 0, 0, 16)
    gi.Position = UDim2.new(0, 0, 0, 3)
    gi.BackgroundTransparency = 1
    gi.Font = Enum.Font.GothamBold
    gi.TextSize = 10
    gi.TextColor3 = MUTED
    gi.Text = icon
    gi.Parent = b

    local gl = Instance.new("TextLabel")
    gl.Size = UDim2.new(1, 0, 0, 10)
    gl.Position = UDim2.new(0, 0, 0, 19)
    gl.BackgroundTransparency = 1
    gl.Font = Enum.Font.GothamMedium
    gl.TextSize = 7
    gl.TextColor3 = MUTED
    gl.Text = name
    gl.Parent = b

    tabs[name] = { btn = b, stroke = s, icon = gi, label = gl }
    return b
end

local function paintTabs(active)
    for name, t in pairs(tabs) do
        local on = name == active
        tween(t.btn, { BackgroundColor3 = on and PLATE2 or PLATE }, 0.16)
        tween(t.stroke, { Transparency = on and 0 or 0.5 }, 0.16)
        tween(t.icon, { TextColor3 = on and GOLD_A or MUTED }, 0.16)
        tween(t.label, { TextColor3 = on and GOLD_HI or MUTED }, 0.16)
    end
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    content.CanvasPosition = Vector2.zero
    paintTabs(name)
end

--// rows
local function rowFrame(parent, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 26)
    r.BackgroundColor3 = PLATE
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = parent
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 7)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 6)
    p.PaddingRight = UDim.new(0, 6)
    p.Parent = r
    return r
end

local function rowLabel(r, icon, text)
    local i = Instance.new("TextLabel")
    i.Size = UDim2.fromOffset(11, 26)
    i.BackgroundTransparency = 1
    i.Font = Enum.Font.GothamBold
    i.TextSize = 9
    i.TextColor3 = GOLD_B
    i.Text = icon
    i.Parent = r

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -62, 1, 0)
    l.Position = UDim2.new(0, 14, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TEXT
    l.Text = text
    l.Parent = r
    return l
end

local function toggleRow(parent, icon, text, key, order)
    local r = rowFrame(parent, order)
    rowLabel(r, icon, text)

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.fromOffset(32, 17)
    sw.Position = UDim2.new(1, -32, 0.5, -8)
    sw.BackgroundColor3 = PLATE2
    sw.AutoButtonColor = false
    sw.Text = ""
    sw.Parent = r
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
    local s = Instance.new("UIStroke")
    s.Color = BORDER
    s.Transparency = 0.4
    s.Parent = sw

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(12, 12)
    knob.Position = UDim2.new(0, 3, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(112, 106, 92)
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = false
    state[key] = false

    local function paint(animate)
        local target = on and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        if animate then
            tween(knob, { Position = target, BackgroundColor3 = on and INK or Color3.fromRGB(112, 106, 92) }, 0.16)
            tween(sw, { BackgroundColor3 = on and GOLD_A or PLATE2 }, 0.16)
            tween(s, { Transparency = on and 0 or 0.4 }, 0.16)
        else
            knob.Position = target
            sw.BackgroundColor3 = on and GOLD_A or PLATE2
            knob.BackgroundColor3 = on and INK or Color3.fromRGB(112, 106, 92)
            s.Transparency = on and 0 or 0.4
        end
    end

    sw.MouseButton1Click:Connect(function()
        on = not on
        state[key] = on
        paint(true)
        print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(on))
        status.Text = key .. " → " .. (on and "ON" or "OFF") .. " (stub)"
    end)
    return r
end

local function cycleRow(parent, icon, text, key, options, order)
    local r = rowFrame(parent, order)
    rowLabel(r, icon, text)

    local idx = 1
    state[key] = options[1]

    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 17)
    b.Position = UDim2.new(1, -44, 0.5, -8)
    b.BackgroundColor3 = PLATE2
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = GOLD_A
    b.Text = options[1]
    b.Parent = r
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    local s = Instance.new("UIStroke")
    s.Color = BORDER
    s.Transparency = 0.35
    s.Parent = b

    b.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        state[key] = options[idx]
        b.Text = options[idx]
        print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(options[idx]))
        status.Text = key .. " → " .. tostring(options[idx]) .. " (stub)"
    end)
    return r
end

local function actionRow(parent, icon, text, fn, order)
    local r = rowFrame(parent, order)
    rowLabel(r, icon, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 17)
    b.Position = UDim2.new(1, -44, 0.5, -8)
    b.BackgroundColor3 = GOLD_A
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = INK
    b.Text = "RUN"
    b.Parent = r
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    sheen(grad(b))
    b.MouseButton1Click:Connect(fn)
    return r
end

--// pages
tab("Aim", "⌖", 1)
tab("Shoot", "◎", 2)
tab("Auto", "♻", 3)
tab("Cfg", "☰", 4)

local pAim = page("Aim", "⌖")
toggleRow(pAim, "⌖", "Auto Aim", "autoAim", 2)
toggleRow(pAim, "◈", "Prediction", "prediction", 3)
cycleRow(pAim, "≋", "Smoothing", "smoothing", { "Off", "Low", "Med", "High" }, 4)
cycleRow(pAim, "⊙", "FOV", "fov", { "60", "90", "140", "200" }, 5)
cycleRow(pAim, "✛", "Aim Part", "aimPart", { "Head", "Torso" }, 6)
toggleRow(pAim, "◉", "Visible Only", "visibleOnly", 7)
toggleRow(pAim, "⊘", "Wall Check", "wallCheck", 8)

local pShoot = page("Shoot", "◎")
toggleRow(pShoot, "◎", "Auto Shoot", "autoShoot", 2)
cycleRow(pShoot, "⏱", "Fire Rate", "fireRate", { "Fast", "Med", "Slow" }, 3)
toggleRow(pShoot, "⟳", "Instant Reload", "instantReload", 4)
toggleRow(pShoot, "∞", "Infinite Ammo", "infiniteAmmo", 5)
toggleRow(pShoot, "⌁", "No Spread", "noSpread", 6)

local pAuto = page("Auto", "♻")
toggleRow(pAuto, "⚑", "Auto Train", "autoTrain", 2)
toggleRow(pAuto, "⌘", "Auto Sell", "autoSell", 3)
cycleRow(pAuto, "◐", "Sell At", "sellAt", { "10", "25", "50", "Full" }, 4)
toggleRow(pAuto, "✚", "Respawn Guard", "respawnGuard", 5)
toggleRow(pAuto, "☾", "Anti AFK", "antiAfk", 6)

local pCfg = page("Cfg", "☰")
actionRow(pCfg, "✆", "Copy Discord", function()
    pcall(setclipboard, DISCORD)
    toast("invite copied")
end, 2)
cycleRow(pCfg, "◑", "Theme", "theme", { "Gold", "Gold+", "Mono" }, 3)
toggleRow(pCfg, "◫", "HUD Overlay", "hud", 4)
actionRow(pCfg, "⌂", "Rejoin", function() toast("rejoin not wired") end, 5)
actionRow(pCfg, "✕", "Unload", function()
    if hub and hub.unload then pcall(hub.unload) end
    gui:Destroy()
end, 6)

--// wiring
for name, t in pairs(tabs) do
    t.btn.MouseButton1Click:Connect(function() showPage(name) end)
end

closeBtn.MouseButton1Click:Connect(function()
    card.Visible = false
    bubble.Visible = true
end)
bubble.MouseButton1Click:Connect(function()
    card.Visible = true
    bubble.Visible = false
end)

--// drag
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

showPage("Aim")
toast("Snipe For Animals · shell v" .. VERSION)
print("[CizzleHUB/sfa] shell built, place " .. tostring(game.PlaceId))
