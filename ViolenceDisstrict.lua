-- VIOLENCE DISTRICT HUB 3.0

local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("ViolenceDistrictHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ViolenceDistrictHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 280, 0, 350)
main.Position = UDim2.new(0.5, -140, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(15, 25, 65)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local function corner(obj, radius)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, radius)
c.Parent = obj
end

corner(main, 12)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(25, 45, 110)
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -85, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "VIOLENCE DISTRICT HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 32, 0, 30)
minimize.Position = UDim2.new(1, -72, 0, 7)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundColor3 = Color3.fromRGB(55, 85, 160)
minimize.Parent = header
corner(minimize, 6)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 32, 0, 30)
close.Position = UDim2.new(1, -36, 0, 7)
close.Text = "X"
close.TextSize = 16
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
close.Parent = header
corner(close, 6)

local restore = Instance.new("TextButton")
restore.Size = UDim2.new(0, 150, 0, 38)
restore.Position = UDim2.new(0, 10, 0, 10)
restore.Text = "OPEN HUB"
restore.TextColor3 = Color3.new(1, 1, 1)
restore.TextSize = 14
restore.Font = Enum.Font.GothamBold
restore.BackgroundColor3 = Color3.fromRGB(25, 45, 110)
restore.Visible = false
restore.Parent = gui
corner(restore, 8)

local minimized = false

minimize.MouseButton1Click:Connect(function()
minimized = true
main.Visible = false
restore.Visible = true
end)

restore.MouseButton1Click:Connect(function()
minimized = false
main.Visible = true
restore.Visible = false
end)

close.MouseButton1Click:Connect(function()
gui:Destroy()
end)

local pages = {}
local names = {"VISUALS", "COMBAT", "SKILLS", "DISPLAY", "CONFIG"}

local function makeButton(parent, text, y)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 240, 0, 42)
b.Position = UDim2.new(0, 20, 0, y)
b.BackgroundColor3 = Color3.fromRGB(35, 65, 145)
b.Text = text
b.TextColor3 = Color3.new(1, 1, 1)
b.TextSize = 15
b.Font = Enum.Font.GothamBold
b.Parent = parent
corner(b, 7)
return b
end

local function makeToggle(parent, text, y)
local enabled = false
local b = makeButton(parent, text .. ": OFF", y)

b.MouseButton1Click:Connect(function()
    enabled = not enabled
    b.Text = text .. (enabled and ": ON" or ": OFF")
    b.BackgroundColor3 = enabled
        and Color3.fromRGB(35, 145, 90)
        or Color3.fromRGB(35, 65, 145)
end)

return b
end

for i, name in ipairs(names) do
local button = makeButton(main, name, 55 + (i - 1) * 52)

local page = Instance.new("Frame")
page.Size = UDim2.new(0, 280, 0, 350)
page.Position = UDim2.new(1, 10, 0, 0)
page.BackgroundColor3 = Color3.fromRGB(15, 25, 65)
page.Visible = false
page.Parent = main
corner(page, 12)

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 45)
heading.BackgroundTransparency = 1
heading.Text = name
heading.TextColor3 = Color3.new(1, 1, 1)
heading.TextSize = 19
heading.Font = Enum.Font.GothamBold
heading.Parent = page

pages[name] = page

button.MouseButton1Click:Connect(function()
    for pageName, p in pairs(pages) do
        p.Visible = pageName == name
    end
end)

if name == "VISUALS" then
    makeToggle(page, "ESP", 60)
    makeToggle(page, "PLAYER NAMES", 110)
    makeToggle(page, "DISTANCE", 160)
    makeToggle(page, "RAINBOW COLOR", 210)
else
    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, -20, 0, 120)
    info.Position = UDim2.new(0, 10, 0, 65)
    info.BackgroundTransparency = 1
    info.Text = "Settings will be added here."
    info.TextColor3 = Color3.new(1, 1, 1)
    info.TextSize = 14
    info.Parent = page
end
end

print("VIOLENCE DISTRICT HUB 3.0 LOADED")
