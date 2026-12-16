local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        local Character = LocalPlayer.Character
        if Character then
            local Humanoid = Character:FindFirstChild("Humanoid")
            if Humanoid and Humanoid.Health > 0 then
                task.wait(0.1) -- 100ms de espera
                Humanoid.Crouching = true
                task.wait(0.01) -- 10ms de duração
                Humanoid.Crouching = false
            end
        end
    end
end)
