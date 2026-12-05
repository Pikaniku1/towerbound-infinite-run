--!strict
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local RemoteNames = require(Shared:WaitForChild("Remotes"):WaitForChild("RemoteNames"))

local LobbyController = {}

local INTERACTABLES = {
    MissionBoard = "MissionBoardPrompt",
    RecruitmentPortal = "RecruitmentPortalPrompt",
    HeroRoster = "HeroRosterPrompt",
}

local function waitForRemotes(): Folder
    return ReplicatedStorage:WaitForChild("Remotes")
end

local function createLobbyGui(onPing: () -> ()): (TextLabel, Frame)
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LobbyHud"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.AnchorPoint = Vector2.new(0.5, 0)
    title.Position = UDim2.new(0.5, 0, 0, 16)
    title.Size = UDim2.fromOffset(420, 44)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    title.BackgroundTransparency = 0.15
    title.BorderSizePixel = 0
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 24
    title.TextColor3 = Color3.fromRGB(255, 225, 120)
    title.Text = "TOWERBOUND: INFINITE RUN"
    title.Parent = screenGui

    local panel = Instance.new("Frame")
    panel.Name = "Panel"
    panel.AnchorPoint = Vector2.new(0.5, 1)
    panel.Position = UDim2.new(0.5, 0, 1, -24)
    panel.Size = UDim2.fromOffset(360, 120)
    panel.BackgroundColor3 = Color3.fromRGB(28, 31, 40)
    panel.BorderSizePixel = 0
    panel.Parent = screenGui

    local panelTitle = Instance.new("TextLabel")
    panelTitle.Name = "PanelTitle"
    panelTitle.Size = UDim2.new(1, -24, 0, 28)
    panelTitle.Position = UDim2.fromOffset(12, 10)
    panelTitle.BackgroundTransparency = 1
    panelTitle.TextXAlignment = Enum.TextXAlignment.Left
    panelTitle.Font = Enum.Font.GothamBold
    panelTitle.TextSize = 18
    panelTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    panelTitle.Text = "Lobby Test"
    panelTitle.Parent = panel

    local hint = Instance.new("TextLabel")
    hint.Name = "Hint"
    hint.Size = UDim2.new(1, -24, 0, 36)
    hint.Position = UDim2.fromOffset(12, 40)
    hint.BackgroundTransparency = 1
    hint.TextXAlignment = Enum.TextXAlignment.Left
    hint.TextWrapped = true
    hint.Font = Enum.Font.Gotham
    hint.TextSize = 14
    hint.TextColor3 = Color3.fromRGB(220, 220, 220)
    hint.Text = "Walk to a point of interest and press the prompt, or use this button to test connection."
    hint.Parent = panel

    local button = Instance.new("TextButton")
    button.Name = "PingButton"
    button.Size = UDim2.new(1, -24, 0, 34)
    button.Position = UDim2.fromOffset(12, 78)
    button.BackgroundColor3 = Color3.fromRGB(72, 120, 255)
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = "Test Lobby Connection"
    button.Parent = panel

    local toast = Instance.new("TextLabel")
    toast.Name = "Toast"
    toast.AnchorPoint = Vector2.new(0.5, 0)
    toast.Position = UDim2.new(0.5, 0, 0, 72)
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

    return toast, panel
end

function LobbyController.init()
    local remotesFolder = waitForRemotes()
    local request = remotesFolder:WaitForChild(RemoteNames.LobbyStatusRequest) :: RemoteEvent
    local response = remotesFolder:WaitForChild(RemoteNames.LobbyStatusResponse) :: RemoteEvent

    local toastLabel: TextLabel? = nil
    local panel: Frame? = nil
    local toastToken = 0
    local lastRequestAt: { [string]: number } = {}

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

    local function canSend(key: string): boolean
        local now = os.clock()
        local last = lastRequestAt[key] or 0
        if now - last < 0.75 then
            return false
        end
        lastRequestAt[key] = now
        return true
    end

    local function sendPing()
        if not canSend("Ping") then
            return
        end
        showToast("Sending request to server...")
        request:FireServer({ action = "Ping" })
        if panel then
            panel.Visible = false
        end
    end

    local function sendInteract(target: string)
        if not canSend(target) then
            return
        end
        showToast("Checking " .. target .. "...")
        request:FireServer({ action = "Interact", target = target })
    end

    toastLabel, panel = createLobbyGui(sendPing)

    task.spawn(function()
        local lobby = Workspace:WaitForChild("Lobby", 30)
        if not lobby then
            warn("[LobbyController] Lobby folder not found")
            return
        end
        local interactablesFolder = lobby:WaitForChild("Interactables", 10)
        if not interactablesFolder then
            warn("[LobbyController] Interactables folder not found")
            return
        end

        for targetName, promptName in INTERACTABLES do
            local part = interactablesFolder:FindFirstChild(targetName)
            if part then
                local prompt = part:FindFirstChild(promptName)
                if prompt and prompt:IsA("ProximityPrompt") then
                    prompt.Triggered:Connect(function()
                        sendInteract(targetName)
                    end)
                end
            end
        end

        print("[LobbyController] Interactable prompts connected")
    end)

    ProximityPromptService.PromptTriggered:Connect(function(prompt, playerWhoTriggered)
        if playerWhoTriggered ~= Players.LocalPlayer then
            return
        end

        for targetName, promptName in INTERACTABLES do
            if prompt.Name == promptName then
                sendInteract(targetName)
                return
            end
        end
    end)

    response.OnClientEvent:Connect(function(payload: unknown)
        if typeof(payload) == "string" then
            showToast(payload)
            print("[LobbyController] Server response:", payload)
            return
        end

        if typeof(payload) ~= "table" then
            return
        end

        local message = (payload :: any).message
        if typeof(message) == "string" then
            showToast(message)
            print("[LobbyController] Server response:", message)
        end
    end)

    print("[LobbyController] Ready")
end

return LobbyController
