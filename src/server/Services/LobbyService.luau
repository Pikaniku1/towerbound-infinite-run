--!strict
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LobbyService = {}

local PORTAL_NAME = "MissionPortal"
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

function LobbyService.init(remotes)
    local portal = createLobbyPortal()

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

            local message = ("Portal acknowledged, %s. Mission system is not available yet (Milestone 2 lobby shell)."):format(
                player.DisplayName
            )
            print(("[LobbyService] Portal interaction from %s (%d)"):format(player.Name, player.UserId))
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
