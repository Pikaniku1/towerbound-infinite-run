# OPENCODE_TASK2_REWORK.md
# Towerbound: Infinite Run — Task 2 Rework: Professional Voxel Fantasy Lobby + Environment Cycle

## Mission

Rework the existing Task 2 lobby into a visually cohesive, professional-quality **3D voxel fantasy RPG hub**. The current lobby is only a graybox. Do not merely recolor, decorate, or add random blocks to it. Re-compose and rebuild the environment with deliberate art direction, strong silhouettes, readable navigation, consistent proportions, and a restrained palette.

Also implement an environment system that supports:
- Time of day: **Morning, Noon, Evening, Night**
- Weather: **Clear, Cloudy, Rain, Fog**
- A controlled, smooth transition between time-of-day states.
- Weather effects that visibly complement (not obscure) the lobby.

This is a rework of Task 2, not Task 3. Do not implement hero ownership, recruitment/gacha, combat, mission rewards, inventory, progression, or DataStore systems.

## Mandatory first steps — inspect, do not assume

1. Read:
   - `docs/GAME_MASTERPLAN.docx` (or the actual masterplan path/name in the repository)
   - `docs/ARCHITECTURE.md`
   - `docs/VIBE_CODING_PLAYBOOK.md`
   - `docs/OPENCODE_TASK2.md`
   - `.agents/skills/roblox-building/SKILL.md`
   - Any existing Task 2 / milestone documentation.
2. Inspect the complete current implementation before editing:
   - `src/server/Services/LobbyService.luau`
   - `src/client/Controllers/LobbyController.luau`
   - shared remote definitions and initialization/bootstrap code
   - `default.project.json`
   - current lobby-related assets/modules and README test instructions.
3. Inspect `git status` and recent commits. Preserve unrelated user changes. Do not reset, checkout, clean, or overwrite user work.
4. Write a concise implementation plan and identify existing behavior that must remain intact. Then proceed with the task; do not stop merely to ask about the builder-module choice. Use the modular architecture specified below unless the repository has a concrete incompatibility, which must be explained first.

## Art direction

### Target style
- 3D voxel fantasy RPG, polished and atmospheric.
- A handcrafted fantasy adventurer guild / tower outpost, not a generic Minecraft box room.
- Use a coherent, limited palette: warm timber and stone foundations, muted natural materials, controlled teal/blue magical accents, and restrained warm gold light.
- Use deliberate scale, repetition, symmetry/asymmetry, silhouette, framing, focal points, and negative space.
- Make the world feel designed by an environment artist.

### Visual quality rules
- No random piles of cubes, floating decorations, arbitrary neon, excessive particle spam, oversized text, or unstructured repetition.
- Avoid the appearance of a primitive graybox. Build complete architectural forms: wall sections, buttresses, beams, rooflines, arches, stairs, trim, floor patterns, supports, and believable transitions.
- Use grid-aligned dimensions and consistent snapping. Avoid z-fighting, fractional-position drift, gaps, and overlapping surfaces.
- Group assets into meaningful Models with clear names and pivots.
- Anchor static environment geometry and decorations. Keep decorative visuals separate from invisible collision geometry where needed.
- Use collision intentionally. Ensure the spawn route and interaction areas are safe and unobstructed.
- Prefer a curated set of reusable modular pieces over hundreds of one-off parts.
- Keep part count and effects reasonable for mobile/low-end devices.
- Use readable silhouettes and a clear path from spawn to each point of interest.
- Do not use unreviewed Toolbox/Creator Store assets. Do not add third-party scripts, audio, or models with hidden scripts/backdoors.
- Do not copy Pick Me Up's exact characters, maps, UI, logos, textures, or other protected assets. Use it only as broad genre inspiration.

## Lobby composition

Design one cohesive hub with a strong central landmark and three clearly recognizable points of interest:

1. **Mission Board**
   - A substantial timber-and-stone quest board with framed parchment/map details, pinned notices, trim, and a readable sign.
   - Visually communicates "missions/adventures" without implementing mission gameplay.
