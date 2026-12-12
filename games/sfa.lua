--// CizzleHUB · Snipe For Animals — v6.6
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = (hub and hub.version) or "6.6"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"
local TFILE   = "cizzle_sfa_theme.txt"

local SHEET = ""
local EXTRA = {
    autoShoot = "rbxassetid://96588279714066",
    theme     = "rbxassetid://79531779398920",
    autoAim   = "rbxassetid://123011433279664",
    autoFarm  = "rbxassetid://126797029466815",
}

--// tap points (viewport fractions) — nudge if a tap misses
local SELL_PT = Vector2.new(0.50, 0.50)
local CONT_PT = Vector2.new(0.50, 0.86)

local THEMES = {
    { name = "Gold",      card = Color3.fromRGB(9, 8, 7),     plate = Color3.fromRGB(17, 16, 13), plate2 = Color3.fromRGB(23, 21, 17), border = Color3.fromRGB(66, 54, 30),  gdark = Color3.fromRGB(196, 146, 44), accent = Color3.fromRGB(248, 222, 146), hi = Color3.fromRGB(255, 249, 224), text = Color3.fromRGB(242, 238, 228), muted = Color3.fromRGB(152, 145, 128), ink = Color3.fromRGB(18, 14, 5) },
    { name = "Gold+",     card = Color3.fromRGB(12, 10, 6),   plate = Color3.fromRGB(26, 21, 11), plate2 = Color3.fromRGB(38, 30, 13), border = Color3.fromRGB(120, 92, 32), gdark = Color3.fromRGB(255, 168, 24), accent = Color3.fromRGB(255, 226, 120), hi = Color3.fromRGB(255, 255, 245), text = Color3.fromRGB(255, 250, 236), muted = Color3.fromRGB(186, 168, 128), ink = Color3.fromRGB(20, 12, 0) },
    { name = "Void",      card = Color3.fromRGB(6, 5, 10),    plate = Color3.fromRGB(14, 12, 22), plate2 = Color3.fromRGB(21, 18, 33), border = Color3.fromRGB(52, 40, 86),  gdark = Color3.fromRGB(88, 62, 168),  accent = Color3.fromRGB(182, 158, 255), hi = Color3.fromRGB(240, 232, 255), text = Color3.fromRGB(232, 228, 244), muted = Color3.fromRGB(134, 126, 160), ink = Color3.fromRGB(10, 7, 20) },
    { name = "Mint",      card = Color3.fromRGB(5, 10, 8),    plate = Color3.fromRGB(12, 22, 18), plate2 = Color3.fromRGB(18, 32, 26), border = Color3.fromRGB(34, 78, 60),  gdark = Color3.fromRGB(38, 158, 110), accent = Color3.fromRGB(146, 242, 198), hi = Color3.fromRGB(228, 255, 244), text = Color3.fromRGB(226, 242, 234), muted = Color3.fromRGB(126, 158, 142), ink = Color3.fromRGB(4, 20, 14) },
    { name = "Bloodrave", card = Color3.fromRGB(11, 5, 6),    plate = Color3.fromRGB(23, 10, 12), plate2 = Color3.fromRGB(34, 14, 17), border = Color3.fromRGB(96, 28, 36),  gdark = Color3.fromRGB(196, 28, 46),  accent = Color3.fromRGB(255, 92, 108), hi = Color3.fromRGB(255, 214, 218), text = Color3.fromRGB(246, 230, 232), muted = Color3.fromRGB(162, 126, 130), ink = Color3.fromRGB(20, 4, 6) },
    { name = "Hacker",    card = Color3.fromRGB(4, 9, 6),     plate = Color3.fromRGB(10, 20, 13), plate2 = Color3.fromRGB(15, 30, 19), border = Color3.fromRGB(26, 74, 44),  gdark = Color3.fromRGB(36, 200, 104), accent = Color3.fromRGB(96, 255, 148), hi = Color3.fromRGB(220, 255, 232), text = Color3.fromRGB(220, 244, 228), muted = Color3.fromRGB(112, 154, 126), ink = Color3.fromRGB(2, 18, 10) },
}

local RARITY = {
    chick = {"Common","Farm"}, bunny = {"Common","Farm"}, pig = {"Common","Farm"},
    mushroomman = {"Common","Forest"}, fox = {"Common","Forest"}, meerkat = {"Common","Savanna"},
    sheep = {"Uncommon","Farm"}, horse = {"Uncommon","Farm"}, cow = {"Uncommon","Farm"},
    owl = {"Uncommon","Forest"}, deer = {"Uncommon","Forest"}, boar = {"Uncommon","Forest"},
    zebra = {"Uncommon","Savanna"}, hyena = {"Uncommon","Savanna"}, rhino = {"Uncommon","Savanna"},
    monkey = {"Uncommon","Jungle"}, sloth = {"Uncommon","Jungle"}, tapir = {"Uncommon","Jungle"},
    fennec = {"Uncommon","Desert"}, vulture = {"Uncommon","Desert"}, walrus = {"Uncommon","Snow"},
    scarecrow = {"Rare","Farm"}, bull = {"Rare","Farm"},
    bear = {"Rare","Forest"}, moose = {"Rare","Forest"},
    rhinoguard = {"Rare","Savanna"}, giraffe = {"Rare","Savanna"},
    tikiman = {"Rare","Jungle"}, jaguar = {"Rare","Jungle"},
    mummy = {"Rare","Desert"}, cobra = {"Rare","Desert"},
    snowman = {"Rare","Snow"}, polarbear = {"Rare","Snow"},
    troll = {"Rare","Swamp"}, anaconda = {"Rare","Swamp"}, dolphin = {"Rare","Ocean"},
    foreststag = {"Epic","Forest"}, lion = {"Epic","Savanna"}, elephant = {"Epic","Savanna"},
    gorilla = {"Epic","Jungle"}, peacockemperor = {"Epic","Jungle"},
    mummycroc = {"Epic","Desert"}, sandworm = {"Epic","Desert"},
    mammoth = {"Epic","Snow"}, sabertooth = {"Epic","Snow"},
    crocodile = {"Epic","Swamp"}, plaguedoctor = {"Epic","Swamp"},
    orca = {"Epic","Ocean"}, whale = {"Epic","Ocean"},
    pufferfish = {"Epic","DeepSea"}, anglerfish = {"Epic","DeepSea"}, raptor = {"Epic","Dino"},
    featherserpent = {"Legendary","Jungle"}, scorpionking = {"Legendary","Desert"}, anubis = {"Legendary","Desert"},
    wendigo = {"Legendary","Snow"}, glacierbear = {"Legendary","Snow"},
    witch = {"Legendary","Swamp"}, swampthing = {"Legendary","Swamp"},
    coralwhale = {"Legendary","Ocean"}, seaserpent = {"Legendary","Ocean"},
    shark = {"Legendary","DeepSea"}, narwhal = {"Legendary","DeepSea"},
    triceratops = {"Legendary","Dino"}, stegosaurus = {"Legendary","Dino"},
    jackinthebox = {"Legendary","Circus"}, circusseal = {"Legendary","Circus"},
    skeletonhorse = {"Legendary","Spooky"},
    yeti = {"Mythic","Snow"}, basilisk = {"Mythic","Swamp"}, bonecentipede = {"Mythic","Swamp"},
    starjelly = {"Mythic","Ocean"}, ghostpirate = {"Mythic","Ocean"},
    seaking = {"Mythic","DeepSea"}, voidangler = {"Mythic","DeepSea"},
    stegofortress = {"Mythic","Dino"}, bonechief = {"Mythic","Dino"},
    boxerkangaroo = {"Mythic","Circus"}, jestermonkey = {"Mythic","Circus"},
    werewolf = {"Mythic","Spooky"}, skeletonking = {"Mythic","Spooky"},
    lavabull = {"Mythic","Volcano"}, volcanoturtle = {"Mythic","Volcano"}, mountainram = {"Mythic","Sakura"},
    worldserpent = {"Secret","Ocean"}, kraken = {"Secret","DeepSea"}, leviathan = {"Secret","DeepSea"},
    pterodactyl = {"Secret","Dino"}, trex = {"Secret","Dino"},
    strongmangorilla = {"Secret","Circus"}, clownlion = {"Secret","Circus"},
    headlesshorseman = {"Secret","Spooky"}, spiderqueen = {"Secret","Spooky"},
    lavatitan = {"Secret","Volcano"}, firedemon = {"Secret","Volcano"},
    papertiger = {"Secret","Sakura"}, samurai = {"Secret","Sakura"},
    drillmole = {"Secret","RobotCity"}, ufocow = {"Secret","RobotCity"}, warboar = {"Secret","Kingdom"},
    brachiosaurus = {"Ancient","Dino"}, puppetmaster = {"Ancient","Circus"}, balloonhydra = {"Ancient","Circus"},
    bonedragon = {"Ancient","Spooky"}, demonbull = {"Ancient","Volcano"}, hellhound = {"Ancient","Volcano"},
    luckycat = {"Ancient","Sakura"}, hoarddragon = {"Ancient","Sakura"},
    sawmantis = {"Ancient","RobotCity"}, rocketrhino = {"Ancient","RobotCity"},
    fenrir = {"Ancient","Kingdom"}, unicorn = {"Ancient","Kingdom"},
    centaur = {"Ancient","Myth"}, griffin = {"Ancient","Myth"}, floatbeast = {"Ancient","AlienPlanet"},
    vampire = {"Divine","Spooky"}, nightmare = {"Divine","Spooky"},
    magmadragon = {"Divine","Volcano"}, demonking = {"Divine","Volcano"},
    kirin = {"Divine","Sakura"}, kitsune = {"Divine","Sakura"},
    mechagorilla = {"Divine","RobotCity"}, mecharex = {"Divine","RobotCity"},
    wyvern = {"Divine","Kingdom"}, dragon = {"Divine","Kingdom"},
    minotaur = {"Divine","Myth"}, cerberus = {"Divine","Myth"},
    alienhound = {"Divine","AlienPlanet"}, hammerraptor = {"Divine","AlienPlanet"},
    clouddragon = {"Ethereal","Sakura"}, clockworkowl = {"Ethereal","RobotCity"}, lasershark = {"Ethereal","RobotCity"},
    chickemperor = {"Ethereal","Kingdom"}, dragonknight = {"Ethereal","Kingdom"},
    hydra = {"Ethereal","Myth"}, pegasus = {"Ethereal","Myth"},
    sixarmape = {"Ethereal","AlienPlanet"}, nebulaeay = {"Ethereal","AlienPlanet"},
    shadowdragon = {"Cosmic","Kingdom"}, threeheadeddragon = {"Cosmic","Myth"}, thunderdragon = {"Cosmic","Myth"},
    acidrex = {"Cosmic","AlienPlanet"}, plasmadragon = {"Cosmic","AlienPlanet"},
    antennaelk = {"Eternal","AlienPlanet"},
}

local RANK = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6, Secret = 7, Ancient = 8, Divine = 9, Ethereal = 10, Cosmic = 11, Eternal = 12 }
local RCOL = {
    Common = Color3.fromRGB(150, 143, 126), Uncommon = Color3.fromRGB(126, 206, 140),
    Rare = Color3.fromRGB(112, 170, 255),   Epic = Color3.fromRGB(196, 138, 255),
    Legendary = Color3.fromRGB(255, 170, 72), Mythic = Color3.fromRGB(255, 96, 96),
    Secret = Color3.fromRGB(255, 120, 210), Ancient = Color3.fromRGB(120, 226, 226),
    Divine = Color3.fromRGB(255, 226, 130), Ethereal = Color3.fromRGB(232, 232, 255),
    Cosmic = Color3.fromRGB(170, 140, 255), Eternal = Color3.fromRGB(255, 255, 255),
}
local ZONE_ORDER = { "Farm","Forest","Savanna","Jungle","Desert","Snow","Swamp","Ocean","DeepSea","Dino","Circus","Spooky","Volcano","Sakura","RobotCity","Kingdom","Myth","AlienPlanet" }

local function norm(s) return (s:lower():gsub("%s+", "")) end
local function pretty(n) return (n:gsub("^%l", string.upper)) end

local TH = THEMES[1]

if pg:FindFirstChild("CizzleSFA") then pg.CizzleSFA:Destroy() end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local reg = { card = {}, plate = {}, plate2 = {}, border = {}, accentStroke = {}, accentText = {}, accentBg = {}, text = {}, muted = {}, ink = {}, grads = {} }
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

local function applyTheme()
    for _, i in ipairs(reg.card) do i.BackgroundColor3 = TH.card end
    for _, i in ipairs(reg.plate) do i.BackgroundColor3 = TH.plate end
    for _, i in ipairs(reg.plate2) do i.BackgroundColor3 = TH.plate2 end
    for _, i in ipairs(reg.border) do i.Color = TH.border end
    for _, i in ipairs(reg.accentStroke) do i.Color = TH.accent end
    for _, i in ipairs(reg.accentText) do i.TextColor3 = TH.accent end
    for _, i in ipairs(reg.accentBg) do i.BackgroundColor3 = TH.accent end
    for _, i in ipairs(reg.text) do i.TextColor3 = TH.text end
    for _, i in ipairs(reg.muted) do i.TextColor3 = TH.muted end
    for _, i in ipairs(reg.ink) do i.TextColor3 = TH.ink end
    for _, g in ipairs(reg.grads) do
        g.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, TH.gdark),
            ColorSequenceKeypoint.new(0.40, TH.accent),
            ColorSequenceKeypoint.new(0.50, TH.hi),
            ColorSequenceKeypoint.new(0.60, TH.accent),
            ColorSequenceKeypoint.new(1.00, TH.gdark),
        })
    end
