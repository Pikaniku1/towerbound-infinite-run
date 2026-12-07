--!strict
-- Presentation-only controller for the server-authoritative environment
-- state. Shows a small badge with the current time of day and weather.
-- It never decides or changes the state: it only renders what the server
-- replicates through EnvironmentStateUpdate.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local RemoteNames = require(Shared:WaitForChild("Remotes"):WaitForChild("RemoteNames"))

local EnvironmentController = {}

local TIME_LABELS: { [string]: string } = {
	Morning = "Morning",
	Noon = "Noon",
	Evening = "Evening",
	Night = "Night",
}

local WEATHER_LABELS: { [string]: string } = {
	Clear = "Clear",
	Cloudy = "Cloudy",
	Rain = "Rain",
	Fog = "Fog",
}

local TIME_ACCENTS: { [string]: Color3 } = {
	Morning = Color3.fromRGB(245, 196, 81),
	Noon = Color3.fromRGB(244, 240, 255),
	Evening = Color3.fromRGB(244, 156, 76),
	Night = Color3.fromRGB(139, 92, 246),
}

function EnvironmentController.init()
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "EnvironmentHud"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui

	local badge = Instance.new("Frame")
	badge.Name = "Badge"
	badge.AnchorPoint = Vector2.new(1, 0)
	badge.Position = UDim2.new(1, -12, 0, 10)
	badge.Size = UDim2.fromOffset(184, 26)
	badge.BackgroundColor3 = Color3.fromRGB(23, 21, 47)
	badge.BackgroundTransparency = 0.18
	badge.BorderSizePixel = 0
	badge.Parent = screenGui

	local dot = Instance.new("Frame")
	dot.Name = "StateDot"
	dot.Position = UDim2.fromOffset(6, 7)
	dot.Size = UDim2.fromOffset(10, 10)
	dot.BackgroundColor3 = Color3.fromRGB(245, 196, 81)
	dot.BorderSizePixel = 0
	dot.Parent = badge

	local label = Instance.new("TextLabel")
	label.Name = "StateLabel"
	label.Position = UDim2.fromOffset(22, 0)
	label.Size = UDim2.new(1, -26, 1, 0)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextColor3 = Color3.fromRGB(244, 240, 255)
	label.Text = "Environment..."
	label.Parent = badge

	task.spawn(function()
		local remotesFolder = ReplicatedStorage:WaitForChild("Remotes")
		local stateRemote = remotesFolder:WaitForChild(RemoteNames.EnvironmentStateUpdate) :: RemoteEvent

		stateRemote.OnClientEvent:Connect(function(payload: unknown)
			if typeof(payload) ~= "table" then
				return
			end

			local time = (payload :: any).time
			local weather = (payload :: any).weather
			if typeof(time) ~= "string" or typeof(weather) ~= "string" then
				return
			end

			local timeLabel = TIME_LABELS[time]
			local weatherLabel = WEATHER_LABELS[weather]
			if not timeLabel or not weatherLabel then
				return
			end

			label.Text = ("%s · %s"):format(timeLabel, weatherLabel)
			dot.BackgroundColor3 = TIME_ACCENTS[time] or dot.BackgroundColor3
		end)
	end)
end

return EnvironmentController
