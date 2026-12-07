--!strict
-- Builds the server-owned lobby environment. All generated geometry is anchored
-- and grouped under Workspace.Lobby.LobbyArchitecture so it can be rebuilt safely.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LobbyService = {}

local LOBBY_FOLDER_NAME = "Lobby"
local ARCHITECTURE_FOLDER_NAME = "LobbyArchitecture"
local MAX_INTERACT_DISTANCE = 20

type InteractableConfig = {
    name: string,
    promptName: string,
    actionText: string,
    objectText: string,
    position: Vector3,
    size: Vector3,
    color: Color3,
    message: string,
}

local INTERACTABLES: { InteractableConfig } = {
    {
        name = "MissionBoard",
        promptName = "MissionBoardPrompt",
        actionText = "View Missions",
        objectText = "Mission Board",
        position = Vector3.new(-17, 5, -22),
        size = Vector3.new(8, 7, 1.5),
        color = Color3.fromRGB(190, 145, 76),
        message = "Mission system coming soon.",
    },
    {
        name = "RecruitmentPortal",
        promptName = "RecruitmentPortalPrompt",
        actionText = "Recruit Heroes",
        objectText = "Recruitment Portal",
        position = Vector3.new(0, 6, -27),
        size = Vector3.new(8, 10, 2),
        color = Color3.fromRGB(73, 177, 220),
        message = "Recruitment system coming soon.",
    },
    {
        name = "HeroRoster",
        promptName = "HeroRosterPrompt",
        actionText = "View Roster",
        objectText = "Hero Roster",
        position = Vector3.new(17, 5, -22),
        size = Vector3.new(7, 7, 1.5),
        color = Color3.fromRGB(105, 190, 133),
        message = "Hero roster coming soon.",
    },
}

local PALETTE = {
    stone = Color3.fromRGB(54, 61, 76),
    stoneLight = Color3.fromRGB(82, 91, 108),
    stoneDark = Color3.fromRGB(34, 39, 52),
    trim = Color3.fromRGB(135, 145, 160),
    gold = Color3.fromRGB(232, 181, 91),
    goldDark = Color3.fromRGB(125, 86, 45),
    blue = Color3.fromRGB(80, 180, 225),
    blueDark = Color3.fromRGB(33, 91, 132),
    floor = Color3.fromRGB(45, 51, 65),
}

local function getOrCreateFolder(parent: Instance, name: string): Folder
    local existing = parent:FindFirstChild(name)
    if existing and existing:IsA("Folder") then
        return existing
    end

    if existing then
        existing:Destroy()
    end

    local folder = Instance.new("Folder")
    folder.Name = name
    folder.Parent = parent
    return folder
end

local function getOrCreatePart(parent: Instance, name: string): Part
    local existing = parent:FindFirstChild(name)
    if existing and existing:IsA("Part") then
        return existing
    end

    if existing then
        existing:Destroy()
    end

    local part = Instance.new("Part")
    part.Name = name
    part.Anchored = true
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    return part
end

local function makePart(
    parent: Instance,
    name: string,
    size: Vector3,
    position: Vector3,
    color: Color3,
    material: Enum.Material?,
    transparency: number?
): Part
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Material = material or Enum.Material.Slate
    part.Color = color
    part.Transparency = transparency or 0
    part.CanCollide = true
    part.CastShadow = true
    part.Parent = parent
    return part
end

local function makePillar(parent: Instance, prefix: string, x: number, z: number)
    makePart(parent, prefix .. "_Foot", Vector3.new(8, 2, 8), Vector3.new(x, 1, z), PALETTE.stoneDark, Enum.Material.Basalt)
    makePart(parent, prefix .. "_Base", Vector3.new(6, 2, 6), Vector3.new(x, 3, z), PALETTE.trim, Enum.Material.Slate)
    makePart(parent, prefix .. "_Shaft", Vector3.new(4, 22, 4), Vector3.new(x, 15, z), PALETTE.stoneLight, Enum.Material.Cobblestone)
    makePart(parent, prefix .. "_Capital", Vector3.new(7, 2, 7), Vector3.new(x, 27, z), PALETTE.trim, Enum.Material.Slate)
    makePart(parent, prefix .. "_Crown", Vector3.new(5, 1, 5), Vector3.new(x, 28.5, z), PALETTE.goldDark, Enum.Material.Metal)
end

local function makeWallDetails(parent: Instance, prefix: string, center: Vector3, horizontalSize: Vector3)
    -- Recessed-looking vertical stone bays and a continuous upper wall band.
    local wall = makePart(
        parent,
        prefix .. "_Main",
        horizontalSize,
        center,
        PALETTE.stone,
        Enum.Material.Cobblestone
    )
    wall.CastShadow = true

    local isBackOrFront = horizontalSize.X > horizontalSize.Z
    local axis = if isBackOrFront then Vector3.new(1, 0, 0) else Vector3.new(0, 0, 1)
    local wallLength = if isBackOrFront then horizontalSize.X else horizontalSize.Z
    local facingOffset = if isBackOrFront then Vector3.new(0, 0, if center.Z < 0 then 2.1 else -2.1)
        else Vector3.new(if center.X < 0 then 2.1 else -2.1, 0, 0)

    for index = -1, 1 do
        local bayPosition = center + axis * (index * 18) + facingOffset
        makePart(
            parent,
            prefix .. "_BayTrim_" .. tostring(index + 2),
            if isBackOrFront then Vector3.new(1.2, 23, 0.45) else Vector3.new(0.45, 23, 1.2),
            bayPosition + Vector3.new(0, 1, 0),
            PALETTE.trim,
            Enum.Material.Slate
        )
    end

    local bandPosition = center + Vector3.new(0, horizontalSize.Y / 2 - 2, 0) + facingOffset
    makePart(
        parent,
        prefix .. "_UpperBand",
        if isBackOrFront then Vector3.new(wallLength, 2, 0.8) else Vector3.new(0.8, 2, wallLength),
        bandPosition,
        PALETTE.goldDark,
        Enum.Material.Metal
    )
end

local function createArchitecture(lobbyFolder: Folder)
    local architecture = getOrCreateFolder(lobbyFolder, ARCHITECTURE_FOLDER_NAME)
    architecture:ClearAllChildren()

    local floor = getOrCreatePart(lobbyFolder, "LobbyFloor")
    floor.Size = Vector3.new(88, 1, 88)
    floor.Position = Vector3.new(0, -0.5, 0)
    floor.Material = Enum.Material.Slate
    floor.Color = PALETTE.floor
    floor.Anchored = true

    -- Main tower chamber: tall, enclosed stone walls with an intentionally open
    -- ceiling. The upper wall course and parapet make the room read as a tower,
    -- rather than a flat arena with four low boundary walls.

    makeWallDetails(architecture, "BackWall", Vector3.new(0, 16, -38), Vector3.new(80, 32, 4))
    makeWallDetails(architecture, "FrontWall", Vector3.new(0, 16, 38), Vector3.new(80, 32, 4))
    makeWallDetails(architecture, "LeftWall", Vector3.new(-38, 16, 0), Vector3.new(4, 32, 80))
    makeWallDetails(architecture, "RightWall", Vector3.new(38, 16, 0), Vector3.new(4, 32, 80))

    -- Upper parapet and crenellations: visible silhouette when looking upward.
    makePart(architecture, "Parapet_Back", Vector3.new(84, 2, 6), Vector3.new(0, 33, -38), PALETTE.stoneDark, Enum.Material.Basalt)
    makePart(architecture, "Parapet_Front", Vector3.new(84, 2, 6), Vector3.new(0, 33, 38), PALETTE.stoneDark, Enum.Material.Basalt)
    makePart(architecture, "Parapet_Left", Vector3.new(6, 2, 84), Vector3.new(-38, 33, 0), PALETTE.stoneDark, Enum.Material.Basalt)
    makePart(architecture, "Parapet_Right", Vector3.new(6, 2, 84), Vector3.new(38, 33, 0), PALETTE.stoneDark, Enum.Material.Basalt)

    for index = -4, 4 do
        local offset = index * 9
        makePart(architecture, "Merlon_Back_" .. tostring(index + 5), Vector3.new(4, 3, 5), Vector3.new(offset, 35.5, -38), PALETTE.stoneLight, Enum.Material.Cobblestone)
        makePart(architecture, "Merlon_Front_" .. tostring(index + 5), Vector3.new(4, 3, 5), Vector3.new(offset, 35.5, 38), PALETTE.stoneLight, Enum.Material.Cobblestone)
        makePart(architecture, "Merlon_Left_" .. tostring(index + 5), Vector3.new(5, 3, 4), Vector3.new(-38, 35.5, offset), PALETTE.stoneLight, Enum.Material.Cobblestone)
        makePart(architecture, "Merlon_Right_" .. tostring(index + 5), Vector3.new(5, 3, 4), Vector3.new(38, 35.5, offset), PALETTE.stoneLight, Enum.Material.Cobblestone)
    end

    makePillar(architecture, "Pillar_NW", -34, -34)
    makePillar(architecture, "Pillar_NE", 34, -34)
    makePillar(architecture, "Pillar_SW", -34, 34)
    makePillar(architecture, "Pillar_SE", 34, 34)

    -- Inner ring beams visually tie the four structural columns together.
    makePart(architecture, "UpperBeam_Back", Vector3.new(68, 2, 3), Vector3.new(0, 28, -32), PALETTE.trim, Enum.Material.Metal)
    makePart(architecture, "UpperBeam_Front", Vector3.new(68, 2, 3), Vector3.new(0, 28, 32), PALETTE.trim, Enum.Material.Metal)
    makePart(architecture, "UpperBeam_Left", Vector3.new(3, 2, 64), Vector3.new(-32, 28, 0), PALETTE.trim, Enum.Material.Metal)
    makePart(architecture, "UpperBeam_Right", Vector3.new(3, 2, 64), Vector3.new(32, 28, 0), PALETTE.trim, Enum.Material.Metal)

    -- Floor inlay: readable path toward the three points of interest.
    makePart(architecture, "CentralRunway", Vector3.new(16, 0.12, 42), Vector3.new(0, 0.08, 7), PALETTE.stoneLight, Enum.Material.Slate)
    makePart(architecture, "RunwayGoldLine_Left", Vector3.new(0.35, 0.16, 42), Vector3.new(-8, 0.15, 7), PALETTE.gold, Enum.Material.Neon)
    makePart(architecture, "RunwayGoldLine_Right", Vector3.new(0.35, 0.16, 42), Vector3.new(8, 0.15, 7), PALETTE.gold, Enum.Material.Neon)

    for index = -3, 3 do
        makePart(architecture, "FloorTile_" .. tostring(index + 4), Vector3.new(62, 0.08, 0.25), Vector3.new(0, 0.12, index * 9), PALETTE.trim, Enum.Material.Metal)
    end

    -- Wall sconces and warm light make the stone volume legible.
    for index = -2, 2 do
        for _, side in { -1, 1 } do
            local sconce = makePart(
                architecture,
                "WallSconce_" .. tostring(index + 3) .. "_" .. tostring(side),
                Vector3.new(1.4, 2.6, 0.8),
                Vector3.new(index * 13, 17, side * 35.4),
                PALETTE.goldDark,
                Enum.Material.Metal
            )
            local light = Instance.new("PointLight")
            light.Name = "WarmGlow"
            light.Color = Color3.fromRGB(255, 190, 110)
            light.Brightness = 1.1
            light.Range = 18
            light.Shadows = true
            light.Parent = sconce
        end
    end

    -- A large title plaque anchors the far wall without blocking the open roof.
    makePart(architecture, "TitlePlaque", Vector3.new(24, 7, 1), Vector3.new(0, 23, -35.4), PALETTE.stoneDark, Enum.Material.Basalt)
    makePart(architecture, "TitlePlaqueTopTrim", Vector3.new(26, 0.6, 1.4), Vector3.new(0, 26.8, -35.2), PALETTE.gold, Enum.Material.Metal)
    makePart(architecture, "TitlePlaqueBottomTrim", Vector3.new(26, 0.6, 1.4), Vector3.new(0, 19.2, -35.2), PALETTE.gold, Enum.Material.Metal)

    local titleGui = Instance.new("SurfaceGui")
    titleGui.Name = "TowerTitleSurface"
    titleGui.Face = Enum.NormalId.Back
    titleGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    titleGui.PixelsPerStud = 45
    titleGui.Parent = architecture:FindFirstChild("TitlePlaque")

    local titleText = Instance.new("TextLabel")
    titleText.Name = "Title"
    titleText.Size = UDim2.fromScale(1, 1)
    titleText.BackgroundTransparency = 1
    titleText.Font = Enum.Font.GothamBlack
    titleText.Text = "TOWERBOUND"
    titleText.TextColor3 = PALETTE.gold
    titleText.TextScaled = true
    titleText.Parent = titleGui
end

local function addLabel(part: Part, text: string)
    local existingGui = part:FindFirstChild("LabelGui")
    if existingGui and existingGui:IsA("BillboardGui") then
        existingGui:Destroy()
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "LabelGui"
    billboard.Size = UDim2.fromOffset(240, 54)
    billboard.StudsOffset = Vector3.new(0, part.Size.Y / 2 + 2, 0)
    billboard.AlwaysOnTop = false
    billboard.LightInfluence = 0
    billboard.Parent = part

    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = PALETTE.stoneDark
    label.BackgroundTransparency = 0.08
    label.BorderSizePixel = 0
    label.TextColor3 = Color3.fromRGB(255, 231, 177)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = text
    label.Parent = billboard

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = PALETTE.gold
    stroke.Thickness = 1.5
    stroke.Parent = label
end

local function ensurePrompt(part: Part, config: InteractableConfig): ProximityPrompt
    local prompt = part:FindFirstChild(config.promptName)
    if prompt and prompt:IsA("ProximityPrompt") then
        prompt.ActionText = config.actionText
        prompt.ObjectText = config.objectText
        prompt.HoldDuration = 0
        prompt.MaxActivationDistance = 10
        prompt.RequiresLineOfSight = false
        return prompt
    end

    if prompt then
        prompt:Destroy()
    end

    local newPrompt = Instance.new("ProximityPrompt")
    newPrompt.Name = config.promptName
    newPrompt.ActionText = config.actionText
    newPrompt.ObjectText = config.objectText
    newPrompt.HoldDuration = 0
    newPrompt.MaxActivationDistance = 10
    newPrompt.RequiresLineOfSight = false
    newPrompt.Parent = part
    return newPrompt
end

local function createInteractables(lobbyFolder: Folder): { [string]: { part: Part, message: string } }
    local interactablesFolder = getOrCreateFolder(lobbyFolder, "Interactables")
    local result: { [string]: { part: Part, message: string } } = {}

    for _, config in INTERACTABLES do
        local part = getOrCreatePart(interactablesFolder, config.name)
        part.Size = config.size
        part.Position = config.position
        part.Anchored = true
        part.Material = Enum.Material.Neon
        part.Color = config.color
        part.CanCollide = true
        part.TopSurface = Enum.SurfaceType.Smooth
        part.BottomSurface = Enum.SurfaceType.Smooth
        ensurePrompt(part, config)
        addLabel(part, config.objectText)

        local pedestal = getOrCreatePart(interactablesFolder, config.name .. "_Pedestal")
        pedestal.Size = Vector3.new(config.size.X + 2, 1.2, config.size.Z + 2)
        pedestal.Position = config.position - Vector3.new(0, config.size.Y / 2 + 0.8, 0)
        pedestal.Material = Enum.Material.Basalt
        pedestal.Color = PALETTE.stoneDark
        pedestal.CanCollide = true

        local accent = getOrCreatePart(interactablesFolder, config.name .. "_Accent")
        accent.Size = Vector3.new(config.size.X + 2.5, 0.25, config.size.Z + 2.5)
        accent.Position = pedestal.Position + Vector3.new(0, 0.72, 0)
        accent.Material = Enum.Material.Metal
        accent.Color = PALETTE.gold
        accent.CanCollide = false

        result[config.name] = {
            part = part,
            message = config.message,
        }
    end

    return result
