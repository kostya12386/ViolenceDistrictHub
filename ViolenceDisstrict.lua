-- VIOLENCE DISTRICT HUB
-- Interface version 2.0

local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("ViolenceDistrictHub")
if old then
old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ViolenceDistrictHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 270, 0, 330)
main.Position = UDim2.new(0.5, -135, 0.5, -165)
main.BackgroundColor3 = Color3.fromRGB(15, 25, 75)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "VIOLENCE DISTRICT HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = main

local pages = {}
local names = {"VISUALS", "COMBAT", "SKILLS", "DISPLAY", "CONFIG"}

local function openPage(name)
for pageName, page in pairs(pages) do
page.Visible = pageName == name
end
end

for i, name in ipairs(names) do
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 230, 0, 42)
button.Position = UDim2.new(0, 20, 0, 55 + (i - 1) * 50)
button.BackgroundColor3 = Color3.fromRGB(35, 75, 175)
button.Text = name
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 15
button.Font = Enum.Font.GothamBold
button.Parent = main

local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0, 7)
bc.Parent = button

local page = Instance.new("Frame")
page.Size = UDim2.new(0, 270, 0, 330)
page.Position = UDim2.new(0, 280, 0, 0)
page.BackgroundColor3 = Color3.fromRGB(15, 25, 75)
page.Visible = false
page.Parent = main

local pc = Instance.new("UICorner")
pc.CornerRadius = UDim.new(0, 12)
pc.Parent = page

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1, 0, 0, 45)
heading.BackgroundTransparency = 1
heading.Text = name
heading.TextColor3 = Color3.new(1, 1, 1)
heading.TextSize = 18
heading.Font = Enum.Font.GothamBold
heading.Parent = page

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 180)
info.Position = UDim2.new(0, 10, 0, 65)
info.BackgroundTransparency = 1
info.Text = "Settings for " .. name .. "\n\nInterface is ready.\nFeatures will be added separately."
info.TextColor3 = Color3.new(1, 1, 1)
info.TextSize = 14
info.TextWrapped = true
info.Font = Enum.Font.Gotham
info.Parent = page

pages[name] = page

button.MouseButton1Click:Connect(function()
    openPage(name)
end)
end