end

local state = {
    autoAim = false, autoShoot = false, autoFarm = false, autoSell = false,
    autoEquip = true, autoUpgradeDummy = false, autoUpgradeGuns = false,
    prediction = false, autoWalk = true, antiAfk = false, respawnGuard = false,
    wallCheck = true, visibleOnly = true, reload = true, infiniteAmmo = false,
    fovLimit = true, fov = 260, smooth = 55, aimPart = "Head",
    species = {}, zoneOpen = {}, target = nil, kills = 0, screenAt = 0, fireRate = "Normal",
}
for k in pairs(RARITY) do state.species[k] = true end
for _, z in ipairs(ZONE_ORDER) do state.zoneOpen[z] = true end

--// shell
local host = (gethui and gethui()) or pg
local gui = Instance.new("ScreenGui")
gui.Name = "CizzleSFA"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 2000000
gui.Parent = host

local card = Instance.new("Frame")
card.Name = "Card"
card.Size = UDim2.fromOffset(322, 442)
card.Position = UDim2.new(0.5, -161, 0.5, -221)
card.BackgroundColor3 = TH.card
card.BorderSizePixel = 0
card.ClipsDescendants = true
card.Parent = gui
add("card", card)
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
local cstroke = Instance.new("UIStroke")
cstroke.Color = TH.border
cstroke.Thickness = 1
cstroke.Parent = card
add("border", cstroke)

local head = Instance.new("Frame")
head.Size = UDim2.new(1, 0, 0, 44)
head.BackgroundTransparency = 1
head.Parent = card

local mark = Instance.new("ImageLabel")
mark.Size = UDim2.fromOffset(28, 28)
mark.Position = UDim2.new(0, 12, 0, 8)
mark.BackgroundTransparency = 1
mark.Image = LOGO
mark.ScaleType = Enum.ScaleType.Fit
mark.ImageTransparency = 0
mark.ZIndex = 2
mark.Parent = head

local markFallback = Instance.new("TextLabel")
markFallback.Size = UDim2.fromOffset(28, 28)
markFallback.Position = UDim2.new(0, 12, 0, 8)
markFallback.BackgroundTransparency = 1
markFallback.Font = Enum.Font.Garamond
markFallback.TextSize = 20
markFallback.Text = "C"
markFallback.TextColor3 = TH.accent
markFallback.ZIndex = 1
markFallback.Parent = head
add("accentText", markFallback)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -140, 0, 20)
title.Position = UDim2.new(0, 48, 0, 8)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Garamond
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "CIZZLEHUB"
title.TextColor3 = TH.text
title.Parent = head
add("text", title)

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -140, 0, 14)
sub.Position = UDim2.new(0, 48, 0, 24)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextSize = 9
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.Text = "SNIPE FOR ANIMALS"
sub.TextColor3 = TH.muted
sub.Parent = head
add("muted", sub)

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.fromOffset(26, 26)
hideBtn.Position = UDim2.new(1, -64, 0, 9)
hideBtn.BackgroundColor3 = TH.plate
hideBtn.TextColor3 = TH.accent
hideBtn.Font = Enum.Font.GothamBold
hideBtn.TextSize = 14
hideBtn.AutoButtonColor = false
hideBtn.Text = "–"
hideBtn.Parent = head
add("plate", hideBtn)
Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 7)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(26, 26)
closeBtn.Position = UDim2.new(1, -34, 0, 9)
closeBtn.BackgroundColor3 = TH.plate
closeBtn.TextColor3 = TH.accent
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.AutoButtonColor = false
closeBtn.Text = "×"
closeBtn.Parent = head
add("plate", closeBtn)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)

local rule = Instance.new("Frame")
rule.Size = UDim2.new(1, 0, 0, 1)
rule.BackgroundColor3 = TH.border
rule.BorderSizePixel = 0
rule.BackgroundTransparency = 0.35
rule.Position = UDim2.new(0, 0, 0, 44)
rule.Parent = card
add("border", rule)

--// reopen bubble
local bubble = Instance.new("ImageButton")
bubble.Size = UDim2.fromOffset(42, 42)
bubble.Position = UDim2.new(0, 16, 0.5, -21)
bubble.BackgroundColor3 = TH.plate
bubble.BorderSizePixel = 0
bubble.AutoButtonColor = false
bubble.Image = LOGO
bubble.ScaleType = Enum.ScaleType.Fit
bubble.ImageTransparency = 0
bubble.Visible = false
bubble.ZIndex = 5
bubble.Parent = gui
add("plate", bubble)
Instance.new("UICorner", bubble).CornerRadius = UDim.new(0, 12)
local bstroke = Instance.new("UIStroke")
bstroke.Color = TH.border
bstroke.Parent = bubble
add("border", bstroke)

local bubbleFallback = Instance.new("TextLabel")
bubbleFallback.Size = UDim2.fromScale(1, 1)
bubbleFallback.BackgroundTransparency = 1
bubbleFallback.Font = Enum.Font.Garamond
bubbleFallback.TextSize = 26
bubbleFallback.Text = "C"
bubbleFallback.TextColor3 = TH.accent
bubbleFallback.ZIndex = 4
bubbleFallback.Visible = false
bubbleFallback.Parent = bubble
add("accentText", bubbleFallback)

local function restoreLogo()
    mark.Image = LOGO
    mark.ImageTransparency = 0
    bubble.Image = LOGO
    bubble.ImageTransparency = 0
end

--// fov circle
local fovRing = Instance.new("Frame")
fovRing.AnchorPoint = Vector2.new(0.5, 0.5)
fovRing.Position = UDim2.new(0.5, 0, 0.5, 0)
fovRing.Size = UDim2.fromOffset(state.fov * 2, state.fov * 2)
fovRing.BackgroundTransparency = 1
fovRing.BorderSizePixel = 0
fovRing.ZIndex = 1
fovRing.Visible = false
fovRing.Parent = gui
Instance.new("UICorner", fovRing).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = TH.accent
fovStroke.Thickness = 1
fovStroke.Transparency = 0.45
fovStroke.Parent = fovRing
add("accentStroke", fovStroke)

local function paintFov()
    fovRing.Size = UDim2.fromOffset(state.fov * 2, state.fov * 2)
    fovRing.Visible = state.fovLimit and (state.autoAim or state.autoShoot)
end

