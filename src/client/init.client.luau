--!strict
-- Client entry point. Rojo mounts this folder under StarterPlayer.StarterPlayerScripts.Client.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Greet = require(Shared:WaitForChild("Greet"))

print(Greet("client"))
