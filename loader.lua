--// CizzleHUB loader
local VERSION = "3.4"
local WEBHOOK = "https://discord.com/api/webhooks/1581064572843073709/ni0b_pDLYyXK3iEEbX-AFxqyY2EulXGJ-OV_zpHQwQuK64OMa04mcnhR4OmTRvRwxYCP"
local LOGO = "rbxassetid://126551699543223"
local DISCORD = "https://discord.gg/Qwq7BKEmyZ"
local BASE = "https://raw.githubusercontent.com/dbissineri420-byte/cizzlehub/main/"
local STAMP = "?t=" .. os.time()
local KEYS = { ["cizzle-7827"] = true, ["cizzle-9570"] = true, ["cizzle-6153"] = true }
local KFILE = "cizzle_key.txt"

local GAMES = {
    [109983668079237] = { name = "Steal a Brainrot", file = "games/sab.lua" },
    [83226640573679]  = { name = "Steal a Brainrot", file = "games/sab.lua" },
    [96342491571673]  = { name = "Steal a Brainrot", file = "games/sab.lua" },
    [128762245270197] = { name = "Steal a Brainrot", file = "games/sab.lua" },
    [108053424714724] = { name = "Steal a Egg",     file = "games/sae.lua" },
    [107778070777162] = { name = "Steal An Egg",    file = "games/sae.lua" },
    [134649509355224] = { name = "Snipe For Animals", file = "games/sfa.lua" },
    [132077119050686] = { name = "Snipe for Animals", file = "games/sfa.lua" },
    [106931373443671] = { name = "Ragdoll Soccer", file = "games/ragdoll.lua" },
    [1] = { name = "TEST GAME", file = "games/test.lua" },
}

-- mirror every key as a string so a string PlaceId still resolves
do
    local snap = {}
    for k, v in pairs(GAMES) do snap[k] = v end
    for k, v in pairs(snap) do GAMES[tostring(k)] = v end
end

-- fallback on the experience id, so the lobby and any sub-place both resolve
local BY_GID = {
    [10770730129] = GAMES[106931373443671],
}

local function resolveGame()
    local pid = game.PlaceId
    local e = GAMES[pid] or GAMES[tostring(pid)]
    if e then return e, "place" end

    local ok, gid = pcall(function() return tonumber(game.GameId) end)
    if ok and gid then
        local e2 = BY_GID[gid]
        if e2 then return e2, "gameid" end
    end
    return nil, nil
end

local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UI_PARENT = pg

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

print("CizzleHUB: v" .. VERSION)

while pg:FindFirstChild("CizzleHUB") do
    pg:FindFirstChild("CizzleHUB"):Destroy()
end

local ready = false
local open = false
local pulsing = true

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleHUB"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 9999
gui.Parent = UI_PARENT
gui:SetAttribute("alive", true)

local dbg = Instance.new("TextLabel")
dbg.Size = UDim2.fromOffset(320, 16)
dbg.Position = UDim2.new(0, 8, 0, 8)
dbg.BackgroundTransparency = 0.35
dbg.BackgroundColor3 = Color3.new(0, 0, 0)
dbg.Font = Enum.Font.Code
dbg.TextSize = 11
dbg.TextXAlignment = Enum.TextXAlignment.Left
dbg.TextColor3 = GOLD_A
dbg.ZIndex = 100
dbg.Text = " start"
dbg.Parent = gui

local function st(s)
    dbg.Text = " " .. s
    print("[dbg] " .. s)
end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.3, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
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
            local t = TS:Create(g, TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(0, 0.55) })
            t:Play()
            local ok = pcall(function() t.Completed:Wait() end)
            if not ok then break end
            task.wait(2.4)
        end
    end)
end

local function makeRings(parent, pad, radius)
    local soft = Instance.new("Frame")
    soft.Size = UDim2.new(1, pad * 2, 1, pad * 2)
    soft.Position = UDim2.new(0, -pad, 0, -pad)
    soft.BackgroundTransparency = 1
    soft.ZIndex = parent.ZIndex - 1
    soft.Parent = parent
    Instance.new("UICorner", soft).CornerRadius = UDim.new(0, radius)

    local ss = Instance.new("UIStroke")
    ss.Color = GOLD_A
    ss.Thickness = 6
    ss.Transparency = 1
    ss.Parent = soft

    local hard = Instance.new("Frame")
    hard.Size = UDim2.new(1, pad, 1, pad)
    hard.Position = UDim2.new(0, -pad / 2, 0, -pad / 2)
    hard.BackgroundTransparency = 1
    hard.ZIndex = parent.ZIndex - 1
    hard.Parent = parent
    Instance.new("UICorner", hard).CornerRadius = UDim.new(0, math.max(radius - 3, 1))

    local hs = Instance.new("UIStroke")
    hs.Thickness = 1.5
    hs.Transparency = 1
    hs.Parent = hard
    goldGradient(hs).Rotation = 45

    return ss, hs