2. **Recruitment Portal**
   - A distinct stone portal structure with layered arch geometry, runic accents, a controlled magical core, and a focal lighting treatment.
   - Portal must look like a designed architectural asset, not a flat neon rectangle.
   - Interaction remains a placeholder only; no gacha or hero granting.
3. **Hero Roster Display**
   - A dedicated display plinth / gallery with **three original placeholder voxel hero figurines**:
     - Vanguard: heavy silhouette, shield or sword.
     - Ranger/Scout: lighter silhouette, bow or ranged weapon.
     - Mage: robe silhouette, staff and restrained magical accent.
   - These are decorative display figures only. Do not create actual owned heroes or combat characters.
   - Keep all figures original. Use consistent scale, readable silhouettes, coherent materials, and distinct color accents.

Add supporting details only where they reinforce the composition: banners, lanterns, planters, crates, barrels, stone paths, wall reliefs, small flags, tower insignia, and subtle magical details. Do not clutter walkways or hide POIs.

## Modular architecture

Separate world construction from interaction logic.

Preferred structure (adapt names to repository conventions):
- `src/server/Services/LobbyService.luau`: lifecycle, interaction setup, validation, remotes, orchestration.
- `src/server/Builders/LobbyBuilder.luau` or equivalent: builds and cleans up the lobby world and returns references to POIs.
- `src/shared/Config/EnvironmentConfig.luau` or equivalent: allowed time/weather states, durations, lighting presets, weather parameters.
- `src/server/Services/EnvironmentService.luau` or equivalent: authoritative environment state and controlled transitions.
- Client controller only handles presentation/input; it must not be trusted to decide authoritative state.

Do not create unnecessary frameworks or over-engineer. Follow existing project naming and module-loading conventions. If adding a folder requires Rojo mapping changes, inspect and update them deliberately.

## Time-of-day system

Implement four named states:
- Morning
- Noon
- Evening
- Night

Requirements:
1. Use Roblox `Lighting` properties and, where appropriate, `Atmosphere`, `ColorCorrectionEffect`, `BloomEffect`, and `Sky`. Avoid stacking duplicate effects on repeated initialization.
2. Define explicit presets in configuration rather than scattering magic numbers through service code.
3. Blend smoothly between presets using TweenService or a similarly appropriate supported mechanism. Avoid abrupt jumps.
4. Make each state visibly distinct but preserve visibility and gameplay readability:
   - Morning: soft warm sunrise, gentle long shadows.
   - Noon: neutral brighter daylight, clear visibility.
   - Evening: warm amber/orange light, longer shadows and a calm mood.
   - Night: dark blue ambience with controlled lantern/portal highlights; never make the lobby unusably dark.
5. Provide a predictable cycle configuration (durations per phase) and a safe way to test/select states in Studio without shipping a developer-only exploit.
6. Server owns the environment state and replicates the selected state to clients through an existing or deliberately added remote/attribute pattern. Do not let each client independently choose a conflicting time.
7. Do not claim a real-world clock integration unless explicitly implemented and documented.

## Weather system

Implement four weather states:
- Clear
- Cloudy
- Rain
- Fog

Requirements:
1. Weather is selected by the server and replicated consistently.
2. Weather can change on a configurable interval; use deterministic/testable configuration and avoid rapid random flicker.
3. Each weather state must have a distinct but restrained visual treatment:
   - Clear: clear atmosphere and unobstructed view.
   - Cloudy: muted daylight and increased cloud/atmospheric coverage where supported.
   - Rain: visible but performance-conscious rain effect; use a bounded emitter/volume around the playable lobby rather than spawning particles across the entire map. Avoid excessive particle count.
   - Fog: controlled Atmosphere density/haze that does not hide prompts, paths, or points of interest.
4. Weather must combine correctly with all four time presets. Do not overwrite the time-of-day preset when weather changes; compose the two layers intentionally.
5. Avoid audio assets unless already approved and licensed. Weather visuals must work without external assets.
6. Weather effects must be cleaned up or reused, not duplicated on every state transition.
7. Do not make weather interfere with character movement, collision, or interaction prompts.

## Existing interactions must remain functional

