--!strict
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LobbyService = {}

local LOBBY_FOLDER_NAME = "Lobby"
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
        position = Vector3.new(-14, 4, -18),
        size = Vector3.new(8, 6, 1),
        color = Color3.fromRGB(120, 86, 52),
        message = "Mission system coming soon.",
    },
    {
        name = "RecruitmentPortal",
        promptName = "RecruitmentPortalPrompt",
        actionText = "Recruit Heroes",
        objectText = "Recruitment Portal",
        position = Vector3.new(0, 4, -22),
        size = Vector3.new(6, 8, 1),
        color = Color3.fromRGB(80, 170, 255),
        message = "Recruitment system coming soon.",
    },
    {
        name = "HeroRoster",
        promptName = "HeroRosterPrompt",
        actionText = "View Roster",
        objectText = "Hero Roster",
        position = Vector3.new(14, 3, -18),
        size = Vector3.new(5, 5, 1),
        color = Color3.fromRGB(110, 200, 120),
        message = "Hero roster coming soon.",
    },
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

local function getOrCreatePart(parent: Instance, name: string): Part
    local existing = parent:FindFirstChild(name)
    if existing and existing:IsA("Part") then
        return existing
    end

    local part = Instance.new("Part")
    part.Name = name
    part.Anchored = true
    part.Parent = parent
    return part
end

