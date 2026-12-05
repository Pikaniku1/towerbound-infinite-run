# Milestone 03 — Task 2: First Playable Lobby (Graybox)

## Status
- **Complete (code):** Yes
- **Studio/manual test:** Not run (developer to test)
- **Date:** 2026-12-06
- **Related commits:** (pending commit)

## Goal
Create the first playable lobby graybox: a compact 3D hub where the player can spawn, move, and interact with three placeholder points of interest.

## Scope (in)
- Server-created lobby graybox in Workspace (`Lobby` folder): floor, walls, spawn, title landmark.
- Three interactables with visible labels and ProximityPrompts:
  - Mission Board (`Mission system coming soon.`)
  - Recruitment Portal (`Recruitment system coming soon.`)
  - Hero Roster (`Hero roster coming soon.`)
- Server-side validation for interaction requests (action/target/distance checks).
- Client HUD title (`TOWERBOUND: INFINITE RUN`) and short toast feedback.
- README manual test steps updated.

## Out of scope
- Mission gameplay, hero ownership, recruitment/gacha, inventory, persistence
- Final art/assets/polished animation

## Files changed
- `src/server/Services/LobbyService.luau` — lobby graybox world + interactable setup + server-validated interaction handling.
- `src/client/Controllers/LobbyController.luau` — HUD/title/toast + prompt connections + server response handling.
- `README.md` — Task 2 manual lobby test steps.
- `docs/milestones/Milestone-03-Lobby-Graybox.md` — milestone record.

## Test plan (Studio/manual)
- [ ] Run `rojo serve` and connect Studio plugin.
- [ ] Play (F5): character spawns at `Lobby/LobbySpawn`.
- [ ] Player can walk around without falling through or getting trapped.
- [ ] Mission Board, Recruitment Portal, and Hero Roster are visible and labeled.
- [ ] Each prompt works and shows correct placeholder message.
- [ ] HUD title `TOWERBOUND: INFINITE RUN` is visible.
- [ ] No unexpected Output errors.
- [ ] Optional: test mobile-sized emulator viewport.

## Evidence
Paste user-provided Studio Output logs and screenshot references here.

```text
(paste Output logs here)
```

## Result
- What passed:
- What failed:
- Follow-up / next milestone:
