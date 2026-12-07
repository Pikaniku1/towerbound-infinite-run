--!strict

export type TimePreset = {
	name: string,
	clockTime: number,
	brightness: number,
	ambient: Color3,
	outdoorAmbient: Color3,
	fogEnd: number,
	fogStart: number,
	colorShiftTop: Color3?,
	colorShiftBottom: Color3?,
	colorCorrection: {
		brightness: number,
		contrast: number,
		saturation: number,
		tintColor: Color3,
	},
	atmosphere: {
		density: number,
		offset: number,
		color: Color3,
		decay: Color3,
		glare: number,
		haze: number,
	},
	bloom: {
		intensity: number,
		size: number,
		threshold: number,
	},
}

export type WeatherPreset = {
	name: string,
	fogEnd: number,
	fogStart: number,
	atmosphereDensity: number,
	atmosphereHaze: number,
	atmosphereColor: Color3?,
	cloudCover: number?,
	rainEnabled: boolean,
	rainRate: number,
	ambientDarken: number,
}

local EnvironmentConfig = {}

EnvironmentConfig.TimeOrder = { "Morning", "Noon", "Evening", "Night" }
EnvironmentConfig.WeatherOrder = { "Clear", "Cloudy", "Rain", "Fog" }

EnvironmentConfig.TimeDurationSeconds = 90
EnvironmentConfig.WeatherDurationSeconds = 75
EnvironmentConfig.TransitionSeconds = 8

EnvironmentConfig.TimePresets = {
	Morning = {
		name = "Morning",
		clockTime = 7.5,
		brightness = 2.2,
		ambient = Color3.fromRGB(150, 140, 130),
		outdoorAmbient = Color3.fromRGB(170, 160, 145),
		fogEnd = 900,
		fogStart = 0,
		colorShiftTop = Color3.fromRGB(255, 214, 170),
		colorShiftBottom = Color3.fromRGB(180, 140, 120),
		colorCorrection = {
			brightness = 0.03,
			contrast = 0.05,
			saturation = 0.08,
			tintColor = Color3.fromRGB(255, 244, 228),
		},
		atmosphere = {
			density = 0.28,
			offset = 0.2,
			color = Color3.fromRGB(255, 226, 196),
			decay = Color3.fromRGB(190, 170, 150),
			glare = 0.2,
			haze = 1.2,
		},
		bloom = {
			intensity = 0.35,
			size = 24,
			threshold = 1.2,
		},
	},
	Noon = {
		name = "Noon",
		clockTime = 13.5,
		brightness = 2.8,
		ambient = Color3.fromRGB(165, 170, 180),
		outdoorAmbient = Color3.fromRGB(190, 195, 205),
		fogEnd = 1200,
		fogStart = 0,
		colorShiftTop = Color3.fromRGB(210, 225, 255),
		colorShiftBottom = Color3.fromRGB(170, 170, 160),
		colorCorrection = {
			brightness = 0.02,
			contrast = 0.03,
			saturation = 0.02,
			tintColor = Color3.fromRGB(255, 252, 245),
		},
		atmosphere = {
			density = 0.2,
			offset = 0.15,
			color = Color3.fromRGB(199, 220, 235),
			decay = Color3.fromRGB(160, 170, 180),
			glare = 0.1,
			haze = 0.8,
		},
		bloom = {
			intensity = 0.2,
			size = 20,
			threshold = 1.4,
		},
	},
	Evening = {
		name = "Evening",
		clockTime = 18.2,
		brightness = 2.0,
		ambient = Color3.fromRGB(145, 120, 110),
		outdoorAmbient = Color3.fromRGB(170, 130, 105),
		fogEnd = 850,
		fogStart = 0,
		colorShiftTop = Color3.fromRGB(255, 170, 110),
		colorShiftBottom = Color3.fromRGB(170, 100, 90),
		colorCorrection = {
			brightness = 0.01,
			contrast = 0.08,
			saturation = 0.12,
			tintColor = Color3.fromRGB(255, 220, 190),
		},
		atmosphere = {
			density = 0.32,
			offset = 0.22,
			color = Color3.fromRGB(255, 190, 140),
			decay = Color3.fromRGB(170, 120, 100),
			glare = 0.25,
			haze = 1.5,
		},
		bloom = {
			intensity = 0.4,
			size = 24,
			threshold = 1.1,
		},
	},
	Night = {
		name = "Night",
		clockTime = 23.5,
		brightness = 1.2,
		ambient = Color3.fromRGB(70, 85, 120),
		outdoorAmbient = Color3.fromRGB(60, 75, 110),
		fogEnd = 700,
		fogStart = 0,
		colorShiftTop = Color3.fromRGB(90, 120, 190),
		colorShiftBottom = Color3.fromRGB(40, 50, 80),
		colorCorrection = {
			brightness = -0.02,
			contrast = 0.1,
			saturation = -0.05,
			tintColor = Color3.fromRGB(170, 195, 255),
		},
		atmosphere = {
			density = 0.35,
			offset = 0.25,
			color = Color3.fromRGB(120, 150, 200),
			decay = Color3.fromRGB(70, 90, 130),
			glare = 0.1,
			haze = 1.8,
		},
		bloom = {
			intensity = 0.45,
			size = 26,
			threshold = 0.9,
		},
	},
}

EnvironmentConfig.WeatherPresets = {
	Clear = {
		name = "Clear",
		fogEnd = 0,
		fogStart = 0,
		atmosphereDensity = 0,
		atmosphereHaze = 0,
		atmosphereColor = nil,
		cloudCover = 0.2,
		rainEnabled = false,
		rainRate = 0,
		ambientDarken = 0,
	},
	Cloudy = {
		name = "Cloudy",
		fogEnd = 650,
		fogStart = 80,
		atmosphereDensity = 0.08,
		atmosphereHaze = 1.2,
		atmosphereColor = Color3.fromRGB(190, 200, 210),
		cloudCover = 0.75,
		rainEnabled = false,
		rainRate = 0,
		ambientDarken = 0.08,
	},
	Rain = {
		name = "Rain",
		fogEnd = 520,
		fogStart = 40,
		atmosphereDensity = 0.12,
		atmosphereHaze = 1.8,
		atmosphereColor = Color3.fromRGB(160, 175, 190),
		cloudCover = 0.9,
		rainEnabled = true,
		rainRate = 120,
		ambientDarken = 0.12,
	},
	Fog = {
		name = "Fog",
		fogEnd = 260,
		fogStart = 10,
		atmosphereDensity = 0.2,
		atmosphereHaze = 3.5,
		atmosphereColor = Color3.fromRGB(200, 210, 220),
		cloudCover = 0.6,
		rainEnabled = false,
		rainRate = 0,
		ambientDarken = 0.05,
	},
}

return EnvironmentConfig
