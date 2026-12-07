--!strict
-- Rebuilds the Towerbound lobby as a voxel "Registry Courtyard":
-- a walled stone hub with a patterned floor, corner towers, a central
-- spawn plaza with obelisks, and the three points of interest.
--
-- Returns the three interactable anchor parts so LobbyService can attach
-- and validate ProximityPrompts on them.

local VoxelKit = require(script.Parent:WaitForChild("VoxelKit"))
local Props = require(script.Parent:WaitForChild("Props"))
local HeroFigures = require(script.Parent:WaitForChild("HeroFigures"))

local LobbyBuilder = {}

local C = VoxelKit.Colors

export type LobbyAnchors = {
	MissionBoard: Part,
	RecruitmentPortal: Part,
	HeroRoster: Part,
}

-- Legacy graybox part names from Task 2. These are removed so stale
-- geometry never overlaps the new build when an old place is replayed.
local LEGACY_GRAYBOX = {
	"LobbyFloor",
	"WallBack",
	"WallFront",
	"WallLeft",
	"WallRight",
	"LobbyTitle",
}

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

local function clearLegacyGraybox(lobbyFolder: Folder)
	for _, name in LEGACY_GRAYBOX do
		local legacy = lobbyFolder:FindFirstChild(name)
		if legacy then
			legacy:Destroy()
		end
	end

	-- Interactable anchors are rebuilt fresh every session; clear any
	-- stale parts or models from previous runs.
	local interactables = getOrCreateFolder(lobbyFolder, "Interactables")
	for _, child in interactables:GetChildren() do
		child:Destroy()
	end

	local structure = lobbyFolder:FindFirstChild("LobbyStructure")
	if structure then
		structure:Destroy()
	end
end

-- Checkered stone floor, 8-stud voxel tiles.
local function buildFloor(root: Model)
	for tileX = 0, 11 do
		for tileZ = 0, 8 do
			local even = (tileX + tileZ) % 2 == 0
			VoxelKit.part(root, {
				name = ("FloorTile_%02d_%02d"):format(tileX, tileZ),
				pos = Vector3.new(-44 + tileX * 8, -0.5, -32 + tileZ * 8),
				size = Vector3.new(8, 1, 8),
				color = if even then C.StoneBase else C.StoneDark,
				material = Enum.Material.Slate,
			})
		end
	end
end

