--// CizzleHUB · Ragdoll Soccer — v0.3 (GUI ONLY)
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = "0.3"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"

local THEMES = {
    { name = "Gold",      card = Color3.fromRGB(9, 8, 7),     plate = Color3.fromRGB(17, 16, 13), plate2 = Color3.fromRGB(23, 21, 17), border = Color3.fromRGB(66, 54, 30),  gdark = Color3.fromRGB(196, 146, 44), accent = Color3.fromRGB(248, 222, 146), hi = Color3.fromRGB(255, 249, 224), text = Color3.fromRGB(242, 238, 228), muted = Color3.fromRGB(152, 145, 128), ink = Color3.fromRGB(18, 14, 5) },
    { name = "Gold+",     card = Color3.fromRGB(12, 10, 6),   plate = Color3.fromRGB(26, 21, 11), plate2 = Color3.fromRGB(38, 30, 13), border = Color3.fromRGB(120, 92, 32), gdark = Color3.fromRGB(255, 168, 24), accent = Color3.fromRGB(255, 226, 120), hi = Color3.fromRGB(255, 255, 245), text = Color3.fromRGB(255, 250, 236), muted = Color3.fromRGB(186, 168, 128), ink = Color3.fromRGB(20, 12, 0) },
    { name = "Void",      card = Color3.fromRGB(6, 5, 10),    plate = Color3.fromRGB(14, 12, 22), plate2 = Color3.fromRGB(21, 18, 33), border = Color3.fromRGB(52, 40, 86),  gdark = Color3.fromRGB(88, 62, 168),  accent = Color3.fromRGB(182, 158, 255), hi = Color3.fromRGB(240, 232, 255), text = Color3.fromRGB(232, 228, 244), muted = Color3.fromRGB(134, 126, 160), ink = Color3.fromRGB(10, 7, 20) },
    { name = "Mint",      card = Color3.fromRGB(5, 10, 8),    plate = Color3.fromRGB(12, 22, 18), plate2 = Color3.fromRGB(18, 32, 26), border = Color3.fromRGB(34, 78, 60),  gdark = Color3.fromRGB(38, 158, 110), accent = Color3.fromRGB(146, 242, 198), hi = Color3.fromRGB(228, 255, 244), text = Color3.fromRGB(226, 242, 234), muted = Color3.fromRGB(126, 158, 142), ink = Color3.fromRGB(4, 20, 14) },
    { name = "Bloodrave", card = Color3.fromRGB(11, 5, 6),    plate = Color3.fromRGB(23, 10, 12), plate2 = Color3.fromRGB(34, 14, 17), border = Color3.fromRGB(96, 28, 36),  gdark = Color3.fromRGB(196, 28, 46),  accent = Color3.fromRGB(255, 92, 108), hi = Color3.fromRGB(255, 214, 218), text = Color3.fromRGB(246, 230, 232), muted = Color3.fromRGB(162, 126, 130), ink = Color3.fromRGB(20, 4, 6) },
    { name = "Hacker",    card = Color3.fromRGB(4, 9, 6),     plate = Color3.fromRGB(10, 20, 13), plate2 = Color3.fromRGB(15, 30, 19), border = Color3.fromRGB(26, 74, 44),  gdark = Color3.fromRGB(36, 200, 104), accent = Color3.fromRGB(96, 255, 148), hi = Color3.fromRGB(220, 255, 232), text = Color3.fromRGB(220, 244, 228), muted = Color3.fromRGB(112, 154, 126), ink = Color3.fromRGB(2, 18, 10) },
}

local TH = THEMES[1]

if pg:FindFirstChild("CizzleRS") then pg.CizzleRS:Destroy() end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local reg = { plate = {}, plate2 = {}, border = {}, accentText = {}, text = {}, muted = {}, grads = {} }
local repainters = {}

--// hardened: an unknown bucket creates itself instead of erroring
local function add(role, inst)
    local bucket = reg[role]
    if not bucket then
        bucket = {}
        reg[role] = bucket
    end
    table.insert(bucket, inst)
    return inst
end

local function grad(parent, rot)
    local g = Instance.new("UIGradient")
    g.Rotation = rot or 90
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, TH.gdark),
        ColorSequenceKeypoint.new(0.40, TH.accent),
        ColorSequenceKeypoint.new(0.50, TH.hi),
        ColorSequenceKeypoint.new(0.60, TH.accent),
        ColorSequenceKeypoint.new(1.00, TH.gdark),
    })
    g.Parent = parent
    table.insert(reg.grads, g)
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
    t.Size = UDim2.fromOffset(240, 30)
    t.Position = UDim2.new(0.5, -120, 0.86, 0)
    t.BackgroundColor3 = TH.card
    t.TextColor3 = TH.accent
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 10
    t.TextWrapped = true
    t.Text = msg
    t.Parent = pg
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
    task.delay(4, function() t:Destroy() end)
