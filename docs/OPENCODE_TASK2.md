# OPENCODE_TASK2.md
# Towerbound: Infinite Run — Task 2: First Playable Lobby (Graybox)

## 1. Role and project context

You are the senior Roblox gameplay engineer working on **Towerbound: Infinite Run**.

Task 1 established the repository/tooling foundation. StyLua and Selene are installed and have passed on the current source, and the developer has manually confirmed that the basic Rojo-to-Studio smoke/lobby flow runs.

The next objective is to create the first **playable lobby graybox**: a small, understandable 3D hub where a player can spawn, move around, and interact with the main points of interest.

The lobby is a functional prototype, not final art. Use simple Roblox Parts and a restrained pixel-inspired visual direction. Do not spend this task creating detailed pixel-art assets.

## 2. Read the project documents first

Before editing, inspect the repository and read the relevant project documents that actually exist:

- `docs/GAME_MASTERPLAN.docx`
- `docs/ARCHITECTURE.md`
- `docs/VIBE_CODING_PLAYBOOK.md`
- `docs/README.md`
- `README.md`
- `docs/OPEN_CODE_FIRST_TASK.md`, if present

If a listed file is missing or has a different name, report that fact and locate the actual equivalent. Do not silently invent document contents.

Inspect the current Rojo project mapping, existing server/client entry points, modules, and any existing lobby implementation. **Preserve working code.** Do not recreate or duplicate a lobby feature that already exists; extend or repair it only where needed to meet the acceptance criteria.

## 3. Player experience

When a player joins Towerbound:

1. The player spawns at a clearly marked safe location inside a compact fantasy tower hub.
2. The player can walk around without falling through the floor, getting trapped, or spawning outside the lobby.
3. The player can find three clearly identifiable points of interest:
   - **Mission Board** — explains that mission selection is the next gameplay destination. For this task, interaction may show a simple placeholder message such as “Mission system coming soon.”
   - **Recruitment Portal** — a visual placeholder for future hero recruitment. Interaction may show “Recruitment system coming soon.”
   - **Hero Roster** — a placeholder access point for viewing owned heroes. Interaction may show “Hero roster coming soon.”
4. Each point of interest has a visible label and a working interaction prompt.
5. The player receives clear feedback after interacting, preferably through a small reusable UI notification or an existing project notification pattern.

These interactions are placeholders only. Do not implement mission gameplay, hero ownership, recruitment, gacha, inventory, or persistence in this task.

## 4. Implementation requirements

### World and spawn
- Build one compact lobby using simple, anchored Roblox Parts.
- Include a floor, basic boundaries/walls, a spawn point, and recognizable visual landmarks.
- Keep the layout readable and easy to navigate.
- Use a consistent small palette and simple geometric forms to suggest the project's pixel-inspired fantasy style.
- Avoid excessive Parts, complex meshes, external assets, or performance-heavy effects.
- Ensure the character can spawn and move around normally.

### Interactable locations
- Add the Mission Board, Recruitment Portal, and Hero Roster placeholders.
- Use Roblox interaction mechanisms such as `ProximityPrompt`, following the existing architecture.
- Give each prompt a sensible action label and object label.
- Prevent duplicate or conflicting prompts.
- Validate interaction requests on the server where the interaction changes server state or triggers server-owned behavior. The client must not be trusted to grant heroes, currency, items, mission rewards, or other authority.

### UI and feedback
- Add or extend a simple lobby HUD/title treatment that identifies the game as **TOWERBOUND: INFINITE RUN**.
- Use a restrained pixel-inspired presentation: sharp corners, clear contrast, compact typography, and readable labels.
- Show a short feedback message when a placeholder point of interest is used.
- Keep UI code separate from world/gameplay logic and follow the existing client architecture.
- Make the interface usable at common desktop and mobile aspect ratios. Do not attempt a full responsive UI framework in this task.

### Architecture and code quality
- Follow the existing folder structure and naming conventions. Do not restructure the repository.
- Use small, reusable modules with clear responsibilities.
- Use typed Luau annotations where practical.
- Keep client presentation separate from server-owned world setup and interaction logic.
- Avoid unnecessary dependencies and unexplained abstractions.
- Do not put all lobby logic into one giant script.
- Do not add DataStores, remote systems, combat, hero systems, or monetization unless the existing implementation strictly requires a minimal integration; if so, explain why before changing it.

