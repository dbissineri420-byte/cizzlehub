--// CizzleHUB · Ragdoll Soccer — v1.6
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = "1.6"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"
local CFG_DIR = "CizzleRS"
local THEME_FILE = "cizzle_rs_theme.txt"

local EXTRA = {
    shotAimbot = "rbxassetid://123011433279664",
    autoShoot  = "rbxassetid://96588279714066",
    ballChase  = "rbxassetid://126797029466815",
    theme      = "rbxassetid://79531779398920",
}
EXTRA.aimbot = EXTRA.shotAimbot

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

local reg = { plate = {}, plate2 = {}, border = {}, text = {}, muted = {}, accent = {} }

local function add(role, inst)
    local bucket = reg[role]
    if not bucket then bucket = {}; reg[role] = bucket end
    table.insert(bucket, inst)
    return inst
end

local state = {}
local toggleKeys = {}
local setters = {}
local statusToken = 0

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

local shadow = Instance.new("Frame")
shadow.Size = UDim2.new(1, 8, 1, 10)
shadow.Position = UDim2.new(0, 4, 0, 5)
shadow.BackgroundColor3 = Color3.new(0, 0, 0)
shadow.BackgroundTransparency = 0.45
shadow.BorderSizePixel = 0
shadow.ZIndex = 0
shadow.Parent = gui
Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 12)

local glow = Instance.new("Frame")
glow.Size = UDim2.new(1, 6, 1, 6)
glow.Position = UDim2.new(0, -3, 0, -3)
glow.BackgroundTransparency = 1
glow.ZIndex = 0
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 13)

local gs = Instance.new("UIStroke")
gs.Color = TH.accent
gs.Thickness = 2
gs.Transparency = 0.72
gs.Parent = glow
add("accent", gs)

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(330, 300)
card.Position = UDim2.new(0, 10, 0.5, -150)
card.BackgroundColor3 = TH.card
card.BorderSizePixel = 0
card.ClipsDescendants = true
card.ZIndex = 1
card.Parent = gui

glow.Parent = card
shadow.Parent = card

Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

local cardGrad = Instance.new("UIGradient")
cardGrad.Rotation = 90
cardGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 22, 19)),
    ColorSequenceKeypoint.new(0.35, TH.card),
    ColorSequenceKeypoint.new(1, TH.card),
})
cardGrad.Parent = card

local function placeCard()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local sz = card.AbsoluteSize
    if sz.X < 1 then sz = Vector2.new(330, 300) end
    card.Position = UDim2.fromOffset(
        math.clamp(10, 0, math.max(vp.X - sz.X, 0)),
        math.clamp((vp.Y - sz.Y) / 2, 0, math.max(vp.Y - sz.Y, 0))
    )
end
task.defer(placeCard)

local hairline = Instance.new("UIStroke")
hairline.Thickness = 1
hairline.Transparency = 0.55
hairline.Color = TH.accent
hairline.Parent = card
add("accent", hairline)

task.spawn(function()
    while card.Parent do
        tween(gs, { Transparency = 0.55 }, 2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.7)
        tween(gs, { Transparency = 0.82 }, 2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        task.wait(2.7)
    end
end)

getgenv().CizzleRS = state

--// watermark
local wm = Instance.new("Frame")
wm.Size = UDim2.fromOffset(118, 22)
wm.Position = UDim2.new(0, 10, 0, 10)
wm.BackgroundColor3 = TH.card
wm.BackgroundTransparency = 0.1
wm.BorderSizePixel = 0
wm.Visible = false
wm.ZIndex = 2000000
wm.Parent = gui
Instance.new("UICorner", wm).CornerRadius = UDim.new(0, 6)
local wms = Instance.new("UIStroke")
wms.Color = TH.accent
wms.Transparency = 0.5
wms.Thickness = 1
wms.Parent = wm
add("accent", wms)

local wmMark = Instance.new("ImageLabel")
wmMark.Image = LOGO
wmMark.ScaleType = Enum.ScaleType.Fit
wmMark.Size = UDim2.fromOffset(14, 14)
wmMark.Position = UDim2.new(0, 4, 0.5, -7)
wmMark.BackgroundTransparency = 1
wmMark.Parent = wm

local wmText = Instance.new("TextLabel")
wmText.Size = UDim2.new(1, -24, 1, 0)
wmText.Position = UDim2.new(0, 20, 0, 0)
wmText.BackgroundTransparency = 1
wmText.Font = Enum.Font.GothamBold
wmText.TextSize = 7
wmText.TextXAlignment = Enum.TextXAlignment.Left
wmText.TextColor3 = TH.accent
wmText.Text = "CIZZLEHUB"
wmText.Parent = wm
add("accent", wmText)

local wmStat = Instance.new("TextLabel")
wmStat.Size = UDim2.fromOffset(56, 22)
wmStat.Position = UDim2.new(1, -58, 0, 0)
wmStat.BackgroundTransparency = 1
wmStat.Font = Enum.Font.Gotham
wmStat.TextSize = 7
wmStat.TextXAlignment = Enum.TextXAlignment.Right
wmStat.TextColor3 = TH.muted
wmStat.Text = "—"
wmStat.Parent = wm
add("muted", wmStat)

local wmDrag, wmOff = false, Vector2.zero

wm.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        wmDrag = true
        wmOff = Vector2.new(input.Position.X - wm.AbsolutePosition.X, input.Position.Y - wm.AbsolutePosition.Y)
    end
end)

UIS.InputChanged:Connect(function(input)
    if not wmDrag then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    wm.Position = UDim2.fromOffset(
        math.clamp(input.Position.X - wmOff.X, 0, math.max(vp.X - wm.AbsoluteSize.X, 0)),
        math.clamp(input.Position.Y - wmOff.Y, 0, math.max(vp.Y - wm.AbsoluteSize.Y, 0))
    )
    if state.wmCustom then
        local sz = wm.AbsoluteSize
        state.wmX = math.clamp(math.floor((input.Position.X - wmOff.X) / math.max(vp.X - sz.X, 1) * 100), 0, 100)
        state.wmY = math.clamp(math.floor((input.Position.Y - wmOff.Y) / math.max(vp.Y - sz.Y, 1) * 100), 0, 100)
        if setters.wmX then setters.wmX(state.wmX, true) end
        if setters.wmY then setters.wmY(state.wmY, true) end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        wmDrag = false
    end
end)

task.spawn(function()
    while gui.Parent do
        if wm.Visible then
            local ok, p = pcall(function()
                return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            wmStat.Text = (ok and p) and (math.floor(p) .. "ms") or "—"
            if state.wmCustom then
                local cam = workspace.CurrentCamera
                if cam then
                    local vp = cam.ViewportSize
                    local sz = wm.AbsoluteSize
                    wm.Position = UDim2.fromOffset(
                        math.clamp((state.wmX or 0) / 100 * math.max(vp.X - sz.X, 0), 0, math.max(vp.X - sz.X, 0)),
                        math.clamp((state.wmY or 0) / 100 * math.max(vp.Y - sz.Y, 0), 0, math.max(vp.Y - sz.Y, 0))
                    )
                end
            end
        end
        task.wait(0.5)
    end
end)

--// keybind hud
local kbHud = Instance.new("TextLabel")
kbHud.Size = UDim2.fromOffset(150, 20)
kbHud.Position = UDim2.new(0, 10, 1, -30)
kbHud.BackgroundColor3 = TH.card
kbHud.BackgroundTransparency = 0.15
kbHud.BorderSizePixel = 0
kbHud.Font = Enum.Font.Code
kbHud.TextSize = 10
kbHud.TextXAlignment = Enum.TextXAlignment.Left
kbHud.TextColor3 = TH.accent
kbHud.Text = "  —"
kbHud.Visible = false
kbHud.ZIndex = 2000000
kbHud.Parent = gui
add("accent", kbHud)
Instance.new("UICorner", kbHud).CornerRadius = UDim.new(0, 5)
local kbStroke = Instance.new("UIStroke")
kbStroke.Color = TH.accent
kbStroke.Transparency = 0.5
kbStroke.Parent = kbHud
add("accent", kbStroke)

--// header
local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 28)
head.BackgroundTransparency = 1
head.Active = true
head.ZIndex = 3
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.Size = UDim2.fromOffset(20, 20)
mark.Position = UDim2.new(0, 8, 0, 4)
mark.BackgroundColor3 = TH.plate
mark.BorderSizePixel = 0
mark.ZIndex = 3
mark.Parent = head
add("plate", mark)
Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 5)
local mst = Instance.new("UIStroke")
mst.Color = TH.accent
mst.Thickness = 1
mst.Transparency = 0.45
mst.Parent = mark
add("accent", mst)