Preserve all Task 2 placeholder interactions:
- Mission Board -> `Mission system coming soon.`
- Recruitment Portal -> `Recruitment system coming soon.`
- Hero Roster -> `Hero roster coming soon.`

Preserve and verify:
- Server-side validation of action, target, payload type, and interaction distance.
- Client-side HUD toast presentation.
- Existing remote names/contracts unless a change is necessary and all call sites are updated.
- Spawn point and safe navigation.
- No rewards, currency, heroes, mission progress, or persistent data are granted.

Improve UI layout if needed:
- Remove overlap between title, labels, prompts, and HUD.
- Keep typography restrained and consistent with fantasy voxel art direction.
- Use clear hierarchy, adequate padding, and readable contrast.
- Ensure prompts are not obscured by decorations or weather effects.

## Incremental implementation workflow

1. Build the main architectural shell and floor/path layout.
2. Run and inspect in Roblox Studio. Correct proportions, alignment, collision, and navigation.
3. Add the three POI structures.
4. Add the three decorative hero figurines and supporting props.
5. Add lighting and atmosphere presets.
6. Add the time-of-day transition.
7. Add weather states and combine them with time-of-day.
8. Re-test interactions, UI, performance, and low-quality/mobile settings.

At each stage:
- Inspect current Workspace/Explorer dimensions in Studio when available; do not invent coordinates from chat history.
- Use consistent grid snapping and anchored static geometry.
- Verify generated/inserted assets visually.
- Keep changes small and reversible.
- If Studio MCP is unavailable, state that and provide exact manual Studio verification steps. Do not claim visual verification without actually seeing the running result.

## Performance and safety

- Target mobile and low-end devices as a baseline.
- Keep static geometry anchored.
- Keep particle emitters bounded and low-rate.
- Avoid expensive EditableMesh workflows for static decorative assets.
- Avoid excessive dynamic lights and post-processing.
- Check visual quality at low graphics quality.
- Use invisible collision proxies for complex decorative meshes if needed.
- Audit any imported asset and ensure it contains no unexpected scripts.
- Do not add external dependencies unless essential and approved.

## Testing and acceptance criteria

### Lobby
- [ ] Spawn is safe and player does not fall, snag, or spawn inside geometry.
- [ ] Lobby has a coherent architectural composition and is not just recolored blocks.
- [ ] Mission Board, Recruitment Portal, and Hero Roster are visually distinct and easy to find.
- [ ] Three original hero figurines are present with clear role silhouettes.
- [ ] Decorations are anchored, aligned, and do not obstruct paths/prompts.
- [ ] No visible z-fighting, floating props, obvious gaps, or unintended intersections.
- [ ] UI title, labels, prompts, and toast do not overlap.

### Environment
- [ ] Morning, Noon, Evening, Night can all be selected/tested.
- [ ] Transitions are smooth and not abrupt.
- [ ] Clear, Cloudy, Rain, Fog can all be selected/tested.
- [ ] Weather and time-of-day combine without overwriting each other.
- [ ] Environment state is consistent for all players.
- [ ] Rain/fog do not obscure navigation or interaction.
- [ ] Reinitialization does not duplicate Lighting effects or particle emitters.

### Functionality and quality
- [ ] All three Task 2 interactions still return the correct placeholder messages.
- [ ] Server validation remains authoritative.
- [ ] No gameplay features outside scope were added.
- [ ] StyLua passes.
- [ ] Selene passes with no new warnings/errors.
- [ ] Rojo project mapping remains valid.
- [ ] Manual Studio test instructions are documented.
- [ ] Low graphics/mobile viewport has been checked, or explicitly marked pending.

## Git and reporting rules

- Do not commit or push unless the user explicitly asks.
- Do not delete or rewrite unrelated files.
- At completion, report:
  1. Files changed and why.
  2. Lobby construction architecture.
  3. Time/weather implementation and configuration.
  4. Existing interactions preserved.
  5. Commands run and exact results.
  6. What was verified in Studio versus what remains pending.
  7. Known limitations and performance considerations.
  8. Exact manual Roblox Studio test steps.
- Include screenshots from the actual running Roblox Studio session only if genuinely captured. Never fabricate screenshots or claim visual quality has been verified from code alone.