## 5. Required workflow

1. Inspect the repository and current Studio/Rojo structure.
2. Briefly report:
   - what lobby-related code and objects already exist;
   - which files you intend to create or modify;
   - how the implementation will fit the existing architecture.
3. Implement **only this lobby graybox task**. Do not wait for a new broad feature request and do not begin unrelated roadmap phases.
4. Run:
   - `stylua --check src tests`
   - `selene src`
   - any relevant project verification command that works on this Windows environment. If a Bash script cannot run directly, use a clearly described PowerShell-equivalent check and label it as equivalent, not as direct execution.
5. Review the diff for accidental changes, duplicated code, broken Rojo mappings, and unrelated edits.
6. Update the relevant README or documentation with the exact steps to sync and test the lobby in Roblox Studio.
7. Provide the developer with a manual Studio playtest checklist. Do not claim the Studio test passed unless the developer has actually run it and supplied the result.

## 6. Acceptance criteria — definition of done

The task is complete only when all applicable criteria are met:

- [ ] A player can join and spawn at the intended lobby spawn point.
- [ ] The player can walk around the lobby without falling through the map or becoming trapped.
- [ ] The Mission Board, Recruitment Portal, and Hero Roster are visually distinguishable.
- [ ] Each point of interest displays a working interaction prompt.
- [ ] Interacting with each placeholder produces the correct, understandable feedback.
- [ ] The game title or lobby identity is visible.
- [ ] The basic layout and UI remain usable at desktop and a narrow/mobile viewport.
- [ ] The implementation follows the existing client/server separation.
- [ ] No real recruitment, currency, inventory, mission rewards, or player progression can be granted by client-side interaction.
- [ ] `stylua --check src tests` passes.
- [ ] `selene src` reports zero errors and zero warnings, or any remaining issue is documented with a precise reason.
- [ ] The Rojo mapping remains valid and the relevant files are synchronized into Studio.
- [ ] A manual Studio playtest checklist is provided, with unverified items clearly marked.

A successful formatter/linter run is **not** proof that the lobby works in Roblox Studio.

## 7. Manual Roblox Studio test for the developer

After implementation, give the developer exact, beginner-friendly steps to:

1. Start `rojo serve` from the repository root.
2. Connect Roblox Studio using the project's established Rojo workflow.
3. Confirm the lobby objects and scripts appear in the expected Explorer locations.
4. Press **Play**.
5. Confirm the character spawns in the lobby and can move around.
6. Walk to each of the three points of interest and activate its prompt.
7. Confirm each placeholder message appears and no unexpected behavior occurs.
8. Inspect **View → Output** for errors and copy any error text for debugging.
9. If possible, repeat the test using a mobile-sized emulator viewport.

Clearly distinguish automated checks from manual Studio checks.

## 8. Out of scope — do not implement yet

Do not implement any of the following in Task 2:

- Hero roster ownership, hero stats, or starter hero grants.
- Party formation or party saving.
- Combat, enemy AI, skills, damage, or bosses.
- Mission selection, dungeon generation, tower floors, or mission state machine.
- Recruitment/gacha, paid items, odds, or currency.
- Inventory, equipment, XP, levels, rewards, or DataStore persistence.
- Final pixel-art character sprites, detailed environment art, or polished animation.
- Publishing the experience or changing live Roblox settings.

Those belong to later roadmap tasks. Keep this task small and testable.

## 9. Final report format

When finished, report:

1. **Summary:** what the player can now do in the lobby.
2. **Files changed:** every created, modified, or deleted file and why.
3. **Architecture:** how world setup, interactions, and UI are separated.
4. **Commands run:** exact commands and their results.
5. **Studio verification:** what is verified, what still requires the developer, and any Output errors.
6. **Known limitations:** anything intentionally left as a placeholder.
7. **Next recommended task:** suggest the next single roadmap feature, but do not implement it.

Do not claim completion if any required acceptance criterion is unverified. Do not publish, delete project data, overwrite unrelated work, or make destructive changes without explicit human approval.