local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.fromOffset(140, 14)
ttl.Position = UDim2.new(0, 33, 0, 3)
ttl.BackgroundTransparency = 1
ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 11
ttl.TextXAlignment = Enum.TextXAlignment.Left
ttl.TextColor3 = TH.text
ttl.Text = "CizzleHUB"
ttl.ZIndex = 3
ttl.Parent = head
add("text", ttl)

local ttlSub = Instance.new("TextLabel")
ttlSub.Size = UDim2.fromOffset(120, 9)
ttlSub.Position = UDim2.new(0, 33, 0, 16)
ttlSub.BackgroundTransparency = 1
ttlSub.Font = Enum.Font.Gotham
ttlSub.TextSize = 7
ttlSub.TextXAlignment = Enum.TextXAlignment.Left
ttlSub.TextColor3 = TH.muted
ttlSub.Text = "RAGDOLL SOCCER"
ttlSub.ZIndex = 3
ttlSub.Parent = head
add("muted", ttlSub)

local chip = Instance.new("TextLabel")
chip.Size = UDim2.fromOffset(34, 14)
chip.Position = UDim2.new(1, -78, 0, 7)
chip.BackgroundColor3 = TH.plate2
chip.Font = Enum.Font.GothamBold
chip.TextSize = 7
chip.TextColor3 = TH.accent
chip.Text = "0 ON"
chip.ZIndex = 3
chip.Parent = head
add("plate2", chip)
add("accent", chip)
Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(16, 16)
closeBtn.Position = UDim2.new(1, -24, 0, 6)
closeBtn.BackgroundColor3 = TH.plate
closeBtn.TextColor3 = TH.muted
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 10
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.ZIndex = 3
closeBtn.Parent = head
add("plate", closeBtn)
add("muted", closeBtn)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

local headRule = Instance.new("Frame")
headRule.Size = UDim2.new(1, -16, 0, 1)
headRule.Position = UDim2.new(0, 8, 0, 28)
headRule.BorderSizePixel = 0
headRule.BackgroundTransparency = 0.6
headRule.BackgroundColor3 = TH.border
headRule.ZIndex = 1
headRule.Parent = card
add("plate", headRule)

local strip = Instance.new("Frame")
strip.Size = UDim2.new(1, -16, 0, 18)
strip.Position = UDim2.new(0, 8, 0, 31)
strip.BackgroundTransparency = 1
strip.ZIndex = 1
strip.Parent = card
local slay = Instance.new("UIListLayout")
slay.FillDirection = Enum.FillDirection.Horizontal
slay.Padding = UDim.new(0, 4)
slay.SortOrder = Enum.SortOrder.LayoutOrder
slay.VerticalAlignment = Enum.VerticalAlignment.Center
slay.Parent = strip

local stripRule = Instance.new("Frame")
stripRule.Size = UDim2.new(1, 0, 0, 1)
stripRule.Position = UDim2.new(0, 0, 0, 52)
stripRule.BorderSizePixel = 0
stripRule.BackgroundTransparency = 0.6
stripRule.BackgroundColor3 = TH.border
stripRule.ZIndex = 1
stripRule.Parent = card
add("plate", stripRule)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(314, 222)
content.Position = UDim2.new(0, 8, 0, 56)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 2
content.ScrollBarImageTransparency = 0.35
content.ScrollBarImageColor3 = TH.accent
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
content.ZIndex = 1
content.Parent = card

local clay = Instance.new("UIListLayout")
clay.Padding = UDim.new(0, 6)
clay.SortOrder = Enum.SortOrder.LayoutOrder
clay.Parent = content

local cpad = Instance.new("UIPadding")
cpad.PaddingTop = UDim.new(0, 4)
cpad.PaddingBottom = UDim.new(0, 8)
cpad.PaddingRight = UDim.new(0, 2)
cpad.Parent = content

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -70, 0, 11)
status.Position = UDim2.new(0, 8, 1, -14)
status.BackgroundTransparency = 1
status.Font = Enum.Font.GothamBold
status.TextSize = 8
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = TH.accent
status.Text = ""
status.ZIndex = 2
status.Parent = card
add("accent", status)

local foot = Instance.new("TextLabel")
foot.Size = UDim2.fromOffset(60, 10)
foot.Position = UDim2.new(1, -68, 1, -13)
foot.BackgroundTransparency = 1
foot.Font = Enum.Font.Gotham
foot.TextSize = 6
foot.TextXAlignment = Enum.TextXAlignment.Right
foot.TextColor3 = Color3.fromRGB(88, 83, 72)
foot.Text = "v" .. VERSION
foot.ZIndex = 2
foot.Parent = card

local function say(msg)
    statusToken = statusToken + 1
    local mine = statusToken
    status.TextColor3 = TH.accent
    status.Text = msg
    task.delay(2, function()
        if statusToken == mine then status.Text = "" end
    end)
end

local function fail(msg)
    statusToken = statusToken + 1
    status.TextColor3 = Color3.fromRGB(255, 110, 96)
    status.Text = msg
    warn("[CizzleRS] " .. msg)
end

local function refreshCount()
    local n = 0
    for _, k in ipairs(toggleKeys) do
        if state[k] == true then n = n + 1 end
    end
    chip.Text = n .. " ON"
    chip.TextColor3 = n > 0 and TH.ink or TH.accent
    chip.BackgroundColor3 = n > 0 and TH.accent or TH.plate2
    if kbHud.Visible then kbHud.Text = "  " .. keybind.Name .. "  ·  " .. n .. " on" end
end

--// theme
local themeIdx = 1

local function applyTheme(i, silent)
    themeIdx = i
    TH = THEMES[i]

    card.BackgroundColor3 = TH.card
    cardGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(
            math.min(TH.card.R * 255 + 16, 255),
            math.min(TH.card.G * 255 + 14, 255),
            math.min(TH.card.B * 255 + 12, 255))),
        ColorSequenceKeypoint.new(0.35, TH.card),
        ColorSequenceKeypoint.new(1, TH.card),
    })
    for _, o in ipairs(reg.plate) do o.BackgroundColor3 = TH.plate end
    for _, o in ipairs(reg.plate2) do o.BackgroundColor3 = TH.plate2 end
    for _, o in ipairs(reg.border) do o.Color = TH.border end
    for _, o in ipairs(reg.text) do o.TextColor3 = TH.text end
    for _, o in ipairs(reg.muted) do o.TextColor3 = TH.muted end
    for _, o in ipairs(reg.accent) do
        if o:IsA("UIStroke") then
            o.Color = TH.accent
        else
            o.TextColor3 = TH.accent
        end
    end
    content.ScrollBarImageColor3 = TH.accent
    refreshCount()
    if not silent then
        pcall(function() writefile(THEME_FILE, tostring(i)) end)
        say("theme  ·  " .. TH.name)
    end
end

--// configs
local function ensureDir()
    pcall(function()
        if not isfolder(CFG_DIR) then makefolder(CFG_DIR) end
    end)
end

local function clean(name)
    return (tostring(name):gsub("[^%w_%- ]", ""))
end

local function cfgList()
    local out = {}
    pcall(function()
        for _, f in ipairs(listfiles(CFG_DIR)) do
            local n = f:match("([^/\\]+)%.cfg$")
            if n then table.insert(out, n) end
        end
    end)
    table.sort(out)
    return out
end

local function saveCfg(name)
    ensureDir()
    local n = clean(name)
    if n == "" then return false, "no name" end
    local lines = {}
    for k, v in pairs(state) do
        if type(k) == "string" then
            table.insert(lines, k .. "=" .. tostring(v))
        end
    end
    table.insert(lines, "theme=" .. tostring(themeIdx))
    local ok = pcall(function() writefile(CFG_DIR .. "/" .. n .. ".cfg", table.concat(lines, "\n")) end)
    return ok, n
end

local function loadCfg(name)
    local n = clean(name)
    local path = CFG_DIR .. "/" .. n .. ".cfg"
    if not isfile(path) then return false end
    local data
    pcall(function() data = readfile(path) end)
    if not data then return false end
    for line in data:gmatch("[^\n]+") do
        local k, v = line:match("^(.-)=(.*)$")
        if k then
            if k == "theme" then
                local i = tonumber(v)
                if i and THEMES[i] then applyTheme(i, true) end
            elseif setters[k] then
                if v == "true" then
                    setters[k](true, true)
                elseif v == "false" then
                    setters[k](false, true)
                elseif tonumber(v) then
                    setters[k](tonumber(v), true)
                else
                    setters[k](v, true)
                end
            end
        end
    end
    refreshCount()
    return true
end

local function deleteCfg(name)
    local n = clean(name)
    local ok = pcall(function() delfile(CFG_DIR .. "/" .. n .. ".cfg") end)
    return ok
end

--// components
local groups = {}
local groupOrder = 0

