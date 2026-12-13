--// CizzleHUB · Ragdoll Soccer — v0.4 (GUI ONLY)
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = "0.4"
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
    local t = TS:Create(inst, TweenInfo.new(dur or 0.14, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local reg = { plate = {}, plate2 = {}, border = {}, accentText = {}, text = {}, muted = {} }

local function add(role, inst)
    local bucket = reg[role]
    if not bucket then bucket = {}; reg[role] = bucket end
    table.insert(bucket, inst)
    return inst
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
glow.Size = UDim2.new(1, 6, 1, 6)
glow.Position = UDim2.new(0, -3, 0, -3)
glow.BackgroundTransparency = 1
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 10)

local gs = Instance.new("UIStroke")
gs.Color = TH.accent
gs.Thickness = 3
gs.Transparency = 0.87
gs.Parent = glow
add("border", gs)

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(330, 452)
card.Position = UDim2.new(0, 10, 0.5, -226)
card.BackgroundColor3 = TH.card
card.BorderSizePixel = 0
card.ClipsDescendants = true
card.Parent = gui

glow.Parent = card
glow.ZIndex = -1

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)

task.defer(function()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local sz = card.AbsoluteSize
    if sz.X < 1 then sz = Vector2.new(330, 452) end
    card.Position = UDim2.fromOffset(
        math.clamp(10, 0, math.max(vp.X - sz.X, 0)),
        math.clamp((vp.Y - sz.Y) / 2, 0, math.max(vp.Y - sz.Y, 0))
    )
end)

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1
stroke.Transparency = 0.4
stroke.Color = TH.border
stroke.Parent = card
add("border", stroke)

task.spawn(function()
    while card.Parent do
        tween(gs, { Transparency = 0.68 }, 2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.5)
        tween(gs, { Transparency = 0.92 }, 2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.5)
    end
end)

local state = {}
getgenv().CizzleRS = state

--// title bar
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 26)
head.BackgroundTransparency = 1
head.Active = true
head.ZIndex = 4
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromOffset(15, 15)
mark.Position = UDim2.new(0, 8, 0, 5)
mark.BackgroundColor3 = TH.plate
mark.BorderSizePixel = 0
mark.ZIndex = 4
mark.Parent = head
add("plate", mark)
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 4)

local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.fromOffset(150, 15)
ttl.Position = UDim2.new(0, 27, 0, 5)
ttl.BackgroundTransparency = 1
ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 10
ttl.TextXAlignment = Enum.TextXAlignment.Left
ttl.TextColor3 = TH.text
ttl.Text = "CizzleHUB"
ttl.ZIndex = 4
ttl.Parent = head
add("text", ttl)

local ttlSub = Instance.new("TextLabel")
ttlSub.Size = UDim2.fromOffset(90, 15)
ttlSub.Position = UDim2.new(0, 86, 0, 5)
ttlSub.BackgroundTransparency = 1
ttlSub.Font = Enum.Font.Gotham
ttlSub.TextSize = 7
ttlSub.TextXAlignment = Enum.TextXAlignment.Left
ttlSub.TextColor3 = TH.muted
ttlSub.Text = "ragdoll soccer"
ttlSub.ZIndex = 4
ttlSub.Parent = head
add("muted", ttlSub)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(14, 14)
closeBtn.Position = UDim2.new(1, -22, 0, 6)
closeBtn.BackgroundColor3 = TH.plate
closeBtn.TextColor3 = TH.muted
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 9
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.ZIndex = 4
closeBtn.Parent = head
add("plate", closeBtn)
add("muted", closeBtn)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 3)

--// tab strip
local strip = Instance.new("Frame")
strip.Size = UDim2.new(1, -16, 0, 18)
strip.Position = UDim2.new(0, 8, 0, 27)
strip.BackgroundTransparency = 1
strip.Parent = card
local slay = Instance.new("UIListLayout")
slay.FillDirection = Enum.FillDirection.Horizontal
slay.Padding = UDim.new(0, 6)
slay.SortOrder = Enum.SortOrder.LayoutOrder
slay.VerticalAlignment = Enum.VerticalAlignment.Center
slay.Parent = strip

local stripRule = Instance.new("Frame")
stripRule.Size = UDim2.new(1, 0, 0, 1)
stripRule.Position = UDim2.new(0, 0, 0, 45)
stripRule.BorderSizePixel = 0
stripRule.BackgroundTransparency = 0.5
stripRule.BackgroundColor3 = TH.border
stripRule.Parent = card
add("plate", stripRule)

--// columns
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(206, 380)
content.Position = UDim2.new(0, 8, 0, 50)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 2
content.ScrollBarImageTransparency = 0.3
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
content.Parent = card

