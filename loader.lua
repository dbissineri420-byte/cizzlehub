--// CizzleHUB loader — M1
print("CizzleHUB: loader starting")

local DISCORD = "https://discord.gg/YOURINVITE"   -- <-- replace
local KEYS = { ["cizzle-beta"] = true }
local KFILE = "cizzle_key.txt"

local plr = game:GetService("Players").LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

-- only skip if a card is actually on screen
if pg:FindFirstChild("CizzleHUB") then
    print("CizzleHUB: menu already open")
    return
end

local gui = Instance.new("ScreenGui")
gui.Name = "CizzleHUB"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = pg

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(300, 0)
card.AutomaticSize = Enum.AutomaticSize.Y
card.Position = UDim2.new(0.5, -150, 0.35, 0)
card.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
card.BorderSizePixel = 0
card.Parent = gui
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

local pad = Instance.new("UIPadding")
pad.PaddingLeft = UDim.new(0, 16)
pad.PaddingRight = UDim.new(0, 16)
pad.PaddingTop = UDim.new(0, 16)
pad.PaddingBottom = UDim.new(0, 16)
pad.Parent = card

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.Parent = card

local function label(text, size, color, bold)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 0)
    l.AutomaticSize = Enum.AutomaticSize.Y
    l.BackgroundTransparency = 1
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextSize = size
    l.TextWrapped = true
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextColor3 = color or Color3.fromRGB(235, 235, 240)
    l.Text = text
    l.Parent = card
    return l
end

label("CIZZLEHUB", 22, Color3.new(1, 1, 1), true)
label("Join the Discord for a key", 13, Color3.fromRGB(160, 160, 170))

local copy = Instance.new("TextButton")
copy.Size = UDim2.new(1, 0, 0, 38)
copy.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
copy.TextColor3 = Color3.new(1, 1, 1)
copy.Font = Enum.Font.GothamBold
copy.TextSize = 14
copy.AutoButtonColor = false
copy.Text = "Copy invite"
copy.Parent = card
Instance.new("UICorner", copy).CornerRadius = UDim.new(0, 8)

copy.MouseButton1Click:Connect(function()
    pcall(setclipboard, DISCORD)
    copy.Text = "Copied"
    task.delay(2, function() copy.Text = "Copy invite" end)
end)

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, 0, 0, 38)
box.BackgroundColor3 = Color3.fromRGB(32, 32, 37)
box.Font = Enum.Font.Code
box.TextSize = 14
box.PlaceholderText = "paste key"
box.ClearTextOnFocus = false
box.TextColor3 = Color3.new(1, 1, 1)
box.Parent = card
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

local status = label("", 12, Color3.fromRGB(255, 120, 120))

local go = Instance.new("TextButton")
go.Size = UDim2.new(1, 0, 0, 38)
go.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
go.TextColor3 = Color3.new(1, 1, 1)
go.Font = Enum.Font.GothamBold
go.TextSize = 14
go.AutoButtonColor = false
go.Text = "Continue"
go.Parent = card
Instance.new("UICorner", go).CornerRadius = UDim.new(0, 8)

local function accept(k)
    pcall(function() writefile(KFILE, k) end)
    gui:Destroy()
    print("CizzleHUB: key accepted")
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
        status.Text = "Invalid key."
    end
end)

-- auto-skip if a saved key still works
pcall(function()
    if isfile(KFILE) then
        local saved = readfile(KFILE):gsub("%s+", ""):lower()
        if KEYS[saved] then accept(saved) end
    end
end)

print("CizzleHUB: card built")
