--// CizzleHUB · Ragdoll Soccer — v0.1 (GUI ONLY)
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = "0.1"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"
local TFILE   = "cizzle_rs_theme.txt"

local EXTRA = {}
local COLS, CW, CH, INSET, SRC = 4, 204, 205, 0.07, 1024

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

local reg = { card = {}, plate = {}, plate2 = {}, border = {}, accentStroke = {}, accentText = {}, text = {}, muted = {}, ink = {}, grads = {} }
local repainters = {}

local function add(role, inst) table.insert(reg[role], inst) return inst end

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
    t.Size = UDim2.fromOffset(280, 34)
    t.Position = UDim2.new(0.5, -140, 0.85, 0)
    t.BackgroundColor3 = TH.card
    t.TextColor3 = TH.accent
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 11
    t.TextWrapped = true
    t.Text = msg
    t.Parent = pg
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
    task.delay(4, function() t:Destroy() end)
end

local TeleportService = game:GetService("TeleportService")
local LOADER_URL = "https://raw.githubusercontent.com/dbissineri420-byte/cizzlehub/main/loader.lua"

local function queueLoader()
    local line = 'loadstring(game:HttpGet("' .. LOADER_URL .. '"))()'
    local done = false
    pcall(function()
        if type(queue_on_teleport) == "function" then
            queue_on_teleport(line)
            done = true
        end
    end)
    if done then return true end
    pcall(function()
        if syn and syn.queue_on_teleport then
            syn.queue_on_teleport(line)
            done = true
        end
    end)
    return done
end

local function rejoin()
    local queued = queueLoader()
    toast(queued and "Rejoining…" or "Rejoining — hub will not auto-reopen")
    local ok = pcall(function()
        if game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr)
        else
            TeleportService:Teleport(game.PlaceId, plr)
        end
    end)
    if not ok then
        pcall(function() TeleportService:Teleport(game.PlaceId, plr) end)
    end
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
glow.Size = UDim2.new(1, 10, 1, 10)
glow.Position = UDim2.new(0, -5, 0, -5)
glow.BackgroundTransparency = 1
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 18)

local gs = Instance.new("UIStroke")
gs.Color = TH.accent
gs.Thickness = 5
gs.Transparency = 0.86
gs.Parent = glow
add("accentStroke", gs)

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(340, 470)
card.Position = UDim2.new(0, 12, 0.5, -235)
card.BackgroundColor3 = TH.card
card.BorderSizePixel = 0
card.ClipsDescendants = false
card.Parent = gui
add("card", card)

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

local state = {}
getgenv().CizzleRS = state

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -90, 0, 12)
status.Position = UDim2.new(0, 11, 1, -18)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 8
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = TH.gdark
status.Text = "gui only — logic pending"
status.Parent = card
add("accentText", status)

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
mark.BackgroundColor3 = TH.plate
mark.BorderSizePixel = 0
mark.ZIndex = 4
mark.Parent = head
add("plate", mark)
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 8)
local mstroke = Instance.new("UIStroke")
mstroke.Thickness = 1
mstroke.Transparency = 0.35
mstroke.Color = TH.gdark
mstroke.Parent = mark
add("accentStroke", mstroke)

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(44, 20)
title.Position = UDim2.new(0, 45, 0, 5)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Garamond
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = TH.accent
title.Text = "Cizzle"
title.ZIndex = 4
title.Parent = head
add("accentText", title)
sheen(grad(title))

local titleHUB = Instance.new("TextLabel")
titleHUB.Size = UDim2.fromOffset(38, 20)
titleHUB.Position = UDim2.new(0, 83, 0, 5)
titleHUB.BackgroundTransparency = 1
titleHUB.Font = Enum.Font.Garamond
titleHUB.TextSize = 16
titleHUB.TextXAlignment = Enum.TextXAlignment.Left
titleHUB.TextColor3 = TH.hi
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
sub.TextColor3 = TH.muted
sub.Text = "RAGDOLL SOCCER"
sub.ZIndex = 4
sub.Parent = head
add("muted", sub)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(20, 20)
closeBtn.Position = UDim2.new(1, -27, 0, 11)
closeBtn.BackgroundColor3 = TH.plate2
closeBtn.TextColor3 = TH.accent
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.ZIndex = 4
closeBtn.Parent = head
add("plate2", closeBtn)
add("accentText", closeBtn)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
local cst = Instance.new("UIStroke")
cst.Transparency = 0.3
cst.Color = TH.border
cst.Parent = closeBtn
add("border", cst)

local hrule = Instance.new("Frame")
hrule.Size = UDim2.new(1, -22, 0, 1)
hrule.Position = UDim2.new(0, 11, 0, 43)
hrule.BorderSizePixel = 0
hrule.BackgroundTransparency = 0.3
hrule.BackgroundColor3 = TH.border
hrule.ZIndex = 3
hrule.Parent = card
add("plate", hrule)

local side = Instance.new("Frame")
side.Size = UDim2.fromOffset(56, 372)
side.Position = UDim2.new(0, 11, 0, 52)
side.BackgroundTransparency = 1
side.Parent = card
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local vrule = Instance.new("Frame")
vrule.Size = UDim2.new(0, 1, 0, 372)
vrule.Position = UDim2.new(0, 73, 0, 52)
vrule.BorderSizePixel = 0
vrule.BackgroundTransparency = 0.55
vrule.BackgroundColor3 = TH.border
vrule.Parent = card
add("plate", vrule)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(250, 372)
content.Position = UDim2.new(0, 80, 0, 52)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 2
content.ScrollBarImageTransparency = 0.25
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
content.Parent = card
add("accentBg", content)

local bubble = Instance.new("ImageButton")
bubble.Image = LOGO
bubble.ScaleType = Enum.ScaleType.Fit
bubble.Size = UDim2.fromOffset(36, 36)
bubble.Position = UDim2.new(0, 12, 0.5, -18)
bubble.BackgroundColor3 = TH.plate
bubble.BorderSizePixel = 0
bubble.AutoButtonColor = false
bubble.Visible = false
bubble.Parent = gui
add("plate", bubble)
Instance.new("UICorner", bubble).CornerRadius = UDim.new(0, 10)
local bst = Instance.new("UIStroke")
bst.Transparency = 0.35
bst.Color = TH.gdark
bst.Parent = bubble
add("accentStroke", bst)

--// pages
local pages = {}
local tabs = {}

local function page(name)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, 0, 0, 0)
    p.AutomaticSize = Enum.AutomaticSize.Y
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = content
    pages[name] = p
    return p
end

local function tab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 26)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = TH.muted
    b.Text = name:upper()
    b.LayoutOrder = order
    b.Parent = side
    add("plate", b)
    add("muted", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke")
    s.Transparency = 0.5
    s.Color = TH.border
    s.Parent = b
    add("border", s)
    tabs[name] = { btn = b, stroke = s }
    return b
end

local function paintTabs(active)
    for name, t in pairs(tabs) do
        local on = name == active
        tween(t.btn, { BackgroundColor3 = on and TH.plate2 or TH.plate }, 0.16)
        tween(t.stroke, { Transparency = on and 0 or 0.5 }, 0.16)
        t.btn.TextColor3 = on and TH.accent or TH.muted
    end
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    content.CanvasPosition = Vector2.zero
    paintTabs(name)
end

--// two columns per page, like the reference
local function cols(parent)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 0)
    wrap.AutomaticSize = Enum.AutomaticSize.Y
    wrap.BackgroundTransparency = 1
    wrap.Parent = parent

    local l = Instance.new("Frame")
    l.Size = UDim2.fromOffset(146, 0)
    l.AutomaticSize = Enum.AutomaticSize.Y
    l.BackgroundTransparency = 1
    l.Parent = wrap
    local ll = Instance.new("UIListLayout")
    ll.Padding = UDim.new(0, 4)
    ll.SortOrder = Enum.SortOrder.LayoutOrder
    ll.Parent = l

    local r = Instance.new("Frame")
    r.Size = UDim2.fromOffset(98, 0)
    r.Position = UDim2.new(0, 152, 0, 0)
    r.AutomaticSize = Enum.AutomaticSize.Y
    r.BackgroundTransparency = 1
    r.Parent = wrap
    local rl = Instance.new("UIListLayout")
    rl.Padding = UDim.new(0, 4)
    rl.SortOrder = Enum.SortOrder.LayoutOrder
    rl.Parent = r

    return l, r
