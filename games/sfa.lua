--// CizzleHUB · Snipe For Animals — v4.2
local hub = ...
local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LOGO    = "rbxassetid://126551699543223"
local VERSION = hub and hub.version or "4.2"
local DISCORD = (hub and hub.discord) or "https://discord.gg/Qwq7BKEmyZ"
local TFILE   = "cizzle_sfa_theme.txt"

local SHEET = ""
local EXTRA = {
    autoShoot = "rbxassetid://96588279714066",
    theme     = "rbxassetid://79531779398920",
    autoAim   = "rbxassetid://123011433279664",
    autoTrain = "rbxassetid://126797029466815",
}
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

if pg:FindFirstChild("CizzleSFA") then pg.CizzleSFA:Destroy() end

local function tween(inst, props, dur, style, dir)
    local t = TS:Create(inst, TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local reg = { card = {}, plate = {}, plate2 = {}, border = {}, accentStroke = {}, accentText = {}, accentBg = {}, text = {}, muted = {}, ink = {}, grads = {} }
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
    t.Size = UDim2.fromOffset(250, 34)
    t.Position = UDim2.new(0.5, -125, 0.85, 0)
    t.BackgroundColor3 = TH.card
    t.TextColor3 = TH.accent
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 11
    t.Text = msg
    t.Parent = pg
    Instance.new("UICorner", t).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Color = TH.border
    s.Transparency = 0.2
    s.Parent = t
    task.delay(3, function() t:Destroy() end)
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
    if done then return true end
    pcall(function()
        if fluxus and fluxus.queue_on_teleport then
            fluxus.queue_on_teleport(line)
            done = true
        end
    end)
    return done
end

local function rejoin()
    local queued = queueLoader()
    toast(queued and "rejoining…" or "rejoining (hub won't reopen)")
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

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleSFA"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 9998
gui.Parent = pg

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
card.Size = UDim2.fromOffset(254, 300)
card.Position = UDim2.new(0, 12, 0.5, -150)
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

local function iconInto(parent, size, key, cell, centered)
    local src = key and EXTRA[key]
    local useSheet = (not src or src == "") and SHEET ~= "" and cell
    if (not src or src == "") and not useSheet then return nil end

    local holder = Instance.new("Frame")
    holder.Size = UDim2.fromOffset(size, size)
    if centered then
        holder.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2)
    else
        holder.Position = UDim2.new(0, 0, 0.5, -size / 2)
    end
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local im = Instance.new("ImageLabel")
    im.Size = UDim2.fromScale(1, 1)
    im.BackgroundTransparency = 1
    im.ScaleType = Enum.ScaleType.Crop

    if useSheet then
        im.Image = SHEET
        im.ImageRectOffset = Vector2.new((cell % COLS) * CW, math.floor(cell / COLS) * CH)
        im.ImageRectSize = Vector2.new(CW, CH)
    else
        im.Image = src
        local off = SRC * INSET
        im.ImageRectOffset = Vector2.new(off, off)
        im.ImageRectSize = Vector2.new(SRC - off * 2, SRC - off * 2)
    end

    im.Parent = holder
    return holder
end

local state = {}
getgenv().CizzleSFA = state

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -90, 0, 12)
status.Position = UDim2.new(0, 11, 1, -18)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 8
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = TH.gdark
status.Text = "auto aim live · rest stubbed"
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
sub.Text = "SNIPE FOR ANIMALS"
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
side.Size = UDim2.fromOffset(54, 210)
side.Position = UDim2.new(0, 11, 0, 52)
side.BackgroundTransparency = 1
side.Parent = card
Instance.new("UIListLayout", side).Padding = UDim.new(0, 4)

local vrule = Instance.new("Frame")
vrule.Size = UDim2.new(0, 1, 0, 210)
vrule.Position = UDim2.new(0, 71, 0, 52)
vrule.BorderSizePixel = 0
vrule.BackgroundTransparency = 0.55
vrule.BackgroundColor3 = TH.border
vrule.Parent = card
add("plate", vrule)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.fromOffset(164, 210)
content.Position = UDim2.new(0, 78, 0, 52)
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

--// HUD overlay
local hud = Instance.new("Frame")
hud.Size = UDim2.fromOffset(150, 112)
hud.Position = UDim2.new(1, -162, 0, 14)
hud.BackgroundColor3 = TH.card
hud.BorderSizePixel = 0
hud.Visible = false
hud.Parent = gui
Instance.new("UICorner", hud).CornerRadius = UDim.new(0, 10)

