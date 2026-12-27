-- VIOLENCE DISTRICT HUB 3.2
-- VISUALS UI UPDATE

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ViolenceDistrictHub"
gui.ResetOnSpawn = false

pcall(function()
gui.Parent = CoreGui
end)

if not gui.Parent then
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 330, 0, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 40)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "VIOLENCE DISTRICT HUB 3.2"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 15
title.Font = Enum.Font.GothamBold
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 30)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
close.Parent = main

close.MouseButton1Click:Connect(function()
gui:Destroy()
end)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -55)
content.Position = UDim2.new(0, 10, 0, 45)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = content

local function makeToggle(name, default)
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, 0, 0, 30)
button.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.Gotham
button.TextSize = 13

local enabled = default or false

local function update()
    button.Text = name .. ": " .. (enabled and "ON" or "OFF")
    button.BackgroundColor3 = enabled
        and Color3.fromRGB(45, 115, 75)
        or Color3.fromRGB(38, 38, 48)
end

update()

button.MouseButton1Click:Connect(function()
    enabled = not enabled
    update()
end)

button.Parent = content
return button
end

local function makeLabel(name)
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 0, 25)
label.BackgroundTransparency = 1
label.Text = name
label.TextColor3 = Color3.fromRGB(255, 220, 100)
label.Font = Enum.Font.GothamBold
label.TextSize = 14
label.Parent = content
end

makeLabel("VISUALS")

makeLabel("MY ESP")
makeToggle("MY ESP", false)
makeToggle("MY FILL", false)
makeToggle("MY OUTLINE", false)

makeLabel("KILLER ESP")
makeToggle("KILLER ESP", false)
makeToggle("KILLER FILL", false)
makeToggle("KILLER OUTLINE", false)
makeToggle("KILLER AURA COLOR WHITE", false)

makeLabel("TEAM ESP")
makeToggle("TEAM ESP", false)
makeToggle("TEAM FILL", false)
makeToggle("TEAM OUTLINE", false)

print("VIOLENCE DISTRICT HUB 3.2 LOADED")
