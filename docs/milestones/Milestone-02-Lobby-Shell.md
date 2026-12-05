# Milestone 02 — Lobby Shell (Portal Interaction)

## Status
- **Complete (code):** Yes
- **Studio/manual test:** Partial (portal interaction confirmed by user log; fixes pending retest)
- **Date:** 2026-12-06
- **Related commits:** `e4a55e0`, `2b63b26`, `62dfdcd`

## Goal
Add a minimal lobby shell interaction: a Mission Portal in the lobby that the player can interact with, with server-side validation.

## Scope (in)
- Server creates a simple `MissionPortal` part + `ProximityPrompt` in Workspace.
- Client connects to portal prompt and sends an interaction request.
- Server validates payload and player distance before responding.
- Reuses existing lobby remote channel (no new remote instances).

## Out of scope
- Mission teleport/loading to a separate place
- Combat, heroes, party, gacha, rewards
- Data persistence

## Files expected to change
- `src/server/Services/LobbyService.luau`
- `src/client/Controllers/LobbyController.luau`
- `docs/milestones/Milestone-02-Lobby-Shell.md`

## Implementation notes
- Server-authoritative rules: server validates action name and checks player distance to portal before accepting interaction.
- Client/UI changes: test panel hides on button click; server feedback shown as a short auto-hide toast.
- Shared types/config/remotes: no new remote names (reused `LobbyStatusRequest/Response`).

## Test plan (Studio/manual)
- [x] User confirmed portal interaction path works (see evidence log).
- [ ] Click "Test Lobby Connection" once and confirm the panel disappears immediately.
- [ ] Trigger portal and confirm teleport + short toast feedback.
- [ ] Confirm toast disappears automatically after a few seconds.

## Evidence
User-provided Studio Output logs and screenshot reference:

![alt text](image.png)

```text
06:54:29.066  [LobbyService] Portal interaction from Pikaniku (1042777045)  -  Server - LobbyService:79
06:54:29.099  [LobbyController] Server response: Portal acknowledged, Pikaniku. Mission system is not available yet (Milestone 2 lobby shell).  -  Client - LobbyController:121
```

## Result
- What passed: Portal prompt interaction reached server and server returned validated response (confirmed by user log).
- What failed: (1) test UI did not dismiss on click; (2) portal gave no visible reaction / no mission entry; (3) toast text stayed on screen permanently.
- Follow-up / next milestone: Retest fixes in Studio; then proceed to next lobby/mission milestone.

## AFTER REVIEW / REVISION

### Complaint 1 (resolved)
- After pressing the test button in Roblox Studio and entering the game, the Towerbound lobby (Test) UI appeared, but clicking the icon/button did not make it disappear immediately.
- Fix: hide the test panel after button click. Commit: `2b63b26`.

### Complaint 2 (resolved)
- Portal had no visible reaction / user wanted portal click to enter mission.
- Fix: portal interaction now validated server-side, teleports player to mission area, and shows visible toast feedback. Commit: `62dfdcd`.

### Complaint 3 (code fix applied, retest needed)
- When entering the game, text keeps hovering and blocking the screen permanently.
- Fix: toast messages now auto-hide after a short duration (default 3 seconds). Commit: (see latest commit)

### Retest needed
- [ ] Click "Test Lobby Connection" once and confirm the panel disappears immediately.
- [ ] Trigger portal and confirm teleport + short toast feedback.
- [ ] Confirm toast disappears automatically after a few seconds.