end

--// webhook logging
local GOLD_DEC = 15980939
local RED_DEC  = 15158332

local function deviceTags()
    local t = {}
    if UIS.TouchEnabled then table.insert(t, "touch") end
    if UIS.KeyboardEnabled then table.insert(t, "keyboard") end
    if UIS.GamepadEnabled then table.insert(t, "gamepad") end
    return #t > 0 and table.concat(t, ", ") or "unknown"
end

local function hwidTag()
    local ok, v = pcall(function()
        if gethwid then return gethwid() end
        return game:GetService("RbxAnalyticsService"):GetClientId()
    end)
    if ok and v then return tostring(v):sub(1, 40) end
    return "n/a"
end

local function sendLog(kind, key)
    if WEBHOOK == "" then return end
    task.spawn(function()
        local fields = {
            { name = "Username",    value = plr.Name,        inline = true },
            { name = "Display",     value = plr.DisplayName, inline = true },
            { name = "User ID",     value = tostring(plr.UserId), inline = true },
            { name = "Account age", value = tostring(plr.AccountAge) .. "d", inline = true },
            { name = "Key",         value = "`" .. tostring(key) .. "`", inline = true },
            { name = "Executor",    value = identifyexecutor and identifyexecutor() or "unknown", inline = true },
            { name = "Game",        value = game.Name, inline = true },
            { name = "Place ID",    value = tostring(game.PlaceId), inline = true },
            { name = "Device",      value = deviceTags(), inline = true },
            { name = "HWID",        value = hwidTag(), inline = true },
            { name = "Locale",      value = game:GetService("LocalizationService").RobloxLocaleId, inline = true },
        }

        if game.JobId ~= "" then
            table.insert(fields, {
                name = "Server",
                value = "[join](https://www.roblox.com/games/" .. game.PlaceId .. "?jobId=" .. game.JobId .. ")",
                inline = true,
            })
        end

        local payload = {
            username = "CizzleHUB",
            embeds = {{
                title = (kind == "valid" and "Key accepted" or "Invalid key"),
                color = (kind == "valid" and GOLD_DEC or RED_DEC),
                thumbnail = { url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. plr.UserId .. "&width=420&height=420&format=png" },
                fields = fields,
                footer = { text = "CizzleHUB v" .. VERSION },
                timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
            }},
        }

        local ok, body = pcall(function() return HttpService:JSONEncode(payload) end)
        if not ok then return end

        pcall(function()
            request({
                Url = WEBHOOK,
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = body,
            })
        end)
    end)
end

plr.CharacterAdded:Connect(function()
    task.wait(0.6)
    if gui and gui.Parent == nil then
        pcall(function() gui.Parent = UI_PARENT end)
    end
end)

if not plr.Character then
    st("waiting char")
    local t0 = os.clock()
    while not plr.Character and os.clock() - t0 < 3 do
        task.wait(0.1)
    end
end
st(plr.Character and "char ok" or "no char, continuing")

--// splash
local splash = Instance.new("Frame")
splash.Size = UDim2.fromScale(1, 1)
splash.BackgroundColor3 = VOID
splash.BorderSizePixel = 0
splash.ZIndex = 50
splash.Parent = gui

local crest = Instance.new("Frame")
crest.Size = UDim2.fromOffset(150, 150)
crest.Position = UDim2.new(0.5, -75, 0.5, -95)
crest.BackgroundTransparency = 1
crest.ZIndex = 52
crest.Parent = splash

local msoft, mhard = makeRings(crest, 3, 28)

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromScale(1, 1)
mark.BackgroundTransparency = 1
mark.ImageTransparency = 1
mark.ZIndex = 52
mark.Parent = crest
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 26)

