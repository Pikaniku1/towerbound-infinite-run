--!strict
-- Low-level helpers and the shared art palette for the Towerbound voxel lobby.
-- Server-side only: used by the lobby builders under src/server/Builders.

local VoxelKit = {}

export type PartSpec = {
	name: string,
	pos: Vector3,
	size: Vector3,
	color: Color3?,
	material: Enum.Material?,
	shape: Enum.PartType?,
	rot: Vector3?,
	canCollide: boolean?,
	transparency: number?,
}

export type SignSpec = {
	name: string,
	pos: Vector3,
	width: number,
	height: number,
	title: string,
	subtitle: string?,
	titleColor: Color3?,
	subtitleColor: Color3?,
	accent: Color3?,
	maxDistance: number?,
}

-- Restrained voxel fantasy palette, aligned with the masterplan UI tokens
-- (deep indigo, arcane violet, cyan, reward gold, warm white).
VoxelKit.Colors = {
	StoneBase = Color3.fromRGB(96, 102, 122),
	StoneDark = Color3.fromRGB(70, 76, 94),
	StoneDeep = Color3.fromRGB(50, 55, 72),
	StoneLight = Color3.fromRGB(132, 138, 156),
	StoneTrim = Color3.fromRGB(158, 162, 178),
	Timber = Color3.fromRGB(118, 84, 54),
	TimberDark = Color3.fromRGB(82, 56, 36),
	Parchment = Color3.fromRGB(232, 220, 190),
	Indigo = Color3.fromRGB(23, 21, 47),
	Violet = Color3.fromRGB(139, 92, 246),
	Cyan = Color3.fromRGB(86, 216, 232),
	CyanDark = Color3.fromRGB(36, 118, 138),
	Emerald = Color3.fromRGB(92, 192, 134),
	Ember = Color3.fromRGB(244, 156, 76),
	Gold = Color3.fromRGB(245, 196, 81),
	GoldDark = Color3.fromRGB(188, 146, 60),
	Coral = Color3.fromRGB(236, 104, 104),
	Ivory = Color3.fromRGB(244, 240, 255),
	Steel = Color3.fromRGB(124, 132, 150),
	SteelLight = Color3.fromRGB(198, 204, 216),
	Iron = Color3.fromRGB(60, 64, 82),
	Leather = Color3.fromRGB(128, 88, 54),
	LeatherDark = Color3.fromRGB(88, 60, 38),
	Skin = Color3.fromRGB(216, 176, 134),
	RangerGreen = Color3.fromRGB(76, 134, 94),
	RangerGreenDark = Color3.fromRGB(52, 98, 70),
	MageRobe = Color3.fromRGB(82, 70, 156),
	MageRobeDark = Color3.fromRGB(58, 49, 116),
	NearBlack = Color3.fromRGB(24, 24, 30),
}

-- Create a model with an invisible root part used as the pivot, so that
-- placeModel can position a whole prop from a single ground point while
-- preserving any rotated sub-parts.
function VoxelKit.newModel(name: string): Model
	local model = Instance.new("Model")
	model.Name = name

	local root = VoxelKit.part(model, {
		name = "Root",
		pos = Vector3.zero,
		size = Vector3.new(0.2, 0.2, 0.2),
		canCollide = false,
		transparency = 1,
	})
	model.PrimaryPart = root
	return model
end

function VoxelKit.placeModel(model: Model, parent: Instance, pos: Vector3): Model
	model.Parent = parent
	model:PivotTo(CFrame.new(pos))
	return model
end

function VoxelKit.attach(model: Model, parent: Instance): Model
	model.Parent = parent
	return model
end

