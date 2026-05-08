--!strict
-- Server entry point. Rojo mounts this folder under ServerScriptService.Server.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Greet = require(Shared:WaitForChild("Greet"))

print(Greet("server"))

Players.PlayerAdded:Connect(function(player: Player)
	print(Greet(player.Name))
end)
