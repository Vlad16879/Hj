--[[
    NoClip + Speed Hack (локальный, универсальный)
    Для Delta Executor (Android)
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

-- ========== СОСТОЯНИЯ ==========
local noclip = false
local currentSpeed = 16  -- дефолтная скорость (можно менять)
local defaultSpeed = 16

-- ========== GUI ==========
local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "NoclipSpeedMenu"

-- Основная кнопка (перемещаемая)
local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 55, 0, 55)
mainBtn.Position = UDim2.new(0.5, -27, 0.7, 0)
mainBtn.Text = "⚡"
mainBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
mainBtn.TextColor3 = Color3.new(1, 1, 1)
mainBtn.Font = Enum.Font.SourceSansBold
mainBtn.TextSize = 24
mainBtn.BorderSizePixel = 0
mainBtn.ZIndex = 100
mainBtn.Parent = gui
Instance.new("UICorner", mainBtn).CornerRadius = UDim.new(0, 27)

-- Меню (изначально скрыто)
local menu = Instance.new("Frame")
menu.Size = UDim2.new(0, 170, 0, 100)
menu.Position = UDim2.new(0.5, -85, 0.5, -50)
menu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menu.BorderSizePixel = 0
menu.Visible = false
menu.ZIndex = 99
menu.Parent = gui
Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 10)

-- Заголовок меню
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
title.Text = "⚡ NoClip & Speed"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 14
title.BorderSizePixel = 0
title.ZIndex = 99
title.Parent = menu
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

-- Кнопка NoClip
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(1, -16, 0, 30)
noclipBtn.Position = UDim2.new(0, 8, 0, 34)
noclipBtn.Text = "NoClip: ВЫКЛ"
noclipBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
noclipBtn.TextColor3 = Color3.new(1, 1, 1)
noclipBtn.Font = Enum.Font.SourceSansBold
noclipBtn.TextSize = 14
noclipBtn.BorderSizePixel = 0
noclipBtn.ZIndex = 99
noclipBtn.Parent = menu
Instance.new("UICorner", noclipBtn).CornerRadius = UDim.new(0, 6)

-- Ползунок скорости (имитация через две кнопки)
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(1, -16, 0, 30)
speedFrame.Position = UDim2.new(0, 8, 0, 70)
speedFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
speedFrame.BorderSizePixel = 0
speedFrame.ZIndex = 99
speedFrame.Parent = menu
Instance.new("UICorner", speedFrame).CornerRadius = UDim.new(0, 6)

local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0, 30, 1, 0)
minusBtn.Text = "-"
minusBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
minusBtn.TextColor3 = Color3.new(1, 1, 1)
minusBtn.Font = Enum.Font.SourceSansBold
minusBtn.TextSize = 18
minusBtn.BorderSizePixel = 0
minusBtn.ZIndex = 100
minusBtn.Parent = speedFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -60, 1, 0)
speedLabel.Position = UDim2.new(0, 30, 0, 0)
speedLabel.Text = tostring(currentSpeed)
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.Font = Enum.Font.SourceSansBold
speedLabel.TextSize = 16
speedLabel.ZIndex = 99
speedLabel.Parent = speedFrame

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0, 30, 1, 0)
plusBtn.Position = UDim2.new(1, -30, 0, 0)
plusBtn.Text = "+"
plusBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
plusBtn.TextColor3 = Color3.new(1, 1, 1)
plusBtn.Font = Enum.Font.SourceSansBold
plusBtn.TextSize = 18
plusBtn.BorderSizePixel = 0
plusBtn.ZIndex = 100
plusBtn.Parent = speedFrame

-- ========== ПЕРЕМЕЩЕНИЕ ГЛАВНОЙ КНОПКИ ==========
local dragged = false
local dragStart = nil
local startPos = nil

mainBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragged = true
        dragStart = input.Position
        startPos = mainBtn.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragged and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        mainBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragged = false
    end
end)

-- ========== ЛОГИКА КНОПОК ==========
-- Открытие/закрытие меню
mainBtn.MouseButton1Click:Connect(function()
    menu.Visible = not menu.Visible
end)

-- NoClip переключение
noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    noclipBtn.Text = "NoClip: " .. (noclip and "ВКЛ" or "ВЫКЛ")
    noclipBtn.BackgroundColor3 = noclip and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(45, 45, 45)
end)

-- Управление скоростью
minusBtn.MouseButton1Click:Connect(function()
    currentSpeed = math.max(2, currentSpeed - 2)  -- минимум 2
    speedLabel.Text = tostring(currentSpeed)
end)

plusBtn.MouseButton1Click:Connect(function()
    currentSpeed = math.min(200, currentSpeed + 2)  -- максимум 200
    speedLabel.Text = tostring(currentSpeed)
end)

-- ========== ЦИКЛЫ ==========
local function onCharacterAdded(character)
    char = character
    local humanoid = char:WaitForChild("Humanoid")
    -- Применяем скорость сразу
    humanoid.WalkSpeed = currentSpeed

    -- NoClip: отключаем коллизию у всех частей
    local function updateNoclip()
        if not noclip then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    -- Постоянное обновление NoClip (на случай добавления новых частей)
    RunService.Stepped:Connect(function()
        if noclip and char == character then
            updateNoclip()
        end
    end)
end

player.CharacterAdded:Connect(onCharacterAdded)
if player.Character then
    onCharacterAdded(player.Character)
end

-- Обновление скорости при изменении
RunService.Heartbeat:Connect(function()
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = currentSpeed
    end
end)