-- Build one anchored voxel part. Parts are anchored by default and keep
-- collision unless canCollide is explicitly false (which also disables
-- query and touch so pure decorations never block navigation).
function VoxelKit.part(parent: Instance, spec: PartSpec): Part
	local part = Instance.new("Part")
	part.Name = spec.name
	part.Size = spec.size
	part.Shape = spec.shape or Enum.PartType.Block
	part.Material = spec.material or Enum.Material.SmoothPlastic
	part.Color = spec.color or VoxelKit.Colors.StoneBase
	part.Anchored = true
	part.Transparency = spec.transparency or 0
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth

	if spec.canCollide == false then
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
	end

	part.CFrame = CFrame.new(spec.pos)
	if spec.rot then
		part.CFrame = CFrame.new(spec.pos)
			* CFrame.fromEulerAnglesXYZ(math.rad(spec.rot.X), math.rad(spec.rot.Y), math.rad(spec.rot.Z))
	end

	part.Parent = parent
	return part
end

-- PointLight parented to a part; the position is relative to that part.
function VoxelKit.light(
	parent: BasePart,
	name: string,
	pos: Vector3,
	color: Color3,
	brightness: number,
	range: number
): PointLight
	local light = Instance.new("PointLight")
	light.Name = name
	light.Position = pos
	light.Color = color
	light.Brightness = brightness
	light.Range = range
	light.Shadows = false
	light.Parent = parent
	return light
end

-- Small bounded sparkle emitter for magical accents.
function VoxelKit.sparkles(parent: BasePart, name: string, color: Color3, rate: number): ParticleEmitter
	local emitter = Instance.new("ParticleEmitter")
	emitter.Name = name
	emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	emitter.Color = ColorSequence.new(color)
	emitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.2),
		NumberSequenceKeypoint.new(1, 1),
	})
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.3),
		NumberSequenceKeypoint.new(1, 0.1),
	})
	emitter.Lifetime = NumberRange.new(0.8, 1.6)
	emitter.Rate = rate
	emitter.Speed = NumberRange.new(0.4, 1.0)
	emitter.SpreadAngle = Vector2.new(25, 25)
	emitter.EmissionDirection = Enum.NormalId.Top
	emitter.LightEmission = 0.6
	emitter.Enabled = true
	emitter.Parent = parent
	return emitter
end

-- Framed world-space sign: a billboard on an invisible anchor part.
function VoxelKit.sign(parent: Instance, spec: SignSpec): BillboardGui
	local anchor = VoxelKit.part(parent, {
		name = spec.name .. "Anchor",
		pos = spec.pos,
		size = Vector3.new(0.3, 0.3, 0.3),
		canCollide = false,
		transparency = 1,
	})

	local gui = Instance.new("BillboardGui")
	gui.Name = spec.name
	gui.Size = UDim2.fromOffset(spec.width, spec.height)
	gui.AlwaysOnTop = true
	gui.MaxDistance = spec.maxDistance or 90
	gui.Parent = anchor

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.fromScale(1, 1)
	panel.BackgroundColor3 = VoxelKit.Colors.Indigo
	panel.BackgroundTransparency = 0.25
	panel.BorderSizePixel = 0
	panel.Parent = gui

	local stroke = Instance.new("UIStroke")
	stroke.Color = spec.accent or VoxelKit.Colors.Gold
	stroke.Thickness = 2
	stroke.Parent = panel

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.AnchorPoint = Vector2.new(0.5, 0.5)
	title.Position = UDim2.fromScale(0.5, 0.5)
	title.Size = UDim2.fromScale(1, 1)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextScaled = true
	title.TextColor3 = spec.titleColor or VoxelKit.Colors.Ivory
	title.Text = spec.title
	title.Parent = panel

	if spec.subtitle then
		title.Size = UDim2.fromScale(1, 0.55)
		title.Position = UDim2.fromScale(0.5, 0.27)

		local subtitle = Instance.new("TextLabel")
		subtitle.Name = "Subtitle"
		subtitle.AnchorPoint = Vector2.new(0.5, 0.5)
		subtitle.Position = UDim2.fromScale(0.5, 0.76)
		subtitle.Size = UDim2.fromScale(1, 0.4)
		subtitle.BackgroundTransparency = 1
		subtitle.Font = Enum.Font.Gotham
		subtitle.TextScaled = true
		subtitle.TextColor3 = spec.subtitleColor or VoxelKit.Colors.Cyan
		subtitle.Text = spec.subtitle
		subtitle.Parent = panel
	end

	return gui
end

return VoxelKit