local rightCol = Instance.new("Frame")
rightCol.Size = UDim2.fromOffset(104, 380)
rightCol.Position = UDim2.new(0, 218, 0, 50)
rightCol.BackgroundTransparency = 1
rightCol.Parent = card
local rlay = Instance.new("UIListLayout")
rlay.Padding = UDim.new(0, 5)
rlay.SortOrder = Enum.SortOrder.LayoutOrder
rlay.Parent = rightCol

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -70, 0, 10)
status.Position = UDim2.new(0, 8, 1, -13)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 7
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = TH.muted
status.Text = "gui only"
status.Parent = card
add("muted", status)

local foot = Instance.new("TextLabel")
foot.Size = UDim2.fromOffset(60, 10)
foot.Position = UDim2.new(1, -68, 1, -13)
foot.BackgroundTransparency = 1
foot.Font = Enum.Font.Gotham
foot.TextSize = 6
foot.TextXAlignment = Enum.TextXAlignment.Right
foot.TextColor3 = Color3.fromRGB(90, 85, 74)
foot.Text = "v" .. VERSION
foot.Parent = card

--// components
local function grp(parent, title, order)
    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 0)
    box.AutomaticSize = Enum.AutomaticSize.Y
    box.BackgroundColor3 = TH.card
    box.BorderSizePixel = 0
    box.LayoutOrder = order
    box.Parent = parent
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    local bs = Instance.new("UIStroke")
    bs.Color = TH.border
    bs.Transparency = 0.25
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
    h.TextColor3 = TH.text
    h.Text = title
    h.LayoutOrder = 0
    h.Parent = box
    add("text", h)

    return box
end

local function btn(parent, text, order, fn)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 19)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Font = Enum.Font.Gotham
    b.TextSize = 8
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = TH.text
    b.Text = "  " .. text
    b.LayoutOrder = order
    b.Parent = parent
    add("plate", b)
    add("text", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.4
    s.Parent = b
    add("border", s)
    b.MouseButton1Click:Connect(function()
        status.Text = text .. " pressed"
        if fn then fn() end
    end)
    return b
end

local function pair(parent, aText, aFn, bText, bFn, order)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 19)
    wrap.BackgroundTransparency = 1
    wrap.LayoutOrder = order
    wrap.Parent = parent

    local function half(text, x, fn)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0.5, -2, 1, 0)
        b.Position = UDim2.new(0, x, 0, 0)
        b.BackgroundColor3 = TH.plate
        b.AutoButtonColor = false
        b.Font = Enum.Font.Gotham
        b.TextSize = 7
        b.TextColor3 = TH.text
        b.Text = text
        b.Parent = wrap
        add("plate", b)
        add("text", b)
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
        local s = Instance.new("UIStroke")
        s.Color = TH.border
        s.Transparency = 0.4
        s.Parent = b
        add("border", s)
        b.MouseButton1Click:Connect(function()
            status.Text = text .. " pressed"
            if fn then fn() end
        end)
    end

    half(aText, 0, aFn)
    half(bText, 0.5, bFn)
    return wrap
end

local function tog(parent, label, key, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 17)
    r.BackgroundTransparency = 1
    r.LayoutOrder = order
    r.Parent = parent

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -18, 1, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.Parent = r
    add("text", l)

    local sq = Instance.new("Frame")
    sq.Size = UDim2.fromOffset(11, 11)
    sq.Position = UDim2.new(1, -12, 0.5, -5.5)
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

local function sld(parent, label, key, from, to, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 17)
    r.BackgroundTransparency = 1
    r.LayoutOrder = order
    r.Parent = parent

    local l = Instance.new("TextLabel")
    l.Size = UDim2.fromOffset(54, 17)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.Parent = r
    add("text", l)

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -88, 0, 3)
    track.Position = UDim2.new(0, 56, 0.5, -1.5)
    track.BackgroundColor3 = TH.plate2
    track.BorderSizePixel = 0
    track.Parent = r
    add("plate2", track)
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(0.5, 1)
    fill.BackgroundColor3 = TH.accent
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    add("plate2", fill)

    local val = from
    state[key] = from

    local function mk(sym, x, dir)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(12, 13)
        b.Position = UDim2.new(1, x, 0.5, -6.5)
        b.BackgroundColor3 = TH.plate
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 8
        b.TextColor3 = TH.muted
        b.Text = sym
        b.Parent = r
        add("plate", b)
        add("muted", b)
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 2)
        b.MouseButton1Click:Connect(function()
            val = math.clamp(val + dir * math.max(math.floor((to - from) / 20), 1), from, to)
            state[key] = val
            fill.Size = UDim2.fromScale((val - from) / math.max(to - from, 1), 1)
            status.Text = key .. " → " .. tostring(val)
        end)
    end

    mk("-", -25, -1)
    mk("+", -11, 1)
    return r