end

local function createSpawn(lobbyFolder: Folder)
    local spawn = Workspace:FindFirstChild("LobbySpawn")
    if not spawn or not spawn:IsA("SpawnLocation") then
        if spawn then
            spawn:Destroy()
        end
        spawn = Instance.new("SpawnLocation")
        spawn.Name = "LobbySpawn"
        spawn.Parent = lobbyFolder
    end

    spawn.Anchored = true
    spawn.Size = Vector3.new(8, 1, 8)
    spawn.Position = Vector3.new(0, 0.6, 24)
    spawn.Neutral = true
    spawn.CanCollide = true
    spawn.Material = Enum.Material.Metal
    spawn.Color = PALETTE.goldDark
end

local function isNearPart(player: Player, part: Part): boolean
    local character = player.Character
    if not character then
        return false
    end

    local root = character:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then
        return false
    end

    return (root.Position - part.Position).Magnitude <= MAX_INTERACT_DISTANCE
end

function LobbyService.init(remotes)
    local lobbyFolder = getOrCreateFolder(Workspace, LOBBY_FOLDER_NAME)

    -- Remove only the old graybox wall parts created by the previous version.
    for _, legacyName in { "WallBack", "WallFront", "WallLeft", "WallRight", "LobbyTitle" } do
        local legacyPart = lobbyFolder:FindFirstChild(legacyName)
        if legacyPart then
            legacyPart:Destroy()
        end
    end

    createArchitecture(lobbyFolder)
    createSpawn(lobbyFolder)
    local interactables = createInteractables(lobbyFolder)

    remotes.LobbyStatusRequest.OnServerEvent:Connect(function(player: Player, payload: unknown)
        local action: unknown = nil
        local target: unknown = nil

        if typeof(payload) == "string" then
            if payload == "Ping" then
                action = "Ping"
            elseif payload == "PortalInteract" then
                action = "Interact"
                target = "MissionBoard"
            else
                warn(("[LobbyService] %s sent unknown legacy lobby action"):format(player.Name))
                return
            end
        elseif typeof(payload) == "table" then
            action = (payload :: any).action
            target = (payload :: any).target
        else
            warn(("[LobbyService] %s sent invalid lobby payload type"):format(player.Name))
            return
        end

        if action ~= "Ping" and action ~= "Interact" then
            warn(("[LobbyService] %s sent unknown lobby action"):format(player.Name))
            return
        end

        if action == "Ping" then
            local message = ("Lobby ready. Welcome, %s! (Active players: %d)"):format(
                player.DisplayName,
                #Players:GetPlayers()
            )
            remotes.LobbyStatusResponse:FireClient(player, { kind = "Status", message = message })
            return
        end

        if typeof(target) ~= "string" then
            warn(("[LobbyService] %s sent invalid interaction target"):format(player.Name))
            return
        end

        local interactable = interactables[target]
        if not interactable then
            warn(("[LobbyService] %s sent unknown interactable: %s"):format(player.Name, target))
            return
        end

        if not isNearPart(player, interactable.part) then
            remotes.LobbyStatusResponse:FireClient(player, {
                kind = "Error",
                message = "Move closer before interacting.",
            })
            return
        end

        remotes.LobbyStatusResponse:FireClient(player, {
            kind = "Interaction",
            target = target,
            message = interactable.message,
        })
    end)

    Players.PlayerAdded:Connect(function(player: Player)
        print(("[LobbyService] Player joined lobby: %s (%d)"):format(player.Name, player.UserId))
    end)

    print("[LobbyService] Ready (tower hall architecture generated)")
end

return LobbyService