end

--// group box with header rule
local function group(parent, title, order)
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 0)
    box.AutomaticSize = Enum.AutomaticSize.Y
    box.BackgroundColor3 = TH.plate
    box.BackgroundTransparency = 0.35
    box.BorderSizePixel = 0
    box.LayoutOrder = order
    box.Parent = parent
    add("plate", box)
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 7)
    local bs = Instance.new("UIStroke")
    bs.Color = TH.border
    bs.Transparency = 0.45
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
    h.Size = UDim2.new(1, 0, 0, 10)
    h.BackgroundTransparency = 1
    h.Font = Enum.Font.GothamBold
    h.TextSize = 7
    h.TextXAlignment = Enum.TextXAlignment.Left
    h.TextColor3 = TH.accent
    h.Text = title:upper()
    h.LayoutOrder = 0
    h.Parent = box
    add("accentText", h)

    local rule = Instance.new("Frame")
    rule.Size = UDim2.new(1, 0, 0, 1)
    rule.BorderSizePixel = 0
    rule.BackgroundTransparency = 0.55
    rule.BackgroundColor3 = TH.border
    rule.LayoutOrder = 1
    rule.Parent = box
    add("plate", rule)

    return box
end

local function gbtn(box, label, subtext, key, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 18)
    r.BackgroundColor3 = TH.plate2
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = box
    add("plate2", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -18, 1, 0)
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
        s.Size = UDim2.new(1, -18, 1, 0)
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
    sq.Size = UDim2.fromOffset(10, 10)
    sq.Position = UDim2.new(1, -14, 0.5, -5)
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
    r.Size = UDim2.new(1, 0, 0, 18)
    r.BackgroundColor3 = TH.plate2
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = box
    add("plate2", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -46, 1, 0)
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
    v.Size = UDim2.fromOffset(24, 12)
    v.Position = UDim2.new(1, -40, 0.5, -6)
    v.BackgroundTransparency = 1
    v.Font = Enum.Font.GothamBold
    v.TextSize = 8
    v.TextColor3 = TH.accent
    v.Text = tostring(from)
    v.Parent = r
    add("accentText", v)

    local val = from
    state[key] = from

    local function mkBtn(sym, x, dir)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(13, 13)
        b.Position = UDim2.new(1, x, 0.5, -6.5)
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

    mkBtn("-", -55, -1)
    mkBtn("+", -16, 1)
    return r
end

local function gact(box, label, fn, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 18)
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

--// ATTACK
local pAtk = page("Attack")
do
    local L, R = cols(pAtk)
    local g1 = group(L, "Attack", 1)
    gbtn(g1, "Shot Aimbot", "post check", "shotAimbot", 2)
    gbtn(g1, "Auto Shoot", nil, "autoShoot", 3)
    gbtn(g1, "Pass Assist", nil, "passAssist", 4)
    gbtn(g1, "Ball Reach", nil, "ballReach", 5)

    local g2 = group(L, "Timing", 2)
    gstep(g2, "Shot Delay", "shotDelay", 0, 300, 10, 2)
    gstep(g2, "Charge Hold", "chargeHold", 0, 100, 5, 3)

    local g3 = group(R, "Targeting", 1)
    gbtn(g3, "Through Ball", nil, "throughBall", 2)
    gbtn(g3, "First Time", nil, "firstTime", 3)
    gstep(g3, "Reach Range", "reachRange", 5, 60, 5, 4)
end

--// KEEPER
local pKep = page("Keeper")
do
    local L, R = cols(pKep)
    local g1 = group(L, "Keeper", 1)
    gbtn(g1, "Auto GK", nil, "autoGK", 2)
    gbtn(g1, "Auto Dive", nil, "autoDive", 3)
    gbtn(g1, "Auto Smother", nil, "autoSmother", 4)
    gbtn(g1, "Auto Positioning", nil, "autoPos", 5)

    local g2 = group(L, "Reaction", 2)
    gstep(g2, "Dive Delay", "diveDelay", 0, 200, 10, 2)
    gstep(g2, "Line Depth", "lineDepth", 0, 40, 2, 3)

    local g3 = group(R, "Limits", 1)
    gbtn(g3, "Stay In Box", nil, "stayInBox", 2)
    gbtn(g3, "Rush Out", nil, "rushOut", 3)
    gstep(g3, "Max Rush", "maxRush", 0, 60, 5, 4)
