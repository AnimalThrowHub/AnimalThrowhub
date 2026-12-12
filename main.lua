

-- ANIMAL THROW HUB
-- GUI VERSION

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local gui = Instance.new("ScreenGui")
gui.Name = "AnimalThrowHub"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,260,0,245)
frame.Position = UDim2.new(0.5,-130,0.5,-122)
frame.BackgroundColor3 = Color3.fromRGB(25,25,35)
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(90,50,180)
title.Text = "ANIMAL THROW HUB"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function makeButton(name,y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-24,0,42)
    button.Position = UDim2.new(0,12,0,y)
    button.BackgroundColor3 = Color3.fromRGB(170,55,55)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = name.." : OFF"
    button.Parent = frame

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,8)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name..(enabled and " : ON" or " : OFF")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(40,160,90)
            or Color3.fromRGB(170,55,55)
    end)
end

makeButton("Perfect Throw 20x",55)
makeButton("Auto Train",105)
makeButton("Auto Throw Food",155)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0,25,0,25)
close.Position = UDim2.new(1,-30,0,7)
close.Text = "X"
close.Parent = frame

close.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.new(0,110,0,35)
reopen.Position = UDim2.new(0,15,0.5,0)
reopen.Text = "OPEN HUB"
reopen.Parent = gui

reopen.MouseButton1Click:Connect(function()
    frame.Visible = true
end)

-- Draggable GUI
local dragging = false
local dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
