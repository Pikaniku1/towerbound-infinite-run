# Milestone 02 — Lobby Shell (Portal Interaction)

## Status
- **Complete (code):** Yes
- **Studio/manual test:** Not run (user to test)
- **Date:** 2026-12-06
- **Related commits:** (pending commit)

## Goal
Add a minimal lobby shell interaction: a Mission Portal in the lobby that the player can interact with, with server-side validation.

## Scope (in)
- Server creates a simple `MissionPortal` part + `ProximityPrompt` in Workspace.
- Client connects to portal prompt and sends an interaction request.
- Server validates payload and player distance before responding.
- Reuses existing lobby remote channel (no new remote instances).

## Out of scope
- Mission teleport/loading
- Combat, heroes, party, gacha, rewards
- Data persistence

## Files expected to change
- `src/server/Services/LobbyService.luau`
- `src/client/Controllers/LobbyController.luau`
- `docs/milestones/Milestone-02-Lobby-Shell.md`

## Implementation notes
- Server-authoritative rules: server validates action name and checks player distance to portal before accepting interaction.
- Client/UI changes: existing lobby GUI shows portal response; ProximityPrompt triggers request.
- Shared types/config/remotes: no new remote names (reused `LobbyStatusRequest/Response`).

## Test plan (Studio/manual)
- [ ] Run `rojo serve` and connect Studio plugin.
- [ ] Play (F5): confirm lobby GUI still appears.
- [ ] Confirm `MissionPortal` appears in Workspace.
- [ ] Walk close to portal and trigger ProximityPrompt.
- [ ] Confirm Output shows `[LobbyService] Portal interaction from ...`
- [ ] Confirm GUI shows portal acknowledgement message.
- [ ] Confirm normal "Test Lobby Connection" button still works.

## Evidence
Paste user-provided Studio Output logs and screenshot references here.

```text
(paste Output logs here)
```

## Result
- What passed:
- What failed:
- Follow-up / next milestone:
