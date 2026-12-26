-- COLOSSAL KING V2
-- AOT Revolution | GUI-only prototype
-- These toggles only change their labels; no gameplay automation is implemented.

local P = game:GetService("Players").LocalPlayer
local G = Instance.new("ScreenGui")
G.Name = "ColossalKing"
G.ResetOnSpawn = false

local F = Instance.new("Frame")
F.Size = UDim2.fromOffset(250, 340)
F.Position = UDim2.new(.5,-125,.5,-170)
F.BackgroundColor3 = Color3.fromRGB(20,20,30)
F.Parent = G

local T = Instance.new("TextLabel")
T.Size = UDim2.new(1,0,0,40)
T.Text = "COLOSSAL KING V2"
T.TextColor3 = Color3.fromRGB(255,190,50)
T.BackgroundTransparency = 1
T.Parent = F

local settings = {
    AutoSword = false,
    AutoCannon = false,
    AutoSwitch = false,
    AutoKill = false,
    AutoSerum = false,
    AutoRetry = false
}

local function add(name, key, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(.9,0,0,35)
    b.Position = UDim2.new(.05,0,0,y)
    b.BackgroundColor3 = Color3.fromRGB(45,45,60)
    b.TextColor3 = Color3.new(1,1,1)
    b.Parent = F

    local function update()
        b.Text = name .. (settings[key] and " : ON" or " : OFF")
    end

    update()
    b.MouseButton1Click:Connect(function()
        settings[key] = not settings[key]
        update()
    end)
end

add("Auto Sword","AutoSword",50)
add("Auto Cannon","AutoCannon",95)
add("Auto Switch","AutoSwitch",140)
add("Auto Kill","AutoKill",185)
add("Auto Serum","AutoSerum",230)
add("Auto Retry","AutoRetry",275)

G.Parent = P:WaitForChild("PlayerGui")