--// hud
local hud = Instance.new("Frame")
hud.Size = UDim2.fromOffset(150, 44)
hud.Position = UDim2.new(0, 14, 0, 14)
hud.BackgroundColor3 = TH.card
hud.BackgroundTransparency = 0.15
hud.BorderSizePixel = 0
hud.Visible = false
hud.ZIndex = 3
hud.Parent = gui
add("card", hud)
Instance.new("UICorner", hud).CornerRadius = UDim.new(0, 9)
local hstroke = Instance.new("UIStroke")
hstroke.Color = TH.border
hstroke.Parent = hud
add("border", hstroke)

local hudTarget = Instance.new("TextLabel")
hudTarget.Size = UDim2.new(1, -12, 0, 14)
hudTarget.Position = UDim2.new(0, 6, 0, 5)
hudTarget.BackgroundTransparency = 1
hudTarget.Font = Enum.Font.GothamMedium
hudTarget.TextSize = 9
hudTarget.TextXAlignment = Enum.TextXAlignment.Left
hudTarget.TextTruncate = Enum.TextTruncate.AtEnd
hudTarget.Text = "target: —"
hudTarget.TextColor3 = TH.text
hudTarget.Parent = hud
add("text", hudTarget)

local hudKills = Instance.new("TextLabel")
hudKills.Size = UDim2.new(1, -12, 0, 12)
hudKills.Position = UDim2.new(0, 6, 0, 21)
hudKills.BackgroundTransparency = 1
hudKills.Font = Enum.Font.Code
hudKills.TextSize = 8
hudKills.TextXAlignment = Enum.TextXAlignment.Left
hudKills.Text = "kills: 0"
hudKills.TextColor3 = TH.muted
hudKills.Parent = hud
add("muted", hudKills)

--// tabs
local tabs, pages = {}, {}
local activePage = "Aim"
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -24, 0, 30)
tabBar.Position = UDim2.new(0, 12, 0, 52)
tabBar.BackgroundTransparency = 1
tabBar.Parent = card
local tl = Instance.new("UIListLayout")
tl.FillDirection = Enum.FillDirection.Horizontal
tl.Padding = UDim.new(0, 6)
tl.Parent = tabBar

local body = Instance.new("Frame")
body.Size = UDim2.new(1, -24, 1, -154)
body.Position = UDim2.new(0, 12, 0, 88)
body.BackgroundTransparency = 1
body.Parent = card

local function paintTabs(active)
    for name, t in pairs(tabs) do
        local on = name == active
        tween(t.btn, { BackgroundColor3 = on and TH.plate2 or TH.plate }, 0.14)
        tween(t.stroke, { Transparency = on and 0 or 0.55 }, 0.14)
        tween(t.label, { TextColor3 = on and TH.accent or TH.muted }, 0.14)
    end
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    activePage = name
    paintTabs(name)
end

local function tab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1 / 4, -5, 1, 0)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.Parent = tabBar
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.55
    s.Parent = b
    add("border", s)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.fromScale(1, 1)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 10
    l.Text = name:upper()
    l.TextColor3 = TH.muted
    l.Parent = b
    add("muted", l)

    tabs[name] = { btn = b, stroke = s, label = l }

    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.fromScale(1, 1)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = TH.border
    p.CanvasSize = UDim2.new()
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.Visible = false
    p.Parent = body
    local pl = Instance.new("UIListLayout")
    pl.Padding = UDim.new(0, 6)
    pl.Parent = p
    pages[name] = p

    b.MouseButton1Click:Connect(function() showPage(name) end)
    return p
end

--// rows
local function rowFrame(parent, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, -6, 0, 30)
    r.BackgroundColor3 = TH.plate
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = parent
    add("plate", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 8)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 7)
    p.PaddingRight = UDim.new(0, 7)
    p.Parent = r
    return r
end

local function rowLabel(r, text, iconKey)
    local lead = 0
    if iconKey and EXTRA[iconKey] and EXTRA[iconKey] ~= "" then
        local im = Instance.new("ImageLabel")
        im.Size = UDim2.fromOffset(16, 16)
        im.Position = UDim2.new(0, 0, 0.5, -8)
        im.BackgroundTransparency = 1
        im.Image = EXTRA[iconKey]
        im.ScaleType = Enum.ScaleType.Fit
        im.Parent = r
        lead = 20
    elseif iconKey and SHEET ~= "" then
        local im = Instance.new("ImageLabel")
        im.Size = UDim2.fromOffset(16, 16)
        im.Position = UDim2.new(0, 0, 0.5, -8)
        im.BackgroundTransparency = 1
        im.Image = SHEET
        im.ScaleType = Enum.ScaleType.Crop
        im.ImageRectSize = Vector2.new(204, 205)
        im.Parent = r
        lead = 20
    else
        local chip = Instance.new("TextLabel")
        chip.Size = UDim2.fromOffset(14, 14)
        chip.Position = UDim2.new(0, 0, 0.5, -7)
        chip.BackgroundColor3 = TH.plate2
        chip.Font = Enum.Font.GothamBold
        chip.TextSize = 8
        chip.Text = (text:sub(1, 1)):upper()
        chip.TextColor3 = TH.accent
        chip.Parent = r
        add("plate2", chip)
        add("accentText", chip)
        Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 4)
        lead = 20
    end

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -92 - lead, 1, 0)
    l.Position = UDim2.new(0, lead, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Text = text
    l.TextColor3 = TH.text
    l.Parent = r
    add("text", l)
    return l
end

local function toggleRow(parent, text, key, order, iconKey)
    local r = rowFrame(parent, order)
    rowLabel(r, text, iconKey)

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.fromOffset(38, 20)
    sw.Position = UDim2.new(1, -38, 0.5, -10)
    sw.BackgroundColor3 = TH.plate2
    sw.AutoButtonColor = false
    sw.Text = ""
    sw.Parent = r
    add("plate2", sw)
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.4
    s.Parent = sw
    add("border", s)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.Position = UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = TH.muted
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function paint(animate)
        local on = state[key]
        local target = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        if animate then
            tween(knob, { Position = target }, 0.14)
            tween(sw, { BackgroundColor3 = on and TH.accent or TH.plate2 }, 0.14)
        else
            knob.Position = target
            sw.BackgroundColor3 = on and TH.accent or TH.plate2
        end
        if key == "fovLimit" then paintFov() end
        if key == "autoAim" or key == "autoShoot" then
            paintFov()
            hud.Visible = state.autoAim or state.autoShoot or state.autoFarm
        end
    end

    sw.MouseButton1Click:Connect(function()
        state[key] = not state[key]
        paint(true)
        print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(state[key]))
    end)

    paint(false)
    return r, paint
end

local function actionRow(parent, text, fn, order, iconKey)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -6, 0, 30)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.Parent = parent
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.fromScale(1, 1)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 11
    l.Text = text
    l.TextColor3 = TH.accent
    l.Parent = b
    add("accentText", l)

    b.MouseButton1Click:Connect(fn)
    return b
end

local function sliderRow(parent, text, key, min, max, order, onChange)
    local r = rowFrame(parent, order)
    r.Size = UDim2.new(1, -6, 0, 42)
    local l = rowLabel(r, text, nil)
    l.Size = UDim2.new(1, -40, 0, 14)
    l.Position = UDim2.new(0, 20, 0, 4)

    local val = Instance.new("TextLabel")
    val.Size = UDim2.fromOffset(44, 14)
    val.Position = UDim2.new(1, -44, 0, 4)
    val.BackgroundTransparency = 1
    val.Font = Enum.Font.Code
    val.TextSize = 9
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Text = tostring(state[key])
    val.TextColor3 = TH.accent
    val.Parent = r
    add("accentText", val)

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -20, 0, 6)
    track.Position = UDim2.new(0, 20, 0, 26)
    track.BackgroundColor3 = TH.plate2
    track.AutoButtonColor = false
    track.Text = ""
    track.Parent = r
    add("plate2", track)
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale((state[key] - min) / (max - min), 1)
    fill.BackgroundColor3 = TH.accent
    fill.BorderSizePixel = 0
    fill.Parent = track
    add("accentBg", fill)
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local grabbing = false

    local function setFrom(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor(min + rel * (max - min) + 0.5)
        state[key] = v
        fill.Size = UDim2.fromScale(rel, 1)
        val.Text = tostring(v)
        if onChange then onChange(v) end
    end

    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            grabbing = true
            setFrom(i.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not grabbing then return end
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
            setFrom(i.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            grabbing = false
        end
    end)

    return r
end

local function section(parent, text, order)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -6, 0, 16)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.Text = text:upper()
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.muted
    l.LayoutOrder = order
    l.Parent = parent
    add("muted", l)
    return l
end

local function note(parent, text, order)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -6, 0, 12)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Code
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Text = text
    l.TextColor3 = TH.muted
    l.LayoutOrder = order
    l.Parent = parent
    add("muted", l)
    return l
end

local function toast(msg)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -24, 0, 24)
    t.Position = UDim2.new(0, 12, 1, -34)
    t.BackgroundColor3 = TH.plate2
    t.BackgroundTransparency = 0.1
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 10
    t.TextColor3 = TH.accent
    t.Text = msg
    t.ZIndex = 10
    t.Parent = card
    add("plate2", t)
    add("accentText", t)
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 7)
    task.delay(1.6, function()
        pcall(function() tween(t, { BackgroundTransparency = 1, TextTransparency = 1 }, 0.3) end)
        task.wait(0.35)
        pcall(function() t:Destroy() end)
    end)
end

--// world
local function herdView() return workspace:FindFirstChild("HerdView") end

local function isAnimal(m)
    if not m:IsA("Model") then return false end
    if m:GetAttribute("HerdId") or m:GetAttribute("Rig") then return true end
    return m:FindFirstChild("Hitbox") ~= nil and m:FindFirstChild("Root") ~= nil
end

local function rootOf(m)
    return m:FindFirstChild("Root") or m:FindFirstChild("Head") or m.PrimaryPart
end

local function aimPart(m)
    if state.aimPart == "Random" then
        local opts = {}
        for _, n in ipairs({ "Head", "Body", "Hitbox", "Root" }) do
            local p = m:FindFirstChild(n)
            if p and p:IsA("BasePart") then table.insert(opts, p) end
        end
        if #opts > 0 then return opts[math.random(1, #opts)] end
        return rootOf(m)
    end
    local p = m:FindFirstChild(state.aimPart)
    if p and p:IsA("BasePart") then return p end
    return rootOf(m)
end

local function heldTool()
    local c = plr.Character
    if not c then return nil end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") then return t end
    end
    return nil
end

local function isGun(t)
    local n = t.Name:lower()
    return n:find("gun") or n:find("rifle") or n:find("shotgun") or n:find("sniper")
        or n:find("pistol") or n:find("smg") or n:find("glock")
end

local function cam() return workspace.CurrentCamera end

local function onScreen(pos)
    local c = cam()
    if not c then return false, 0 end
    local sp, vis = c:WorldToViewportPoint(pos)
    if not vis or sp.Z < 0 then return false, 0 end
    local v = c.ViewportSize
    if sp.X < 0 or sp.Y < 0 or sp.X > v.X or sp.Y > v.Y then return false, 0 end
    local d = (Vector2.new(sp.X, sp.Y) - Vector2.new(v.X / 2, v.Y / 2)).Magnitude
    if state.fovLimit and d > state.fov then return false, d end
    return true, d
end

local function visible(pos)
    if not state.wallCheck then return true end
    local c = cam()
    local ch = plr.Character
    if not c or not ch then return true end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = { ch, herdView() }
    local r = workspace:Raycast(c.CFrame.Position, pos - c.CFrame.Position, rp)
    return r == nil
end

local function pickTarget()
    local hv = herdView()
    if not hv then return nil end
    local best, bestD = nil, math.huge
    local fallback, fallbackD = nil, math.huge
    for _, m in ipairs(hv:GetChildren()) do
        if isAnimal(m) then
            local r = rootOf(m)
            if r and state.species[norm(m.Name)] ~= false then
                local ok, d = onScreen(r.Position)
                if ok and d < fallbackD then fallback, fallbackD = m, d end
                if ok and d < bestD and visible(r.Position) then best, bestD = m, d end
            end
        end
    end
    if best then return best end
    if state.visibleOnly then return fallback end
    return fallback
end

local function alive(m)
    if not m or not m.Parent then return false end
    return true
end

--// fire
local function fireButton()
    for _, d in ipairs(pg:GetDescendants()) do
        if (d:IsA("GuiButton") or d:IsA("TextBox"))
            and d.Visible and d.AbsoluteSize.X > 16 and d.AbsoluteSize.Y > 16
            and not d:IsDescendantOf(gui) then
            local n = d.Name:lower()
            if n:find("fire") then return d end
        end
    end
    return nil
end

local function tapAt(pos)
    if not VIM then return false end
    local ok = pcall(function()
        local id = math.random(1, 99999)
        VIM:SendTouchEvent(id, Enum.UserInputState.Begin, pos.X, pos.Y, game)
        task.wait(0.03)
        VIM:SendTouchEvent(id, Enum.UserInputState.Change, pos.X, pos.Y, game)
        task.wait(0.04)
        VIM:SendTouchEvent(id, Enum.UserInputState.End, pos.X, pos.Y, game)
    end)
    pcall(function()
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
        task.wait(0.05)
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
    end)
    return ok
end

