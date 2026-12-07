--!strict
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local RemoteNames = require(Shared:WaitForChild("Remotes"):WaitForChild("RemoteNames"))

local LobbyController = {}

local INTERACTABLES = {
    MissionBoard = "MissionBoardPrompt",
    RecruitmentPortal = "RecruitmentPortalPrompt",
    HeroRoster = "HeroRosterPrompt",
}

local COLORS = {
    panel = Color3.fromRGB(24, 29, 42),
    panelLight = Color3.fromRGB(39, 47, 64),
    gold = Color3.fromRGB(235, 190, 105),
    text = Color3.fromRGB(244, 239, 225),
    muted = Color3.fromRGB(177, 186, 202),
    blue = Color3.fromRGB(78, 156, 213),
}

local function addCorner(instance: GuiObject, radius: number)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = instance
end

local function addStroke(instance: GuiObject, color: Color3, thickness: number, transparency: number?)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = thickness
    stroke.Transparency = transparency or 0
    stroke.Parent = instance
end

local function createLobbyGui(onPing: () -> ()): (TextLabel, Frame)
    local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local previous = playerGui:FindFirstChild("LobbyHud")
    if previous then
        previous:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LobbyHud"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = false
    screenGui.DisplayOrder = 10
    screenGui.Parent = playerGui

    local scale = Instance.new("UIScale")
    scale.Scale = 1
    scale.Parent = screenGui

    local titleFrame = Instance.new("Frame")
    titleFrame.Name = "TitleFrame"
    titleFrame.Position = UDim2.fromOffset(18, 18)
    titleFrame.Size = UDim2.fromOffset(310, 58)
    titleFrame.BackgroundColor3 = COLORS.panel
    titleFrame.BackgroundTransparency = 0.08
    titleFrame.BorderSizePixel = 0
    titleFrame.Parent = screenGui
    addCorner(titleFrame, 10)
    addStroke(titleFrame, COLORS.gold, 1.4, 0.12)

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Position = UDim2.fromOffset(14, 7)
    title.Size = UDim2.new(1, -28, 0, 25)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 17
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = COLORS.gold
    title.Text = "TOWERBOUND"
    title.Parent = titleFrame

    local subtitle = Instance.new("TextLabel")
    subtitle.Name = "Subtitle"
    subtitle.Position = UDim2.fromOffset(14, 32)
    subtitle.Size = UDim2.new(1, -28, 0, 16)
    subtitle.BackgroundTransparency = 1
    subtitle.Font = Enum.Font.GothamMedium
    subtitle.TextSize = 10
    subtitle.TextXAlignment = Enum.TextXAlignment.Left
    subtitle.TextColor3 = COLORS.muted
    subtitle.Text = "INFINITE RUN  •  TOWER LOBBY"
    subtitle.Parent = titleFrame

    local panel = Instance.new("Frame")
    panel.Name = "Panel"
    panel.AnchorPoint = Vector2.new(0.5, 1)
    panel.Position = UDim2.new(0.5, 0, 1, -22)
    panel.Size = UDim2.fromOffset(390, 118)
    panel.BackgroundColor3 = COLORS.panel
    panel.BackgroundTransparency = 0.06
    panel.BorderSizePixel = 0
    panel.Parent = screenGui
    addCorner(panel, 12)
    addStroke(panel, COLORS.gold, 1.2, 0.18)

    local panelTitle = Instance.new("TextLabel")
    panelTitle.Name = "PanelTitle"
    panelTitle.Position = UDim2.fromOffset(16, 12)
    panelTitle.Size = UDim2.new(1, -32, 0, 22)
    panelTitle.BackgroundTransparency = 1
    panelTitle.TextXAlignment = Enum.TextXAlignment.Left
    panelTitle.Font = Enum.Font.GothamBold
    panelTitle.TextSize = 15
    panelTitle.TextColor3 = COLORS.text
    panelTitle.Text = "WELCOME, ADVENTURER"
    panelTitle.Parent = panel

    local hint = Instance.new("TextLabel")
    hint.Name = "Hint"
    hint.Position = UDim2.fromOffset(16, 39)
    hint.Size = UDim2.new(1, -32, 0, 29)
    hint.BackgroundTransparency = 1
    hint.TextXAlignment = Enum.TextXAlignment.Left
    hint.TextYAlignment = Enum.TextYAlignment.Top
    hint.TextWrapped = true
    hint.Font = Enum.Font.Gotham
    hint.TextSize = 12
    hint.TextColor3 = COLORS.muted
    hint.Text = "Explore the tower hall and approach a station to interact."
    hint.Parent = panel

    local button = Instance.new("TextButton")
    button.Name = "PingButton"
    button.Position = UDim2.fromOffset(16, 78)
    button.Size = UDim2.new(1, -32, 0, 28)
    button.BackgroundColor3 = COLORS.blue
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = "CHECK LOBBY CONNECTION"
    button.AutoButtonColor = true
    button.Parent = panel
    addCorner(button, 7)
    button.Activated:Connect(onPing)

    local toast = Instance.new("TextLabel")
    toast.Name = "Toast"
    toast.AnchorPoint = Vector2.new(0.5, 0)
    toast.Position = UDim2.new(0.5, 0, 0, 88)
    toast.Size = UDim2.new(0.8, 0, 0, 46)
    toast.BackgroundColor3 = COLORS.panel
    toast.BackgroundTransparency = 0.04
    toast.BorderSizePixel = 0
    toast.Font = Enum.Font.GothamMedium
    toast.TextSize = 14
    toast.TextColor3 = COLORS.text
    toast.TextWrapped = true
    toast.Visible = false
    toast.Parent = screenGui
    addCorner(toast, 9)
    addStroke(toast, COLORS.gold, 1.2, 0.15)

    local toastConstraint = Instance.new("UISizeConstraint")
    toastConstraint.MinSize = Vector2.new(240, 46)
    toastConstraint.MaxSize = Vector2.new(520, 46)
    toastConstraint.Parent = toast

    return toast, panel
end

function LobbyController.init()
    local remotesFolder = ReplicatedStorage:WaitForChild("Remotes")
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

        task.delay(durationSeconds or 3, function()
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
        showToast("Contacting the tower...")
        request:FireServer({ action = "Ping" })
        if panel then
            panel.Visible = false
        end
    end

    local function sendInteract(target: string)
        if not canSend(target) then
            return
        end
        showToast("Approaching " .. target .. "...")
        request:FireServer({ action = "Interact", target = target })
    end

    toastLabel, panel = createLobbyGui(sendPing)

    -- Use one prompt event source only. The previous implementation connected
    -- both each Prompt.Triggered signal and PromptTriggeredService, duplicating
    -- remote requests for a single player interaction.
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
            return
        end

        if typeof(payload) ~= "table" then
            return
        end

        local message = (payload :: any).message
        if typeof(message) == "string" then
            showToast(message)
        end
    end)

    print("[LobbyController] Ready (tower lobby HUD)")
end

return LobbyController