local function grp(pageName, title)
    groupOrder = groupOrder + 1

    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 0, 0)
    box.AutomaticSize = Enum.AutomaticSize.Y
    box.BackgroundColor3 = TH.card
    box.BackgroundTransparency = 0.3
    box.BorderSizePixel = 0
    box.LayoutOrder = groupOrder
    box.ZIndex = 1
    box.Parent = content
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)
    local bs = Instance.new("UIStroke")
    bs.Color = TH.border
    bs.Transparency = 0.15
    bs.Parent = box
    add("border", bs)

    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 6)
    p.PaddingRight = UDim.new(0, 6)
    p.PaddingTop = UDim.new(0, 5)
    p.PaddingBottom = UDim.new(0, 6)
    p.Parent = box

    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 4)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = box

    local h = Instance.new("TextLabel")
    h.Size = UDim2.new(1, 0, 0, 11)
    h.BackgroundTransparency = 1
    h.Font = Enum.Font.GothamBold
    h.TextSize = 9
    h.TextXAlignment = Enum.TextXAlignment.Left
    h.TextColor3 = TH.accent
    h.Text = title:upper()
    h.LayoutOrder = 0
    h.ZIndex = 1
    h.Parent = box
    add("accent", h)

    local rule = Instance.new("Frame")
    rule.Size = UDim2.new(1, 0, 0, 1)
    rule.BorderSizePixel = 0
    rule.BackgroundTransparency = 0.5
    rule.BackgroundColor3 = TH.border
    rule.LayoutOrder = 1
    rule.ZIndex = 1
    rule.Parent = box
    add("plate", rule)

    if not groups[pageName] then groups[pageName] = {} end
    table.insert(groups[pageName], box)

    return box
end

local function lead(row, key, active)
    local col = active and TH.accent or TH.border
    if key and EXTRA[key] then
        local im = Instance.new("ImageLabel")
        im.Size = UDim2.fromOffset(12, 12)
        im.Position = UDim2.new(0, 5, 0.5, -6)
        im.BackgroundTransparency = 1
        im.Image = EXTRA[key]
        im.ScaleType = Enum.ScaleType.Fit
        im.ImageColor3 = col
        im.ZIndex = 2
        im.Parent = row
        return 20, im
    end
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 2, 1, -8)
    bar.Position = UDim2.new(0, 5, 0, 4)
    bar.BackgroundColor3 = col
    bar.BorderSizePixel = 0
    bar.ZIndex = 2
    bar.Parent = row
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
    return 13, bar
end

local function btn(parent, text, order, fn, key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 20)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.ZIndex = 1
    b.Parent = parent
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.4
    s.Parent = b
    add("border", s)

    local off = lead(b, key, false)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -off - 6, 1, 0)
    l.Position = UDim2.new(0, off, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = text
    l.ZIndex = 2
    l.Parent = b
    add("text", l)

    b.MouseButton1Click:Connect(function()
        say(text .. "  ·  pressed")
        if fn then fn() end
    end)
    return b
end

local function pair(parent, aText, aFn, bText, bFn, order)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 20)
    wrap.BackgroundTransparency = 1
    wrap.LayoutOrder = order
    wrap.ZIndex = 1
    wrap.Parent = parent

    local function half(text, x, fn)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0.5, -2, 1, 0)
        b.Position = UDim2.new(x, 0, 0, 0)
        b.BackgroundColor3 = TH.plate
        b.AutoButtonColor = false
        b.Font = Enum.Font.Gotham
        b.TextSize = 7
        b.TextColor3 = TH.text
        b.Text = text
        b.ZIndex = 1
        b.Parent = wrap
        add("plate", b)
        add("text", b)
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
        local s = Instance.new("UIStroke")
        s.Color = TH.border
        s.Transparency = 0.4
        s.Parent = b
        add("border", s)
        b.MouseButton1Click:Connect(function()
            say(text .. "  ·  pressed")
            if fn then fn() end
        end)
    end

    half(aText, 0, aFn)
    half(bText, 0.5, bFn)
    return wrap
end

local function tog(parent, label, key, order, onChange)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 20)
    r.BackgroundColor3 = TH.plate
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.ZIndex = 1
    r.Parent = parent
    add("plate", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local off, marker = lead(r, key, false)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -off - 36, 1, 0)
    l.Position = UDim2.new(0, off, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.ZIndex = 2
    l.Parent = r
    add("text", l)

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(26, 14)
    pill.Position = UDim2.new(1, -31, 0.5, -7)
    pill.BackgroundColor3 = TH.plate2
    pill.ZIndex = 2
    pill.Parent = r
    add("plate2", pill)
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    local ps = Instance.new("UIStroke")
    ps.Color = TH.border
    ps.Transparency = 0.3
    ps.Parent = pill
    add("border", ps)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(10, 10)
    knob.Position = UDim2.new(0, 2, 0.5, -5)
    knob.BackgroundColor3 = TH.muted
    knob.ZIndex = 3
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = false
    state[key] = false
    table.insert(toggleKeys, key)

    local function paint()
        knob.Position = on and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
        knob.BackgroundColor3 = on and TH.ink or TH.muted
        pill.BackgroundColor3 = on and TH.accent or TH.plate2
        ps.Transparency = on and 0 or 0.3
        if marker then
            if marker:IsA("ImageLabel") then
                marker.ImageColor3 = on and TH.accent or TH.border
            else
                marker.BackgroundColor3 = on and TH.accent or TH.border
            end
        end
    end

    local function set(v, silent)
        on = v == true
        state[key] = on
        paint()
        refreshCount()
        if onChange then onChange(on) end
        if not silent then say(key .. "  ·  " .. (on and "on" or "off")) end
    end

    setters[key] = set

    r.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            set(not on)
        end
    end)
    return r
end

local draggingSld = nil

local function sld(parent, label, key, from, to, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 24)
    r.BackgroundColor3 = TH.plate
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.ZIndex = 1
    r.Parent = parent
    add("plate", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.fromOffset(66, 24)
    l.Position = UDim2.new(0, 8, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = label
    l.ZIndex = 2
    l.Parent = r
    add("text", l)

    local out = Instance.new("TextLabel")
    out.Size = UDim2.fromOffset(26, 14)
    out.Position = UDim2.new(1, -84, 0.5, -7)
    out.BackgroundColor3 = TH.plate2
    out.Font = Enum.Font.GothamBold
    out.TextSize = 8
    out.TextColor3 = TH.accent
    out.Text = tostring(from)
    out.ZIndex = 2
    out.Parent = r
    add("plate2", out)
    add("accent", out)
    Instance.new("UICorner", out).CornerRadius = UDim.new(0, 3)

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -156, 0, 6)
    track.Position = UDim2.new(0, 74, 0.5, -3)
    track.BackgroundColor3 = TH.plate2
    track.BorderSizePixel = 0
    track.ZIndex = 2
    track.Parent = r
    add("plate2", track)
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(0, 1)
    fill.BackgroundColor3 = TH.accent
    fill.BorderSizePixel = 0
    fill.ZIndex = 2
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(12, 12)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0, 0, 0.5, 0)
    knob.BackgroundColor3 = TH.hi
    knob.ZIndex = 3
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local val = from
    state[key] = from

    local function apply(v, silent)
        val = math.clamp(v, from, to)
        state[key] = val
        local f = (val - from) / math.max(to - from, 1)
        fill.Size = UDim2.fromScale(f, 1)
        knob.Position = UDim2.new(f, 0, 0.5, 0)
        out.Text = tostring(math.floor(val))
        if not silent then say(label .. "  ·  " .. tostring(math.floor(val))) end
    end
    apply(from, true)
    setters[key] = function(v, silent) apply(tonumber(v) or from, silent) end

    local function mk(sym, x, dir)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(20, 20)
        b.Position = UDim2.new(1, x, 0.5, -10)
        b.BackgroundColor3 = TH.plate2
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10
        b.TextColor3 = TH.text
        b.Text = sym
        b.ZIndex = 2
        b.Parent = r
        add("plate2", b)
        add("text", b)
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
        b.MouseButton1Click:Connect(function()
            apply(val + dir * math.max(math.floor((to - from) / 20), 1))
        end)
    end

    mk("-", -45, -1)
    mk("+", -22, 1)

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            draggingSld = { track = track, from = from, to = to, apply = apply }
            local rel = (input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
            apply(from + math.clamp(rel, 0, 1) * (to - from))
        end
    end)

    return r
end

local function txt(parent, placeholder, key, order)
    local b = Instance.new("TextBox")
    b.Size = UDim2.new(1, 0, 0, 20)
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
    b.ZIndex = 1
    b.Parent = parent
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.4
    s.Parent = b
    add("border", s)
    state[key] = ""
    b:GetPropertyChangedSignal("Text"):Connect(function() state[key] = b.Text end)
    setters[key] = function(v, silent)
        b.Text = tostring(v)
        state[key] = b.Text
        if not silent then say(key .. "  ·  " .. tostring(v)) end
    end
    return b