local hudStroke = Instance.new("UIStroke")
hudStroke.Color = TH.border
hudStroke.Transparency = 0.15
hudStroke.Parent = hud
add("border", hudStroke)

table.insert(repainters, function()
    hud.BackgroundColor3 = TH.card
    hudStroke.Color = TH.border
end)

local hudHead = Instance.new("Frame")
hudHead.Size = UDim2.new(1, 0, 0, 18)
hudHead.BackgroundTransparency = 1
hudHead.Active = true
hudHead.Parent = hud

local hudTitle = Instance.new("TextLabel")
hudTitle.Size = UDim2.new(1, -26, 1, 0)
hudTitle.Position = UDim2.new(0, 8, 0, 0)
hudTitle.BackgroundTransparency = 1
hudTitle.Font = Enum.Font.GothamBold
hudTitle.TextSize = 7
hudTitle.TextXAlignment = Enum.TextXAlignment.Left
hudTitle.TextColor3 = TH.muted
hudTitle.Text = "HUD"
hudTitle.Parent = hudHead
add("muted", hudTitle)

local hudHide = Instance.new("TextButton")
hudHide.Size = UDim2.fromOffset(14, 14)
hudHide.Position = UDim2.new(1, -18, 0, 2)
hudHide.BackgroundTransparency = 1
hudHide.Font = Enum.Font.GothamBold
hudHide.TextSize = 10
hudHide.TextColor3 = TH.muted
hudHide.AutoButtonColor = false
hudHide.Text = "×"
hudHide.Parent = hudHead
add("muted", hudHide)

local hudVals = {}

local function hudRow(y, label, key)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.fromOffset(64, 13)
    l.Position = UDim2.new(0, 8, 0, y)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 8
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.muted
    l.Text = label
    l.Parent = hud
    add("muted", l)

    local v = Instance.new("TextLabel")
    v.Size = UDim2.new(1, -80, 0, 13)
    v.Position = UDim2.new(0, 72, 0, y)
    v.BackgroundTransparency = 1
    v.Font = Enum.Font.GothamBold
    v.TextSize = 8
    v.TextXAlignment = Enum.TextXAlignment.Right
    v.TextColor3 = TH.accent
    v.Text = "—"
    v.Parent = hud
    add("accentText", v)
    hudVals[key] = v
end

hudRow(20, "TARGET", "target")
hudRow(34, "KILLS", "kills")
hudRow(48, "CASH", "cash")
hudRow(62, "PING", "ping")

local hudRejoin = Instance.new("TextButton")
hudRejoin.Size = UDim2.new(1, -16, 0, 18)
hudRejoin.Position = UDim2.new(0, 8, 1, -26)
hudRejoin.BackgroundColor3 = TH.accent
hudRejoin.AutoButtonColor = false
hudRejoin.Font = Enum.Font.GothamBold
hudRejoin.TextSize = 8
hudRejoin.TextColor3 = TH.ink
hudRejoin.Text = "REJOIN"
hudRejoin.Parent = hud
Instance.new("UICorner", hudRejoin).CornerRadius = UDim.new(0, 5)
sheen(grad(hudRejoin))
table.insert(repainters, function()
    hudRejoin.BackgroundColor3 = TH.accent
    hudRejoin.TextColor3 = TH.ink
end)
hudRejoin.MouseButton1Click:Connect(rejoin)

task.spawn(function()
    while hud.Parent do
        if hud.Visible then
            local ok, p = pcall(function()
                return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            hudVals.ping.Text = (ok and p) and (math.floor(p) .. " ms") or "—"
            hudVals.kills.Text = tostring(state.kills or 0)
            hudVals.cash.Text = tostring(state.cash or 0)
            hudVals.target.Text = tostring(state.target or "—")
        end
        task.wait(0.7)
    end
end)

local hudDrag, hudFrom, hudGrab, hudTouch = false, nil, Vector2.zero, nil

hudHead.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        hudDrag = true
        hudFrom = input.Position
        hudTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
        hudGrab = Vector2.new(input.Position.X - hud.AbsolutePosition.X, input.Position.Y - hud.AbsolutePosition.Y)
    end
end)

UIS.InputChanged:Connect(function(input)
    if not hudDrag then return end
    local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
    local isTouch = input.UserInputType == Enum.UserInputType.Touch and hudTouch ~= nil and input == hudTouch
    if not isMouse and not isTouch then return end
    if (input.Position - hudFrom).Magnitude < 22 then return end

    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local sz = hud.AbsoluteSize
    hud.Position = UDim2.fromOffset(
        math.clamp(input.Position.X - hudGrab.X, 0, math.max(vp.X - sz.X, 0)),
        math.clamp(input.Position.Y - hudGrab.Y, 0, math.max(vp.Y - sz.Y, 0))
    )
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        hudDrag = false
        hudTouch = nil
    end
end)

--// auto aim
local KEYWORDS = { "animal", "deer", "boar", "bird", "bunny", "rabbit", "fox", "bear", "duck", "goose", "stag" }

local function isAnimal(m)
    if not m:IsA("Model") then return false end
    local n = m.Name:lower()
    for _, k in ipairs(KEYWORDS) do
        if n:find(k) then return true end
    end
    return m:FindFirstChildWhichIsA("Humanoid") ~= nil
end

local function rootOf(m)
    return m.PrimaryPart
        or m:FindFirstChild("HumanoidRootPart")
        or m:FindFirstChildWhichIsA("BasePart")
end

local function pickTarget()
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local vp = cam.ViewportSize
    local fov = tonumber(state.fov) or 90
    local myPos = cam.CFrame.Position
    local best, bestDist = nil, math.huge

    for _, m in ipairs(workspace:GetDescendants()) do
        if m:IsA("Model") and isAnimal(m) then
            local root = rootOf(m)
            if root then
                local part = (state.aimPart == "Head" and m:FindFirstChild("Head")) or root
                local pos = part.Position
                local dist = (pos - myPos).Magnitude
                if dist < 700 and dist < bestDist then
                    local sp, onScreen = cam:WorldToViewportPoint(pos)
                    if onScreen and sp.Z > 0 then
                        local dx, dy = sp.X - vp.X / 2, sp.Y - vp.Y / 2
                        if math.sqrt(dx * dx + dy * dy) <= fov then
                            local vis = true
                            if state.visibleOnly or state.wallCheck then
                                local rp = RaycastParams.new()
                                rp.FilterType = Enum.RaycastFilterType.Exclude
                                rp.FilterDescendantsInstances = { plr.Character or plr }
                                local hit = workspace:Raycast(myPos, pos - myPos, rp)
                                vis = (not hit) or hit.Instance:IsDescendantOf(m)
                            end
                            if vis then
                                best = { model = m, pos = pos }
                                bestDist = dist
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

RunService.RenderStepped:Connect(function()
    if not gui.Parent then return end
    if not state.autoAim then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    local t = pickTarget()
    if not t then
        state.target = nil
        return
    end

    state.target = t.model.Name
    local goalPos = t.pos
    if state.prediction then
        local v = t.model:FindFirstChildWhichIsA("BasePart")
        if v and v.AssemblyLinearVelocity then
            goalPos = goalPos + v.AssemblyLinearVelocity * 0.12
        end
    end

    local alphas = { Off = 1, Low = 0.4, Med = 0.22, High = 0.12 }
    local alpha = alphas[state.smoothing] or 0.25

    cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, goalPos), alpha)
end)

local pages = {}
local tabs = {}

local function page(name, cell, key)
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

    local has = iconInto(h, 14, key, cell) ~= nil

    local hl = Instance.new("TextLabel")
    hl.Size = UDim2.new(1, has and -20 or 0, 0, 16)
    hl.Position = UDim2.new(0, has and 18 or 0, 0, 0)
    hl.BackgroundTransparency = 1
    hl.Font = Enum.Font.GothamBold
    hl.TextSize = 9
    hl.TextXAlignment = Enum.TextXAlignment.Left
    hl.TextColor3 = TH.accent
    hl.Text = name
    hl.Parent = h
    add("accentText", hl)
    sheen(grad(hl))

    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.BorderSizePixel = 0
    sep.BackgroundTransparency = 0.45
    sep.BackgroundColor3 = TH.border
    sep.LayoutOrder = 1
    sep.Parent = p
    add("plate", sep)

    pages[name] = p
    return p
end

local function tab(name, cell, order, key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = TH.plate
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.Parent = side
    add("plate", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Transparency = 0.5
    s.Color = TH.border
    s.Parent = b
    add("border", s)

    iconInto(b, 18, key, cell, true)

    tabs[name] = { btn = b, stroke = s }
    return b
end

local function paintTabs(active)
    for name, t in pairs(tabs) do
        local on = name == active
        tween(t.btn, { BackgroundColor3 = on and TH.plate2 or TH.plate }, 0.16)
        tween(t.stroke, { Transparency = on and 0 or 0.5 }, 0.16)
    end
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    content.CanvasPosition = Vector2.zero
    paintTabs(name)
end

local function rowFrame(parent, order)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, 0, 0, 26)
    r.BackgroundColor3 = TH.plate
    r.BorderSizePixel = 0
    r.LayoutOrder = order
    r.Parent = parent
    add("plate", r)
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 7)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 6)
    p.PaddingRight = UDim.new(0, 6)
    p.Parent = r
    return r
