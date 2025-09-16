local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remoteTP = Instance.new("RemoteEvent")
remoteTP.Name = "TeleportToBase"
remoteTP.Parent = ReplicatedStorage

local remoteSteal = Instance.new("RemoteEvent")
remoteSteal.Name = "PlayerStole"
remoteSteal.Parent = ReplicatedStorage

-- Cambia por la parte que representa la base en tu mapa
local basePart = workspace:WaitForChild("point")

remoteTP.OnServerEvent:Connect(function(player)
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") and basePart then
        character.HumanoidRootPart.CFrame = basePart.CFrame + Vector3.new(0, 5, 0)
    end
end)