end

local function txt(parent, placeholder, key, order)
    local b = Instance.new("TextBox")
    b.Size = UDim2.new(1, 0, 0, 19)
    b.BackgroundColor3 = TH.plate
    b.BorderSizePixel = 0
    b.Font = Enum.Font.Gotham
    b.TextSize = 8
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = TH.text
    b.PlaceholderText = placeholder
    b.PlaceholderColor3 = Color3.fromRGB(96, 90, 78)
    b.Text = ""
    b.ClearTextOnFocus = false
    b.LayoutOrder = order
    b.Parent = parent
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.4
    s.Parent = b
    add("border", s)
    state[key] = ""
    b:GetPropertyChangedSignal("Text"):Connect(function() state[key] = b.Text end)
    return b
end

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
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 5)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = p
    pages[name] = p
    return p
end

local function tab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(0, 15)
    b.AutomaticSize = Enum.AutomaticSize.X
    b.BackgroundTransparency = 1
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = TH.muted
    b.Text = name
    b.LayoutOrder = order
    b.Parent = strip
    add("muted", b)

    local under = Instance.new("Frame")
    under.Size = UDim2.new(1, 0, 0, 1)
    under.Position = UDim2.new(0, 0, 1, 1)
    under.BackgroundColor3 = TH.accent
    under.BorderSizePixel = 0
    under.BackgroundTransparency = 1
    under.Parent = b
    add("plate", under)

    tabs[name] = { btn = b, under = under }
    return b
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, t in pairs(tabs) do
        local on = n == name
        t.btn.TextColor3 = on and TH.text or TH.muted
        t.under.BackgroundTransparency = on and 0 or 1
    end
    content.CanvasPosition = Vector2.zero
end

