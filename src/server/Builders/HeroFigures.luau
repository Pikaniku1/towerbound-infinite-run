--!strict
-- Three original decorative voxel hero figurines for the Hero Roster gallery.
-- These are display-only statues: no gameplay characters, ownership, or
-- combat behaviour. Each builder creates a Model whose ground point is pos.

local VoxelKit = require(script.Parent:WaitForChild("VoxelKit"))

local HeroFigures = {}

local C = VoxelKit.Colors

-- Vanguard: heavy armoured silhouette with tower shield and sword.
function HeroFigures.buildVanguard(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("HeroVanguard")

	VoxelKit.part(model, {
		name = "Legs",
		pos = Vector3.new(0, 0.67, 0),
		size = Vector3.new(1.5, 1.4, 0.9),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Cape",
		pos = Vector3.new(0, 1.05, -0.72),
		size = Vector3.new(1.5, 2.2, 0.25),
		color = C.Coral,
	})
	VoxelKit.part(model, {
		name = "Torso",
		pos = Vector3.new(0, 2.3, 0),
		size = Vector3.new(1.7, 1.9, 1.1),
		color = C.Steel,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "ChestPlate",
		pos = Vector3.new(0, 2.65, 0.6),
		size = Vector3.new(1.1, 0.7, 0.2),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "PauldronL",
		pos = Vector3.new(-1.15, 3.1, 0),
		size = Vector3.new(0.9, 0.7, 0.9),
		color = C.Steel,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "PauldronR",
		pos = Vector3.new(1.15, 3.1, 0),
		size = Vector3.new(0.9, 0.7, 0.9),
		color = C.Steel,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "ArmL",
		pos = Vector3.new(-1.0, 2.5, 0),
		size = Vector3.new(0.65, 1.7, 0.65),
		color = C.Steel,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "ArmR",
		pos = Vector3.new(1.0, 2.5, 0),
		size = Vector3.new(0.65, 1.7, 0.65),
		color = C.Steel,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Shield",
		pos = Vector3.new(-1.6, 2.05, 0.3),
		size = Vector3.new(1.2, 2.4, 0.35),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "ShieldBoss",
		pos = Vector3.new(-1.6, 2.05, 0.52),
		size = Vector3.new(0.5, 0.5, 0.12),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Blade",
		pos = Vector3.new(1.42, 3.9, 0),
		size = Vector3.new(0.22, 1.9, 0.18),
		color = C.SteelLight,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Guard",
		pos = Vector3.new(1.45, 2.95, 0),
		size = Vector3.new(0.75, 0.16, 0.16),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Grip",
		pos = Vector3.new(1.38, 2.6, 0),
		size = Vector3.new(0.2, 0.55, 0.2),
		color = C.Leather,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Head",
		pos = Vector3.new(0, 3.78, 0),
		size = Vector3.new(1.15, 1.1, 1.0),
		color = C.Skin,
	})
	VoxelKit.part(model, {
		name = "Helm",
		pos = Vector3.new(0, 4.5, 0),
		size = Vector3.new(1.25, 0.65, 1.1),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Visor",
		pos = Vector3.new(0, 4.0, 0.53),
		size = Vector3.new(0.7, 0.18, 0.08),
		color = C.NearBlack,
	})
	VoxelKit.part(model, {
		name = "HornL",
		pos = Vector3.new(-0.55, 5.05, 0),
		size = Vector3.new(0.24, 0.55, 0.24),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "HornR",
		pos = Vector3.new(0.55, 5.05, 0),
		size = Vector3.new(0.24, 0.55, 0.24),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

-- Ranger: lighter hooded silhouette with bow, quiver and cloak.
function HeroFigures.buildRanger(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("HeroRanger")

	VoxelKit.part(model, {
		name = "Legs",
		pos = Vector3.new(0, 0.62, 0),
		size = Vector3.new(1.3, 1.3, 0.8),
		color = C.LeatherDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Cape",
		pos = Vector3.new(0, 1.05, -0.65),
		size = Vector3.new(1.15, 1.9, 0.22),
		color = C.RangerGreenDark,
	})
	VoxelKit.part(model, {
		name = "Torso",
		pos = Vector3.new(0, 2.1, 0),
		size = Vector3.new(1.4, 1.7, 0.95),
		color = C.RangerGreen,
	})
	VoxelKit.part(model, {
		name = "Belt",
		pos = Vector3.new(0, 1.42, 0),
		size = Vector3.new(1.45, 0.25, 1.0),
		color = C.Leather,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Strap",
		pos = Vector3.new(0, 2.4, 0.5),
		size = Vector3.new(0.25, 1.2, 0.2),
		rot = Vector3.new(0, 0, -25),
		color = C.Leather,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "ArmL",
		pos = Vector3.new(-0.95, 2.5, 0),
		size = Vector3.new(0.55, 1.5, 0.55),
		color = C.RangerGreen,
	})
	VoxelKit.part(model, {
		name = "ArmR",
		pos = Vector3.new(0.95, 2.5, 0),
		size = Vector3.new(0.55, 1.5, 0.55),
		color = C.RangerGreen,
	})
	VoxelKit.part(model, {
		name = "BowHand",
		pos = Vector3.new(1.25, 3.3, 0.6),
		size = Vector3.new(0.5, 0.55, 0.75),
		color = C.RangerGreen,
	})
	VoxelKit.part(model, {
		name = "Bow",
		pos = Vector3.new(1.5, 4.15, 0.85),
		size = Vector3.new(0.24, 2.1, 0.22),
		color = C.Timber,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "BowTipTop",
		pos = Vector3.new(1.5, 5.3, 0.85),
		size = Vector3.new(0.3, 0.3, 0.28),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "BowTipBottom",
		pos = Vector3.new(1.5, 3.0, 0.85),
		size = Vector3.new(0.3, 0.3, 0.28),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Quiver",
		pos = Vector3.new(-0.45, 2.7, -0.6),
		size = Vector3.new(0.55, 1.5, 0.55),
		rot = Vector3.new(0, 0, -20),
		color = C.Leather,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Arrow1",
		pos = Vector3.new(-0.5, 3.55, -0.55),
		size = Vector3.new(0.12, 0.85, 0.12),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Arrow2",
		pos = Vector3.new(-0.35, 3.5, -0.55),
		size = Vector3.new(0.12, 0.85, 0.12),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Head",
		pos = Vector3.new(0, 3.5, 0),
		size = Vector3.new(1.0, 1.0, 0.95),
		color = C.Skin,
	})
	VoxelKit.part(model, {
		name = "FaceShadow",
		pos = Vector3.new(0, 3.55, 0.49),
		size = Vector3.new(0.72, 0.75, 0.08),
		color = C.NearBlack,
	})
	VoxelKit.part(model, {
		name = "HoodTop",
		pos = Vector3.new(0, 4.2, 0),
		size = Vector3.new(1.2, 0.55, 1.1),
		color = C.RangerGreenDark,
	})
	VoxelKit.part(model, {
		name = "HoodL",
		pos = Vector3.new(-0.72, 3.95, 0),
		size = Vector3.new(0.28, 1.15, 0.95),
		color = C.RangerGreenDark,
	})
	VoxelKit.part(model, {
		name = "HoodR",
		pos = Vector3.new(0.72, 3.95, 0),
		size = Vector3.new(0.28, 1.15, 0.95),
		color = C.RangerGreenDark,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

-- Mage: robed silhouette with wide hat, beard and a glowing staff.
function HeroFigures.buildMage(parent: Instance, pos: Vector3): Model
	local model = VoxelKit.newModel("HeroMage")

	VoxelKit.part(model, {
		name = "Hem",
		pos = Vector3.new(0, 0.52, 0),
		size = Vector3.new(1.9, 1.1, 1.6),
		color = C.MageRobeDark,
	})
	VoxelKit.part(model, {
		name = "HemTrim",
		pos = Vector3.new(0, 0.02, 0),
		size = Vector3.new(1.95, 0.2, 1.65),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "RobeMid",
		pos = Vector3.new(0, 1.7, 0),
		size = Vector3.new(1.6, 1.3, 1.3),
		color = C.MageRobe,
	})
	VoxelKit.part(model, {
		name = "Torso",
		pos = Vector3.new(0, 2.9, 0),
		size = Vector3.new(1.3, 1.2, 1.0),
		color = C.MageRobe,
	})
	VoxelKit.part(model, {
		name = "Belt",
		pos = Vector3.new(0, 2.4, 0),
		size = Vector3.new(1.35, 0.22, 1.05),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "SleeveL",
		pos = Vector3.new(-0.92, 3.3, 0),
		size = Vector3.new(0.75, 1.5, 0.75),
		color = C.MageRobe,
	})
	VoxelKit.part(model, {
		name = "SleeveR",
		pos = Vector3.new(0.92, 3.3, 0),
		size = Vector3.new(0.75, 1.5, 0.75),
		color = C.MageRobe,
	})
	VoxelKit.part(model, {
		name = "HandL",
		pos = Vector3.new(-0.92, 2.62, 0),
		size = Vector3.new(0.42, 0.42, 0.42),
		color = C.Skin,
	})
	VoxelKit.part(model, {
		name = "HandR",
		pos = Vector3.new(0.92, 2.62, 0),
		size = Vector3.new(0.42, 0.42, 0.42),
		color = C.Skin,
	})
	local staffPole = VoxelKit.part(model, {
		name = "StaffPole",
		pos = Vector3.new(1.15, 1.6, 0),
		size = Vector3.new(0.18, 3.3, 0.18),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "StaffCrystal",
		pos = Vector3.new(1.15, 3.48, 0),
		size = Vector3.new(0.5, 0.5, 0.5),
		rot = Vector3.new(0, 45, 0),
		color = C.Violet,
		material = Enum.Material.Neon,
	})
	VoxelKit.part(model, {
		name = "StaffRing",
		pos = Vector3.new(1.15, 3.22, 0),
		size = Vector3.new(0.42, 0.16, 0.42),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.light(staffPole, "StaffGlow", Vector3.new(0, 1.9, 0), C.Violet, 0.3, 7)
	VoxelKit.part(model, {
		name = "Head",
		pos = Vector3.new(0, 4.0, 0),
		size = Vector3.new(1.0, 1.0, 0.95),
		color = C.Skin,
	})
	VoxelKit.part(model, {
		name = "Beard",
		pos = Vector3.new(0, 3.75, 0.52),
		size = Vector3.new(0.75, 0.5, 0.18),
		color = C.Ivory,
	})
	VoxelKit.part(model, {
		name = "HatBrim",
		pos = Vector3.new(0, 4.65, 0),
		size = Vector3.new(1.55, 0.22, 1.55),
		color = C.MageRobeDark,
	})
	VoxelKit.part(model, {
		name = "HatBand",
		pos = Vector3.new(0, 4.87, 0),
		size = Vector3.new(1.0, 0.18, 1.0),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "HatCone1",
		pos = Vector3.new(0, 5.35, 0),
		size = Vector3.new(0.95, 0.7, 0.95),
		color = C.MageRobe,
	})
	VoxelKit.part(model, {
		name = "HatCone2",
		pos = Vector3.new(0, 6.03, 0),
		size = Vector3.new(0.45, 0.7, 0.45),
		color = C.MageRobe,
	})

	return VoxelKit.placeModel(model, parent, pos)
end

return HeroFigures