end

local function rowLabel(r, key, cell, text)
    local has = iconInto(r, 14, key, cell) ~= nil

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, has and -66 or -48, 1, 0)
    l.Position = UDim2.new(0, has and 20 or 0, 0, 0)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = TH.text
    l.Text = text
    l.Parent = r
    add("text", l)
    return l
end

local function toggleRow(parent, cell, text, key, order, onToggle)
    local r = rowFrame(parent, order)
    rowLabel(r, key, cell, text)

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.fromOffset(32, 17)
    sw.Position = UDim2.new(1, -32, 0.5, -8)
    sw.BackgroundColor3 = TH.plate2
    sw.AutoButtonColor = false
    sw.Text = ""
    sw.Parent = r
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
    local s = Instance.new("UIStroke")
    s.Transparency = 0.4
    s.Color = TH.border
    s.Parent = sw

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(12, 12)
    knob.Position = UDim2.new(0, 3, 0.5, -6)
    knob.BackgroundColor3 = TH.muted
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local on = false
    state[key] = false

    local function paint(animate)
        local target = on and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        if animate then
            tween(knob, { Position = target, BackgroundColor3 = on and TH.ink or TH.muted }, 0.16)
            tween(sw, { BackgroundColor3 = on and TH.accent or TH.plate2 }, 0.16)
            tween(s, { Transparency = on and 0 or 0.4 }, 0.16)
        else
            knob.Position = target
            sw.BackgroundColor3 = on and TH.accent or TH.plate2
            knob.BackgroundColor3 = on and TH.ink or TH.muted
            s.Transparency = on and 0 or 0.4
        end
    end
    table.insert(repainters, paint)

    local function setOn(v, animate, silent)
        on = v
        state[key] = v
        paint(animate)
        if not silent then
            print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(v))
            status.Text = key .. " → " .. (v and "ON" or "OFF")
        end
        if onToggle then onToggle(v) end
    end

    sw.MouseButton1Click:Connect(function() setOn(not on, true) end)
    return { row = r, set = setOn }
end

local function cycleRow(parent, cell, text, key, options, order, onPick)
    local r = rowFrame(parent, order)
    rowLabel(r, key, cell, text)

    local idx = 1
    state[key] = options[1]

    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 17)
    b.Position = UDim2.new(1, -44, 0.5, -8)
    b.BackgroundColor3 = TH.plate2
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = TH.accent
    b.Text = options[1]
    b.Parent = r
    add("accentText", b)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    local s = Instance.new("UIStroke")
    s.Transparency = 0.35
    s.Color = TH.border
    s.Parent = b
    add("border", s)

    local function setIdx(i, silent)
        idx = i
        state[key] = options[idx]
        b.Text = options[idx]
        if not silent then
            print("[CizzleHUB/sfa] " .. key .. " = " .. tostring(options[idx]))
            status.Text = key .. " → " .. tostring(options[idx])
        end
    end

    b.MouseButton1Click:Connect(function()
        setIdx(idx % #options + 1)
        if onPick then onPick(options[idx], idx) end
    end)
    return { row = r, setIdx = setIdx, get = function() return idx end }
end

local function actionRow(parent, cell, text, fn, order)
    local r = rowFrame(parent, order)
    rowLabel(r, nil, cell, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(44, 17)
    b.Position = UDim2.new(1, -44, 0.5, -8)
    b.BackgroundColor3 = TH.accent
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.TextColor3 = TH.ink
    b.Text = "RUN"
    b.Parent = r
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    sheen(grad(b))
    table.insert(repainters, function()
        b.BackgroundColor3 = TH.accent
        b.TextColor3 = TH.ink
    end)
    b.MouseButton1Click:Connect(fn)
    return r
end

local themeRow

local function applyTheme(i, silent)
    TH = THEMES[i]
    state.theme = TH.name

    card.BackgroundColor3 = TH.card
    for _, o in ipairs(reg.plate) do o.BackgroundColor3 = TH.plate end
    for _, o in ipairs(reg.plate2) do o.BackgroundColor3 = TH.plate2 end
    for _, o in ipairs(reg.border) do o.Color = TH.border end
    for _, o in ipairs(reg.accentStroke) do o.Color = TH.accent end
    for _, o in ipairs(reg.accentText) do o.TextColor3 = TH.accent end
    for _, o in ipairs(reg.accentBg) do
        if o:IsA("ScrollingFrame") then o.ScrollBarImageColor3 = TH.accent end
    end
    for _, o in ipairs(reg.text) do o.TextColor3 = TH.text end
    for _, o in ipairs(reg.muted) do o.TextColor3 = TH.muted end
    for _, g in ipairs(reg.grads) do
        g.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, TH.gdark),
            ColorSequenceKeypoint.new(0.40, TH.accent),
            ColorSequenceKeypoint.new(0.50, TH.hi),
            ColorSequenceKeypoint.new(0.60, TH.accent),
            ColorSequenceKeypoint.new(1.00, TH.gdark),
        })
    end
    for _, fn in ipairs(repainters) do fn(false) end
    for name, p in pairs(pages) do
        if p.Visible then paintTabs(name) end
    end
    if themeRow then themeRow.setIdx(i, true) end
    if not silent then
        pcall(function() writefile(TFILE, tostring(i)) end)
        toast("theme → " .. TH.name)
    end
