--!strict
-- Names only: server code must create and validate the actual remotes.
local RemoteNames = {
    RequestPartyUpdate = "RequestPartyUpdate",
    RequestRecruitment = "RequestRecruitment",
    RequestMissionStart = "RequestMissionStart",
    RequestUseSkill = "RequestUseSkill",
    ProfileSnapshot = "ProfileSnapshot",
    MissionStateUpdate = "MissionStateUpdate",
    CombatEvent = "CombatEvent",
}

return RemoteNames