local function pressFire()
    local b = fireButton()
    if b then return tapAt(b.AbsolutePosition + b.AbsoluteSize / 2) end
    local t = heldTool()
    if t then
        pcall(function() t:Activate() end)
        return true
    end
    return false
end

--// sell
local function sellGui()
    for _, g in ipairs(pg:GetChildren()) do
        if g:IsA("ScreenGui") and g.Enabled then
            local n = g.Name:lower()
            if n:find("limitedsell") then return g end
        end
    end
    return nil
end

local function sellButton(g)
    for _, d in ipairs(g:GetDescendants()) do
        if (d:IsA("GuiButton") or d:IsA("TextBox")) and d.Visible and d.AbsoluteSize.X > 10 then
            return d
        end
    end
    return nil
end

local function vp()
    local c = cam()
    return c and c.ViewportSize or Vector2.new(1280, 720)
end

local sellDbg
local clickLog = "idle"

local function pointOf(btn)
    if btn then return btn.AbsolutePosition + btn.AbsoluteSize / 2 end
    local v = vp()
    return Vector2.new(v.X * SELL_PT.X, v.Y * SELL_PT.Y)
end

local function continuePoint()
    local v = vp()
    return Vector2.new(v.X * CONT_PT.X, v.Y * CONT_PT.Y)
end

--// pages
local pAim = tab("Aim", 1)
local pShoot = tab("Shoot", 2)
local pAuto = tab("Auto", 3)
local pCfg = tab("Config", 4)

--// AIM
section(pAim, "Targeting", 1)
toggleRow(pAim, "Auto Aim", "autoAim", 2, "autoAim")
toggleRow(pAim, "Prediction", "prediction", 3)
toggleRow(pAim, "Wall Check", "wallCheck", 4)
toggleRow(pAim, "Visible Only", "visibleOnly", 5)

section(pAim, "Camera", 6)
sliderRow(pAim, "Smoothing", "smooth", 0, 100, 7)
sliderRow(pAim, "FOV limit", "fov", 40, 600, 8, function() paintFov() end)
toggleRow(pAim, "Draw FOV circle", "fovLimit", 9)

local partBtn
local PARTS = { "Head", "Body", "Hitbox", "Random" }
partBtn = actionRow(pAim, "Aim part: " .. state.aimPart, function()
    local i = 1
    for n, v in ipairs(PARTS) do if v == state.aimPart then i = n end end
    state.aimPart = PARTS[i % #PARTS + 1]
    partBtn.TextLabel.Text = "Aim part: " .. state.aimPart
end, 10)

section(pAim, "Target list", 11)
local bulk = Instance.new("Frame")
bulk.Size = UDim2.new(1, -6, 0, 24)
bulk.BackgroundTransparency = 1
bulk.LayoutOrder = 12
bulk.Parent = pAim
local bl = Instance.new("UIListLayout")
bl.FillDirection = Enum.FillDirection.Horizontal
bl.Padding = UDim.new(0, 6)
bl.Parent = bulk

local speciesBtns = {}
local function repaintSpecies()
    for k, b in pairs(speciesBtns) do
        b.BackgroundColor3 = (state.species[k] ~= false) and TH.accent or TH.plate2
    end
end

local function bulkBtn(text, val, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.5, -3, 1, 0)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 9
    b.Text = text
    b.TextColor3 = TH.accent
    b.LayoutOrder = order
    b.Parent = bulk
    add("plate", b)
    add("accentText", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(function()
        for k in pairs(state.species) do state.species[k] = val end
        repaintSpecies()
    end)
end
bulkBtn("ALL", true, 1)
bulkBtn("NONE", false, 2)

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -6, 0, 168)
list.BackgroundColor3 = TH.card
list.BorderSizePixel = 0
list.ScrollBarThickness = 2
list.ScrollBarImageColor3 = TH.border
list.CanvasSize = UDim2.new()
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.LayoutOrder = 13
list.Parent = pAim
add("card", list)
Instance.new("UICorner", list).CornerRadius = UDim.new(0, 8)
local ll = Instance.new("UIListLayout")
ll.Padding = UDim.new(0, 2)
ll.Parent = list
local lp = Instance.new("UIPadding")
lp.PaddingLeft = UDim.new(0, 4)
lp.PaddingRight = UDim.new(0, 4)
lp.PaddingTop = UDim.new(0, 4)
lp.Parent = list

local order = 0
for _, zone in ipairs(ZONE_ORDER) do
    local inZone = {}
    for k, v in pairs(RARITY) do
        if v[2] == zone then table.insert(inZone, k) end
    end
    if #inZone > 0 then
        table.sort(inZone, function(a, b)
            local ra, rb = RANK[RARITY[a][1]] or 99, RANK[RARITY[b][1]] or 99
            if ra ~= rb then return ra < rb end
            return a < b
        end)

        order = order + 1
        local z = Instance.new("TextButton")
        z.Size = UDim2.new(1, 0, 0, 16)
        z.BackgroundColor3 = TH.plate
        z.AutoButtonColor = false
        z.Font = Enum.Font.GothamBold
        z.TextSize = 8
        z.TextXAlignment = Enum.TextXAlignment.Left
        z.Text = "▾ " .. zone:upper()
        z.TextColor3 = TH.muted
        z.LayoutOrder = order
        z.Parent = list
        add("plate", z)
        add("muted", z)
        Instance.new("UICorner", z).CornerRadius = UDim.new(0, 5)

        local rows = {}
        for _, k in ipairs(inZone) do
            order = order + 1
            local r = Instance.new("TextButton")
            r.Size = UDim2.new(1, 0, 0, 18)
            r.BackgroundColor3 = TH.plate
            r.AutoButtonColor = false
            r.Text = ""
            r.LayoutOrder = order
            r.Visible = state.zoneOpen[zone]
            r.Parent = list
            add("plate", r)
            Instance.new("UICorner", r).CornerRadius = UDim.new(0, 5)
            table.insert(rows, r)

            local dot = Instance.new("Frame")
            dot.Size = UDim2.fromOffset(6, 6)
            dot.Position = UDim2.new(0, 6, 0.5, -3)
            dot.BackgroundColor3 = RCOL[RARITY[k][1]] or TH.muted
            dot.BorderSizePixel = 0
            dot.Parent = r
            Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

            local nl = Instance.new("TextLabel")
            nl.Size = UDim2.new(1, -34, 1, 0)
            nl.Position = UDim2.new(0, 16, 0, 0)
            nl.BackgroundTransparency = 1
            nl.Font = Enum.Font.Gotham
            nl.TextSize = 9
            nl.TextXAlignment = Enum.TextXAlignment.Left
            nl.TextTruncate = Enum.TextTruncate.AtEnd
            nl.Text = pretty(k) .. "  ·  " .. RARITY[k][1]
            nl.TextColor3 = TH.text
            nl.Parent = r
            add("text", nl)

            local box = Instance.new("Frame")
            box.Size = UDim2.fromOffset(10, 10)
            box.Position = UDim2.new(1, -16, 0.5, -5)
            box.BackgroundColor3 = TH.accent
            box.BorderSizePixel = 0
            box.Parent = r
            speciesBtns[k] = box

            r.MouseButton1Click:Connect(function()
                state.species[k] = not (state.species[k] ~= false)
                repaintSpecies()
            end)
        end

        z.MouseButton1Click:Connect(function()
            state.zoneOpen[zone] = not state.zoneOpen[zone]
            z.Text = (state.zoneOpen[zone] and "▾ " or "▸ ") .. zone:upper()
            for _, r in ipairs(rows) do r.Visible = state.zoneOpen[zone] end
        end)
    end
end

--// SHOOT
section(pShoot, "Shooting", 1)
toggleRow(pShoot, "Auto Shoot", "autoShoot", 2, "autoShoot")
note(pShoot, "fires the on-screen FIRE control via VIM", 3)

section(pShoot, "Rate", 4)
local rateBtn
local rates = { "Slow", "Normal", "Fast" }
rateBtn = actionRow(pShoot, "Rate: " .. state.fireRate, function()
    local i = 1
    for n, v in ipairs(rates) do if v == state.fireRate then i = n end end
    state.fireRate = rates[i % #rates + 1]
    rateBtn.TextLabel.Text = "Rate: " .. state.fireRate
end, 5)

section(pShoot, "Gun", 6)
toggleRow(pShoot, "Auto Re-equip", "autoEquip", 7)
toggleRow(pShoot, "Auto Reload", "reload", 8)
toggleRow(pShoot, "Infinite Ammo", "infiniteAmmo", 9)
note(pShoot, "reload presses R when the mag empties", 10)

--// AUTO
section(pAuto, "Farming", 1)
toggleRow(pAuto, "Auto Farm", "autoFarm", 2, "autoFarm")
toggleRow(pAuto, "Auto Walk", "autoWalk", 3)
note(pAuto, "walks to a stand point and holds the line", 4)

section(pAuto, "Selling", 5)
toggleRow(pAuto, "Auto Sell", "autoSell", 6)
note(pAuto, "on: taps SELL. off: taps past the popup.", 7)
sellDbg = note(pAuto, "clicker: idle", 8)
actionRow(pAuto, "Sell Now", function()
    local g = sellGui()
    if not g then toast("no sell popup up") return end
    tapAt(pointOf(sellButton(g)))
    toast("tapped sell point")
end, 9)

section(pAuto, "Upgrades", 10)
toggleRow(pAuto, "Auto Upgrade Dummy", "autoUpgradeDummy", 11)
toggleRow(pAuto, "Auto Upgrade Guns", "autoUpgradeGuns", 12)

--// CONFIG
section(pCfg, "Appearance", 1)
local themeBtn
local function themeIndex()
    for i, t in ipairs(THEMES) do if t == TH then return i end end
    return 1
end
themeBtn = actionRow(pCfg, "Theme: " .. TH.name, function()
    local i = themeIndex() % #THEMES + 1
    TH = THEMES[i]
    applyTheme()
    themeBtn.TextLabel.Text = "Theme: " .. TH.name
    if writefile then pcall(writefile, TFILE, TH.name) end
end, 2, "theme")

section(pCfg, "Session", 3)
toggleRow(pCfg, "Anti AFK", "antiAfk", 4)
toggleRow(pCfg, "Respawn Guard", "respawnGuard", 5)
actionRow(pCfg, "Rejoin", function()
    pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId) end)
end, 6)
actionRow(pCfg, "Unload", function()
    if hub and hub.unload then pcall(hub.unload) end
    gui:Destroy()
end, 7)

local foot = note(card, "v" .. VERSION .. "  ·  " .. DISCORD, 99)
foot.Position = UDim2.new(0, 12, 1, -16)
foot.Size = UDim2.new(1, -24, 0, 12)

--// shell wiring
local collapsed = false

local function setCollapsed(v)
    collapsed = v
    body.Visible = not v
    tabBar.Visible = not v
    foot.Visible = not v
    tween(card, { Size = UDim2.fromOffset(322, v and 46 or 442) }, 0.18)
    hideBtn.Text = v and "+" or "–"
end

local function setOpen(open)
    if open then
        card.Visible = true
        bubble.Visible = false
        restoreLogo()
        armDrag()
    else
        card.Visible = false
        bubble.Visible = true
        restoreLogo()
        if collapsed then setCollapsed(false) end
    end
end

closeBtn.MouseButton1Click:Connect(function() setOpen(false) end)
bubble.MouseButton1Click:Connect(function() setOpen(true) end)
hideBtn.MouseButton1Click:Connect(function() setCollapsed(not collapsed) end)

showPage("Aim")

--// drag, re-armed on every open
local dragConns = {}
local dragging, dragFrom, activeTouch = false, nil, nil

local function clearDrag()
    for _, c in ipairs(dragConns) do pcall(function() c:Disconnect() end) end
    dragConns = {}
    dragging, dragFrom, activeTouch = false, nil, nil
end

function armDrag()
    clearDrag()
    table.insert(dragConns, head.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch then
            activeTouch = i
        elseif i.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end
        dragging = true
        dragFrom = Vector2.new(i.Position.X - card.AbsolutePosition.X, i.Position.Y - card.AbsolutePosition.Y)
    end))
    table.insert(dragConns, UIS.InputChanged:Connect(function(i)
        if not dragging then return end
        if i.UserInputType ~= Enum.UserInputType.Touch and i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        if activeTouch and i ~= activeTouch then return end
        local v = vp()
        card.Position = UDim2.fromOffset(
            math.clamp(i.Position.X - dragFrom.X, 0, math.max(v.X - card.AbsoluteSize.X, 0)),
            math.clamp(i.Position.Y - dragFrom.Y, 0, math.max(v.Y - card.AbsoluteSize.Y, 0))
        )
    end))
    table.insert(dragConns, UIS.InputEnded:Connect(function(i)
        if not dragging then return end
        local isMouse = i.UserInputType == Enum.UserInputType.MouseButton1
        local isTouch = i.UserInputType == Enum.UserInputType.Touch and activeTouch and i == activeTouch
        if not isMouse and not isTouch then return end
        dragging, activeTouch = false, nil
    end))
end

--// theme restore
if isfile and readfile and isfile(TFILE) then
    local ok, name = pcall(readfile, TFILE)
    if ok and name then
        for _, t in ipairs(THEMES) do
            if t.name == name then TH = t break end
        end
        applyTheme()
        themeBtn.TextLabel.Text = "Theme: " .. TH.name
    end
end

