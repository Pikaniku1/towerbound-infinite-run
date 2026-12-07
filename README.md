# Towerbound: Infinite Run

A Roblox RPG prototype built with **Luau + Roblox Studio + Rojo**. The game takes inspiration from the high-pressure hero-collection and tower-survival themes described in the project masterplan, while using original world-building, characters, dialogue, maps and assets.

## Current toolchain

- Roblox Studio — scene editing, playtesting and publishing
- Rojo 7.7.1 — syncs repository source into a Studio DataModel
- OpenCode — AI coding partner; works on repository files
- Git + remote repository — version history and backup
- StyLua — Luau formatting
- Selene — Luau linting

## Repository map

```text
.
├── docs/
│   ├── GAME_MASTERPLAN.docx
│   └── VIBE_CODING_PLAYBOOK.md
├── src/
│   ├── client/
│   │   └── Controllers/
│   ├── server/
│   │   ├── Builders/          # voxel lobby construction (VoxelKit, Props, HeroFigures, LobbyBuilder)
│   │   └── Services/
│   └── shared/
│       ├── Config/
│       ├── Remotes/
│       └── Types/
├── tests/
├── scripts/
├── default.project.json
├── stylua.toml
├── selene.toml
└── README.md
```

Keep the existing `default.project.json` unless a deliberate Rojo mapping change is required. The exact Roblox service/folder names are determined by that project file.

## First-time setup

1. Open this repository in a terminal.
2. Confirm the current branch and working tree:

   ```bash
   git status --short --branch
   git branch --show-current
   ```

3. Confirm Rojo is available:

   ```bash
   rojo --version
   ```

4. Install StyLua and Selene using the method appropriate for your OS. With Cargo installed:

   ```bash
   cargo install stylua
   cargo install selene
   ```

5. Check the tools:

   ```bash
   stylua --version
   selene --version
   ```

## Source-to-Studio smoke test

This is the first required integration test. It proves that a file edited in the repository reaches the Roblox Studio DataModel through Rojo.

1. Open Roblox Studio and create/open the development place.
2. Open the **View** tab and show **Output** and **Explorer**.
3. From the repository root, start the sync server:

   ```bash
   rojo serve
   ```

4. In Roblox Studio, open the Rojo plugin and connect to the running local server (normally `localhost:34872`).
5. Wait for the DataModel to synchronize. Confirm that the project folders/scripts appear in Explorer according to `default.project.json`.
6. Edit `src/shared/WorkflowProbe.luau` in your editor and change `Message` to a distinctive test string.
7. Save the file. Confirm the corresponding ModuleScript updates in Studio.
8. In Studio's **View → Command Bar**, run the following only after checking the actual mapped path in Explorer:

   ```lua
   -- Replace the path below with the actual path shown in Explorer.
   local module = game:GetService("ReplicatedStorage"):FindFirstChild("shared")
   assert(module, "Rojo smoke test: shared folder was not found")
   local probe = require(module:WaitForChild("WorkflowProbe"))
   print("ROJO_SMOKE_TEST:", probe.Message)
   ```

   If your `default.project.json` maps `shared` to a different service or folder name, adjust the lookup to match Explorer. Do not change the project mapping just to match this example.

9. Confirm the Output window prints `ROJO_SMOKE_TEST:` followed by your test string.
10. Stop the Rojo server with `Ctrl+C` only after testing is complete.

**Pass condition:** a saved source edit appears in Studio and the ModuleScript can be required successfully. A successful `rojo serve` command alone is not sufficient evidence.

## Lobby manual test (Task 2 Rework)

The lobby is built at runtime by `src/server/Builders/LobbyBuilder.luau` into `Workspace/Lobby`. After Rojo is connected and synced:

1. Press **Play** in Roblox Studio.
2. Confirm the character spawns at the lobby spawn pad (`Lobby/LobbySpawn`) on the central plaza, facing the Mission Board.
3. Walk around the courtyard: checkered stone floor, walls, pillars, corner towers, gate, banners, torches, paths, and the three points of interest.
4. Confirm the three labeled points of interest are visible and distinct:
   - `Lobby/Interactables/MissionBoard` — timber notice board on the north wall.
   - `Lobby/Interactables/RecruitmentPortal` — stone arch portal with a glowing core on the west wall.
   - `Lobby/Interactables/HeroRoster` — east gallery with three voxel hero figurines (Vanguard, Ranger, Mage).
5. Walk to each one and activate its ProximityPrompt.
6. Confirm each interaction shows the correct placeholder message in the HUD toast and in Output.
7. Confirm the HUD title `TOWERBOUND / INFINITE RUN` (top-left), the environment badge (top-right), and the connection test button do not overlap each other or the toast.
8. Check **View → Output** for unexpected errors.
9. If possible, repeat with a mobile-sized emulator viewport.

Expected placeholder messages:
- Mission Board: `Mission system coming soon.`
- Recruitment Portal: `Recruitment system coming soon.`
- Hero Roster: `Hero roster coming soon.`

## Environment (day/night + weather) manual test

The server owns the environment state and replicates it to all clients. Time cycles every 90 s and weather every 75 s with 8 s cross-fades (config: `src/shared/Config/EnvironmentConfig.luau`; logic: `src/server/Services/EnvironmentService.luau`).

To force states while testing in Studio:

1. Press **Play**.
2. In **Explorer**, open `Workspace/EnvironmentDebug`.
3. Set `TimeOverride` to `Morning`, `Noon`, `Evening`, or `Night`. Set it back to `""` to resume the cycle.
4. Set `WeatherOverride` to `Clear`, `Cloudy`, `Rain`, or `Fog`. `""` resumes the cycle.
5. Confirm the sky/lighting fades smoothly between states, the HUD environment badge (top-right) updates for all players, and rain particles appear only while `Rain` is active.
6. Confirm fog/rain never hide the three POIs, paths, or prompts, and that every time/weather combination still allows all three interactions.

## Daily feature loop

For every feature, use this sequence:

1. Ask OpenCode to inspect the relevant files and propose a small implementation plan.
2. Approve one bounded task; do not ask it to build the entire game at once.
3. Ask it to implement the feature and explain every changed file.
4. Run formatting and lint checks:

   ```bash
   stylua --check src tests
   selene src
   ```

   To apply formatting after reviewing the diff:

   ```bash
   stylua src tests
   ```

5. Run `rojo serve`, connect Studio, and test the feature in Play mode.
6. Check Studio Output and test both normal and invalid input cases.
7. Review the Git diff:

   ```bash
   git diff --check
   git status --short
   git diff
   ```

8. Commit only after the feature passes its acceptance criteria.

## Test commands

Run from the repository root:

```bash
./scripts/verify-project.sh
stylua --check src tests
selene src
```

The verification script checks the expected project files and the presence of the Rojo project file. It does not replace Roblox Studio playtesting.

## Testing checklist

- [ ] Rojo connects to Studio and source changes sync.
- [ ] No unexpected errors in Studio Output.
- [ ] Feature works in a fresh Play test.
- [ ] Invalid client requests are rejected by the server.
- [ ] No client-side authority over currency, ownership, recruitment results, damage or rewards.
- [ ] UI remains usable at desktop and mobile aspect ratios.
- [ ] DataStore failure does not silently overwrite player data.
- [ ] `stylua --check src tests` passes.
- [ ] `selene src` passes or documented warnings are reviewed.
- [ ] `git diff --check` passes.

## Publishing checklist

Publishing is a human-approved operation. OpenCode may prepare a checklist but must not publish without explicit approval.

### Before a private test release

- [ ] Experience name, description and icon are ready.
- [ ] Place starts in the intended lobby.
- [ ] Test on at least one desktop and one mobile device/emulator.
- [ ] Server-authoritative systems have been reviewed.
- [ ] DataStore behavior has been tested in a separate test environment.
- [ ] No debug commands, test rewards or private credentials remain.
- [ ] All third-party assets have usage rights.

### Before public release

- [ ] Replace unlicensed Pick Me Up! character names, likenesses, dialogue, logos, music and distinctive art with original equivalents, or obtain written permission.
- [ ] Review Roblox Community Standards, Terms and current policy for paid/randomized items.
- [ ] Publish accurate content maturity and audience information.
- [ ] Review monetization, odds disclosures and regional legal requirements where applicable.
- [ ] Confirm experience permissions and public access settings in Creator Dashboard.
- [ ] Prepare a rollback plan and a known-good Git commit.
- [ ] Obtain explicit human approval before publishing.

## OpenCode operating rules

- Read `AGENTS.md` if present, then read both documents in `docs/`.
- Inspect the current project before editing; preserve existing working code and `default.project.json`.
- Implement one milestone at a time.
- Do not invent test results. State exactly which commands ran and which Studio tests still require a human.
- Ask before destructive changes, dependency additions, live-data migrations, monetization changes or publishing.
- Keep all authoritative game state on the server.