local function buildWalls(root: Model)
	-- Wall bodies (10 tall) with proud top trims.
	VoxelKit.part(root, {
		name = "WallBackBody",
		pos = Vector3.new(0, 5, -37),
		size = Vector3.new(100, 10, 2),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(root, {
		name = "WallFrontBody",
		pos = Vector3.new(0, 5, 37),
		size = Vector3.new(100, 10, 2),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(root, {
		name = "WallLeftBody",
		pos = Vector3.new(-49, 5, 0),
		size = Vector3.new(2, 10, 76),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(root, {
		name = "WallRightBody",
		pos = Vector3.new(49, 5, 0),
		size = Vector3.new(2, 10, 76),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})

	VoxelKit.part(root, {
		name = "WallBackTrim",
		pos = Vector3.new(0, 10.6, -37),
		size = Vector3.new(100, 2, 3),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(root, {
		name = "WallFrontTrim",
		pos = Vector3.new(0, 10.6, 37),
		size = Vector3.new(100, 2, 3),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(root, {
		name = "WallLeftTrim",
		pos = Vector3.new(-49, 10.6, 0),
		size = Vector3.new(3, 2, 76),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(root, {
		name = "WallRightTrim",
		pos = Vector3.new(49, 10.6, 0),
		size = Vector3.new(3, 2, 76),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})

	-- Crenellations along the back and side walls.
	local crenelIndex = 0
	for x = -46, 46, 4 do
		crenelIndex += 1
		VoxelKit.part(root, {
			name = ("CrenelBack_%02d"):format(crenelIndex),
			pos = Vector3.new(x, 12.5, -37),
			size = Vector3.new(2, 2, 2),
			color = C.StoneLight,
			material = Enum.Material.Slate,
		})
	end
	for z = -30, 30, 6 do
		crenelIndex += 1
		VoxelKit.part(root, {
			name = ("CrenelLeft_%02d"):format(crenelIndex),
			pos = Vector3.new(-49, 12.5, z),
			size = Vector3.new(2, 2, 2),
			color = C.StoneLight,
			material = Enum.Material.Slate,
		})
		crenelIndex += 1
		VoxelKit.part(root, {
			name = ("CrenelRight_%02d"):format(crenelIndex),
			pos = Vector3.new(49, 12.5, z),
			size = Vector3.new(2, 2, 2),
			color = C.StoneLight,
			material = Enum.Material.Slate,
		})
	end

	-- Pillars with lighter caps.
	local pillarIndex = 0
	for _, z in { -24, 0, 24 } do
		for _, side in { -1, 1 } do
			pillarIndex += 1
			VoxelKit.part(root, {
				name = ("Pillar_%02d"):format(pillarIndex),
				pos = Vector3.new(side * 49.5, 6, z),
				size = Vector3.new(2, 12, 3),
				color = C.StoneBase,
				material = Enum.Material.Slate,
			})
			VoxelKit.part(root, {
				name = ("PillarCap_%02d"):format(pillarIndex),
				pos = Vector3.new(side * 49.5, 12.1, z),
				size = Vector3.new(2.5, 0.6, 3.5),
				color = C.StoneTrim,
				material = Enum.Material.Slate,
			})
		end
	end
	for _, x in { -36, -12, 12, 36 } do
		for _, side in { -1, 1 } do
			pillarIndex += 1
			VoxelKit.part(root, {
				name = ("Pillar_%02d"):format(pillarIndex),
				pos = Vector3.new(x, 6, side * 37.5),
				size = Vector3.new(3, 12, 2),
				color = C.StoneBase,
				material = Enum.Material.Slate,
			})
			VoxelKit.part(root, {
				name = ("PillarCap_%02d"):format(pillarIndex),
				pos = Vector3.new(x, 12.1, side * 37.5),
				size = Vector3.new(3.5, 0.6, 2.5),
				color = C.StoneTrim,
				material = Enum.Material.Slate,
			})
		end
	end

	-- Corner towers with crenellations and stepped voxel roofs.
	local corners = {
		Vector3.new(-46.5, 0, -34.5),
		Vector3.new(46.5, 0, -34.5),
		Vector3.new(-46.5, 0, 34.5),
		Vector3.new(46.5, 0, 34.5),
	}
	local towerIndex = 0
	for _, corner in corners do
		towerIndex += 1
		local prefix = ("Tower%02d"):format(towerIndex)
		VoxelKit.part(root, {
			name = prefix .. "Body",
			pos = corner + Vector3.new(0, 6.95, 0),
			size = Vector3.new(9, 14, 9),
			color = C.StoneDark,
			material = Enum.Material.Brick,
		})
		for _, ox in { -3, 3 } do
			for _, oz in { -3, 3 } do
				VoxelKit.part(root, {
					name = prefix .. ("Crenel_%d_%d"):format(ox, oz),
					pos = corner + Vector3.new(ox, 14.9, oz),
					size = Vector3.new(2, 2, 2),
					color = C.StoneLight,
					material = Enum.Material.Slate,
				})
			end
		end
		VoxelKit.part(root, {
			name = prefix .. "Roof1",
			pos = corner + Vector3.new(0, 16.85, 0),
			size = Vector3.new(7, 2, 7),
			color = C.StoneDeep,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(root, {
			name = prefix .. "Roof2",
			pos = corner + Vector3.new(0, 18.9, 0),
			size = Vector3.new(5, 2, 5),
			color = C.StoneDeep,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(root, {
			name = prefix .. "Roof3",
			pos = corner + Vector3.new(0, 20.9, 0),
			size = Vector3.new(3, 2, 3),
			color = C.StoneDeep,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(root, {
			name = prefix .. "Spire",
			pos = corner + Vector3.new(0, 22.6, 0),
			size = Vector3.new(1.5, 1.5, 1.5),
			color = C.Gold,
			material = Enum.Material.Metal,
		})
	end
end

-- Decorative gated entry in the front wall (still blocked by the wall).
local function buildGate(root: Model)
	VoxelKit.part(root, {
		name = "GateTowerL",
		pos = Vector3.new(-8, 5.95, 37),
		size = Vector3.new(4, 12, 4),
		color = C.StoneDark,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(root, {
		name = "GateTowerR",
		pos = Vector3.new(8, 5.95, 37),
		size = Vector3.new(4, 12, 4),
		color = C.StoneDark,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(root, {
		name = "GateLintel",
		pos = Vector3.new(0, 11.6, 37),
		size = Vector3.new(16, 1.6, 4.5),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(root, {
		name = "GateCrest",
		pos = Vector3.new(0, 12.6, 36.5),
		size = Vector3.new(2.6, 1.0, 0.7),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	local barX = { -2.6, -0.9, 0.9, 2.6 }
	local barIndex = 0
	for _, x in barX do
		barIndex += 1
		VoxelKit.part(root, {
			name = ("GateBar_%d"):format(barIndex),
			pos = Vector3.new(x, 3.9, 36.3),
			size = Vector3.new(0.35, 8, 0.35),
			color = C.Iron,
			material = Enum.Material.Metal,
		})
	end
	VoxelKit.part(root, {
		name = "GateBarTop",
		pos = Vector3.new(0, 8.2, 36.3),
		size = Vector3.new(6.4, 0.35, 0.35),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(root, {
		name = "GateBarMid",
		pos = Vector3.new(0, 4.2, 36.3),
		size = Vector3.new(6.4, 0.35, 0.35),
		color = C.Iron,
		material = Enum.Material.Metal,
	})
end

local function buildObelisk(root: Model, pos: Vector3)
	local model = VoxelKit.newModel("Obelisk")

	VoxelKit.part(model, {
		name = "Base",
		pos = Vector3.new(0, 0.475, 0),
		size = Vector3.new(2.6, 1, 2.6),
		color = C.StoneDark,
		material = Enum.Material.Slate,
	})
	local shaft = VoxelKit.part(model, {
		name = "Shaft",
		pos = Vector3.new(0, 4.5, 0),
		size = Vector3.new(1.5, 7, 1.5),
		color = C.StoneBase,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Band",
		pos = Vector3.new(0, 7.85, 0),
		size = Vector3.new(1.62, 0.5, 1.62),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	Props.crystal(model, Vector3.new(0, 8.0, 0), 1.3, C.Cyan)
	VoxelKit.light(shaft, "CrystalGlow", Vector3.new(0, 4.9, 0), C.Cyan, 0.4, 12)

	VoxelKit.placeModel(model, root, pos)
end

-- Central spawn plaza: raised platform, voxel tower crest, obelisks.
local function buildPlaza(root: Model)
	VoxelKit.part(root, {
		name = "PlazaPlatform",
		pos = Vector3.new(0, 0.2, 10),
		size = Vector3.new(14, 0.5, 14),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})

	for _, sx in { -1, 1 } do
		for _, sz in { -1, 1 } do
			VoxelKit.part(root, {
				name = ("PlazaCap_%d_%d"):format(sx, sz),
				pos = Vector3.new(sx * 5.8, 0.5, 10 + sz * 5.8),
				size = Vector3.new(1.6, 0.14, 1.6),
				color = C.Gold,
				material = Enum.Material.Metal,
			})
		end
	end

	VoxelKit.part(root, {
		name = "EmblemBase",
		pos = Vector3.new(0, 0.56, 10),
		size = Vector3.new(5.5, 0.18, 5.5),
		color = C.Indigo,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(root, {
		name = "EmblemTower",
		pos = Vector3.new(0, 0.95, 10),
		size = Vector3.new(2.2, 1.0, 2.2),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(root, {
		name = "EmblemDoor",
		pos = Vector3.new(0, 0.85, 11.05),
		size = Vector3.new(0.7, 0.9, 0.2),
		color = C.Cyan,
		material = Enum.Material.Neon,
	})
	VoxelKit.part(root, {
		name = "EmblemTop",
		pos = Vector3.new(0, 1.55, 10),
		size = Vector3.new(2.8, 0.4, 2.8),
		color = C.GoldDark,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(root, {
		name = "EmblemCrenel1",
		pos = Vector3.new(-0.7, 1.88, 10),
		size = Vector3.new(0.5, 0.35, 0.5),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(root, {
		name = "EmblemCrenel2",
		pos = Vector3.new(0.7, 1.88, 10),
		size = Vector3.new(0.5, 0.35, 0.5),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(root, {
		name = "EmblemSparkL",
		pos = Vector3.new(-2.1, 0.85, 10),
		size = Vector3.new(0.35, 0.35, 0.35),
		color = C.Cyan,
		material = Enum.Material.Neon,
	})
	VoxelKit.part(root, {
		name = "EmblemSparkR",
		pos = Vector3.new(2.1, 0.85, 10),
		size = Vector3.new(0.35, 0.35, 0.35),
		color = C.Cyan,
		material = Enum.Material.Neon,
	})

	buildObelisk(root, Vector3.new(-5.5, 0, 7))
	buildObelisk(root, Vector3.new(5.5, 0, 7))

	Props.lantern(root, Vector3.new(-7.2, 0, 3.4))
	Props.lantern(root, Vector3.new(7.2, 0, 3.4))
	Props.planter(root, Vector3.new(-8.4, 0, 17.2))
	Props.planter(root, Vector3.new(8.4, 0, 17.2))
end

-- Stone paths guiding players from spawn to each point of interest.
local function buildPaths(root: Model)
	local pathIndex = 0

	local function pathTile(x: number, z: number)
		pathIndex += 1
		VoxelKit.part(root, {
			name = ("PathTile_%02d"):format(pathIndex),
			pos = Vector3.new(x, -0.05, z),
			size = Vector3.new(4, 0.2, 4),
			color = C.StoneLight,
			material = Enum.Material.Slate,
		})
	end

	for z = 1, -31, -4 do
		pathTile(0, z)
	end
	for x = -8, -36, -4 do
		pathTile(x, 0)
	end
	for x = 8, 40, 4 do
		pathTile(x, 0)
	end
	for z = 20, 32, 4 do
		pathTile(0, z)
	end
end

local function buildBanners(root: Model)
	Props.banner(root, Vector3.new(-10, 1, -35.8), C.Indigo)
	Props.banner(root, Vector3.new(10, 1, -35.8), C.Indigo)
	Props.banner(root, Vector3.new(-47.8, 1, -16), C.Indigo, 90)
	Props.banner(root, Vector3.new(47.8, 1, -16), C.Indigo, -90)
	Props.banner(root, Vector3.new(-12, 1, 35.8), C.Indigo, 180)
	Props.banner(root, Vector3.new(12, 1, 35.8), C.Indigo, 180)
end

local function buildTorches(root: Model)
	Props.torch(root, Vector3.new(-47.8, 7, -24), 0)
	Props.torch(root, Vector3.new(47.8, 7, -24), 180)
	Props.torch(root, Vector3.new(-47.8, 7, 9), 0)
	Props.torch(root, Vector3.new(47.8, 7, 9), 180)
	Props.torch(root, Vector3.new(-6.8, 7, -31.4), -90)
	Props.torch(root, Vector3.new(6.8, 7, -31.4), -90)
end

-- Mission Board: timber notice board with parchments, roof, crest and
-- flanking lanterns. Returns the board panel used as the interactable anchor.
local function buildMissionBoard(model: Model): Part
	VoxelKit.part(model, {
		name = "Deck",
		pos = Vector3.new(0, 0.1, -32.5),
		size = Vector3.new(18, 0.3, 5),
		color = C.StoneDark,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ButtressL",
		pos = Vector3.new(-7.5, 4.45, -33),
		size = Vector3.new(2, 9, 2.5),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(model, {
		name = "ButtressR",
		pos = Vector3.new(7.5, 4.45, -33),
		size = Vector3.new(2, 9, 2.5),
		color = C.StoneBase,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(model, {
		name = "ButtressCapL",
		pos = Vector3.new(-7.5, 9.05, -33),
		size = Vector3.new(2.4, 0.5, 2.9),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "ButtressCapR",
		pos = Vector3.new(7.5, 9.05, -33),
		size = Vector3.new(2.4, 0.5, 2.9),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	local panel = VoxelKit.part(model, {
		name = "BoardPanel",
		pos = Vector3.new(0, 4.6, -33.4),
		size = Vector3.new(10, 5, 0.7),
		color = C.Timber,
		material = Enum.Material.WoodPlanks,
	})
	VoxelKit.part(model, {
		name = "PostL",
		pos = Vector3.new(-5.4, 4.2, -33.55),
		size = Vector3.new(0.9, 8, 0.9),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "PostR",
		pos = Vector3.new(5.4, 4.2, -33.55),
		size = Vector3.new(0.9, 8, 0.9),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "TopBeam",
		pos = Vector3.new(0, 8.3, -33.55),
		size = Vector3.new(11.4, 0.9, 0.9),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "BottomBeam",
		pos = Vector3.new(0, 1.2, -33.55),
		size = Vector3.new(11.4, 0.7, 0.9),
		color = C.TimberDark,
		material = Enum.Material.Wood,
	})
	VoxelKit.part(model, {
		name = "Roof",
		pos = Vector3.new(0, 9.0, -33.5),
		size = Vector3.new(12.4, 0.6, 1.6),
		color = C.TimberDark,
		material = Enum.Material.WoodPlanks,
	})
	VoxelKit.part(model, {
		name = "Crown",
		pos = Vector3.new(0, 9.45, -33.5),
		size = Vector3.new(11.6, 0.5, 1.2),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	-- Pinned notices and a map fragment on the panel front.
	VoxelKit.part(model, {
		name = "Notice1",
		pos = Vector3.new(-2.6, 5.2, -32.98),
		size = Vector3.new(2.2, 1.5, 0.12),
		color = C.Parchment,
	})
	VoxelKit.part(model, {
		name = "Notice2",
		pos = Vector3.new(1.6, 4.4, -32.98),
		size = Vector3.new(2.6, 1.7, 0.12),
		color = C.Parchment,
	})
	VoxelKit.part(model, {
		name = "Notice3",
		pos = Vector3.new(-1.0, 3.2, -32.98),
		size = Vector3.new(2.0, 1.3, 0.12),
		color = C.Parchment,
	})
	VoxelKit.part(model, {
		name = "Map",
		pos = Vector3.new(2.9, 5.8, -32.98),
		size = Vector3.new(2.4, 1.8, 0.12),
		color = C.Parchment,
	})
	VoxelKit.part(model, {
		name = "MapLine",
		pos = Vector3.new(2.4, 5.9, -32.92),
		size = Vector3.new(0.25, 1.3, 0.08),
		rot = Vector3.new(0, 0, 18),
		color = C.Cyan,
		material = Enum.Material.Neon,
	})
	VoxelKit.part(model, {
		name = "Pin1",
		pos = Vector3.new(-2.6, 6.05, -32.9),
		size = Vector3.new(0.18, 0.18, 0.18),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Pin2",
		pos = Vector3.new(1.6, 5.35, -32.9),
		size = Vector3.new(0.18, 0.18, 0.18),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Pin3",
		pos = Vector3.new(-1.0, 3.95, -32.9),
		size = Vector3.new(0.18, 0.18, 0.18),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "Pin4",
		pos = Vector3.new(2.9, 6.8, -32.9),
		size = Vector3.new(0.18, 0.18, 0.18),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	-- Tower crest on the wall above the board.
	VoxelKit.part(model, {
		name = "CrestBase",
		pos = Vector3.new(0, 11.95, -36.35),
		size = Vector3.new(4.2, 0.6, 0.5),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "CrestMid",
		pos = Vector3.new(0, 12.7, -36.35),
		size = Vector3.new(2.6, 0.8, 0.5),
		color = C.Gold,
		material = Enum.Material.Metal,
	})
	VoxelKit.part(model, {
		name = "CrestTop",
		pos = Vector3.new(0, 13.35, -36.35),
		size = Vector3.new(1.4, 0.5, 0.5),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	VoxelKit.sign(model, {
		name = "MissionBoardSign",
		pos = Vector3.new(0, 10.6, -33),
		width = 300,
		height = 68,
		title = "MISSION BOARD",
		subtitle = "Tower Dispatch",
		accent = C.Cyan,
	})

	Props.lantern(model, Vector3.new(-9.4, 0, -30.6))
	Props.lantern(model, Vector3.new(9.4, 0, -30.6))
	Props.crate(model, Vector3.new(-13.2, 0, -30.2), 2.6)
	Props.crate(model, Vector3.new(13.6, 0, -30.6), 3)
	Props.barrel(model, Vector3.new(14.9, 0, -29.0))
	Props.barrel(model, Vector3.new(-14.6, 0, -28.8))

	return panel
end

-- Recruitment Portal: layered stone arch with runes, glowing core and
-- sparkles. Returns the portal core used as the interactable anchor.
local function buildPortal(model: Model): Part
	VoxelKit.part(model, {
		name = "Platform",
		pos = Vector3.new(-44.6, 0.35, 0),
		size = Vector3.new(14, 0.75, 12),
		color = C.StoneBase,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Step",
		pos = Vector3.new(-37.2, 0.175, 0),
		size = Vector3.new(12, 0.4, 8),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})

	VoxelKit.part(model, {
		name = "FramePillarL",
		pos = Vector3.new(-45.8, 5.95, -5.2),
		size = Vector3.new(2.6, 12, 2.6),
		color = C.StoneDark,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(model, {
		name = "FramePillarR",
		pos = Vector3.new(-45.8, 5.95, 5.2),
		size = Vector3.new(2.6, 12, 2.6),
		color = C.StoneDark,
		material = Enum.Material.Brick,
	})
	VoxelKit.part(model, {
		name = "FrameLintel",
		pos = Vector3.new(-45.8, 12.25, 0),
		size = Vector3.new(13.4, 2.6, 2.6),
		color = C.StoneDark,
		material = Enum.Material.Brick,
	})

	VoxelKit.part(model, {
		name = "InnerPillarL",
		pos = Vector3.new(-44.4, 5.15, -3.9),
		size = Vector3.new(1.5, 10.4, 1.6),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "InnerPillarR",
		pos = Vector3.new(-44.4, 5.15, 3.9),
		size = Vector3.new(1.5, 10.4, 1.6),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "InnerLintel",
		pos = Vector3.new(-44.4, 10.75, 0),
		size = Vector3.new(9.4, 1.5, 1.6),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ArchStep1L",
		pos = Vector3.new(-44.4, 8.9, -3.5),
		size = Vector3.new(1.6, 1.8, 1.5),
		color = C.StoneTrim,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ArchStep1R",
		pos = Vector3.new(-44.4, 8.9, 3.5),
		size = Vector3.new(1.6, 1.8, 1.5),
		color = C.StoneTrim,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ArchStep2L",
		pos = Vector3.new(-44.4, 9.35, -2.75),
		size = Vector3.new(1.6, 1.2, 1.3),
		color = C.StoneTrim,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ArchStep2R",
		pos = Vector3.new(-44.4, 9.35, 2.75),
		size = Vector3.new(1.6, 1.2, 1.3),
		color = C.StoneTrim,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "ArchKey",
		pos = Vector3.new(-44.4, 9.75, 0),
		size = Vector3.new(1.6, 1.1, 2.6),
		color = C.StoneTrim,
		material = Enum.Material.Slate,
	})

	local runeIndex = 0
	for _, y in { 2.4, 4.4, 6.4 } do
		for _, side in { -1, 1 } do
			runeIndex += 1
			VoxelKit.part(model, {
				name = ("Rune_%02d"):format(runeIndex),
				pos = Vector3.new(-43.5, y, side * 4.2),
				size = Vector3.new(0.4, 0.5, 0.5),
				color = C.Cyan,
				material = Enum.Material.Neon,
			})
		end
	end
	for _, z in { -1.5, 1.5 } do
		runeIndex += 1
		VoxelKit.part(model, {
			name = ("Rune_%02d"):format(runeIndex),
			pos = Vector3.new(-43.5, 11.3, z),
			size = Vector3.new(0.4, 0.5, 0.5),
			color = C.Cyan,
			material = Enum.Material.Neon,
		})
	end

	local core = VoxelKit.part(model, {
		name = "PortalCore",
		pos = Vector3.new(-43.7, 5.2, 0),
		size = Vector3.new(6.2, 7.6, 0.45),
		color = C.Cyan,
		material = Enum.Material.Neon,
		transparency = 0.28,
		canCollide = false,
	})
	VoxelKit.part(model, {
		name = "PortalCoreInner",
		pos = Vector3.new(-43.95, 5.2, 0),
		size = Vector3.new(5.4, 6.8, 0.5),
		color = C.CyanDark,
		material = Enum.Material.Neon,
		transparency = 0.45,
		canCollide = false,
	})
	VoxelKit.light(core, "PortalGlow", Vector3.new(0, 0, 0), C.Cyan, 0.55, 18)
	VoxelKit.sparkles(core, "PortalSparkles", C.Cyan, 6)

	VoxelKit.sign(model, {
		name = "PortalSign",
		pos = Vector3.new(-45.8, 14.0, 0),
		width = 340,
		height = 68,
		title = "RECRUITMENT PORTAL",
		subtitle = "Summoning Gate",
		accent = C.Violet,
	})

	return core
end

-- Hero Roster: raised gallery with three niches, plinths, figurines and a
-- lectern anchor.
local function buildRoster(model: Model): Part
	VoxelKit.part(model, {
		name = "Platform",
		pos = Vector3.new(44.6, 0.475, 0),
		size = Vector3.new(19, 1, 13),
		color = C.StoneBase,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Step",
		pos = Vector3.new(42.6, 0.225, 0),
		size = Vector3.new(19, 0.5, 9),
		color = C.StoneLight,
		material = Enum.Material.Slate,
	})
	VoxelKit.part(model, {
		name = "Trim",
		pos = Vector3.new(44.6, 1.0, 0),
		size = Vector3.new(19.4, 0.12, 13.4),
		color = C.Gold,
		material = Enum.Material.Metal,
	})

	local heroZ = { -6, 0, 6 }
	local heroNames = { "VANGUARD", "RANGER", "MAGE" }
	local heroSubtitles = { "Shield of the Spire", "Silent Arrow", "Keeper of Runes" }
	local nicheAccents = { C.Coral, C.Emerald, C.Violet }

	for index, z in heroZ do
		local prefix = ("Niche%d"):format(index)
		local accent = nicheAccents[index]

		local backPart = VoxelKit.part(model, {
			name = prefix .. "Back",
			pos = Vector3.new(47.7, 4.55, z),
			size = Vector3.new(3.6, 7.2, 0.5),
			color = C.Indigo,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(model, {
			name = prefix .. "SideL",
			pos = Vector3.new(47.5, 4.55, z - 2.2),
			size = Vector3.new(0.9, 7.2, 1.4),
			color = C.StoneDark,
			material = Enum.Material.Brick,
		})
		VoxelKit.part(model, {
			name = prefix .. "SideR",
			pos = Vector3.new(47.5, 4.55, z + 2.2),
			size = Vector3.new(0.9, 7.2, 1.4),
			color = C.StoneDark,
			material = Enum.Material.Brick,
		})
		VoxelKit.part(model, {
			name = prefix .. "Arch",
			pos = Vector3.new(47.5, 8.7, z),
			size = Vector3.new(4.6, 1.4, 1.6),
			color = C.StoneTrim,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(model, {
			name = prefix .. "Accent",
			pos = Vector3.new(47.4, 6.4, z),
			size = Vector3.new(2.4, 0.35, 0.2),
			color = accent,
			material = Enum.Material.Neon,
		})
		VoxelKit.part(model, {
			name = prefix .. "Plinth",
			pos = Vector3.new(45.4, 1.525, z),
			size = Vector3.new(2.8, 1.15, 2.8),
			color = C.StoneDark,
			material = Enum.Material.Slate,
		})
		VoxelKit.part(model, {
			name = prefix .. "PlinthTrim",
			pos = Vector3.new(45.4, 2.15, z),
			size = Vector3.new(3.0, 0.15, 3.0),
			color = C.StoneTrim,
			material = Enum.Material.Slate,
		})
		VoxelKit.light(backPart, prefix .. "Light", Vector3.new(-0.6, 1.8, 0), accent, 0.3, 9)

		if index == 1 then
			HeroFigures.buildVanguard(model, Vector3.new(45.4, 2.25, z))
		elseif index == 2 then
			HeroFigures.buildRanger(model, Vector3.new(45.4, 2.25, z))
		else
			HeroFigures.buildMage(model, Vector3.new(45.4, 2.25, z))
		end

		VoxelKit.sign(model, {
			name = ("Plate%d"):format(index),
			pos = Vector3.new(45.4, 1.35, z - 1.55),
			width = 150,
			height = 40,
			title = heroNames[index],
			subtitle = heroSubtitles[index],
			accent = accent,
		})
	end

	VoxelKit.sign(model, {
		name = "RosterSign",
		pos = Vector3.new(44.6, 10.0, 0),
		width = 300,
		height = 64,
		title = "HALL OF HEROES",
		subtitle = "Hero Roster",
		accent = C.Emerald,
	})

	local lectern = VoxelKit.part(model, {
		name = "RosterLectern",
		pos = Vector3.new(41.4, 1.5, 0),
		size = Vector3.new(2.2, 2.2, 1.7),
		color = C.TimberDark,
		material = Enum.Material.WoodPlanks,
	})
	VoxelKit.part(model, {
		name = "LecternBook",
		pos = Vector3.new(41.4, 2.68, 0.15),
		size = Vector3.new(1.5, 0.16, 1.0),
		color = C.Parchment,
	})
	VoxelKit.part(model, {
		name = "LecternEdge",
		pos = Vector3.new(41.4, 2.6, 0.42),
		size = Vector3.new(1.54, 0.12, 0.12),
		color = C.Cyan,
		material = Enum.Material.Neon,
	})

	Props.lantern(model, Vector3.new(47.8, 0.975, -7.2))
	Props.barrel(model, Vector3.new(39.6, 0.975, 4.6))

	return lectern
end

function LobbyBuilder.build(lobbyFolder: Folder): LobbyAnchors
	clearLegacyGraybox(lobbyFolder)

	local structure = VoxelKit.newModel("LobbyStructure")
	structure.Parent = lobbyFolder

	buildFloor(structure)
	buildWalls(structure)
	buildGate(structure)
	buildPlaza(structure)
	buildPaths(structure)
	buildBanners(structure)
	buildTorches(structure)

	local interactables = getOrCreateFolder(lobbyFolder, "Interactables")

	local missionModel = VoxelKit.attach(VoxelKit.newModel("MissionBoard"), interactables)
	local portalModel = VoxelKit.attach(VoxelKit.newModel("RecruitmentPortal"), interactables)
	local rosterModel = VoxelKit.attach(VoxelKit.newModel("HeroRoster"), interactables)

	return {
		MissionBoard = buildMissionBoard(missionModel),
		RecruitmentPortal = buildPortal(portalModel),
		HeroRoster = buildRoster(rosterModel),
	}
end

return LobbyBuilder