--// aim loop
task.spawn(function()
    while gui.Parent do
        local dt = task.wait(0.03)
        if not state.autoAim then continue end
        local t = pickTarget()
        state.target = t
        if t then
            local p = aimPart(t)
            local c = cam()
            if p and c then
                local goal = p.Position
                if state.prediction then
                    local v = p.AssemblyLinearVelocity or Vector3.zero
                    goal = goal + v * 0.12
                end
                local want = CFrame.lookAt(c.CFrame.Position, goal)
                local a = math.clamp(state.smooth / 100, 0.02, 1)
                c.CFrame = c.CFrame:Lerp(want, a)
            end
        end
    end
end)

--// shoot loop
local fireRates = { Slow = 0.5, Normal = 0.25, Fast = 0.12 }
task.spawn(function()
    while gui.Parent do
        task.wait(fireRates[state.fireRate] or 0.25)
        if not state.autoShoot then continue end
        if os.clock() - (state.screenAt or 0) < 0.7 then continue end
        if not alive(state.target) then state.target = pickTarget() end
        if state.target then pressFire() end
    end
end)

--// ammo + reload
task.spawn(function()
    while gui.Parent do
        task.wait(0.4)
        local t = heldTool()
        if not t then continue end
        if state.infiniteAmmo then
            for _, v in ipairs(t:GetDescendants()) do
                if v:IsA("IntValue") and v.Name:lower():find("ammo") then
                    if v:GetAttribute("Max") then v.Value = v:GetAttribute("Max") end
                end
            end
            local a = t:FindFirstChild("Ammo")
            if a and a:IsA("ValueBase") and a:GetAttribute("Max") then a.Value = a:GetAttribute("Max") end
        elseif state.reload then
            local a = t:FindFirstChild("Ammo")
            if a and a:IsA("ValueBase") and typeof(a.Value) == "number" and a.Value <= 0 and VIM then
                pcall(function() VIM:SendKeyEvent(true, Enum.KeyCode.R, false, game) end)
                task.wait(0.05)
                pcall(function() VIM:SendKeyEvent(false, Enum.KeyCode.R, false, game) end)
                task.wait(0.6)
            end
        end
    end
end)

--// hidden sell clicker
local sellTries = 0
local lastTap = 0
task.spawn(function()
    while gui.Parent do
        task.wait(0.22)
        local ok, err = pcall(function()
            if not state.autoFarm then
                sellTries = 0
                clickLog = "farm off"
                return
            end
            local g = sellGui()
            if not g then
                sellTries = 0
                clickLog = "no popup"
                return
            end
            if os.clock() - lastTap < 0.32 then return end
            if sellTries >= 24 then
                clickLog = "gave up"
                return
            end
            lastTap = os.clock()
            sellTries = sellTries + 1
            state.screenAt = os.clock()

            if state.autoSell then
                local p = pointOf(sellButton(g))
                tapAt(p)
                clickLog = "sell @ " .. math.floor(p.X) .. "," .. math.floor(p.Y)
                state.kills = (state.kills or 0) + 1
            else
                local p = continuePoint()
                tapAt(p)
                clickLog = "continue @ " .. math.floor(p.X) .. "," .. math.floor(p.Y)
            end
        end)
        if not ok then clickLog = "err: " .. tostring(err) end
        if sellDbg then sellDbg.Text = "clicker: " .. clickLog .. " · try " .. sellTries end
    end
end)

--// farm loop
local lastMove, stuckAt = 0, 0
task.spawn(function()
    while gui.Parent do
        task.wait(0.35)
        if not state.autoFarm then continue end
        local ch = plr.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then continue end

        if state.autoEquip and not heldTool() then
            task.wait(0.2)
            if not heldTool() then
                for _, t in ipairs(plr.Backpack:GetChildren()) do
                    if t:IsA("Tool") and isGun(t) then
                        hum:EquipTool(t)
                        break
                    end
                end
            end
        end

        local t = pickTarget()
        state.target = t
        if t and state.autoWalk then
            local r = rootOf(t)
            if r then
                local flat = Vector3.new(r.Position.X, hrp.Position.Y, r.Position.Z)
                local dir = hrp.Position - flat
                if dir.Magnitude < 0.1 then dir = Vector3.new(0, 0, 1) end
                local stand = flat + dir.Unit * 3.5
                if (hrp.Position - stand).Magnitude > 6 then
                    if os.clock() - lastMove > 0.45 then
                        lastMove = os.clock()
                        hum:MoveTo(stand)
                    end
                    if (hrp.Position - stand).Magnitude > 40 and os.clock() - stuckAt > 1.1 then
                        stuckAt = os.clock()
                        hum.Jump = true
                    end
                end
            end
        end
    end
end)

--// upgrade prompts
task.spawn(function()
    while gui.Parent do
        task.wait(0.6)
        if not (state.autoUpgradeDummy or state.autoUpgradeGuns) then continue end
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("TextButton") and d.Visible and not d:IsDescendantOf(gui) then
                local n = d.Name:lower()
                if state.autoUpgradeDummy and n:find("upgrade") then
                    tapAt(d.AbsolutePosition + d.AbsoluteSize / 2)
                elseif state.autoUpgradeGuns and (n:find("buy") or n:find("gun")) then
                    tapAt(d.AbsolutePosition + d.AbsoluteSize / 2)
                end
            end
        end
    end
end)

--// hud
task.spawn(function()
    while gui.Parent do
        task.wait(0.3)
        hud.Visible = state.autoAim or state.autoShoot or state.autoFarm
        paintFov()
        if state.target and alive(state.target) then
            local rr = RARITY[norm(state.target.Name)]
            hudTarget.Text = "target: " .. state.target.Name .. (rr and ("  ·  " .. rr[1]) or "")
            hudTarget.TextColor3 = rr and (RCOL[rr[1]] or TH.text) or TH.text
        else
            hudTarget.Text = "target: —"
            hudTarget.TextColor3 = TH.muted
        end
        hudKills.Text = "kills: " .. tostring(state.kills or 0)
    end
end)

--// anti afk
plr.Idled:Connect(function()
    if not state.antiAfk then return end
    pcall(function()
        VU:CaptureController()
        VU:ClickButton2(Vector2.new())
    end)
end)

plr.CharacterAdded:Connect(function()
    if not state.respawnGuard then return end
    task.wait(1.5)
    toast("respawned")
end)

--// keep alive
task.spawn(function()
    while gui.Parent do
        task.wait(0.5)
        if gui.Parent ~= host then
            local h = (gethui and gethui()) or pg
            if h then gui.Parent = h end
        end
    end
end)

restoreLogo()
paintFov()
toast("CizzleHUB · SFA loaded")
print("[CizzleHUB/sfa] loaded, place " .. tostring(game.PlaceId))