task.spawn(function()
    while pulsing and msoft.Parent do
        tween(msoft, { Transparency = 0.68 }, 1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(1.8)
        if not pulsing then break end
        tween(msoft, { Transparency = 0.92 }, 1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(1.8)
    end
end)

local wordmark = Instance.new("TextLabel")
wordmark.Size = UDim2.new(1, 0, 0, 40)
wordmark.Position = UDim2.new(0, 0, 0.5, 82)
wordmark.BackgroundTransparency = 1
wordmark.Font = Enum.Font.Garamond
wordmark.TextSize = 25
wordmark.TextColor3 = GOLD_A
wordmark.TextTransparency = 1
wordmark.Text = "CIZZLEHUB"
wordmark.ZIndex = 52
wordmark.Parent = splash
sheen(goldGradient(wordmark))

--// card
local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(304, 0)
card.AutomaticSize = Enum.AutomaticSize.Y
card.Position = UDim2.new(0.5, -152, 1.15, 0)
card.BackgroundColor3 = CARD
card.BorderSizePixel = 0
card.ZIndex = 2
card.Visible = false
card.Parent = gui
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

local stroke = Instance.new("UIStroke")
stroke.Color = BORDER
stroke.Thickness = 1
stroke.Transparency = 0.35
stroke.Parent = card

local pad = Instance.new("UIPadding")
pad.PaddingLeft = UDim.new(0, 18)
pad.PaddingRight = UDim.new(0, 18)
pad.PaddingTop = UDim.new(0, 20)
pad.PaddingBottom = UDim.new(0, 18)
pad.Parent = card

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 10)
list.Parent = card

local function label(text, size, color, font)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 0)
    l.AutomaticSize = Enum.AutomaticSize.Y
    l.BackgroundTransparency = 1
    l.Font = font or Enum.Font.Gotham
    l.TextSize = size
    l.TextWrapped = true
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = color or TEXT
    l.Text = text
    l.ZIndex = 3
    l.Parent = card
    return l
end

local function button(text, gold)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 40)
    b.BackgroundColor3 = gold and GOLD_A or CARD
    b.TextColor3 = gold and INK or TEXT
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.AutoButtonColor = false
    b.Text = text
    b.ZIndex = 3
    b.Parent = card
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    if gold then
        sheen(goldGradient(b))
    else
        local s = Instance.new("UIStroke")
        s.Color = BORDER
        s.Transparency = 0.2
        s.Parent = b
    end
    return b
end

local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 54)
head.BackgroundTransparency = 1
head.Active = true
head.ZIndex = 3
head.Parent = card

local hmark = Instance.new("ImageLabel")
hmark.Image = LOGO
hmark.ScaleType = Enum.ScaleType.Fit
hmark.Size = UDim2.fromOffset(46, 46)
hmark.BackgroundColor3 = PLATE
hmark.BorderSizePixel = 0
hmark.ZIndex = 3
hmark.Parent = head
Instance.new("UICorner", hmark).CornerRadius = UDim.new(0, 10)
local hstroke = Instance.new("UIStroke")
hstroke.Color = BORDER
hstroke.Thickness = 1
hstroke.Transparency = 0.45
hstroke.Parent = hmark

local hname = Instance.new("TextLabel")
hname.Size = UDim2.new(1, -54, 0, 26)
hname.Position = UDim2.new(0, 54, 0, 2)
hname.BackgroundTransparency = 1
hname.Font = Enum.Font.Garamond
hname.TextSize = 19
hname.TextXAlignment = Enum.TextXAlignment.Left
hname.TextColor3 = GOLD_A
hname.Text = "CizzleHUB"
hname.ZIndex = 3
hname.Parent = head
sheen(goldGradient(hname))

local hsub = Instance.new("TextLabel")
hsub.Size = UDim2.new(1, -54, 0, 16)
hsub.Position = UDim2.new(0, 54, 0, 28)
hsub.BackgroundTransparency = 1
hsub.Font = Enum.Font.Gotham
hsub.TextSize = 10
hsub.TextXAlignment = Enum.TextXAlignment.Left
hsub.TextColor3 = MUTED
hsub.Text = "HUB ACCESS"
hsub.ZIndex = 3
hsub.Parent = head

local rule = Instance.new("Frame")
rule.Size = UDim2.new(1, 0, 0, 1)
rule.BackgroundColor3 = BORDER
rule.BorderSizePixel = 0
rule.BackgroundTransparency = 0.4
rule.ZIndex = 3
rule.Parent = card

label("Join the Discord, then grab the key in #keys", 12, MUTED)