end

--// keybind
local keybind = Enum.KeyCode.RightShift
local capturing = false

local function keyRow(parent, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 20)
    r.BackgroundColor3 = TH.plate
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.ZIndex = 1
    r.Parent = parent
    add("plate", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -60, 1, 0)
    l.Position = UDim2.new(0, 8, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = "Open / Close"
    l.ZIndex = 2
    l.Parent = r
    add("text", l)

    local kb = Instance.new("TextLabel")
    kb.Size = UDim2.fromOffset(48, 14)
    kb.Position = UDim2.new(1, -54, 0.5, -7)
    kb.BackgroundColor3 = TH.plate2
    kb.Font = Enum.Font.GothamBold
    kb.TextSize = 7
    kb.TextColor3 = TH.accent
    kb.Text = keybind.Name
    kb.ZIndex = 2
    kb.Parent = r
    add("plate2", kb)
    add("accent", kb)
    Instance.new("UICorner", kb).CornerRadius = UDim.new(0, 3)

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 1, 0)
    b.BackgroundTransparency = 1
    b.Text = ""
    b.ZIndex = 3
    b.Parent = r
    b.MouseButton1Click:Connect(function()
        capturing = true
        kb.Text = "press…"
        say("press a key")
    end)

    setters.keybind = function(v, silent)
        local kc = Enum.KeyCode[tostring(v)]
        if kc then
            keybind = kc
            kb.Text = kc.Name
            refreshCount()
            if not silent then say("keybind  ·  " .. kc.Name) end
        end
    end

    return r
end

--// shared engine
local VIM = game:GetService("VirtualInputManager")

local TRIM        = 0.0
local MODE        = "DIST"
local REL         = "MOUSE"
local SHOT        = "KICK"
local SHOOT_G     = 58
local KICK_RANGE  = 9.0
local COOLDOWN    = 1.4
local SETTLE      = 0.16
local DRIFT_ABORT = 20
local SAT_GROW    = 0.008
local SAT_TIME    = 0.12
local CHARGE_MAX  = 2.2
local MAX_FRAC    = 1.0

local botState = "off"
local attackX = nil
local botInput, shootBtn, shootConns = nil, nil, {}
local chargeStart, peak, tgtFrac, lastGrow, maxPeak = 0, 0, 0, 0, 0
local settleUntil, cooldownUntil, retryAt, passAt = 0, 0, 0, 0
local ballCache, ballT = nil, 0
local aimCache, aimT, aimOff = nil, 0, 0
local checkAt, checkBall, checkFrom = 0, nil, nil

local function flat(a, b)
    return (Vector3.new(a.X, 0, a.Z) - Vector3.new(b.X, 0, b.Z)).Magnitude
end

local function getRig()
    local ch = plr.Character
    if not ch then return nil, nil end
    local base = ch:FindFirstChild("Root") or ch:FindFirstChild("Collider") or ch:FindFirstChild("Pelvis")
    if not base then return nil, nil end
    return ch, base
end

local function getBall()
    if ballCache and ballCache.Parent and os.clock() - ballT < 0.4 then return ballCache end
    local rig = getRig()
    local from = rig and rig:FindFirstChild("Root") and rig.Root.Position or Vector3.zero
    local b = workspace:FindFirstChild("Ball")
    if b and b:IsA("BasePart") then ballCache, ballT = b, os.clock(); return b end
    local best, bestD = nil, 80
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("BasePart") and d.Name:lower():find("ball") then
            local dd = flat(d.Position, from)
            if dd < bestD then best, bestD = d, dd end
        end
    end
    ballCache, ballT = best, os.clock()
    return best
end

local function goalPoint(bp)
    local z = (bp.Z > 400) and 825.3 or 25.3
    return Vector3.new(attackX or 191.5, 3, z)
end

local function teamOf(c)
    if not c then return nil end
    return c.B > c.R and "blue" or "red"
end

local function others()
    local t = {}
    for _, m in ipairs(workspace:GetChildren()) do
        if m:IsA("Model") and m ~= plr.Character and m:FindFirstChild("Root") then
            table.insert(t, m)
        end
    end
    return t
end

local function myTeam()
    local ch = plr.Character
    return ch and teamOf(ch:GetAttribute("KitColor")) or nil
end

local function clearAim(ball, goal)
    local bpos = ball.Position
    local gd = Vector3.new(goal.X - bpos.X, 0, goal.Z - bpos.Z)
    if gd.Magnitude < 1 then return goal, 0 end
    local len = gd.Magnitude
    gd = gd.Unit
    local right = Vector3.new(-gd.Z, 0, gd.X)
    local best, bestOff, bestScore = goal, 0, -1
    for _, off in ipairs({ 0, 5, -5, 9, -9 }) do
        local cand = goal + right * off
        local score = 99
        for _, m in ipairs(others()) do
            local r = m.Root
            local rel = Vector3.new(r.Position.X - bpos.X, 0, r.Position.Z - bpos.Z)
            local along = rel:Dot(gd)
            if along > 1 and along < len - 2 then
                local lat = math.abs(rel:Dot(right) - off)
                if lat < 4.0 then score = math.min(score, lat) end
            end
        end
        if score > bestScore then best, bestOff, bestScore = cand, off, score end
    end
    return best, bestOff
end

local function getAim(ball, goal)
    if aimCache and os.clock() - aimT < 0.15 then return aimCache, aimOff end
    aimCache, aimOff = clearAim(ball, goal)
    aimT = os.clock()
    return aimCache, aimOff
end

local function applyAim(rig, root, target)
    local cam = workspace.CurrentCamera
    if cam then
        local from = cam.CFrame.Position
        if (target - from).Magnitude > 0.5 then
            cam.CFrame = CFrame.lookAt(from, target)
        end
    end
    local rp = root.Position
    local f = Vector3.new(target.X, rp.Y, target.Z)
    if (f - rp).Magnitude > 0.3 then
        root.CFrame = CFrame.lookAt(rp, f)
    end
end

local function findShoot()
    local list = {}
    for _, d in ipairs(pg:GetDescendants()) do
        if d:IsA("GuiButton") then
            local full = d:GetFullName()
            local n = d.Name:lower()
            local t = (d:IsA("TextButton") and d.Text or ""):lower()
            if n:find("shoot") or n:find("kick") or n:find("dive") or t:find("kick") or t:find("shoot") or t:find("dive") then
                local score = 0
                if d.Visible then score = score + 50 else score = score - 40 end
                if d.AbsoluteSize.X > 20 and d.AbsoluteSize.Y > 20 then score = score + 20 else score = score - 20 end
                if n:find("shoot") or n:find("dive") then score = score + 15 end
                if full:find("Clubs") or full:find("Chips") or full:find("Lessons") then score = score - 30 end
                table.insert(list, { b = d, s = score })
            end
        end
    end
    table.sort(list, function(a, b) return a.s > b.s end)
    return list[1] and list[1].b or nil
end

local function armButton()
    shootBtn = findShoot()
    if not shootBtn then say("no shoot button"); return false end
    shootConns = {}
    for _, c in ipairs(getconnections(shootBtn.InputBegan)) do
        if c.Enabled then table.insert(shootConns, c) end
    end
    return true
end

local function ensureButton()
    if shootBtn and shootBtn.Parent and shootBtn.Visible then return true end
    return armButton()
end

local function overButton(pos)
    if not shootBtn or not shootBtn.Parent then return false end
    local ap, as = shootBtn.AbsolutePosition, shootBtn.AbsoluteSize
    return pos.X >= ap.X and pos.X <= ap.X + as.X and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
end

local function btnCenter(b)
    if not b or not b.Parent then return nil end
    return b.AbsolutePosition + b.AbsoluteSize / 2
end

local function fillFrac()
    local km
    local g = pg:FindFirstChild("GameUI")
    if g then km = g:FindFirstChild("KickMeter") end
    if not km then
        for _, d in ipairs(pg:GetDescendants()) do
            if d.Name == "KickMeter" then km = d; break end
        end
    end
    if not km then return nil end
    local tube = km:FindFirstChild("Tube")
    local track = tube and tube:FindFirstChild("Track")
    local fill = track and track:FindFirstChild("Fill")
    if not fill then return nil end
    local th = track.AbsoluteSize.Y
    if th <= 0 then return nil end
    return math.clamp(fill.AbsoluteSize.Y / th, 0, 1)
end

local function press()
    if REL == "BTN" then
        if not botInput then return false end
        for _, c in ipairs(shootConns) do pcall(function() c:Fire(botInput) end) end
        return true
    end
    local c = btnCenter(shootBtn)
    if not c then return false end
    if REL == "MOUSE" then
        pcall(function() VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, nil, 0) end)
    else
        pcall(function() VIM:SendTouchEvent(Enum.UserInputType.Touch, Enum.UserInputState.Begin, c, Vector2.new(0, 0)) end)
    end
    return true
end

local function lift()
    if REL == "BTN" then
        if not botInput then return end
        if shootBtn then
            for _, c in ipairs(getconnections(shootBtn.InputEnded)) do
                pcall(function() if c.Enabled then c:Fire(botInput) end end)
            end
        end
        pcall(function() UIS.InputEnded:Fire(botInput) end)
        return
    end
    local c = btnCenter(shootBtn)
    if not c then return end
    if REL == "MOUSE" then
        pcall(function() VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, nil, 0) end)
    else
        pcall(function() VIM:SendTouchEvent(Enum.UserInputType.Touch, Enum.UserInputState.End, c, Vector2.new(0, 0)) end)
    end
end

local function powerFrac(dg)
    if MODE == "FULL" then return 1.0 end
    return math.clamp(0.42 + dg / 110 + TRIM, 0.45, MAX_FRAC)
end

local function tapButton(b)
    if not b or not b.Parent then return end
    local c = b.AbsolutePosition + b.AbsoluteSize / 2
    pcall(function() VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, nil, 0) end)
    task.delay(0.07, function()
        pcall(function() VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, nil, 0) end)
    end)
end

local function findMobile(name)
    local g = pg:FindFirstChild("GameUI")
    local m = g and g:FindFirstChild("Mobile")
    local b = m and m:FindFirstChild("Buttons")
    local found = b and b:FindFirstChild(name)
    if found then return found end
    for _, d in ipairs(pg:GetDescendants()) do
        if d:IsA("GuiButton") and d.Name == name and d.Visible then return d end
    end
    return nil
end

UIS.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch and overButton(i.Position) then botInput = i end
end)

local function finishShot(tag)
    lift()
    say(tag)
    botState = "cooldown"
    cooldownUntil = os.clock() + COOLDOWN
end

local function beginCharge(dg)
    if not ensureButton() then botState = "idle"; retryAt = os.clock() + 1; return end
    if SHOT ~= "KICK" then
        local b = findMobile(SHOT == "POKE" and "Poke" or "Lob")
        if b then
            tapButton(b)
            say("shot  ·  " .. SHOT)
            botState = "cooldown"
            cooldownUntil = os.clock() + COOLDOWN
            return
        end
    end
    if REL == "BTN" and not botInput then botState = "arm"; say("tap KICK once"); return end
    chargeStart = os.clock()
    lastGrow = os.clock()
    tgtFrac = powerFrac(dg)
    peak = 0
    if not press() then botState = "idle"; retryAt = os.clock() + 1; return end
    botState = "charge"
end

local function openTeammate(from)
    local team = myTeam()
    if not team then return nil end
    local best, bestScore = nil, -1e9
    for _, m in ipairs(others()) do
        local r = m:FindFirstChild("Root")
        if r and teamOf(m:GetAttribute("KitColor")) == team then
            local dd = flat(r.Position, from)
            if dd > 6 then
                local score = -dd
                for _, o in ipairs(others()) do
                    local orr = o:FindFirstChild("Root")
                    if orr and teamOf(o:GetAttribute("KitColor")) ~= team then
                        if flat(orr.Position, r.Position) < 7 then score = score - 40 end
                    end
                end
                if score > bestScore then best, bestScore = r, score end
            end
        end
    end
    return best
end

local function botStep()
    local rig, base = getRig()
    local ball = getBall()
    if not rig or not ball then return end
    local root = rig:FindFirstChild("Root") or base
    local bp, rp = ball.Position, root.Position
    if not attackX then
        attackX = rp.X >= 0 and -185.0 or 191.5
        say("goal  ·  x=" .. tostring(attackX))
    end
    local d = flat(bp, rp)
    local goal = goalPoint(bp)
    local dg = flat(bp, goal)
    local aim = getAim(ball, goal)

    if state.aimbot then applyAim(rig, root, aim) end

    if checkAt > 0 and os.clock() >= checkAt and checkBall and checkBall.Parent and checkFrom then
        local moved = flat(checkBall.Position, checkFrom)
        local gdir = (Vector3.new(goal.X, 0, goal.Z) - Vector3.new(checkFrom.X, 0, checkFrom.Z)).Unit
        local td = Vector3.new(checkBall.Position.X - checkFrom.X, 0, checkBall.Position.Z - checkFrom.Z)
        local toward = td.Magnitude > 0.1 and td.Unit:Dot(gdir) or 0
        say(string.format("shot  ·  %.0f studs  %+.2f", moved, toward))
        checkAt, checkBall, checkFrom = 0, nil, nil
    end

    if botState == "cooldown" then
        if os.clock() < cooldownUntil then return end
        botState = "idle"
    end

    if botState == "charge" then
        if d > DRIFT_ABORT then finishShot("shot  ·  drifted"); return end
        local now = os.clock()
        local f = fillFrac()
        if f then
            if f > peak + SAT_GROW then peak = f; lastGrow = now
            elseif f > peak then peak = f end
        end
        if maxPeak > 0 and peak >= tgtFrac * maxPeak then
            checkAt, checkBall, checkFrom = now + 0.45, ball, ball.Position
            finishShot(string.format("shot  ·  %.0f%%", peak / maxPeak * 100))
            return
        end
        if peak > 0 and now - lastGrow > SAT_TIME then
            if peak > maxPeak then maxPeak = peak end
            checkAt, checkBall, checkFrom = now + 0.45, ball, ball.Position
            finishShot(string.format("shot  ·  max %.2f", peak))
            return
        end
        if now - chargeStart > CHARGE_MAX then finishShot("shot  ·  timeout") end
        return
    end

    if botState == "arm" then
        if botInput then botState = "settle"; settleUntil = os.clock() end
        return
    end

    if not state.autoShoot then
        botState = "idle"
        return
    end

    if state.passAssist and d <= KICK_RANGE and dg > SHOOT_G and os.clock() - passAt > 1.6 then
        local mate = openTeammate(rp)
        if mate then
            passAt = os.clock()
            applyAim(rig, root, mate.Position)
            local pb = findMobile("Pass")
            if pb then
                tapButton(pb)
                say("pass")
                botState = "cooldown"
                cooldownUntil = os.clock() + 0.8
                return
            end
        end
    end

    if botState == "settle" then
        if os.clock() > settleUntil then
            if d > KICK_RANGE or dg > SHOOT_G then botState = "idle" else beginCharge(dg) end
        end
        return
    end

    if botState == "idle" and os.clock() < retryAt then return end

    if d <= KICK_RANGE and dg <= SHOOT_G then
        botState = "settle"
        settleUntil = os.clock() + SETTLE
    end
end

--// movement
local kv, kvAtt = nil, nil

local function stopMove()
    if kv then kv:Destroy(); kv = nil end
    if kvAtt then kvAtt:Destroy(); kvAtt = nil end
end

local function pushRig(root, dir, speed, dt)
    if root.Anchored then
        root.CFrame = root.CFrame + dir * (speed * dt)
        return
    end
    if not kv then
        kvAtt = Instance.new("Attachment")
        kvAtt.Parent = root
        kv = Instance.new("LinearVelocity")
        kv.Attachment0 = kvAtt
        kv.RelativeTo = Enum.ActuatorRelativeTo.World
        kv.MaxForce = 1e6
        kv.VectorVelocity = Vector3.zero
        kv.Parent = root
    end
    kv.VectorVelocity = dir * speed
end

--// keeper
local GOAL_W_X   = 191.5
local GOAL_E_X   = -185.0
local GOAL_Z     = 25.304
local MOUTH_Z    = 40.18
local MOUTH_LO   = GOAL_Z - MOUTH_Z / 2 + 3
local MOUTH_HI   = GOAL_Z + MOUTH_Z / 2 - 3
local DIVE_REACH = 11
local DIVE_CD    = 0.5
local LOCK_HZ    = 0.35

local defendX = nil
local lockBtn, lockAt, diveAt = nil, 0, 0

local function dive()
    if not ensureButton() then return end
    press()
    task.delay(0.1, lift)
    diveAt = os.clock()
end

