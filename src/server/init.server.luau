print("Hello world, from server!")

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("Config"):WaitForChild("GameConfig"))

local RemotesService = require(script:WaitForChild("Services"):WaitForChild("RemotesService"))
local LobbyService = require(script:WaitForChild("Services"):WaitForChild("LobbyService"))
local EnvironmentService = require(script:WaitForChild("Services"):WaitForChild("EnvironmentService"))

local remotes = RemotesService.init()
LobbyService.init(remotes)
EnvironmentService.init(remotes)

print(("[Server] %s bootstrap complete"):format(GameConfig.ExperienceName))