end

--// DEFEND
local pDef = page("Defend")
do
    local L, R = cols(pDef)
    local g1 = group(L, "Defending", 1)
    gbtn(g1, "Auto Tackle", nil, "autoTackle", 2)
    gbtn(g1, "Auto Slide", "box safety", "autoSlide", 3)
    gbtn(g1, "Ball Chase", nil, "ballChase", 4)

    local g2 = group(L, "Tackle", 2)
    gstep(g2, "Tackle Delay", "tackleDelay", 0, 200, 10, 2)
    gstep(g2, "Chase Range", "chaseRange", 5, 80, 5, 3)

    local g3 = group(R, "Safety", 1)
    gbtn(g3, "Box Only", nil, "boxOnly", 2)
    gbtn(g3, "Avoid Own Goal", nil, "avoidOwn", 3)
    gbtn(g3, "Back Off On Slide", nil, "backOff", 4)
end

--// UTILITY
local pUti = page("Utility")
do
    local L, R = cols(pUti)
    local g1 = group(L, "Utility", 1)
    gbtn(g1, "Ball Path Prediction", nil, "ballPath", 2)
    gbtn(g1, "Full Keybind Support", nil, "keybinds", 3)
    gbtn(g1, "Anti AFK", nil, "antiAfk", 4)

    local g2 = group(L, "Visuals", 2)
    gbtn(g2, "Aim Indicator", nil, "aimIndicator", 2)
    gbtn(g2, "Ball Trail", nil, "ballTrail", 3)
    gbtn(g2, "Reach Ring", nil, "reachRing", 4)

    local g3 = group(R, "Prediction", 1)
    gstep(g3, "Lead Time", "leadTime", 0, 100, 5, 2)
    gbtn(g3, "Only When Running", nil, "onlyRun", 3)
end

--// MAIN
local pMain = page("Main")
do
    local L, R = cols(pMain)
    local g1 = group(L, "Main", 1)
    gact(g1, "Join Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, 2)
    gact(g1, "Copy Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, 3)
    gact(g1, "Rejoin Server", rejoin, 4)
    gact(g1, "Unload", function()
        if hub and hub.unload then pcall(hub.unload) end
        gui:Destroy()
    end, 5)

    local g2 = group(L, "Watermark", 2)
    gbtn(g2, "Enabled", nil, "watermark", 2)
    gstep(g2, "Position X", "wmX", 0, 100, 1, 3)
    gstep(g2, "Position Y", "wmY", 0, 100, 1, 4)

    local g3 = group(R, "Config", 1)
    gact(g3, "Load", nil, 2)
    gact(g3, "Save", nil, 3)
    gact(g3, "Create", nil, 4)
    gact(g3, "Delete", nil, 5)

    local g4 = group(R, "Credits", 2)
    local c = Instance.new("TextLabel")
    c.Size = UDim2.new(1, 0, 0, 30)
    c.BackgroundTransparency = 1
    c.Font = Enum.Font.Gotham
    c.TextSize = 7
    c.TextWrapped = true
    c.TextXAlignment = Enum.TextXAlignment.Left
    c.TextYAlignment = Enum.TextYAlignment.Top
    c.TextColor3 = TH.muted
    c.Text = "Cizzle — owner\nVenice — build"
    c.LayoutOrder = 2
    c.Parent = g4
    add("muted", c)
end

tab("Attack", 1)
tab("Keeper", 2)
tab("Defend", 3)
tab("Utility", 4)
tab("Main", 5)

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

showPage("Attack")

--// TODO — logic goes here tomorrow. every row already writes to `state`:
--//   state.shotAimbot, state.autoShoot, state.passAssist, state.ballReach
--//   state.autoGK, state.autoDive, state.autoSmother, state.autoPos
--//   state.autoTackle, state.autoSlide, state.ballChase
--//   state.ballPath, state.keybinds, state.antiAfk
--//   state.shotDelay, state.chargeHold, state.reachRange, state.diveDelay ...

toast("Ragdoll Soccer · v" .. VERSION)
print("[CizzleHUB/rs] gui only, place " .. tostring(game.PlaceId))
