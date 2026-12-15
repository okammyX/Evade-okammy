-- Okammy Painel
-- painel by okammy

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local AutoJump = Instance.new("TextButton")
local AutoCrouch = Instance.new("TextButton")
local Speed = Instance.new("TextButton")
local AutoFarm = Instance.new("TextButton")
local AutoRescue = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 300)

Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "Okammy Panel"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)

AutoJump.Name = "AutoJump"
AutoJump.Parent = MainFrame
AutoJump.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoJump.Position = UDim2.new(0, 10, 0, 55)
AutoJump.Size = UDim2.new(0, 200, 0, 30)
AutoJump.Font = Enum.Font.Gotham
AutoJump.Text = "Auto Jump"
AutoJump.TextColor3 = Color3.fromRGB(255, 255, 255)

AutoCrouch.Name = "AutoCrouch"
AutoCrouch.Parent = MainFrame
AutoCrouch.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoCrouch.Position = UDim2.new(0, 10, 0, 95)
AutoCrouch.Size = UDim2.new(0, 200, 0, 30)
AutoCrouch.Font = Enum.Font.Gotham
AutoCrouch.Text = "Auto Crouch"
AutoCrouch.TextColor3 = Color3.fromRGB(255, 255, 255)

Speed.Name = "Speed"
Speed.Parent = MainFrame
Speed.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Speed.Position = UDim2.new(0, 10, 0, 135)
Speed.Size = UDim2.new(0, 200, 0, 30)
Speed.Font = Enum.Font.Gotham
Speed.Text = "Speed"
Speed.TextColor3 = Color3.fromRGB(255, 255, 255)

AutoFarm.Name = "AutoFarm"
AutoFarm.Parent = MainFrame
AutoFarm.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoFarm.Position = UDim2.new(0, 10, 0, 175)
AutoFarm.Size = UDim2.new(0, 200, 0, 30)
AutoFarm.Font = Enum.Font.Gotham
AutoFarm.Text = "Auto Farm"
AutoFarm.TextColor3 = Color3.fromRGB(255, 255, 255)

AutoRescue.Name = "AutoRescue"
AutoRescue.Parent = MainFrame
AutoRescue.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AutoRescue.Position = UDim2.new(0, 10, 0, 215)
AutoRescue.Size = UDim2.new(0, 200, 0, 30)
AutoRescue.Font = Enum.Font.Gotham
AutoRescue.Text = "Auto Rescue"
AutoRescue.TextColor3 = Color3.fromRGB(255, 255, 255)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

AutoJump.Activated:Connect(function()
    print("Clicou no Auto Jump!")
    Humanoid.JumpPower = 100
end)

AutoCrouch.Activated:Connect(function()
    print("Clicou no Auto Crouch!")
    Humanoid.Crouching = true
end)

Speed.Activated:Connect(function()
    print("Clicou no Speed!")
    local velocidadeAtual = Humanoid.WalkSpeed
    Humanoid.WalkSpeed = velocidadeAtual * 3
end)

AutoFarm.Activated:Connect(function()
    print("Clicou no Auto Farm!")
end)

AutoRescue.Activated:Connect(function()
    print("Clicou no Auto Rescue!")
end)

print("Okammy Panel Carregado! ✅")
