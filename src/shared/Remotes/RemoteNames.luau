--!strict
-- Names only: server code must create and validate the actual remotes.
local RemoteNames = {
    LobbyStatusRequest = "LobbyStatusRequest",
    LobbyStatusResponse = "LobbyStatusResponse",
    EnvironmentStateUpdate = "EnvironmentStateUpdate",
    RequestPartyUpdate = "RequestPartyUpdate",
    RequestRecruitment = "RequestRecruitment",
    RequestMissionStart = "RequestMissionStart",
    RequestUseSkill = "RequestUseSkill",
    ProfileSnapshot = "ProfileSnapshot",
    MissionStateUpdate = "MissionStateUpdate",
    CombatEvent = "CombatEvent",
}

return RemoteNames
