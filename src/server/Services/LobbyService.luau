--!strict
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LobbyService = {}

local PORTAL_NAME = "MissionPortal"
local MISSION_AREA_NAME = "MissionArea"
local MAX_INTERACT_DISTANCE = 20

local function createLobbyPortal(): Part
    local existing = Workspace:FindFirstChild(PORTAL_NAME)
    if existing and existing:IsA("Part") then
        return existing
    end

    local portal = Instance.new("Part")
    portal.Name = PORTAL_NAME
    portal.Anchored = true
    portal.Size = Vector3.new(6, 8, 1)
    portal.Position = Vector3.new(0, 4, -20)
    portal.Material = Enum.Material.Neon
    portal.Color = Color3.fromRGB(80, 170, 255)
    portal.Parent = Workspace

    local prompt = Instance.new("ProximityPrompt")
    prompt.Name = "PortalPrompt"
    prompt.ActionText = "Enter Mission"
    prompt.ObjectText = "Mission Portal"
    prompt.HoldDuration = 0
    prompt.MaxActivationDistance = 10
    prompt.Parent = portal

    return portal
end

local function createMissionArea(): Part
    local existing = Workspace:FindFirstChild(MISSION_AREA_NAME)
    if existing and existing:IsA("Part") then
        return existing
    end

    local area = Instance.new("Part")
    area.Name = MISSION_AREA_NAME
    area.Anchored = true
    area.Size = Vector3.new(40, 1, 40)
    area.Position = Vector3.new(0, 0.5, -80)
    area.Material = Enum.Material.Slate
    area.Color = Color3.fromRGB(90, 90, 95)
    area.Parent = Workspace

    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "MissionSpawn"
    spawn.Anchored = true
    spawn.Size = Vector3.new(6, 1, 6)
    spawn.Position = Vector3.new(0, 1, -80)
    spawn.Neutral = true
    spawn.CanCollide = true
    spawn.Transparency = 0.2
    spawn.Parent = Workspace

    return area
end

local function isNearPortal(player: Player, portal: Part): boolean
    local character = player.Character
    if not character then
        return false
    end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp or not hrp:IsA("BasePart") then
        return false
    end

    return (hrp.Position - portal.Position).Magnitude <= MAX_INTERACT_DISTANCE
end

local function teleportToMission(player: Player): boolean
    local character = player.Character
    if not character then
        return false
    end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp or not hrp:IsA("BasePart") then
        return false
    end

    hrp.CFrame = CFrame.new(0, 5, -80)
    return true
end

function LobbyService.init(remotes)
    local portal = createLobbyPortal()
    createMissionArea()

    remotes.LobbyStatusRequest.OnServerEvent:Connect(function(player: Player, payload: unknown)
        if typeof(payload) ~= "string" then
            warn(("[LobbyService] %s sent invalid lobby payload"):format(player.Name))
            return
        end

        if payload == "Ping" then
            local message = ("Lobby ready. Welcome, %s! (Active players: %d)"):format(
                player.DisplayName,
                #Players:GetPlayers()
            )
            print(("[LobbyService] Lobby ping from %s (%d)"):format(player.Name, player.UserId))
            remotes.LobbyStatusResponse:FireClient(player, message)
            return
        end

        if payload == "PortalInteract" then
            if not isNearPortal(player, portal) then
                warn(("[LobbyService] %s tried portal interaction too far away"):format(player.Name))
                remotes.LobbyStatusResponse:FireClient(player, "You are too far from the portal.")
                return
            end

            local teleported = teleportToMission(player)
            if not teleported then
                remotes.LobbyStatusResponse:FireClient(player, "Could not enter mission: character not ready.")
                return
            end

            local message = ("Entering mission portal... Welcome to the mission area, %s!"):format(player.DisplayName)
            print(("[LobbyService] Portal interaction from %s (%d) - teleported to mission area"):format(
                player.Name,
                player.UserId
            ))
            remotes.LobbyStatusResponse:FireClient(player, message)
            return
        end

        warn(("[LobbyService] %s sent unknown lobby action: %s"):format(player.Name, tostring(payload)))
    end)

    Players.PlayerAdded:Connect(function(player: Player)
        print(("[LobbyService] Player joined lobby: %s (%d)"):format(player.Name, player.UserId))
    end)

    print("[LobbyService] Ready (portal created)")
end

return LobbyService
