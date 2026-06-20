local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MauTPGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- BOTÓN CIRCULAR "Mau"
local mauButton = Instance.new("TextButton")
mauButton.Size = UDim2.new(0, 80, 0, 80)
mauButton.Position = UDim2.new(0, 20, 0.5, -40)
mauButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
mauButton.Text = "Mau"
mauButton.TextColor3 = Color3.fromRGB(255, 255, 255)
mauButton.TextScaled = true
mauButton.Font = Enum.Font.GothamBold
mauButton.Parent = screenGui

local mauCorner = Instance.new("UICorner")
mauCorner.CornerRadius = UDim.new(1, 0)
mauCorner.Parent = mauButton

-- FRAME PRINCIPAL
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 180)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -90)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

-- Header rojo
local headerLabel = Instance.new("TextLabel")
headerLabel.Size = UDim2.new(1, 0, 0, 35)
headerLabel.BackgroundTransparency = 1
headerLabel.Text = "tk:mxuu_blox"
headerLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
headerLabel.TextScaled = true
headerLabel.Font = Enum.Font.GothamBold
headerLabel.Parent = mainFrame

-- Título TP 16
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "TP 16"
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Botón Minimizar
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -35, 0, 5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextScaled = true
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = mainFrame

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minimizeBtn

-- Botón Teletransportar
local tpButton = Instance.new("TextButton")
tpButton.Size = UDim2.new(0.9, 0, 0, 60)
tpButton.Position = UDim2.new(0.05, 0, 0.48, 0)
tpButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
tpButton.Text = "Teletransportar"
tpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
tpButton.TextScaled = true
tpButton.Font = Enum.Font.GothamSemibold
tpButton.Parent = mainFrame

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 10)
tpCorner.Parent = tpButton

-- Función para arrastrar
local function makeDraggable(frame)
    local dragging = false
    local dragInput
    local dragStart
    local startPos

    local function update(input)
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)

    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            update(input)
        end
    end)
end

makeDraggable(mauButton)
makeDraggable(mainFrame)

-- Funciones
local function teleportToTP16()
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = CFrame.new(7961, 712, 5144)
    end
end

tpButton.MouseButton1Click:Connect(teleportToTP16)

mauButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

minimizeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)
