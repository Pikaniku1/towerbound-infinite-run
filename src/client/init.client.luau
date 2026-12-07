print("Hello world, from client!")

local LobbyController = require(script:WaitForChild("Controllers"):WaitForChild("LobbyController"))
local EnvironmentController = require(script:WaitForChild("Controllers"):WaitForChild("EnvironmentController"))

LobbyController.init()
EnvironmentController.init()
