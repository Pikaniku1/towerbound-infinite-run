--!strict
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local EnvironmentConfig = require(Shared:WaitForChild("Config"):WaitForChild("EnvironmentConfig"))

local EnvironmentService = {}

-- Typed, indexable views of the preset tables so dynamic lookups by state
-- name stay strict-safe.
local TimePresets = EnvironmentConfig.TimePresets :: { [string]: EnvironmentConfig.TimePreset }
local WeatherPresets = EnvironmentConfig.WeatherPresets :: { [string]: EnvironmentConfig.WeatherPreset }

local TWEEN_INFO = TweenInfo.new(EnvironmentConfig.TransitionSeconds, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

local function getOrCreateInstance<T>(parent: Instance, className: string, name: string): T
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA(className) then
		return existing :: any
	end
	for _, child in parent:GetChildren() do
		if child:IsA(className) and child.Name == name then
			return child :: any
		end
	end
	local instance = Instance.new(className)
	instance.Name = name
	instance.Parent = parent
	return instance :: any
end

local function getOrCreateFolder(parent: Instance, name: string): Folder
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA("Folder") then
		return existing
	end
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = parent
	return folder
end

local function normalizeTime(name: unknown): string?
	if typeof(name) ~= "string" then
		return nil
	end
	if TimePresets[name] then
		return name
	end
	return nil
end

local function normalizeWeather(name: unknown): string?
	if typeof(name) ~= "string" then
		return nil
	end
	if WeatherPresets[name] then
		return name
	end
	return nil
end

function EnvironmentService.init(remotes)
	local atmosphere = getOrCreateInstance(Lighting, "Atmosphere", "LobbyAtmosphere") :: Atmosphere
	local colorCorrection = getOrCreateInstance(Lighting, "ColorCorrectionEffect", "LobbyColorCorrection") :: ColorCorrectionEffect
	local bloom = getOrCreateInstance(Lighting, "BloomEffect", "LobbyBloom") :: BloomEffect
	local clouds = getOrCreateInstance(Workspace.Terrain, "Clouds", "LobbyClouds") :: Clouds

	local debugFolder = getOrCreateFolder(Workspace, "EnvironmentDebug")
	local timeValue = debugFolder:FindFirstChild("TimeOverride")
	if not timeValue or not timeValue:IsA("StringValue") then
		local sv = Instance.new("StringValue")
		sv.Name = "TimeOverride"
		sv.Value = ""
		sv.Parent = debugFolder
		timeValue = sv
	end
	local weatherValue = debugFolder:FindFirstChild("WeatherOverride")
	if not weatherValue or not weatherValue:IsA("StringValue") then
		local sv = Instance.new("StringValue")
		sv.Name = "WeatherOverride"
		sv.Value = ""
		sv.Parent = debugFolder
		weatherValue = sv
	end

	local rainFolder = getOrCreateFolder(Workspace, "EnvironmentEffects")
	local rainEmitterPart = rainFolder:FindFirstChild("RainEmitter")
	if not rainEmitterPart or not rainEmitterPart:IsA("Part") then
		local p = Instance.new("Part")
		p.Name = "RainEmitter"
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.Transparency = 1
		p.Size = Vector3.new(108, 1, 84)
		p.Position = Vector3.new(0, 28, 0)
		p.Parent = rainFolder
		rainEmitterPart = p
	end
	local rainEmitter = rainEmitterPart:FindFirstChild("Rain")
	if not rainEmitter or not rainEmitter:IsA("ParticleEmitter") then
		local pe = Instance.new("ParticleEmitter")
		pe.Name = "Rain"
		pe.Enabled = false
		pe.Rate = 0
		pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		pe.Color = ColorSequence.new(Color3.fromRGB(180, 205, 225))
		pe.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.4),
			NumberSequenceKeypoint.new(1, 0.8),
		})
		pe.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.1),
			NumberSequenceKeypoint.new(1, 0.1),
		})
		pe.Lifetime = NumberRange.new(0.8, 1.1)
		pe.Speed = NumberRange.new(35, 45)
		pe.Acceleration = Vector3.new(0, -10, 0)
		pe.EmissionDirection = Enum.NormalId.Bottom
		pe.Orientation = Enum.ParticleOrientation.FacingCamera
		pe.SpreadAngle = Vector2.new(3, 3)
		pe.Parent = rainEmitterPart
		rainEmitter = pe
	end

	local state = {
		time = "Morning",
		weather = "Clear",
	}

	local function applyWeatherOnRain(enabled: boolean, rate: number)
		rainEmitter.Enabled = enabled
		rainEmitter.Rate = if enabled then rate else 0
	end

	local function getEffectiveTargets(timeName: string, weatherName: string)
		local timePreset = TimePresets[timeName]
		local weatherPreset = WeatherPresets[weatherName]
		local darken = weatherPreset.ambientDarken
		local ambient = Color3.new(
			math.clamp(timePreset.ambient.R - darken, 0, 1),
			math.clamp(timePreset.ambient.G - darken, 0, 1),
			math.clamp(timePreset.ambient.B - darken, 0, 1)
		)
		local outdoorAmbient = Color3.new(
			math.clamp(timePreset.outdoorAmbient.R - darken, 0, 1),
			math.clamp(timePreset.outdoorAmbient.G - darken, 0, 1),
			math.clamp(timePreset.outdoorAmbient.B - darken, 0, 1)
		)

		local fogEnd = if weatherPreset.fogEnd > 0 then math.min(timePreset.fogEnd, weatherPreset.fogEnd) else timePreset.fogEnd
		local fogStart = math.max(timePreset.fogStart, weatherPreset.fogStart)
		local density = math.clamp(timePreset.atmosphere.density + weatherPreset.atmosphereDensity, 0, 1)
		local haze = math.clamp(timePreset.atmosphere.haze + weatherPreset.atmosphereHaze, 0, 10)

		return {
			lighting = {
				ClockTime = timePreset.clockTime,
				Brightness = timePreset.brightness,
				Ambient = ambient,
				OutdoorAmbient = outdoorAmbient,
				FogEnd = fogEnd,
				FogStart = fogStart,
				ColorShift_Top = timePreset.colorShiftTop or Color3.new(0, 0, 0),
				ColorShift_Bottom = timePreset.colorShiftBottom or Color3.new(0, 0, 0),
			},
			colorCorrection = {
				Brightness = timePreset.colorCorrection.brightness,
				Contrast = timePreset.colorCorrection.contrast,
				Saturation = timePreset.colorCorrection.saturation,
				TintColor = timePreset.colorCorrection.tintColor,
			},
			atmosphere = {
				Density = density,
				Offset = timePreset.atmosphere.offset,
				Color = weatherPreset.atmosphereColor or timePreset.atmosphere.color,
				Decay = timePreset.atmosphere.decay,
				Glare = timePreset.atmosphere.glare,
				Haze = haze,
			},
			bloom = {
				Intensity = timePreset.bloom.intensity,
				Size = timePreset.bloom.size,
				Threshold = timePreset.bloom.threshold,
			},
			clouds = {
				Cover = weatherPreset.cloudCover or 0.3,
			},
			rain = {
				enabled = weatherPreset.rainEnabled,
				rate = weatherPreset.rainRate,
			},
		}
	end

	local activeTweens: { Tween } = {}
	local function cancelTweens()
		for _, tween in activeTweens do
			tween:Cancel()
		end
		table.clear(activeTweens)
	end

	local function tweenTo(timeName: string, weatherName: string)
		cancelTweens()
		local targets = getEffectiveTargets(timeName, weatherName)
		local tweens = {
			TweenService:Create(Lighting, TWEEN_INFO, targets.lighting),
			TweenService:Create(colorCorrection, TWEEN_INFO, targets.colorCorrection),
			TweenService:Create(atmosphere, TWEEN_INFO, targets.atmosphere),
			TweenService:Create(bloom, TWEEN_INFO, targets.bloom),
			TweenService:Create(clouds, TWEEN_INFO, targets.clouds),
		}
		for _, tween in tweens do
			table.insert(activeTweens, tween)
			tween:Play()
		end
		applyWeatherOnRain(targets.rain.enabled, targets.rain.rate)
	end

	local function replicate()
		remotes.EnvironmentStateUpdate:FireAllClients({
			time = state.time,
			weather = state.weather,
		})
	end

	local function setState(timeName: string, weatherName: string)
		state.time = timeName
		state.weather = weatherName
		tweenTo(timeName, weatherName)
		replicate()
		print(("[EnvironmentService] State: %s / %s"):format(timeName, weatherName))
	end

	function EnvironmentService.getState()
		return { time = state.time, weather = state.weather }
	end

	Players.PlayerAdded:Connect(function(player: Player)
		local function sendState()
			remotes.EnvironmentStateUpdate:FireClient(player, {
				time = state.time,
				weather = state.weather,
			})
		end

		-- Fire immediately and once more after a short delay: the client may
		-- still be booting when the first event arrives, and the badge must
		-- not wait for the next 90 s cycle tick to show the correct state.
		sendState()
		task.delay(2, function()
			if player.Parent then
				sendState()
			end
		end)
	end)

	-- Apply initial state immediately (no long tween on boot).
	Lighting.EnvironmentDiffuseScale = 1
	Lighting.EnvironmentSpecularScale = 1
	local initial = getEffectiveTargets(state.time, state.weather)
	for prop, value in initial.lighting do
		(Lighting :: any)[prop] = value
	end
	for prop, value in initial.colorCorrection do
		(colorCorrection :: any)[prop] = value
	end
	for prop, value in initial.atmosphere do
		(atmosphere :: any)[prop] = value
	end
	for prop, value in initial.bloom do
		(bloom :: any)[prop] = value
	end
	for prop, value in initial.clouds do
		(clouds :: any)[prop] = value
	end
	applyWeatherOnRain(initial.rain.enabled, initial.rain.rate)
	replicate()

	task.spawn(function()
		local timeIndex = 1
		local weatherIndex = 1
		local timeAccumulator = 0
		local weatherAccumulator = 0
		local last = os.clock()
		while true do
			task.wait(1)
			local now = os.clock()
			local dt = now - last
			last = now

			local forcedTime = normalizeTime((timeValue :: StringValue).Value)
			local forcedWeather = normalizeWeather((weatherValue :: StringValue).Value)

			if forcedTime or forcedWeather then
				local desiredTime = forcedTime or state.time
				local desiredWeather = forcedWeather or state.weather
				if desiredTime ~= state.time or desiredWeather ~= state.weather then
					setState(desiredTime, desiredWeather)
				end
				timeAccumulator = 0
				weatherAccumulator = 0
				continue
			end

			timeAccumulator += dt
			weatherAccumulator += dt

			local changed = false
			if timeAccumulator >= EnvironmentConfig.TimeDurationSeconds then
				timeAccumulator = 0
				timeIndex += 1
				if timeIndex > #EnvironmentConfig.TimeOrder then
					timeIndex = 1
				end
				state.time = EnvironmentConfig.TimeOrder[timeIndex]
				changed = true
			end

			if weatherAccumulator >= EnvironmentConfig.WeatherDurationSeconds then
				weatherAccumulator = 0
				weatherIndex += 1
				if weatherIndex > #EnvironmentConfig.WeatherOrder then
					weatherIndex = 1
				end
				state.weather = EnvironmentConfig.WeatherOrder[weatherIndex]
				changed = true
			end

			if changed then
				setState(state.time, state.weather)
			end
		end
	end)

	if RunService:IsStudio() then
		print("[EnvironmentService] Studio overrides available: Workspace/EnvironmentDebug TimeOverride/WeatherOverride")
	end

	print("[EnvironmentService] Ready")
end

return EnvironmentService
