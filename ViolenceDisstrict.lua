-- VIOLENCE DISTRICT HUB 3.1

local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("ViolenceDistrictHub")
if old then
old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ViolenceDistrictHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local function addCorner(object, radius)
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, radius)
corner.Parent = object
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 280, 0, 350)
main.Position = UDim2.new(0.5, -140, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(15, 25, 65)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
addCorner(main, 12)

-- HEADER

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(25, 45, 110)
header.BorderSizePixel = 0
header.Parent = main
addCorner(header, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -85, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "VIOLENCE DISTRICT HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.Parent = header

-- MINIMIZE BUTTON

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 32, 0, 30)
minimize.Position = UDim2.new(1, -72, 0, 7)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundColor3 = Color3.fromRGB(55, 85, 160)
minimize.Parent = header
addCorner(minimize, 6)

-- CLOSE BUTTON

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 32, 0, 30)
close.Position = UDim2.new(1, -36, 0, 7)
close.Text = "X"
close.TextSize = 16
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
close.Parent = header
addCorner(close, 6)

-- RESTORE BUTTON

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
addCorner(restore, 8)

minimize.MouseButton1Click:Connect(function()
main.Visible = false
restore.Visible = true
end)

restore.MouseButton1Click:Connect(function()
main.Visible = true
restore.Visible = false
end)

close.MouseButton1Click:Connect(function()
gui:Destroy()
end)

-- BUTTON CREATOR

local function makeButton(parent, text, y, width)
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, width or 240, 0, 42)
button.Position = UDim2.new(0, 20, 0, y)
button.BackgroundColor3 = Color3.fromRGB(35, 65, 145)
button.Text = text
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 14
button.Font = Enum.Font.GothamBold
button.Parent = parent
addCorner(button, 7)
return button
end

-- TOGGLE CREATOR

local function makeToggle(parent, text, y)
local enabled = false
local button = makeButton(parent, text .. ": OFF", y)

button.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        button.Text = text .. ": ON"
        button.BackgroundColor3 = Color3.fromRGB(35, 145, 90)
    else
        button.Text = text .. ": OFF"
        button.BackgroundColor3 = Color3.fromRGB(35, 65, 145)
    end
end)

return button
end

-- MAIN MENU

local names = {
"VISUALS",
"COMBAT",
"SKILLS",
"DISPLAY",
"CONFIG"
}

local pages = {}

local function showMainMenu()
for _, page in pairs(pages) do
page.Visible = false
end
end

for i, name in ipairs(names) do

local menuButton = makeButton(
    main,
    name,
    55 + (i - 1) * 52
)

local page = Instance.new("Frame")
page.Name = name .. "Page"
page.Size = UDim2.new(0, 280, 0, 350)
page.Position = UDim2.new(1, 10, 0, 0)
page.BackgroundColor3 = Color3.fromRGB(15, 25, 65)
page.BorderSizePixel = 0
page.Visible = false
page.Parent = main
addCorner(page, 12)

pages[name] = page

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 45)
heading.BackgroundTransparency = 1
heading.Text = name
heading.TextColor3 = Color3.new(1, 1, 1)
heading.TextSize = 19
heading.Font = Enum.Font.GothamBold
heading.Parent = page

local back = makeButton(page, "BACK", 295, 240)

back.MouseButton1Click:Connect(function()
    page.Visible = false
end)

menuButton.MouseButton1Click:Connect(function()
    for pageName, otherPage in pairs(pages) do
        otherPage.Visible = pageName == name
    end
end)

if name == "VISUALS" then
    makeToggle(page, "ESP", 60)
    makeToggle(page, "PLAYER NAMES", 110)
    makeToggle(page, "DISTANCE", 160)
    makeToggle(page, "RAINBOW COLOR", 210)
else
    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, -20, 0, 150)
    info.Position = UDim2.new(0, 10, 0, 70)
    info.BackgroundTransparency = 1
    info.Text = "SETTINGS WILL BE ADDED HERE"
    info.TextColor3 = Color3.new(1, 1, 1)
    info.TextSize = 14
    info.TextWrapped = true
    info.Font = Enum.Font.Gotham
    info.Parent = page
end
end

print("VIOLENCE DISTRICT HUB 3.1 LOADED")
