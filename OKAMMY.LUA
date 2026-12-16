-- Okammy Painel
-- painel by okammy

local UserInputService = game:GetService("UserInputService")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- MENU PRINCIPAL
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 300)
MainFrame.Active = true

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "Okammy Panel"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Active = true

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local AutoJump = Instance.new("TextButton")
AutoJump.Name = "AutoJump"
AutoJump.Parent = MainFrame
AutoJump.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoJump.Position = UDim2.new(0, 10, 0, 55)
AutoJump.Size = UDim2.new(0, 200, 0, 30)
AutoJump.Font = Enum.Font.Gotham
AutoJump.Text = "Auto Jump"
AutoJump.TextColor3 = Color3.fromRGB(255, 255, 255)

local AutoCrouch = Instance.new("TextButton")
AutoCrouch.Name = "AutoCrouch"
AutoCrouch.Parent = MainFrame
AutoCrouch.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoCrouch.Position = UDim2.new(0, 10, 0, 95)
AutoCrouch.Size = UDim2.new(0, 200, 0, 30)
AutoCrouch.Font = Enum.Font.Gotham
AutoCrouch.Text = "Auto Crouch"
AutoCrouch.TextColor3 = Color3.fromRGB(255, 255, 255)

local Speed = Instance.new("TextButton")
Speed.Name = "Speed"
Speed.Parent = MainFrame
Speed.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Speed.Position = UDim2.new(0, 10, 0, 135)
Speed.Size = UDim2.new(0, 200, 0, 30)
Speed.Font = Enum.Font.Gotham
Speed.Text = "Speed"
Speed.TextColor3 = Color3.fromRGB(255, 255, 255)

local AutoFarm = Instance.new("TextButton")
AutoFarm.Name = "AutoFarm"
AutoFarm.Parent = MainFrame
AutoFarm.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoFarm.Position = UDim2.new(0, 10, 0, 175)
AutoFarm.Size = UDim2.new(0, 200, 0, 30)
AutoFarm.Font = Enum.Font.Gotham
AutoFarm.Text = "Auto Farm"
AutoFarm.TextColor3 = Color3.fromRGB(255, 255, 255)

local AutoRescue = Instance.new("TextButton")
AutoRescue.Name = "AutoRescue"
AutoRescue.Parent = MainFrame
AutoRescue.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoRescue.Position = UDim2.new(0, 10, 0, 215)
AutoRescue.Size = UDim2.new(0, 200, 0, 30)
AutoRescue.Font = Enum.Font.Gotham
AutoRescue.Text = "Auto Rescue"
AutoRescue.TextColor3 = Color3.fromRGB(255, 255, 255)

-- BOTÃO FLUTUANTE
local FloatingButton = Instance.new("Frame")
FloatingButton.Name = "FloatingButton"
FloatingButton.Parent = ScreenGui
FloatingButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FloatingButton.Position = UDim2.new(0.02, 0, 0.5, 0)
FloatingButton.Size = UDim2.new(0, 60, 0, 60)
FloatingButton.Visible = false

local MonsterLogo = Instance.new("TextLabel")
MonsterLogo.Name = "MonsterLogo"
MonsterLogo.Parent = FloatingButton
MonsterLogo.BackgroundTransparency = 1
MonsterLogo.Size = UDim2.new(1, 0, 1, 0)
MonsterLogo.Font = Enum.Font.GothamBold
MonsterLogo.Text = "M"
MonsterLogo.TextColor3 = Color3.fromRGB(0, 255, 0)
MonsterLogo.TextSize = 36

local RingText = Instance.new("TextLabel")
RingText.Name = "RingText"
RingText.Parent = FloatingButton
RingText.BackgroundTransparency = 1
RingText.Size = UDim2.new(1, 0, 1, 0)
RingText.Font = Enum.Font.GothamBold
RingText.Text = "MONSTER • MONSTER • MONSTER • MONSTER • "
RingText.TextColor3 = Color3.fromRGB(0, 255, 0)
RingText.TextSize = 14

-- ARRASTAR O MENU!
local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- VARIÁVEIS DO JOGO
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

local autoJumpEnabled = false
local autoCrouchEnabled = false
local speedEnabled = false
local speedOriginal = Humanoid.WalkSpeed

-- AUTO JUMP
task.spawn(function()
    while true do
        task.wait(0.1)
        if autoJumpEnabled and Humanoid and Humanoid.Health > 0 then
            if Humanoid.FloorMaterial ~= Enum.Material.Air then
                Humanoid.Jump = true
            end
        end
    end
end)

-- AUTO CROUCH
task.spawn(function()
    while true do
        task.wait(0.15)
        if autoCrouchEnabled and Humanoid and Humanoid.Health > 0 then
            Humanoid.Crouching = true
        end
    end
end)

-- ROTAÇÃO DO TEXTO MONSTER
task.spawn(function()
    local rot = 0
    while true do
        task.wait(0.05)
        rot += 1
        RingText.Rotation = rot
    end
end)

-- FUNÇÕES DOS BOTÕES
AutoJump.Activated:Connect(function()
    autoJumpEnabled = not autoJumpEnabled
    AutoJump.BackgroundColor3 = autoJumpEnabled and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(45, 45, 45)
    print("Auto Jump:", autoJumpEnabled and "Ligado" or "Desligado")
end)

AutoCrouch.Activated:Connect(function()
    autoCrouchEnabled = not autoCrouchEnabled
    AutoCrouch.BackgroundColor3 = autoCrouchEnabled and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(45, 45, 45)
    print("Auto Crouch:", autoCrouchEnabled and "Ligado" or "Desligado")
end)

Speed.Activated:Connect(function()
    speedEnabled = not speedEnabled
    Speed.BackgroundColor3 = speedEnabled and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(45, 45, 45)
    print("Speed:", speedEnabled and "Ligado" or "Desligado")

    if speedEnabled then
        Humanoid.WalkSpeed = speedOriginal * 3
    else
        Humanoid.WalkSpeed = speedOriginal
    end
end)

AutoFarm.Activated:Connect(function()
    print("Clicou no Auto Farm!")
end)

AutoRescue.Activated:Connect(function()
    print("Clicou no Auto Rescue!")
end)

-- BOTÃO X PRA FECHAR
CloseButton.Activated:Connect(function()
    MainFrame.Visible = false
    FloatingButton.Visible = true
end)

-- ABRIR PELO BOTÃO FLUTUANTE
FloatingButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        MainFrame.Visible = true
        FloatingButton.Visible = false
    end
end)

-- ATUALIZAR QUANDO RESPAWNAR
LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = Character:WaitForChild("Humanoid")
    speedOriginal = Humanoid.WalkSpeed

    if speedEnabled then
        Humanoid.WalkSpeed = speedOriginal * 3
    end
end)

print("Okammy Panel Carregado! ✅")