local copy = button("Copy invite link", true)
copy.MouseButton1Click:Connect(function()
    pcall(setclipboard, DISCORD)
    copy.Text = "Copied — join, then #keys"
    task.delay(2.5, function() copy.Text = "Copy invite link" end)
end)

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, 0, 0, 40)
box.BackgroundColor3 = Color3.fromRGB(17, 16, 14)
box.BorderSizePixel = 0
box.Font = Enum.Font.Code
box.TextSize = 14
box.PlaceholderText = "paste key"
box.PlaceholderColor3 = Color3.fromRGB(90, 85, 74)
box.ClearTextOnFocus = false
box.TextColor3 = GOLD_A
box.Text = ""
box.ZIndex = 3
box.Parent = card
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
local bstroke = Instance.new("UIStroke")
bstroke.Color = BORDER
bstroke.Transparency = 0.3
bstroke.Parent = box
box.Focused:Connect(function() tween(bstroke, { Transparency = 0 }, 0.2) end)
box.FocusLost:Connect(function() tween(bstroke, { Transparency = 0.3 }, 0.2) end)

local status = label("", 11, Color3.fromRGB(226, 118, 106))
local go = button("Continue", true)

label("v" .. VERSION .. "  ·  cizzlehub", 10, Color3.fromRGB(96, 91, 80))

--// collapse button
local btn = Instance.new("ImageButton")
btn.Image = LOGO
btn.ScaleType = Enum.ScaleType.Fit
btn.Size = UDim2.fromOffset(44, 44)
btn.Position = UDim2.new(0, 16, 0.62, 0)
btn.BackgroundColor3 = PLATE
btn.BorderSizePixel = 0
btn.AutoButtonColor = false
btn.Visible = false
btn.ZIndex = 20
btn.Parent = gui
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)
local btnStroke = Instance.new("UIStroke")
btnStroke.Color = BORDER
btnStroke.Transparency = 0.4
btnStroke.Thickness = 1
btnStroke.Parent = btn

local bsoft, bhard = makeRings(btn, 5, 16)