local function keeperStep(dt)
    local rig, root = getRig()
    local ball = getBall()
    if not rig or not ball then stopMove(); return end
    local bp, rp = ball.Position, root.Position
    if not defendX then
        defendX = rp.X >= 0 and GOAL_W_X or GOAL_E_X
        say("defend  ·  x=" .. tostring(defendX))
    end

    local depth = (state.lineDepth or 0)
    if depth < 1 then depth = 4 end
    local holdX = defendX > 0 and (defendX - depth) or (defendX + depth)

    local vel = ball.AssemblyLinearVelocity
    local crossZ, crossY, eta = nil, nil, nil
    local dx = defendX - bp.X
    local toward = (defendX > 0 and vel.X > 1.5) or (defendX < 0 and vel.X < -1.5)
    if toward and math.abs(vel.X) > 0.5 then
        local t = dx / vel.X
        if t > 0 and t < 2.2 then
            eta = t
            crossZ = bp.Z + vel.Z * t
            crossY = bp.Y + vel.Y * t - 0.5 * 196 * t * t
        end
    end

    local targetZ = math.clamp(crossZ or bp.Z, MOUTH_LO, MOUTH_HI)
    local targetX = holdX

    if state.autoSmother and flat(bp, rp) < (state.maxRush or 0) and (not crossZ or (crossY and crossY < 3)) then
        targetX = bp.X
        targetZ = bp.Z
    end

    if state.autoPos then
        local dir = Vector3.new(targetX - rp.X, 0, targetZ - rp.Z)
        if dir.Magnitude > 0.6 then
            pushRig(root, dir.Unit, math.clamp(dir.Magnitude * 6, 12, 46), dt)
        else
            stopMove()
        end
        local face = Vector3.new(bp.X, rp.Y, bp.Z)
        if (face - rp).Magnitude > 0.3 then root.CFrame = CFrame.lookAt(rp, face) end
    else
        stopMove()
    end

    if os.clock() - lockAt > LOCK_HZ and flat(bp, rp) < 55 then
        lockAt = os.clock()
        if not lockBtn or not lockBtn.Parent then lockBtn = findMobile("Lock") end
        tapButton(lockBtn)
    end

    if not state.autoDive then return end
    if os.clock() - diveAt < DIVE_CD then return end
    if not crossZ or not eta then return end
    if crossZ < MOUTH_LO - 5 or crossZ > MOUTH_HI + 5 then return end
    if math.abs(crossZ - rp.Z) > DIVE_REACH then return end
    if flat(bp, rp) > 32 then return end
    if os.clock() - (settleUntil or 0) < (state.diveDelay or 0) / 1000 then return end
    say(string.format("dive  ·  z%.0f eta%.2f", crossZ, eta))
    dive()
end

--// defend
local HAVE_BALL     = 8.0
local TACKLE_RANGE  = 7.0
local SLIDE_RANGE   = 12.0
local TACKLE_CD     = 0.9
local SLIDE_CD      = 1.4
local RESET_CD      = 2.5
local weaveT        = 0

local tackleAt, slideAt, resetAt = 0, 0, 0
local stuckT = 0
local myPoss, possVotes = nil, {}

local function inOwnBox(pos)
    if not defendX then return false end
    return math.abs(pos.X - defendX) < 30 and pos.Z > GOAL_Z - 26 and pos.Z < GOAL_Z + 26
end

local function nearestOpp(pos)
    local best, bestD = nil, 1e9
    for _, m in ipairs(others()) do
        local r = m:FindFirstChild("Root")
        if r then
            local dd = flat(r.Position, pos)
            if dd < bestD then best, bestD = r, dd end
        end
    end
    return best, bestD
end

local function defStep(dt)
    local rig, root = getRig()
    local ball = getBall()
    if not rig or not ball then stopMove(); return end
    local bp, rp = ball.Position, root.Position
    if not defendX then defendX = rp.X >= 0 and GOAL_W_X or GOAL_E_X end
    local d = flat(bp, rp)

    local carrier = ball:GetAttribute("Possessor")
    local cstr = carrier ~= nil and tostring(carrier) or "0"
    if d < 2.5 and cstr ~= "0" then
        possVotes[cstr] = (possVotes[cstr] or 0) + 1
        if (possVotes[cstr] or 0) >= 4 then myPoss = cstr end
    end
    local live = cstr ~= "0" and cstr ~= tostring(myPoss)

    if state.autoReset then
        local bs = rig:GetAttribute("BodyState")
        local speed = (Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)).Magnitude
        if bs and bs ~= "Animated" and speed < 3 then
            stuckT = stuckT + dt
        else
            stuckT = math.max(stuckT - dt * 2, 0)
        end
        if stuckT > 0.9 and os.clock() - resetAt > RESET_CD then
            resetAt = os.clock()
            stuckT = 0
            tapButton(findMobile("Reset"))
            say("reset")
        end
    end

    local opp, oppD = nearestOpp(rp)

    if live and opp and oppD < SLIDE_RANGE then
        if inOwnBox(rp) then
            if state.autoTackle and oppD < TACKLE_RANGE and os.clock() - tackleAt > TACKLE_CD then
                tackleAt = os.clock()
                task.delay((state.tackleDelay or 0) / 1000, function()
                    tapButton(findMobile("Poke"))
                end)
                say("poke  ·  in box")
            end
        else
            if state.autoSlide and os.clock() - slideAt > SLIDE_CD then
                slideAt = os.clock()
                tapButton(findMobile("Slide"))
                say("slide")
            elseif state.autoTackle and oppD < TACKLE_RANGE and os.clock() - tackleAt > TACKLE_CD then
                tackleAt = os.clock()
                task.delay((state.tackleDelay or 0) / 1000, function()
                    tapButton(findMobile("Slide"))
                end)
                say("tackle")
            end
        end
    end

    if not state.ballChase or state.autoGK then return end

    if state.weave and d < HAVE_BALL then
        weaveT = weaveT + dt
        local gx = attackX or (rp.X >= 0 and -185.0 or 191.5)
        local gdir = Vector3.new(gx - rp.X, 0, 25.3 - rp.Z)
        if gdir.Magnitude > 1 then
            gdir = gdir.Unit
            local perp = Vector3.new(-gdir.Z, 0, gdir.X)
            local dir = (gdir + perp * math.sin(weaveT * math.pi * 2 * 1.5) * 0.6).Unit
            pushRig(root, dir, 24, dt)
            root.CFrame = CFrame.lookAt(rp, Vector3.new(rp.X + gdir.X, rp.Y, rp.Z + gdir.Z))
            return
        end
    end

    local range = state.chaseRange or 0
    if range < 5 then range = 30 end
    if d > range or d < HAVE_BALL then
        if d < HAVE_BALL then stopMove() end
        return
    end
    local dir = Vector3.new(bp.X - rp.X, 0, bp.Z - rp.Z)
    if dir.Magnitude < 0.5 then stopMove(); return end
    pushRig(root, dir.Unit, math.clamp(d * 2.2, 14, 44), dt)
    root.CFrame = CFrame.lookAt(rp, Vector3.new(bp.X, rp.Y, bp.Z))
end

--// visuals
local visFolder, trailObj = nil, nil
local ringPart, linePart = nil, nil

local function ensureVis()
    if visFolder and visFolder.Parent then return visFolder end
    visFolder = Instance.new("Folder")
    visFolder.Name = "CizzleRS_Vis"
    visFolder.Parent = workspace
    return visFolder
end

local function makeVis()
    if ringPart and ringPart.Parent then return end
    local f = ensureVis()
    ringPart = Instance.new("Part")
    ringPart.Name = "ReachRing"
    ringPart.Shape = Enum.PartType.Cylinder
    ringPart.Size = Vector3.new(0.2, KICK_RANGE * 2, KICK_RANGE * 2)
    ringPart.Anchored = true
    ringPart.CanCollide = false
    ringPart.Material = Enum.Material.Neon
    ringPart.Color = TH.accent
    ringPart.Transparency = 0.8
    ringPart.Parent = f

    linePart = Instance.new("Part")
    linePart.Name = "AimLine"
    linePart.Anchored = true
    linePart.CanCollide = false
    linePart.Material = Enum.Material.Neon
    linePart.Color = TH.accent
    linePart.Transparency = 0.55
    linePart.Size = Vector3.new(0.15, 0.15, 1)
    linePart.Parent = f
end

local function clearVis()
    if ringPart then ringPart:Destroy(); ringPart = nil end
    if linePart then linePart:Destroy(); linePart = nil end
    if trailObj then trailObj:Destroy(); trailObj = nil end
end