end

tab("Aim", nil, 1, "autoAim")
tab("Shoot", nil, 2, "autoShoot")
tab("Auto", nil, 3, "autoTrain")
tab("Config", nil, 4, "theme")

local pAim = page("Aim", nil, "autoAim")
toggleRow(pAim, nil, "Auto Aim", "autoAim", 2, function(v)
    if v then
        local n = 0
        for _, m in ipairs(workspace:GetDescendants()) do
            if isAnimal(m) then n = n + 1 end
        end
        toast("tracking " .. n .. " animals")
        print("[CizzleHUB/sfa] animals in range: " .. n)
    else
        state.target = nil
    end
end)
toggleRow(pAim, 1, "Prediction", "prediction", 3)
cycleRow(pAim, 2, "Smoothing", "smoothing", { "Off", "Low", "Med", "High" }, 4)
cycleRow(pAim, 3, "FOV", "fov", { "60", "90", "140", "200" }, 5)
cycleRow(pAim, 4, "Aim Part", "aimPart", { "Head", "Torso" }, 6)
toggleRow(pAim, 5, "Visible Only", "visibleOnly", 7)
toggleRow(pAim, 6, "Wall Check", "wallCheck", 8)

local pShoot = page("Shoot", nil, "autoShoot")
toggleRow(pShoot, nil, "Auto Shoot", "autoShoot", 2)
cycleRow(pShoot, 8, "Fire Rate", "fireRate", { "Fast", "Med", "Slow" }, 3)
toggleRow(pShoot, 9, "Instant Reload", "instantReload", 4)
toggleRow(pShoot, 10, "Infinite Ammo", "infiniteAmmo", 5)
toggleRow(pShoot, 7, "No Spread", "noSpread", 6)

local pAuto = page("Auto", nil, "autoTrain")
toggleRow(pAuto, nil, "Auto Train", "autoTrain", 2)
toggleRow(pAuto, 13, "Auto Sell", "autoSell", 3)
cycleRow(pAuto, 13, "Sell At", "sellAt", { "10", "25", "50", "Full" }, 4)
toggleRow(pAuto, 14, "Respawn Guard", "respawnGuard", 5)
toggleRow(pAuto, 15, "Anti AFK", "antiAfk", 6)

local pCfg = page("Config", nil, "theme")
actionRow(pCfg, 16, "Copy Discord", function()
    pcall(setclipboard, DISCORD)
    toast("invite copied")
end, 2)

themeRow = cycleRow(pCfg, nil, "Theme", "theme", {
    "Gold", "Gold+", "Void", "Mint", "Bloodrave", "Hacker",
}, 3, function(_, i) applyTheme(i) end)

local hudToggle = toggleRow(pCfg, 17, "HUD Overlay", "hud", 4, function(v)
    hud.Visible = v
end)

hudHide.MouseButton1Click:Connect(function()
    hudToggle.set(false, true, true)
end)

actionRow(pCfg, 18, "Rejoin", rejoin, 5)
actionRow(pCfg, 19, "Unload", function()
    if hub and hub.unload then pcall(hub.unload) end
    gui:Destroy()
end, 6)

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

showPage("Aim")

pcall(function()
    if isfile(TFILE) then
        local saved = tonumber(readfile(TFILE))
        if saved and THEMES[saved] then
            applyTheme(saved, true)
        end
    end
end)

toast("Snipe For Animals · v" .. VERSION)
print("[CizzleHUB/sfa] loaded, place " .. tostring(game.PlaceId))