--// build
local ok, err = pcall(function()
    --// ATTACK
    local pAtk = page("Attack")
    local a1 = grp(pAtk, "Attack", 1)
    btn(a1, "Shot Aimbot  ·  post check", 2, nil)
    btn(a1, "Auto Shoot", 3, nil)
    btn(a1, "Pass Assist", 4, nil)
    pair(a1, "Ball Reach", nil, "Through Ball", nil, 5)
    pair(a1, "First Time", nil, "Aim Indicator", nil, 6)
    local a2 = grp(pAtk, "Timing", 2)
    sld(a2, "Shot Delay", "shotDelay", 0, 300, 2)
    sld(a2, "Charge Hold", "chargeHold", 0, 100, 3)
    sld(a2, "Reach Range", "reachRange", 5, 60, 4)

    --// KEEPER
    local pKep = page("Keeper")
    local k1 = grp(pKep, "Keeper", 1)
    btn(k1, "Auto GK", 2, nil)
    btn(k1, "Auto Dive", 3, nil)
    btn(k1, "Auto Smother", 4, nil)
    btn(k1, "Auto Positioning", 5, nil)
    local k2 = grp(pKep, "Reaction", 2)
    sld(k2, "Dive Delay", "diveDelay", 0, 200, 2)
    sld(k2, "Line Depth", "lineDepth", 0, 40, 3)
    local k3 = grp(pKep, "Limits", 3)
    pair(k3, "Stay In Box", nil, "Rush Out", nil, 2)
    sld(k3, "Max Rush", "maxRush", 0, 60, 3)

    --// DEFEND
    local pDef = page("Defend")
    local d1 = grp(pDef, "Defending", 1)
    btn(d1, "Auto Tackle", 2, nil)
    btn(d1, "Auto Slide  ·  box safety", 3, nil)
    btn(d1, "Ball Chase", 4, nil)
    local d2 = grp(d2 or pDef, "Tackle", 2)
    sld(d2, "Tackle Delay", "tackleDelay", 0, 200, 2)
    sld(d2, "Chase Range", "chaseRange", 5, 80, 3)
    local d3 = grp(pDef, "Safety", 3)
    pair(d3, "Box Only", nil, "Avoid Own Goal", nil, 2)
    btn(d3, "Back Off On Slide", 3, nil)

    --// UTILITY
    local pUti = page("Utility")
    local u1 = grp(pUti, "Utility", 1)
    btn(u1, "Ball Path Prediction", 2, nil)
    btn(u1, "Full Keybind Support", 3, nil)
    btn(u1, "Anti AFK", 4, nil)
    local u2 = grp(pUti, "Visuals", 2)
    pair(u2, "Ball Trail", nil, "Reach Ring", nil, 2)
    local u3 = grp(pUti, "Prediction", 3)
    sld(u3, "Lead Time", "leadTime", 0, 100, 2)
    tog(u3, "Only When Running", "onlyRun", 3)

    --// MAIN
    local pMain = page("Main")
    local m1 = grp(pMain, "Main", 1)
    btn(m1, "Open / Close  ·  no keybind yet", 2, nil)
    btn(m1, "Disable Movement If Open", 3, nil)
    pair(m1, "Join Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, "Copy Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, 4)
    btn(m1, "Rejoin Server", 5, rejoin)
    btn(m1, "Copy Join Script", 6, function()
        pcall(setclipboard, 'loadstring(game:HttpGet("' .. LOADER_URL .. '"))()')
        toast("Loader copied.")
    end)
    btn(m1, "Unload", 7, function()
        if hub and hub.unload then pcall(hub.unload) end
        gui:Destroy()
    end)
    pair(m1, "Keybinds", nil, "Keybind Indicator", nil, 8)
    sld(m1, "Position X", "wmX", 0, 100, 9)
    sld(m1, "Position Y", "wmY", 0, 100, 10)
    tog(m1, "Watermark", "watermark", 11)
    pair(m1, "Custom", nil, "Enabled", nil, 12)

    local m2 = grp(pMain, "Theme", 2)
    local chips = Instance.new("Frame")
    chips.Size = UDim2.new(1, 0, 0, 16)
    chips.BackgroundTransparency = 1
    chips.LayoutOrder = 2
    chips.Parent = m2
    local clay = Instance.new("UIListLayout")
    clay.FillDirection = Enum.FillDirection.Horizontal
    clay.Padding = UDim.new(0, 3)
    clay.Parent = chips
    for i, t in ipairs(THEMES) do
        local c = Instance.new("TextButton")
        c.Size = UDim2.fromOffset(0, 15)
        c.AutomaticSize = Enum.AutomaticSize.X
        c.BackgroundColor3 = TH.plate2
        c.AutoButtonColor = false
        c.Font = Enum.Font.Gotham
        c.TextSize = 7
        c.TextColor3 = TH.muted
        c.Text = t.name
        c.Parent = chips
        add("plate2", c)
        add("muted", c)
        Instance.new("UICorner", c).CornerRadius = UDim.new(0, 3)
        c.MouseButton1Click:Connect(function() status.Text = "theme " .. t.name end)
    end

    --// right column — always visible
    local c1 = grp(rightCol, "Config", 1)
    txt(c1, "Config Name", "cfgName", 2)
    local pick = Instance.new("Frame")
    pick.Size = UDim2.new(1, 0, 0, 19)
    pick.BackgroundColor3 = TH.plate
    pick.BorderSizePixel = 0
    pick.LayoutOrder = 3
    pick.Parent = c1
    add("plate", pick)
    Instance.new("UICorner", pick).CornerRadius = UDim.new(0, 3)
    local ps = Instance.new("UIStroke")
    ps.Color = TH.border
    ps.Transparency = 0.4
    ps.Parent = pick
    add("border", ps)
    local pl = Instance.new("TextLabel")
    pl.Size = UDim2.new(1, -18, 1, 0)
    pl.Position = UDim2.new(0, 5, 0, 0)
    pl.BackgroundTransparency = 1
    pl.Font = Enum.Font.Gotham
    pl.TextSize = 8
    pl.TextXAlignment = Enum.TextXAlignment.Left
    pl.TextColor3 = TH.muted
    pl.Text = "—"
    pl.Parent = pick
    add("muted", pl)
    local plus = Instance.new("TextButton")
    plus.Size = UDim2.fromOffset(13, 13)
    plus.Position = UDim2.new(1, -16, 0.5, -6.5)
    plus.BackgroundColor3 = TH.plate2
    plus.AutoButtonColor = false
    plus.Font = Enum.Font.GothamBold
    plus.TextSize = 9
    plus.TextColor3 = TH.muted
    plus.Text = "+"
    plus.Parent = pick
    add("plate2", plus)
    add("muted", plus)
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 2)

    pair(c1, "Load", nil, "Save", nil, 4)
    pair(c1, "Create", nil, "Delete", nil, 5)

    local c2 = grp(rightCol, "Credits", 2)
    local cr = Instance.new("TextLabel")
    cr.Size = UDim2.new(1, 0, 0, 26)
    cr.BackgroundTransparency = 1
    cr.Font = Enum.Font.Gotham
    cr.TextSize = 7
    cr.TextWrapped = true
    cr.TextXAlignment = Enum.TextXAlignment.Left
    cr.TextYAlignment = Enum.TextYAlignment.Top
    cr.TextColor3 = TH.muted
    cr.Text = "Owners / Developers\nCizzle\n\nHelpers\nVenice"
    cr.LayoutOrder = 2
    cr.Parent = c2
    add("muted", cr)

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
    if not wasDrag and (input.Position - pressFrom).Magnitude > 12 then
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