local function visStep()
    local ball = getBall()
    if not ball then return end
    if state.reachRing or state.aimLine then makeVis() end
    if ringPart and state.reachRing then
        ringPart.CFrame = CFrame.new(ball.Position) * CFrame.Angles(0, 0, math.rad(90))
    elseif ringPart then
        ringPart.CFrame = CFrame.new(0, -500, 0)
    end
    if linePart then
        if state.aimLine then
            local goal = goalPoint(ball.Position)
            local mid = (ball.Position + goal) / 2
            local len = (goal - ball.Position).Magnitude
            linePart.Size = Vector3.new(0.15, 0.15, len)
            linePart.CFrame = CFrame.lookAt(mid, goal)
        else
            linePart.CFrame = CFrame.new(0, -500, 0)
        end
    end
    if state.ballTrail then
        if not trailObj or not trailObj.Parent or trailObj.Parent ~= ball then
            if trailObj then trailObj:Destroy() end
            local a0 = ball:FindFirstChild("CizzleA0") or Instance.new("Attachment")
            a0.Name = "CizzleA0"
            a0.Position = Vector3.new(0, 0.4, 0)
            a0.Parent = ball
            local a1 = ball:FindFirstChild("CizzleA1") or Instance.new("Attachment")
            a1.Name = "CizzleA1"
            a1.Position = Vector3.new(0, -0.4, 0)
            a1.Parent = ball
            trailObj = Instance.new("Trail")
            trailObj.Attachment0 = a0
            trailObj.Attachment1 = a1
            trailObj.Lifetime = 0.5
            trailObj.Color = ColorSequence.new(TH.accent)
            trailObj.Parent = ball
        end
    elseif trailObj then
        trailObj:Destroy()
        trailObj = nil
    end
end

--// economy
local upgAt = 0

local function tryUpgrade()
    local _, root = getRig()
    if not root then return false end
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
            local p = d.Parent
            if p and p:IsA("BasePart") and flat(p.Position, root.Position) < (state.upgRange or 20) then
                pcall(function()
                    d:InputHoldBegin()
                    task.delay(0.12, function() pcall(function() d:InputHoldEnd() end) end)
                end)
                return true
            end
        end
    end
    return false
end

local function claimCoins()
    local g = pg:FindFirstChild("GameUI")
    local fc = g and g:FindFirstChild("FreeCoins")
    if not fc then return say("no coin panel") end
    for _, d in ipairs(fc:GetDescendants()) do
        if d:IsA("TextButton") then
            local n = d.Name:lower()
            local t = d.Text:lower()
            if n:find("claim") or n:find("collect") or n:find("free")
                or t:find("claim") or t:find("free") or t:find("collect") then
                tapButton(d)
                return say("claim tapped")
            end
        end
    end
    say("no claim button")
end

local function econStep()
    if not state.autoUpgrade then return end
    if os.clock() - upgAt < 1.0 then return end
    if tryUpgrade() then
        upgAt = os.clock()
        say("upgrade")
    end
end

RunService:UnbindFromRenderStep("CizzleRS_bot")
RunService:BindToRenderStep("CizzleRS_bot", Enum.RenderPriority.Camera.Value + 1, function(dt)
    if state.autoGK then keeperStep(dt) end
    if state.aimbot or state.autoShoot then botStep() end
    if state.ballChase or state.autoTackle or state.autoSlide or state.autoReset or state.weave then defStep(dt) end
    if state.reachRing or state.aimLine or state.ballTrail then visStep() end
    if state.autoUpgrade then econStep() end
end)

gui.Destroying:Connect(function()
    pcall(function() RunService:UnbindFromRenderStep("CizzleRS_bot") end)
    stopMove()
    clearVis()
    if visFolder then visFolder:Destroy() end
end)

--// tabs
local tabs = {}

