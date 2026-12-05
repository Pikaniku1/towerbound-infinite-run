--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local RemoteNames = require(Shared:WaitForChild("Remotes"):WaitForChild("RemoteNames"))

local LobbyController = {}

local function waitForRemotes(): Folder
    return ReplicatedStorage:WaitForChild("Remotes")
end

local function createLobbyGui(onPing: () -> ()): (TextLabel, Frame, ScreenGui)
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LobbyTestGui"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Name = "Panel"
    frame.AnchorPoint = Vector2.new(0.5, 1)
    frame.Position = UDim2.new(0.5, 0, 1, -24)
    frame.Size = UDim2.fromOffset(360, 120)
    frame.BackgroundColor3 = Color3.fromRGB(28, 31, 40)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, -24, 0, 32)
    title.Position = UDim2.fromOffset(12, 10)
    title.BackgroundTransparency = 1
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Text = "Towerbound Lobby (Test)"
    title.Parent = frame

    local status = Instance.new("TextLabel")
    status.Name = "Status"
    status.Size = UDim2.new(1, -24, 0, 28)
    status.Position = UDim2.fromOffset(12, 42)
    status.BackgroundTransparency = 1
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextWrapped = true
    status.Font = Enum.Font.Gotham
    status.TextSize = 14
    status.TextColor3 = Color3.fromRGB(220, 220, 220)
    status.Text = "Press the button to test the client -> server connection."
    status.Parent = frame

    local button = Instance.new("TextButton")
    button.Name = "PingButton"
    button.Size = UDim2.new(1, -24, 0, 34)
    button.Position = UDim2.fromOffset(12, 76)
    button.BackgroundColor3 = Color3.fromRGB(72, 120, 255)
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = "Test Lobby Connection"
    button.Parent = frame

    local toast = Instance.new("TextLabel")
    toast.Name = "Toast"
    toast.AnchorPoint = Vector2.new(0.5, 0)
    toast.Position = UDim2.new(0.5, 0, 0, 24)
    toast.Size = UDim2.fromOffset(520, 40)
    toast.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    toast.BackgroundTransparency = 0.15
    toast.BorderSizePixel = 0
    toast.Font = Enum.Font.Gotham
    toast.TextSize = 15
    toast.TextColor3 = Color3.fromRGB(255, 255, 255)
    toast.TextWrapped = true
    toast.Text = ""
    toast.Visible = false
    toast.Parent = screenGui

    button.Activated:Connect(onPing)

    return toast, frame, screenGui
end

function LobbyController.init()
    local remotesFolder = waitForRemotes()
    local request = remotesFolder:WaitForChild(RemoteNames.LobbyStatusRequest) :: RemoteEvent
    local response = remotesFolder:WaitForChild(RemoteNames.LobbyStatusResponse) :: RemoteEvent

    local toastLabel: TextLabel? = nil
    local panel: Frame? = nil
    local toastToken = 0

    local function showToast(message: string, durationSeconds: number?)
        if not toastLabel then
            return
        end

        toastToken += 1
        local currentToken = toastToken
        toastLabel.Text = message
        toastLabel.Visible = true

        local duration = durationSeconds or 3
        task.delay(duration, function()
            if toastLabel and toastToken == currentToken then
                toastLabel.Visible = false
            end
        end)
    end

    local function sendPing()
        showToast("Sending request to server...")
        request:FireServer("Ping")
        if panel then
            panel.Visible = false
        end
    end

    toastLabel, panel = createLobbyGui(sendPing)

    local lastPortalRequestAt = 0
    local function sendPortalInteract()
        local now = os.clock()
        if now - lastPortalRequestAt < 1 then
            return
        end
        lastPortalRequestAt = now
        showToast("Contacting server about portal...")
        request:FireServer("PortalInteract")
    end

    task.spawn(function()
        local portal = workspace:WaitForChild("MissionPortal", 30)
        if not portal then
            warn("[LobbyController] MissionPortal not found in workspace")
            return
        end
        local prompt = portal:FindFirstChildWhichIsA("ProximityPrompt", true)
        if not prompt then
            warn("[LobbyController] Portal prompt not found")
            return
        end
        prompt.Triggered:Connect(function()
            sendPortalInteract()
        end)
        print("[LobbyController] Portal prompt connected")
    end)

    local ProximityPromptService = game:GetService("ProximityPromptService")
    ProximityPromptService.PromptTriggered:Connect(function(prompt, playerWhoTriggered)
        if playerWhoTriggered ~= Players.LocalPlayer then
            return
        end
        if prompt.Name == "PortalPrompt" then
            sendPortalInteract()
        end
    end)

    response.OnClientEvent:Connect(function(message: unknown)
        if typeof(message) ~= "string" then
            return
        end
        showToast(message)
        print("[LobbyController] Server response:", message)
    end)

    print("[LobbyController] Ready")
end

return LobbyController