local function addLabel(part: Part, text: string)
    local existingGui = part:FindFirstChild("LabelGui")
    if existingGui and existingGui:IsA("BillboardGui") then
        local existingLabel = existingGui:FindFirstChild("Label")
        if existingLabel and existingLabel:IsA("TextLabel") then
            existingLabel.Text = text
        end
        return
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "LabelGui"
    billboard.Size = UDim2.fromOffset(220, 50)
    billboard.StudsOffset = Vector3.new(0, part.Size.Y / 2 + 1.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = part

    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    label.BackgroundTransparency = 0.2
    label.BorderSizePixel = 0
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = text
    label.Parent = billboard

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label
end

local function ensurePrompt(part: Part, config: InteractableConfig): ProximityPrompt
    local prompt = part:FindFirstChild(config.promptName)
    if prompt and prompt:IsA("ProximityPrompt") then
        prompt.ActionText = config.actionText
        prompt.ObjectText = config.objectText
        prompt.HoldDuration = 0
        prompt.MaxActivationDistance = 10
        return prompt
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

local function createLobbyWorld(lobbyFolder: Folder)
    local floor = getOrCreatePart(lobbyFolder, "LobbyFloor")
    floor.Size = Vector3.new(80, 1, 80)
    floor.Position = Vector3.new(0, -0.5, 0)
    floor.Material = Enum.Material.Slate
    floor.Color = Color3.fromRGB(72, 72, 82)

    local wallBack = getOrCreatePart(lobbyFolder, "WallBack")
    wallBack.Size = Vector3.new(80, 12, 1)
    wallBack.Position = Vector3.new(0, 6, -40)
    wallBack.Color = Color3.fromRGB(58, 58, 70)

    local wallFront = getOrCreatePart(lobbyFolder, "WallFront")
    wallFront.Size = Vector3.new(80, 12, 1)
    wallFront.Position = Vector3.new(0, 6, 40)
    wallFront.Color = Color3.fromRGB(58, 58, 70)

    local wallLeft = getOrCreatePart(lobbyFolder, "WallLeft")
    wallLeft.Size = Vector3.new(1, 12, 80)
    wallLeft.Position = Vector3.new(-40, 6, 0)
    wallLeft.Color = Color3.fromRGB(52, 52, 64)

    local wallRight = getOrCreatePart(lobbyFolder, "WallRight")
    wallRight.Size = Vector3.new(1, 12, 80)
    wallRight.Position = Vector3.new(40, 6, 0)
    wallRight.Color = Color3.fromRGB(52, 52, 64)

    local spawn = Workspace:FindFirstChild("LobbySpawn")
    if not spawn or not spawn:IsA("SpawnLocation") then
        local newSpawn = Instance.new("SpawnLocation")
        newSpawn.Name = "LobbySpawn"
        newSpawn.Anchored = true
        newSpawn.Size = Vector3.new(8, 1, 8)
        newSpawn.Position = Vector3.new(0, 0.5, 20)
        newSpawn.Neutral = true
        newSpawn.CanCollide = true
        newSpawn.Material = Enum.Material.SmoothPlastic
        newSpawn.Color = Color3.fromRGB(120, 180, 120)
        newSpawn.Parent = lobbyFolder
        spawn = newSpawn
    end

    local titlePart = getOrCreatePart(lobbyFolder, "LobbyTitle")
    titlePart.Size = Vector3.new(12, 1.5, 1)
    titlePart.Position = Vector3.new(0, 10, -38)
    titlePart.Material = Enum.Material.Neon
    titlePart.Color = Color3.fromRGB(255, 210, 90)

    local existingGui = titlePart:FindFirstChild("LabelGui")
    if existingGui and existingGui:IsA("BillboardGui") then
        existingGui.Size = UDim2.fromOffset(180, 36)
        existingGui.StudsOffset = Vector3.new(0, 2, 0)
        existingGui.AlwaysOnTop = false
        local existingLabel = existingGui:FindFirstChild("Label")
        if existingLabel and existingLabel:IsA("TextLabel") then
            existingLabel.Text = "TOWERBOUND"
            existingLabel.TextSize = 18
            existingLabel.TextScaled = false
        end
    else
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "LabelGui"
        billboard.Size = UDim2.fromOffset(180, 36)
        billboard.StudsOffset = Vector3.new(0, 2, 0)
        billboard.AlwaysOnTop = false
        billboard.Parent = titlePart

        local label = Instance.new("TextLabel")
        label.Name = "Label"
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
        label.BackgroundTransparency = 0.3
        label.BorderSizePixel = 0
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.Text = "TOWERBOUND"
        label.Parent = billboard
    end
end

local function createInteractables(lobbyFolder: Folder): { [string]: { part: Part, message: string } }
    local interactablesFolder = getOrCreateFolder(lobbyFolder, "Interactables")
    local result: { [string]: { part: Part, message: string } } = {}

    for _, config in INTERACTABLES do
        local part = getOrCreatePart(interactablesFolder, config.name)
        part.Size = config.size
        part.Position = config.position
        part.Material = Enum.Material.SmoothPlastic
        part.Color = config.color
        ensurePrompt(part, config)
        addLabel(part, config.objectText)
        result[config.name] = {
            part = part,
            message = config.message,
        }
    end

    return result
end

local function isNearPart(player: Player, part: Part): boolean
    local character = player.Character
    if not character then
        return false
    end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp or not hrp:IsA("BasePart") then
        return false
    end

    return (hrp.Position - part.Position).Magnitude <= MAX_INTERACT_DISTANCE
end

function LobbyService.init(remotes)
    local lobbyFolder = getOrCreateFolder(Workspace, LOBBY_FOLDER_NAME)
    createLobbyWorld(lobbyFolder)
    local interactables = createInteractables(lobbyFolder)

    remotes.LobbyStatusRequest.OnServerEvent:Connect(function(player: Player, payload: unknown)
        local action: unknown = nil
        local target: unknown = nil

        if typeof(payload) == "string" then
            -- Backward compatibility with earlier milestone payloads.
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
            print(("[LobbyService] Lobby ping from %s (%d)"):format(player.Name, player.UserId))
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
            warn(("[LobbyService] %s tried to interact from too far away: %s"):format(player.Name, target))
            remotes.LobbyStatusResponse:FireClient(player, {
                kind = "Error",
                message = "Move closer before interacting.",
            })
            return
        end

        print(("[LobbyService] %s interacted with %s"):format(player.Name, target))
        remotes.LobbyStatusResponse:FireClient(player, {
            kind = "Interaction",
            target = target,
            message = interactable.message,
        })
    end)

    Players.PlayerAdded:Connect(function(player: Player)
        print(("[LobbyService] Player joined lobby: %s (%d)"):format(player.Name, player.UserId))
    end)

    print("[LobbyService] Ready (lobby graybox created)")
end

return LobbyService