--// open / close
local function setOpen(state)
    open = state
    if state then
        card.Visible = true
        card.Position = UDim2.new(0.5, -152, 1.15, 0)
        card.BackgroundTransparency = 1
        stroke.Transparency = 1
        for _, d in ipairs(card:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then d.TextTransparency = 1 end
        end

        tween(card, { Position = UDim2.new(0.5, -152, 0.5, -150), BackgroundTransparency = 0 }, 0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        tween(stroke, { Transparency = 0.35 }, 0.6)

        local i = 0
        for _, d in ipairs(card:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                i = i + 1
                task.delay(0.12 + i * 0.045, function()
                    tween(d, { TextTransparency = 0 }, 0.4)
                end)
            end
        end
    else
        tween(card, { Position = UDim2.new(0.5, -152, 1.15, 0), BackgroundTransparency = 1 }, 0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        tween(stroke, { Transparency = 1 }, 0.4)
        for _, d in ipairs(card:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                tween(d, { TextTransparency = 1 }, 0.3)
            end
        end
        task.delay(0.5, function()
            if not open then card.Visible = false end
        end)
    end
end

--// button press / drag / tap (mobile + PC)
local pressing = false
local pressFrom = nil
local moved = 0
local wasDrag = false
local grabOff = Vector2.zero
local activeTouch = nil

local function beginPress(input)
    pressing = true
    pressFrom = input.Position
    moved = 0
    wasDrag = false
    activeTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil

    grabOff = Vector2.new(
        input.Position.X - btn.AbsolutePosition.X,
        input.Position.Y - btn.AbsolutePosition.Y
    )

    tween(bsoft, { Transparency = 0.6 }, 0.12)
    tween(bhard, { Transparency = 0.05 }, 0.12)
end

btn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        beginPress(input)
    end
end)

UIS.InputChanged:Connect(function(input)
    if not pressing then return end

    local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
    local isTouch = input.UserInputType == Enum.UserInputType.Touch
        and activeTouch ~= nil
        and input == activeTouch

    if not isMouse and not isTouch then return end

    moved = (input.Position - pressFrom).Magnitude

    if not wasDrag and moved > 22 then
        wasDrag = true
        grabOff = Vector2.new(
            input.Position.X - btn.AbsolutePosition.X,
            input.Position.Y - btn.AbsolutePosition.Y
        )
    end

    if wasDrag then
        local camera = workspace.CurrentCamera
        if not camera then return end

        local vp = camera.ViewportSize
        local size = btn.AbsoluteSize

        local x = math.clamp(input.Position.X - grabOff.X, 0, vp.X - size.X)
        local y = math.clamp(input.Position.Y - grabOff.Y, 0, vp.Y - size.Y)

        btn.Position = UDim2.fromOffset(x, y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if not pressing then return end

    local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
    local isTouch = input.UserInputType == Enum.UserInputType.Touch
        and activeTouch ~= nil
        and input == activeTouch

    if not isMouse and not isTouch then return end

    pressing = false
    activeTouch = nil

    tween(bsoft, { Transparency = 0.92 }, 0.4)
    tween(bhard, { Transparency = 0.9 }, 0.4)

    if not wasDrag then
        setOpen(not open)
    end
end)

--// intro
task.spawn(function()
    st("intro")
    local ok, err = pcall(function()
        tween(msoft, { Transparency = 0.68 }, 1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
        tween(mhard, { Transparency = 0.3 }, 1.8)

        tween(crest, {
            Size = UDim2.fromOffset(168, 168),
            Position = UDim2.new(0.5, -84, 0.5, -104),
        }, 1.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        tween(mark, { ImageTransparency = 0 }, 1.4)

        task.wait(1.15)
        tween(wordmark, { TextTransparency = 0 }, 1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
        task.wait(1.5)
        st("fading")

        pulsing = false
        tween(mark, { ImageTransparency = 1 }, 0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
        tween(msoft, { Transparency = 1 }, 0.85)
        tween(mhard, { Transparency = 1 }, 0.85)
        tween(wordmark, { TextTransparency = 1 }, 0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
        task.wait(0.7)
    end)

    if not ok then
        st("intro err: " .. tostring(err))
        warn("[intro] FAILED: " .. tostring(err))
    end

    tween(splash, { BackgroundTransparency = 1 }, 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    btn.Visible = true
    btn.BackgroundTransparency = 1
    btnStroke.Transparency = 1
    btn.ImageTransparency = 1
    tween(btn, { BackgroundTransparency = 0 }, 0.6)
    tween(btnStroke, { Transparency = 0.4 }, 0.6)
    tween(btn, { ImageTransparency = 0 }, 0.6)

    setOpen(true)
    ready = true
    st("armed")

    task.delay(0.9, function()
        if splash and splash.Parent then splash:Destroy() end
    end)
end)

--// watchdog
task.delay(7, function()
    if ready then return end
    st("watchdog")
    ready = true
    pulsing = false
    if splash and splash.Parent then splash:Destroy() end
    card.Visible = true
    card.Position = UDim2.new(0.5, -152, 0.5, -150)
    card.BackgroundTransparency = 0
    stroke.Transparency = 0.35
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then d.TextTransparency = 0 end
    end
    btn.Visible = true
    btn.BackgroundTransparency = 0
    btn.ImageTransparency = 0
    btnStroke.Transparency = 0.4
    open = true
end)

--// panel helpers
local function panel()
    local g2 = Instance.new("ScreenGui")
    g2.IgnoreGuiInset = true
    g2.DisplayOrder = 9999
    g2.Parent = UI_PARENT

    local c2 = Instance.new("Frame")
    c2.Size = UDim2.fromOffset(304, 0)
    c2.AutomaticSize = Enum.AutomaticSize.Y
    c2.Position = UDim2.new(0.5, -152, 0.35, 0)
    c2.BackgroundColor3 = CARD
    c2.BorderSizePixel = 0
    c2.Parent = g2
    Instance.new("UICorner", c2).CornerRadius = UDim.new(0, 16)

    local s2 = Instance.new("UIStroke")
    s2.Color = BORDER
    s2.Transparency = 0.35
    s2.Parent = c2

    local p2 = Instance.new("UIPadding")
    p2.PaddingLeft = UDim.new(0, 18)
    p2.PaddingRight = UDim.new(0, 18)
    p2.PaddingTop = UDim.new(0, 20)
    p2.PaddingBottom = UDim.new(0, 18)
    p2.Parent = c2

    Instance.new("UIListLayout", c2).Padding = UDim.new(0, 10)
    return g2, c2
end

local function plabel(parent, text, size, color, font, order)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 0)
    l.AutomaticSize = Enum.AutomaticSize.Y
    l.BackgroundTransparency = 1
    l.Font = font or Enum.Font.Gotham
    l.TextSize = size
    l.TextWrapped = true
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = color or TEXT
    l.Text = text
    l.LayoutOrder = order or 0
    l.Parent = parent
    return l
end

local function pbutton(parent, text, gold, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 40)
    b.BackgroundColor3 = gold and GOLD_A or CARD
    b.TextColor3 = gold and INK or TEXT
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.AutoButtonColor = false
    b.Text = text
    b.LayoutOrder = order or 0
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    if gold then
        sheen(goldGradient(b))
    else
        local s = Instance.new("UIStroke")
        s.Color = BORDER
        s.Transparency = 0.2
        s.Parent = b
    end
    return b
end

local function failPanel(title, detail)
    local g2, c2 = panel()
    plabel(c2, title, 19, Color3.fromRGB(240, 150, 140), Enum.Font.Garamond, 1)
    plabel(c2, detail, 12, MUTED, Enum.Font.Code, 2)
    local cb = pbutton(c2, "Copy Discord", true, 3)
    cb.MouseButton1Click:Connect(function() pcall(setclipboard, DISCORD) end)
    local cl = pbutton(c2, "Close", false, 4)
    cl.MouseButton1Click:Connect(function() g2:Destroy() end)
    return g2
end

--// loading
local function loadGame()
    local entry, via = resolveGame()

    if not entry then
        st("unsupported pid=" .. tostring(game.PlaceId))
        gui:SetAttribute("alive", false)
        gui:Destroy()
        local g2, c2 = panel()
        plabel(c2, "Unsupported game", 19, TEXT, Enum.Font.Garamond, 1)
        plabel(c2, (game.Name or "This game") .. " isn't supported yet.", 12, MUTED, nil, 2)
        plabel(c2, "PlaceId=" .. tostring(game.PlaceId) .. "\nGameId=" .. tostring(game.GameId), 11, Color3.fromRGB(120, 114, 100), Enum.Font.Code, 3)
        local cb = pbutton(c2, "Copy Discord — request it", true, 4)
        cb.MouseButton1Click:Connect(function() pcall(setclipboard, DISCORD) end)
        local cl = pbutton(c2, "Close", false, 5)
        cl.MouseButton1Click:Connect(function() g2:Destroy() end)
        return
    end

    st("loading " .. entry.file .. " via " .. tostring(via))
    gui:SetAttribute("alive", false)
    gui:Destroy()

    local hub = {
        name = "CizzleHUB",
        game = entry.name,
        version = VERSION,
        discord = DISCORD,
        toast = function(msg)
            local t = Instance.new("TextLabel")
            t.Size = UDim2.fromOffset(280, 42)
            t.Position = UDim2.new(0.5, -140, 0.85, 0)
            t.BackgroundColor3 = CARD
            t.TextColor3 = GOLD_A
            t.Font = Enum.Font.GothamMedium
            t.TextSize = 13
            t.Text = msg
            t.Parent = UI_PARENT
            Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
            local s = Instance.new("UIStroke")
            s.Color = BORDER
            s.Transparency = 0.2
            s.Parent = t
            task.delay(3, function() t:Destroy() end)
        end,
    }
    getgenv().CizzleHUB = hub

    local ok, err = pcall(function()
        local src = game:HttpGet(BASE .. entry.file .. STAMP)
        -- repair known datatype-call typos before compiling
        src = src:gsub("ColorSequenceKeypoint%(", "ColorSequenceKeypoint.new(")
        local chunk = loadstring(src)
        if not chunk then error("compile failed") end
        -- modules may either be a plain chunk or return a function
        local res = chunk(hub)
        if type(res) == "function" then res(hub) end
    end)

    if not ok then
        warn("CizzleHUB: " .. tostring(err))
        failPanel("Load failed", tostring(err))
    end
end

local function accept(k)
    pcall(function() writefile(KFILE, k) end)
    print("CizzleHUB: key accepted")
    sendLog("valid", k)
    loadGame()
end

go.MouseButton1Click:Connect(function()
    local entered = box.Text:gsub("%s+", ""):lower()
    if entered == "" then
        status.Text = "Enter a key."
        return
    end
    if KEYS[entered] then
        accept(entered)
    else
        status.Text = "Invalid or rotated key — grab a fresh one in #keys"
        sendLog("invalid", entered)
    end
end)

pcall(function()
    if isfile(KFILE) then
        local saved = readfile(KFILE):gsub("%s+", ""):lower()
        if saved ~= "" then
            if KEYS[saved] then
                accept(saved)
            else
                box.Text = saved
                status.Text = "Your saved key was rotated — grab a fresh one in #keys"
            end
        end
    end
end)

print("CizzleHUB: card built")