end

local TeleportService = game:GetService("TeleportService")
local LOADER_URL = "https://raw.githubusercontent.com/dbissineri420-byte/cizzlehub/main/loader.lua"

local function rejoin()
    local line = 'loadstring(game:HttpGet("' .. LOADER_URL .. '"))()'
    pcall(function() queue_on_teleport(line) end)
    toast("Rejoining…")
    pcall(function()
        if game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr)
        else
            TeleportService:Teleport(game.PlaceId, plr)
        end
    end)
end

local UI_PARENT = pg
pcall(function()
    if type(gethui) == "function" then UI_PARENT = gethui() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleRS"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 2000000
gui.Parent = UI_PARENT

task.spawn(function()
    while true do
        task.wait(0.5)
        if gui.Parent ~= UI_PARENT then
            pcall(function() gui.Parent = UI_PARENT end)
        end
    end
end)

local glow = Instance.new("Frame")
glow.Size = UDim2.new(1, 8, 1, 8)
glow.Position = UDim2.new(0, -4, 0, -4)
glow.BackgroundTransparency = 1
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 14)

local gs = Instance.new("UIStroke")
gs.Color = TH.accent
gs.Thickness = 4
gs.Transparency = 0.86
gs.Parent = glow
add("border", gs)

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(286, 400)
card.Position = UDim2.new(0, 10, 0.5, -200)
card.BackgroundColor3 = TH.card
card.BorderSizePixel = 0
card.ClipsDescendants = true
card.Parent = gui

glow.Parent = card
glow.ZIndex = -1

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 11)

--// keep it on screen whatever the viewport
task.defer(function()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local sz = card.AbsoluteSize
    if sz.X < 1 then sz = Vector2.new(286, 400) end
    card.Position = UDim2.fromOffset(
        math.clamp(10, 0, math.max(vp.X - sz.X, 0)),
        math.clamp((vp.Y - sz.Y) / 2, 0, math.max(vp.Y - sz.Y, 0))
    )
end)

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1
stroke.Transparency = 0.12
stroke.Parent = card
grad(stroke, 45)

task.spawn(function()
    while card.Parent do
        tween(gs, { Transparency = 0.64 }, 2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.3)
        tween(gs, { Transparency = 0.9 }, 2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.3)
    end
end)

local state = {}
getgenv().CizzleRS = state

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -76, 0, 10)
status.Position = UDim2.new(0, 9, 1, -14)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 7
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = TH.gdark
status.Text = "gui only"
status.Parent = card
add("accentText", status)

local foot = Instance.new("TextLabel")
foot.Size = UDim2.fromOffset(64, 10)
foot.Position = UDim2.new(1, -73, 1, -14)
foot.BackgroundTransparency = 1
foot.Font = Enum.Font.Gotham
foot.TextSize = 6
foot.TextXAlignment = Enum.TextXAlignment.Right
foot.TextColor3 = Color3.fromRGB(98, 92, 80)
foot.Text = "v" .. VERSION
foot.Parent = card

--// header
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 38)
head.BackgroundTransparency = 1
head.Active = true
head.ZIndex = 4
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromOffset(22, 22)
mark.Position = UDim2.new(0, 9, 0, 7)
mark.BackgroundColor3 = TH.plate
mark.BorderSizePixel = 0
mark.ZIndex = 4
mark.Parent = head
add("plate", mark)
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 6)
local mstroke = Instance.new("UIStroke")
mstroke.Thickness = 1
mstroke.Transparency = 0.35
mstroke.Color = TH.gdark
mstroke.Parent = mark
add("border", mstroke)

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(40, 16)
title.Position = UDim2.new(0, 37, 0, 4)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Garamond
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = TH.accent
title.Text = "Cizzle"
title.ZIndex = 4
title.Parent = head
add("accentText", title)
sheen(grad(title))