local function tab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(#name * 5 + 12, 16)
    b.BackgroundColor3 = TH.plate
    b.BackgroundTransparency = 1
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = TH.muted
    b.Text = name
    b.LayoutOrder = order
    b.ZIndex = 2
    b.Parent = strip
    add("muted", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
    tabs[name] = b
    return b
end

local function showPage(name)
    for pageName, list in pairs(groups) do
        local on = pageName == name
        for _, box in ipairs(list) do
            box.Visible = on
        end
    end
    for n, b in pairs(tabs) do
        local on = n == name
        b.TextColor3 = on and TH.ink or TH.muted
        b.BackgroundTransparency = on and 0 or 1
        b.BackgroundColor3 = on and TH.accent or TH.plate
    end
    content.CanvasPosition = Vector2.zero
end

--// build
local built = {}

local function build(name, fn)
    local ok, err = pcall(fn)
    if not ok then
        built[name] = tostring(err)
        warn("[CizzleRS] page '" .. name .. "' failed: " .. tostring(err))
    end
end

build("Attack", function()
    local a1 = grp("Attack", "Attack")
    tog(a1, "Aimbot", "aimbot", 2)
    tog(a1, "Post Check", "postCheck", 3)
    tog(a1, "Trigger Bot", "autoShoot", 4, function(on)
        if not on then botState = "off" end
    end)
    tog(a1, "Pass Assist", "passAssist", 5)
    local a2 = grp("Attack", "Shot")
    local shotBtn
    shotBtn = btn(a2, "Shot Type  ·  KICK", 2, function()
        SHOT = (SHOT == "KICK") and "POKE" or (SHOT == "POKE" and "LOB" or "KICK")
        shotBtn:FindFirstChildWhichIsA("TextLabel").Text = "Shot Type  ·  " .. SHOT
    end, nil)
    pair(a2, "Ball Reach", nil, "Through Ball", nil, 3)
    local a3 = grp("Attack", "Timing")
    sld(a3, "Shot Delay", "shotDelay", 0, 300, 2)
    sld(a3, "Charge Hold", "chargeHold", 0, 100, 3)
    sld(a3, "Reach Range", "reachRange", 5, 60, 4)
    btn(a3, "Flip Goal Side", 5, function()
        attackX = (attackX and attackX > 0) and -185.0 or 191.5
        say("goal  ·  x=" .. tostring(attackX))
    end, nil)
end)

build("Keeper", function()
    local k1 = grp("Keeper", "Keeper")
    tog(k1, "Auto GK", "autoGK", 2, function(on)
        if not on then stopMove() end
    end)
    tog(k1, "Auto Dive", "autoDive", 3)
    tog(k1, "Auto Smother", "autoSmother", 4)
    tog(k1, "Auto Positioning", "autoPos", 5)
    local k2 = grp("Keeper", "Reaction")
    sld(k2, "Dive Delay", "diveDelay", 0, 200, 2)
    sld(k2, "Line Depth", "lineDepth", 0, 40, 3)
    local k3 = grp("Keeper", "Limits")
    pair(k3, "Stay In Box", nil, "Rush Out", nil, 2)
    sld(k3, "Max Rush", "maxRush", 0, 60, 3)
    btn(k3, "Flip Goal Side", 4, function()
        defendX = (defendX and defendX > 0) and GOAL_E_X or GOAL_W_X
        say("defend  ·  x=" .. tostring(defendX))
    end, nil)
end)

build("Defend", function()
    local d1 = grp("Defend", "Defending")
    tog(d1, "Auto Tackle  ·  slide", "autoTackle", 2)
    tog(d1, "Auto Slide  ·  box safety", "autoSlide", 3)
    tog(d1, "Ball Chase", "ballChase", 4)
    tog(d1, "Weave  ·  while carrying", "weave", 5)
    local d2 = grp("Defend", "Tackle")
    sld(d2, "Tackle Delay", "tackleDelay", 0, 200, 2)
    sld(d2, "Chase Range", "chaseRange", 5, 80, 3)
    local d3 = grp("Defend", "Safety")
    pair(d3, "Box Only", nil, "Avoid Own Goal", nil, 2)
    tog(d3, "Back Off On Slide", "backOff", 3)
    tog(d3, "Auto Reset  ·  when floored", "autoReset", 4)
end)

build("Utility", function()
    local u1 = grp("Utility", "Utility")
    tog(u1, "Keybind Indicator", "keybinds", 2, function(on)
        kbHud.Visible = on
        refreshCount()
    end)
    tog(u1, "Anti AFK", "antiAfk", 3)
    local u2 = grp("Utility", "Visuals")
    tog(u2, "Ball Trail", "ballTrail", 2)
    tog(u2, "Reach Ring", "reachRing", 3)
    tog(u2, "Aim Indicator", "aimLine", 4)
    local u3 = grp("Utility", "Prediction")
    tog(u3, "Ball Path Prediction", "ballPath", 2)
    sld(u3, "Lead Time", "leadTime", 0, 100, 3)
    tog(u3, "Only When Running", "onlyRun", 4)
    local u4 = grp("Utility", "Economy")
    tog(u4, "Auto Upgrade", "autoUpgrade", 2)
    sld(u4, "Upgrade Range", "upgRange", 5, 60, 3)
    btn(u4, "Claim Free Coins", 4, claimCoins, nil)
end)

build("Main", function()
    local m1 = grp("Main", "Session")
    pair(m1, "Join Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, "Copy Discord", function()
        pcall(setclipboard, DISCORD)
        toast("Invite copied.")
    end, 2)
    pair(m1, "Copy Join Script", function()
        pcall(setclipboard, 'loadstring(game:HttpGet("' .. LOADER_URL .. '"))()')
        toast("Loader copied.")
    end, "Rejoin Server", rejoin, 3)
    pair(m1, "Disable Move", function() end, "Unload", function()
        if hub and hub.unload then pcall(hub.unload) end
        gui:Destroy()
    end, 4)
    setters.disableMove = nil

    keyRow(m1, 5)

    local m2 = grp("Main", "Watermark")
    tog(m2, "Enabled", "watermark", 2, function(v) wm.Visible = v end)
    tog(m2, "Custom Position", "wmCustom", 3)
    sld(m2, "Position X", "wmX", 0, 100, 4)
    sld(m2, "Position Y", "wmY", 0, 100, 5)

    local m3 = grp("Main", "Theme")
    local grid = Instance.new("Frame")
    grid.Size = UDim2.new(1, 0, 0, 38)
    grid.BackgroundTransparency = 1
    grid.LayoutOrder = 2
    grid.ZIndex = 1
    grid.Parent = m3
    local glay = Instance.new("UIGridLayout")
    glay.CellSize = UDim2.new(0.333, -3, 0, 17)
    glay.CellPadding = UDim2.new(0, 4, 0, 4)
    glay.SortOrder = Enum.SortOrder.LayoutOrder
    glay.Parent = grid
    for i, t in ipairs(THEMES) do
        local c = Instance.new("TextButton")
        c.BackgroundColor3 = TH.plate2
        c.AutoButtonColor = false
        c.Font = Enum.Font.GothamBold
        c.TextSize = 7
        c.TextColor3 = TH.muted
        c.Text = t.name
        c.LayoutOrder = i
        c.ZIndex = 1
        c.Parent = grid
        add("plate2", c)
        add("muted", c)
        Instance.new("UICorner", c).CornerRadius = UDim.new(0, 3)
        c.MouseButton1Click:Connect(function() applyTheme(i) end)
    end
end)

build("Settings", function()
    local s1 = grp("Settings", "Config")
    local nameBox = txt(s1, "Config Name", "cfgName", 2)

    local pickIdx = 0
    local pick = Instance.new("Frame")
    pick.Size = UDim2.new(1, 0, 0, 20)
    pick.BackgroundColor3 = TH.plate
    pick.BorderSizePixel = 0
    pick.LayoutOrder = 3
    pick.ZIndex = 1
    pick.Parent = s1
    add("plate", pick)
    Instance.new("UICorner", pick).CornerRadius = UDim.new(0, 4)
    local ps = Instance.new("UIStroke")
    ps.Color = TH.border
    ps.Transparency = 0.4
    ps.Parent = pick
    add("border", ps)

    local pl = Instance.new("TextLabel")
    pl.Size = UDim2.new(1, -26, 1, 0)
    pl.Position = UDim2.new(0, 7, 0, 0)
    pl.BackgroundTransparency = 1
    pl.Font = Enum.Font.Gotham
    pl.TextSize = 8
    pl.TextXAlignment = Enum.TextXAlignment.Left
    pl.TextColor3 = TH.muted
    pl.Text = "no config selected"
    pl.ZIndex = 2
    pl.Parent = pick
    add("muted", pl)

    local function currentName()
        local list = cfgList()
        if #list == 0 then return nil end
        pickIdx = ((pickIdx - 1) % #list) + 1
        return list[pickIdx]
    end

    local function refreshPick()
        local list = cfgList()
        if #list == 0 then
            pickIdx = 0
            pl.Text = "no config selected"
            return
        end
        pickIdx = math.clamp(pickIdx, 1, #list)
        pl.Text = list[pickIdx]
    end

    local cyc = Instance.new("TextButton")
    cyc.Size = UDim2.new(1, 0, 1, 0)
    cyc.BackgroundTransparency = 1
    cyc.Text = ""
    cyc.ZIndex = 2
    cyc.Parent = pick
    cyc.MouseButton1Click:Connect(function()
        local list = cfgList()
        if #list == 0 then return end
        pickIdx = pickIdx % #list + 1
        pl.Text = list[pickIdx]
        nameBox.Text = list[pickIdx]
    end)

    local plus = Instance.new("TextButton")
    plus.Size = UDim2.fromOffset(16, 16)
    plus.Position = UDim2.new(1, -20, 0.5, -8)
    plus.BackgroundColor3 = TH.plate2
    plus.AutoButtonColor = false
    plus.Font = Enum.Font.GothamBold
    plus.TextSize = 10
    plus.TextColor3 = TH.accent
    plus.Text = "+"
    plus.ZIndex = 3
    plus.Parent = pick
    add("plate2", plus)
    add("accent", plus)
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 3)
    plus.MouseButton1Click:Connect(function()
        local ok, n = saveCfg(nameBox.Text)
        refreshPick()
        if ok then
            say("config  ·  created " .. tostring(n))
        else
            fail("config  ·  " .. tostring(n))
        end
    end)

    pair(s1, "Load", function()
        local n = currentName()
        if not n then return fail("config  ·  none selected") end
        if loadCfg(n) then
            say("config  ·  loaded " .. n)
        else
            fail("config  ·  load failed")
        end
    end, "Save", function()
        local n = nameBox.Text
        if clean(n) == "" then return fail("config  ·  enter a name") end
        local ok, nn = saveCfg(n)
        refreshPick()
        if ok then
            say("config  ·  saved " .. tostring(nn))
        else
            fail("config  ·  save failed")
        end
    end, 4)

    pair(s1, "Create", function()
        if clean(nameBox.Text) == "" then return fail("config  ·  enter a name") end
        local ok, nn = saveCfg(nameBox.Text)
        refreshPick()
        if ok then say("config  ·  created " .. tostring(nn)) else fail("config  ·  create failed") end
    end, "Delete", function()
        local n = currentName()
        if not n then return fail("config  ·  none selected") end
        deleteCfg(n)
        refreshPick()
        say("config  ·  deleted " .. n)
    end, 5)

    refreshPick()

    local s2 = grp("Settings", "Credits")
    local cr = Instance.new("TextLabel")
    cr.Size = UDim2.new(1, 0, 0, 44)
    cr.BackgroundTransparency = 1
    cr.Font = Enum.Font.Gotham
    cr.TextSize = 7
    cr.TextWrapped = true
    cr.TextXAlignment = Enum.TextXAlignment.Left
    cr.TextYAlignment = Enum.TextYAlignment.Top
    cr.TextColor3 = TH.muted
    cr.Text = "OWNERS / DEVELOPERS\nCizzle\n\nHELPERS\nVenice"
    cr.LayoutOrder = 2
    cr.ZIndex = 1
    cr.Parent = s2
    add("muted", cr)
end)

tab("Attack", 1)
tab("Keeper", 2)
tab("Defend", 3)
tab("Utility", 4)
tab("Main", 5)
tab("Settings", 6)

for name, b in pairs(tabs) do
    b.MouseButton1Click:Connect(function() showPage(name) end)
end

showPage("Attack")
refreshCount()

--// behaviour: anti afk
plr.Idled:Connect(function()
    if not state.antiAfk then return end
    local vu = game:GetService("VirtualUser")
    vu:CaptureController()
    vu:ClickButton2(Vector2.new())
end)

--// behaviour: disable move while open
local savedSpeed = nil

RunService.Heartbeat:Connect(function()
    local char = plr.Character
    local hum = char and char:FindFirstChildWhichIsA("Humanoid")
    if not hum then return end
    if state.disableMove and card.Visible then
        if savedSpeed == nil then savedSpeed = hum.WalkSpeed end
        if hum.WalkSpeed ~= 0 then hum.WalkSpeed = 0 end
    elseif savedSpeed ~= nil then
        hum.WalkSpeed = savedSpeed
        savedSpeed = nil
    end
end)

--// keybind
UIS.InputBegan:Connect(function(input, busy)
    if capturing then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            capturing = false
            keybind = input.KeyCode
            if setters.keybind then setters.keybind(input.KeyCode.Name) end
        end
        return
    end
    if busy then return end
    if input.KeyCode == keybind then
        card.Visible = not card.Visible
    end
end)

local firstErr
for name, err in pairs(built) do
    firstErr = firstErr or (name .. ": " .. err)
end
if firstErr then
    fail(firstErr:sub(1, 70))
else
    say("ready  ·  " .. tostring(#toggleKeys) .. " rows")
end

closeBtn.MouseButton1Click:Connect(function()
    card.Visible = false
end)

UIS.InputChanged:Connect(function(input)
    if not draggingSld then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local t = draggingSld
    local rel = (input.Position.X - t.track.AbsolutePosition.X) / math.max(t.track.AbsoluteSize.X, 1)
    t.apply(t.from + math.clamp(rel, 0, 1) * (t.to - t.from))
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingSld = nil
    end
end)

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

pcall(function()
    if isfile(THEME_FILE) then
        local i = tonumber(readfile(THEME_FILE))
        if i and THEMES[i] then applyTheme(i, true) end
    end
end)

print("[CizzleHUB/rs] v" .. VERSION .. " loaded, place " .. tostring(game.PlaceId))
