--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local RemoteNames = require(Shared:WaitForChild("Remotes"):WaitForChild("RemoteNames"))

local RemotesService = {}

local REMOTES_FOLDER_NAME = "Remotes"

local function getOrCreateFolder(): Folder
    local existing = ReplicatedStorage:FindFirstChild(REMOTES_FOLDER_NAME)
    if existing and existing:IsA("Folder") then
        return existing
    end

    local folder = Instance.new("Folder")
    folder.Name = REMOTES_FOLDER_NAME
    folder.Parent = ReplicatedStorage
    return folder
end

local function getOrCreateRemoteEvent(folder: Folder, name: string): RemoteEvent
    local existing = folder:FindFirstChild(name)
    if existing and existing:IsA("RemoteEvent") then
        return existing
    end

    local remote = Instance.new("RemoteEvent")
    remote.Name = name
    remote.Parent = folder
    return remote
end

function RemotesService.init()
    local folder = getOrCreateFolder()

    RemotesService.folder = folder
    RemotesService.LobbyStatusRequest = getOrCreateRemoteEvent(folder, RemoteNames.LobbyStatusRequest)
    RemotesService.LobbyStatusResponse = getOrCreateRemoteEvent(folder, RemoteNames.LobbyStatusResponse)
    RemotesService.EnvironmentStateUpdate = getOrCreateRemoteEvent(folder, RemoteNames.EnvironmentStateUpdate)

    return RemotesService
end

return RemotesService