local titleHUB = Instance.new("TextLabel")
titleHUB.Size = UDim2.fromOffset(34, 16)
titleHUB.Position = UDim2.new(0, 71, 0, 4)
titleHUB.BackgroundTransparency = 1
titleHUB.Font = Enum.Font.Garamond
titleHUB.TextSize = 14
titleHUB.TextXAlignment = Enum.TextXAlignment.Left
titleHUB.TextColor3 = TH.hi
titleHUB.Text = "HUB"
titleHUB.ZIndex = 4
titleHUB.Parent = head
sheen(grad(titleHUB))

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -120, 0, 9)
sub.Position = UDim2.new(0, 37, 0, 20)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 6
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextColor3 = TH.muted
sub.Text = "RAGDOLL SOCCER"
sub.ZIndex = 4
sub.Parent = head
add("muted", sub)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(17, 17)
closeBtn.Position = UDim2.new(1, -23, 0, 9)
closeBtn.BackgroundColor3 = TH.plate2
closeBtn.TextColor3 = TH.accent
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 11
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.ZIndex = 4
closeBtn.Parent = head
add("plate2", closeBtn)
add("accentText", closeBtn)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
local cst = Instance.new("UIStroke")
cst.Transparency = 0.3
cst.Color = TH.border
cst.Parent = closeBtn
add("border", cst)

local hrule = Instance.new("Frame")
hrule.Size = UDim2.new(1, -18, 0, 1)
hrule.Position = UDim2.new(0, 9, 0, 37)
hrule.BorderSizePixel = 0
hrule.BackgroundTransparency = 0.35
hrule.BackgroundColor3 = TH.border
hrule.ZIndex = 3
hrule.Parent = card
add("plate", hrule)

--// rail
local side = Instance.new("Frame")
side.Size = UDim2.fromOffset(46, 312)
side.Position = UDim2.new(0, 9, 0, 44)
side.BackgroundTransparency = 1
side.Parent = card
local slay = Instance.new("UIListLayout")
slay.Padding = UDim.new(0, 3)
slay.SortOrder = Enum.SortOrder.LayoutOrder
slay.Parent = side

local vrule = Instance.new("Frame")
vrule.Size = UDim2.new(0, 1, 0, 312)
vrule.Position = UDim2.new(0, 61, 0, 44)
vrule.BorderSizePixel = 0
vrule.BackgroundTransparency = 0.5
vrule.BackgroundColor3 = TH.border
vrule.Parent = card
add("plate", vrule)

--// content
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(210, 312)
content.Position = UDim2.new(0, 68, 0, 44)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 2
content.ScrollBarImageTransparency = 0.3
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
content.Parent = card
add("accentBg", content)

local pages = {}
local tabs = {}

local function page(name)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, 0, 0, 0)
    p.AutomaticSize = Enum.AutomaticSize.Y
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = content
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 5)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = p
    pages[name] = p
    return p
end

local function tab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 22)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 7
    b.TextColor3 = TH.muted
    b.Text = name:upper()
    b.LayoutOrder = order
    b.Parent = side
    add("plate", b)
    add("muted", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    local s = Instance.new("UIStroke")
    s.Transparency = 0.5
    s.Color = TH.border
    s.Parent = b
    add("border", s)
    tabs[name] = { btn = b, stroke = s }
    return b
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, t in pairs(tabs) do
        local on = n == name
        t.btn.BackgroundColor3 = on and TH.plate2 or TH.plate
        t.btn.TextColor3 = on and TH.accent or TH.muted
        t.stroke.Transparency = on and 0 or 0.5
    end
    content.CanvasPosition = Vector2.zero
end

--// group box
local function group(parent, title, order)
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 0)
    box.AutomaticSize = Enum.AutomaticSize.Y
    box.BackgroundColor3 = TH.plate
    box.BackgroundTransparency = 0.3
    box.BorderSizePixel = 0
    box.LayoutOrder = order
    box.Parent = parent
    add("plate", box)
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    local bs = Instance.new("UIStroke")
    bs.Color = TH.border
    bs.Transparency = 0.4
    bs.Parent = box
    add("border", bs)

    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 5)
    p.PaddingRight = UDim.new(0, 5)
    p.PaddingTop = UDim.new(0, 4)
    p.PaddingBottom = UDim.new(0, 5)
    p.Parent = box

    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 3)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = box

    local h = Instance.new("TextLabel")
    h.Size = UDim2.new(1, 0, 0, 9)
    h.BackgroundTransparency = 1
    h.Font = Enum.Font.GothamBold
    h.TextSize = 6
    h.TextXAlignment = Enum.TextXAlignment.Left
    h.TextColor3 = TH.accent
    h.Text = title:upper()
    h.LayoutOrder = 0
    h.Parent = box
    add("accentText", h)

    local rule = Instance.new("Frame")
    rule.Size = UDim2.new(1, 0, 0, 1)
    rule.BorderSizePixel = 0
    rule.BackgroundTransparency = 0.5
    rule.BackgroundColor3 = TH.border
    rule.LayoutOrder = 1
    rule.Parent = box
    add("plate", rule)

    return box
end

local function gbtn(box, label, subtext, key, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 17)
    r.BackgroundColor3 = TH.plate2
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = box
    add("plate2", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -16, 1, 0)
    l.Position = UDim2.new(0, 4, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.Parent = r
    add("text", l)

    if subtext then
        local s = Instance.new("TextLabel")
        s.Size = UDim2.new(1, -20, 1, 0)
        s.Position = UDim2.new(0, 4, 0, 0)
        s.BackgroundTransparency = 1
        s.Font = Enum.Font.Gotham
        s.TextSize = 6
        s.TextXAlignment = Enum.TextXAlignment.Right
        s.TextColor3 = TH.muted
        s.Text = subtext
        s.Parent = r
        add("muted", s)
    end

    local sq = Instance.new("Frame")
    sq.Size = UDim2.fromOffset(9, 9)
    sq.Position = UDim2.new(1, -13, 0.5, -4.5)
    sq.BackgroundColor3 = TH.plate
    sq.Parent = r
    Instance.new("UICorner", sq).CornerRadius = UDim.new(0, 2)
    local sqs = Instance.new("UIStroke")
    sqs.Color = TH.border
    sqs.Transparency = 0.3
    sqs.Parent = sq
    add("border", sqs)

    local on = false
    state[key] = false

    local function paint()
        sq.BackgroundColor3 = on and TH.accent or TH.plate
        sqs.Transparency = on and 0 or 0.3
    end
    table.insert(repainters, paint)

    r.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            on = not on
            state[key] = on
            paint()
            status.Text = key .. " → " .. (on and "ON" or "OFF")
        end
    end)
    return r
end

local function gstep(box, label, key, from, to, step, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 17)
    r.BackgroundColor3 = TH.plate2
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = box
    add("plate2", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -44, 1, 0)
    l.Position = UDim2.new(0, 4, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.Parent = r
    add("text", l)

    local v = Instance.new("TextLabel")
    v.Size = UDim2.fromOffset(20, 11)
    v.Position = UDim2.new(1, -38, 0.5, -5.5)
    v.BackgroundTransparency = 1
    v.Font = Enum.Font.GothamBold
    v.TextSize = 8
    v.TextColor3 = TH.accent
    v.Text = tostring(from)
    v.Parent = r
    add("accentText", v)

    local val = from
    state[key] = from

    local function mk(sym, x, dir)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(12, 12)
        b.Position = UDim2.new(1, x, 0.5, -6)
        b.BackgroundColor3 = TH.plate
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 9
        b.TextColor3 = TH.accent
        b.Text = sym
        b.Parent = r
        add("plate", b)
        add("accentText", b)
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
        b.MouseButton1Click:Connect(function()
            val = math.clamp(val + step * dir, from, to)
            state[key] = val
            v.Text = tostring(val)
            status.Text = key .. " → " .. tostring(val)
        end)
    end

    mk("-", -52, -1)
    mk("+", -15, 1)
    return r
end

local function gact(box, label, fn, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 17)
    b.BackgroundColor3 = TH.plate2
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 8
    b.TextColor3 = TH.text
    b.Text = label
    b.LayoutOrder = order
    b.Parent = box
    add("plate2", b)
    add("text", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    b.MouseButton1Click:Connect(function()
        status.Text = label .. " pressed"
        if fn then fn() end
    end)
    return b
end

--// build
local ok, err = pcall(function()
    local pAtk = page("Attack")
    local g1 = group(pAtk, "Attack", 1)
    gbtn(g1, "Shot Aimbot", "post check", "shotAimbot", 2)
    gbtn(g1, "Auto Shoot", nil, "autoShoot", 3)
    gbtn(g1, "Pass Assist", nil, "passAssist", 4)
    gbtn(g1, "Ball Reach", nil, "ballReach", 5)
    local g2 = group(pAtk, "Timing", 2)
    gstep(g2, "Shot Delay", "shotDelay", 0, 300, 10, 2)
    gstep(g2, "Charge Hold", "chargeHold", 0, 100, 5, 3)
    local g3 = group(pAtk, "Targeting", 3)
    gbtn(g3, "Through Ball", nil, "throughBall", 2)
    gbtn(g3, "First Time", nil, "firstTime", 3)
    gstep(g3, "Reach Range", "reachRange", 5, 60, 5, 4)

    local pKep = page("Keeper")
    local k1 = group(pKep, "Keeper", 1)
    gbtn(k1, "Auto GK", nil, "autoGK", 2)
    gbtn(k1, "Auto Dive", nil, "autoDive", 3)
    gbtn(k1, "Auto Smother", nil, "autoSmother", 4)
    gbtn(k1, "Auto Positioning", nil, "autoPos", 5)
    local k2 = group(pKep, "Reaction", 2)
    gstep(k2, "Dive Delay", "diveDelay", 0, 200, 10, 2)
    gstep(k2, "Line Depth", "lineDepth", 0, 40, 2, 3)
    local k3 = group(pKep, "Limits", 3)
    gbtn(k3, "Stay In Box", nil, "stayInBox", 2)
    gbtn(k3, "Rush Out", nil, "rushOut", 3)
    gstep(k3, "Max Rush", "maxRush", 0, 60, 5, 4)

    local pDef = page("Defend")
    local d1 = group(pDef, "Defending", 1)
    gbtn(d1, "Auto Tackle", nil, "autoTackle", 2)
    gbtn(d1, "Auto Slide", "box safety", "autoSlide", 3)
    gbtn(d1, "Ball Chase", nil, "ballChase", 4)
    local d2 = group(pDef, "Tackle", 2)
    gstep(d2, "Tackle Delay", "tackleDelay", 0, 200, 10, 2)
    gstep(d2, "Chase Range", "chaseRange", 5, 80, 5, 3)
    local d3 = group(pDef, "Safety", 3)
    gbtn(d3, "Box Only", nil, "boxOnly", 2)
    gbtn(d3, "Avoid Own Goal", nil, "avoidOwn", 3)
    gbtn(d3, "Back Off On Slide", nil, "backOff", 4)

    local pUti = page("Utility")
    local u1 = group(pUti, "Utility", 1)
    gbtn(u1, "Ball Path Prediction", nil, "ballPath", 2)
    gbtn(u1, "Full Keybind Support", nil, "keybinds", 3)
    gbtn(u1, "Anti AFK", nil, "antiAfk", 4)
    local u2 = group(pUti, "Visuals", 2)
    gbtn(u2, "Aim Indicator", nil, "aimIndicator", 2)
    gbtn(u2, "Ball Trail", nil, "ballTrail", 3)
    gbtn(u2, "Reach Ring", nil, "reachRing", 4)
    local u3 = group(pUti, "Prediction", 3)
    gstep(u3, "Lead Time", "leadTime", 0, 100, 5, 2)
    gbtn(u3, "Only When Running", nil, "onlyRun", 3)

    local pMain = page("Main")
    local m1 = group(pMain, "Main", 1)
    gact(m1, "Copy Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, 2)
    gact(m1, "Rejoin Server", rejoin, 3)
    gact(m1, "Unload", function()
        if hub and hub.unload then pcall(hub.unload) end
        gui:Destroy()
    end, 4)
    local m2 = group(pMain, "Watermark", 2)
    gbtn(m2, "Enabled", nil, "watermark", 2)
    gstep(m2, "Position X", "wmX", 0, 100, 1, 3)
    gstep(m2, "Position Y", "wmY", 0, 100, 1, 4)
    local m3 = group(pMain, "Config", 3)
    gact(m3, "Load", nil, 2)
    gact(m3, "Save", nil, 3)
    gact(m3, "Create", nil, 4)
    gact(m3, "Delete", nil, 5)
    local m4 = group(pMain, "Credits", 4)
    local c = Instance.new("TextLabel")
    c.Size = UDim2.new(1, 0, 0, 20)
    c.BackgroundTransparency = 1
    c.Font = Enum.Font.Gotham
    c.TextSize = 7
    c.TextWrapped = true
    c.TextXAlignment = Enum.TextXAlignment.Left
    c.TextYAlignment = Enum.TextYAlignment.Top
    c.TextColor3 = TH.muted
    c.Text = "Cizzle — owner\nVenice — build"
    c.LayoutOrder = 2
    c.Parent = m4
    add("muted", c)

    tab("Attack", 1)
    tab("Keeper", 2)
    tab("Defend", 3)
    tab("Utility", 4)
    tab("Main", 5)
end)

if not ok then
    warn("[CizzleRS] build failed: " .. tostring(err))
    status.Text = "build err"
end

for name, t in pairs(tabs) do
    t.btn.MouseButton1Click:Connect(function() showPage(name) end)
end

showPage("Attack")

closeBtn.MouseButton1Click:Connect(function()
    card.Visible = false
end)

--// drag
local pressing, pressFrom, wasDrag, grabOff, activeTouch = false, nil, false, Vector2.zero, nil

head.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        pressing = true
        pressFrom = input.Position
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
    if not wasDrag and (input.Position - pressFrom).Magnitude > 14 then
        wasDrag = true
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

toast("Ragdoll Soccer · v" .. VERSION)
print("[CizzleHUB/rs] gui only, place " .. tostring(game.PlaceId))
