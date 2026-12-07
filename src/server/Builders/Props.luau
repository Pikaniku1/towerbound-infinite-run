--!strict
-- Reusable decorative props for the voxel lobby. Each builder creates a
-- Model whose ground point is the given position.

local VoxelKit = require(script.Parent:WaitForChild("VoxelKit"))

local Props = {}

local C = VoxelKit.Colors

-- Timber supply crate. `size` is the full cube width.
function Props.crate(parent: Instance, pos: Vector3, size: number?): Model
	local s = size or 3
	local half = s / 2
	local model = VoxelKit.newModel("Crate")

	VoxelKit.part(model, {
		name = "Body",
		pos = Vector3.new(0, half - 0.05, 0),
		size = Vector3.new(s, s, s),
		color = C.Timber,
		material = Enum.Material.WoodPlanks,
	})

	for _, sx in { -1, 1 } do
		for _, sz in { -1, 1 } do
			VoxelKit.part(model, {
				name = ("Post_%d_%d"):format(sx, sz),
				pos = Vector3.new(sx * (half - 0.25), half - 0.05, sz * (half - 0.25)),
				size = Vector3.new(0.5, s, 0.5),
				color = C.TimberDark,
				material = Enum.Material.Wood,
			})
		end
	end

	VoxelKit.part(model, {
		name = "BandTop",
		pos = Vector3.new(0, s - 0.2, 0),
		size = Vector3.new(s + 0.2, 0.5, s + 0.2),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "BandBottom",
		pos = Vector3.new(0, 0.2, 0),
		size = Vector3.new(s + 0.2, 0.5, s + 0.2),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

-- Storage barrel with iron bands.
function Props.barrel(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("Barrel")

	VoxelKit.part(model, {
		name = "Body",
		pos = Vector3.new(0, 1.45, 0),
		size = Vector3.new(2.4, 3, 2.4),
		shape = Enum.PartType.Cylinder,
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "RingTop",
		pos = Vector3.new(0, 2.35, 0),
		size = Vector3.new(2.52, 0.4, 2.52),
		shape = Enum.PartType.Cylinder,
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "RingBottom",
		pos = Vector3.new(0, 0.55, 0),
		size = Vector3.new(2.52, 0.4, 2.52),
		shape = Enum.PartType.Cylinder,
		color = C.Iron,
		material = Enum.Material.Metal,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

-- Free-standing lantern post with a warm glow.
function Props.lantern(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("Lantern")

	local post = VoxelKit.part(model, {
		name = "Post",
		pos = Vector3.new(0, 1.45, 0),
		size = Vector3.new(0.5, 3, 0.5),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Base",
		pos = Vector3.new(0, 0.175, 0),
		size = Vector3.new(1.1, 0.4, 1.1),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "CapBottom",
		pos = Vector3.new(0, 2.95, 0),
		size = Vector3.new(1.0, 0.25, 1.0),
		color = C.GoldDark,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Core",
		pos = Vector3.new(0, 3.48, 0),
		size = Vector3.new(0.75, 0.85, 0.75),
		color = C.Ember,
		material = Enum.Material.Neon,
	})
	VoxelKit.part(model, {
		name = "CapTop",
		pos = Vector3.new(0, 4.05, 0),
		size = Vector3.new(1.0, 0.25, 1.0),
		color = C.GoldDark,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Finial",
		pos = Vector3.new(0, 4.28, 0),
		size = Vector3.new(0.3, 0.35, 0.3),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	for _, sx in { -1, 1 } do
		for _, sz in { -1, 1 } do
			VoxelKit.part(model, {
				name = ("Frame_%d_%d"):format(sx, sz),
				pos = Vector3.new(sx * 0.42, 3.5, sz * 0.42),
				size = Vector3.new(0.16, 1.0, 0.16),
				color = C.Iron,
				material = Enum.Material.Metal,
			})
		end
	end

	VoxelKit.light(post, "Glow", Vector3.new(0, 2.05, 0), C.Ember, 0.3, 14)
	return VoxelKit.placeModel(model, parent, pos)
end

-- Wall-mounted torch. Local +X sticks out of the wall; rotYDeg orients it.
function Props.torch(parent: Instance, pos: Vector3, rotYDeg: number?): Model
	local model = VoxelKit.newModel("Torch")

	VoxelKit.part(model, {
		name = "Bracket",
		pos = Vector3.new(0.3, 0, 0),
		size = Vector3.new(0.85, 0.35, 0.35),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Sconce",
		pos = Vector3.new(0.72, 0.32, 0),
		size = Vector3.new(0.3, 0.5, 0.3),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	local flame = VoxelKit.part(model, {
		name = "Flame",
		pos = Vector3.new(0.72, 0.93, 0),
		size = Vector3.new(0.42, 0.75, 0.42),
		color = C.Ember,
		material = Enum.Material.Neon,
	})
	VoxelKit.light(flame, "Glow", Vector3.new(0, 0, 0), C.Ember, 0.3, 9)

	VoxelKit.placeModel(model, parent, pos)
	if rotYDeg then
		model:PivotTo(model:GetPivot() * CFrame.Angles(0, math.rad(rotYDeg), 0))
	end
	return model
end

-- Stone planter with a small voxel plant.
function Props.planter(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("Planter")

	VoxelKit.part(model, {
		name = "Box",
		pos = Vector3.new(0, 0.85, 0),
		size = Vector3.new(3, 1.8, 3),
		color = C.StoneBase,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Rim",
		pos = Vector3.new(0, 1.85, 0),
		size = Vector3.new(3.3, 0.3, 3.3),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Soil",
		pos = Vector3.new(0, 1.98, 0),
		size = Vector3.new(2.4, 0.12, 2.4),
		color = C.LeatherDark,
		material = Enum.Material.Ground,
	})
	VoxelKit.part(model, {
		name = "Stem",
		pos = Vector3.new(0, 2.55, 0),
		size = Vector3.new(0.35, 1.2, 0.35),
		color = C.RangerGreenDark,
		material = Enum.Material.Grass,
	})
	VoxelKit.part(model, {
		name = "Leaf1",
		pos = Vector3.new(0, 3.15, 0.3),
		size = Vector3.new(0.6, 0.75, 0.6),
		color = C.Emerald,
		material = Enum.Material.Grass,
	})
	VoxelKit.part(model, {
		name = "Leaf2",
		pos = Vector3.new(0.45, 3.6, 0),
		size = Vector3.new(0.6, 0.6, 0.6),
		color = C.Emerald,
		material = Enum.Material.Grass,
	})
	VoxelKit.part(model, {
		name = "Leaf3",
		pos = Vector3.new(-0.45, 3.6, 0),
		size = Vector3.new(0.6, 0.6, 0.6),
		color = C.Emerald,
		material = Enum.Material.Grass,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

-- Hanging banner with a gold tower emblem. Cloth faces +Z; rotYDeg orients it.
function Props.banner(parent: Instance, pos: Vector3, clothColor: Color3, rotYDeg: number?): Model
	local model = VoxelKit.newModel("Banner")

	VoxelKit.part(model, {
		name = "Rod",
		pos = Vector3.new(0, 5.55, 0),
		size = Vector3.new(4.7, 0.3, 0.3),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Cloth",
		pos = Vector3.new(0, 2.7, 0),
		size = Vector3.new(4.2, 5.4, 0.35),
		color = clothColor,
	})
	VoxelKit.part(model, {
		name = "Fringe",
		pos = Vector3.new(0, 0.28, 0),
		size = Vector3.new(4.2, 0.6, 0.4),
		color = C.GoldDark,
	})
	VoxelKit.part(model, {
		name = "EmblemBase",
		pos = Vector3.new(0, 2.2, 0.24),
		size = Vector3.new(1.8, 0.5, 0.3),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "EmblemTower",
		pos = Vector3.new(0, 3.1, 0.24),
		size = Vector3.new(1.1, 1.3, 0.3),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "EmblemTop",
		pos = Vector3.new(0, 3.95, 0.24),
		size = Vector3.new(1.5, 0.4, 0.3),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	VoxelKit.placeModel(model, parent, pos)
	if rotYDeg then
		model:PivotTo(model:GetPivot() * CFrame.Angles(0, math.rad(rotYDeg), 0))
	end
	return model
end

-- Stacked voxel crystal with a soft glow. `pos` is the bottom point of the
-- crystal stack (the model is pivoted at its local origin).
function Props.crystal(parent: Instance, pos: Vector3, size: number?, color: Color3?): Model
	local s = size or 1.6
	local crystalColor = color or C.Cyan
	local model = VoxelKit.newModel("Crystal")

	local bottom = VoxelKit.part(model, {
		name = "Bottom",
		pos = Vector3.new(0, 0.45 * s, 0),
		size = Vector3.new(s, 0.9 * s, s),
		rot = Vector3.new(0, 45, 0),
		color = crystalColor,
		material = Enum.Material.Neon,
		canCollide = false,
	})
	VoxelKit.part(model, {
		name = "Middle",
		pos = Vector3.new(0, 1.21 * s, 0),
		size = Vector3.new(0.66 * s, 0.7 * s, 0.66 * s),
		rot = Vector3.new(0, 45, 0),
		color = crystalColor,
		material = Enum.Material.Neon,
		canCollide = false,
	})
	VoxelKit.part(model, {
		name = "Top",
		pos = Vector3.new(0, 1.77 * s, 0),
		size = Vector3.new(0.4 * s, 0.5 * s, 0.4 * s),
		rot = Vector3.new(0, 45, 0),
		color = crystalColor,
		material = Enum.Material.Neon,
		canCollide = false,
	})
	VoxelKit.light(bottom, "Glow", Vector3.new(0, 0.4 * s, 0), crystalColor, 0.35, 8)

	return VoxelKit.placeModel(model, parent, pos)
end

return Props
