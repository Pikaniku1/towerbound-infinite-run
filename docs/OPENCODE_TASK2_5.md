# OPENCODE_TASK2_5.md
# Task 2.5 — Pixel-Art / Voxel RPG Lobby Visual Overhaul

## Mission

Transform the current graybox lobby of **Towerbound: Infinite Run** into a polished, atmospheric, original fantasy RPG hub with a deliberate **pixel-art-inspired voxel 3D aesthetic**.

The current lobby is only a functional prototype: a flat floor, plain walls, simple colored blocks, oversized labels, and overlapping HUD/prompt elements. Replace that placeholder appearance with a cohesive visual environment that feels like a real RPG game.

Use the broad visual direction of pixel-art fantasy RPGs, including the atmosphere and presentation style that makes *Pick Me Up* appealing: a mysterious tower world, a central gathering hub, hero presentation, magical portals, and readable game-world landmarks. **Do not copy Pick Me Up's characters, sprites, portraits, logos, exact UI, maps, names, or proprietary assets.** All models, figurines, symbols, textures, and visual designs must be original or made from Roblox-native primitives.

This task is a visual-art pass, not a gameplay-systems expansion.

---

## 1. Mandatory first step: inspect before editing

1. Read:
   - `docs/GAME_MASTERPLAN.docx` (or the actual masterplan filename in the repository)
   - `docs/ARCHITECTURE.md`
   - `docs/VIBE_CODING_PLAYBOOK.md`
   - `README.md`
   - `docs/milestones/Milestone-03-Lobby-Graybox.md`
   - the current `OPENCODE_TASK2.md`, if present.
2. Inspect the entire current project structure and the existing lobby implementation:
   - `src/server/Services/LobbyService.luau`
   - `src/client/Controllers/LobbyController.luau`
   - shared modules and remote definitions
   - `default.project.json`
   - any existing UI, theme, asset, or utility modules.
3. Inspect the current Roblox Studio/Rojo workflow and identify how the lobby is constructed.
4. Do not assume the file paths above are exact; locate the real files if they differ.
5. Preserve working Task 2 interactions and server validation. Do not rewrite the project blindly.
6. Before editing, provide a concise implementation plan and list the files likely to change.

If the masterplan contains a specific visual palette, typography, UI style, or layout rule, follow it. Do not silently replace established decisions with a different art direction.

---

## 2. Visual direction

### Overall aesthetic

Create a stylized **pixel-art-inspired 3D voxel fantasy RPG lobby**:
- Strong, readable silhouettes.
- Deliberate block/pixel geometry, not random primitive blocks.
- Consistent grid and proportions across the environment.
- Limited, harmonious color palette.
- Rich environmental composition with foreground, middle ground, and background.
- Warm magical lighting against a cooler stone/blue environment.
- Fantasy atmosphere: ancient tower, adventurer hub, magical energy, hero gathering place.
- Clear visual hierarchy: the player should immediately understand where to go.

The world should look intentionally designed, not like a collection of default Parts.

### Suggested palette

Use the masterplan's palette if one exists. Otherwise use this as a starting point:
- Deep midnight blue / navy for distant structures and shadows.
- Desaturated slate and blue-gray stone for architecture.
- Warm ivory / parchment for signs and readable text.
- Antique gold for important trims, highlights, and magical details.
- Cyan / teal for the Mission Board or tower energy.
- Violet / magenta for the Recruitment Portal.
- Emerald / green for the Hero Roster display.
- Small orange/amber light accents for torches and windows.

Avoid using three bright, unrelated solid colors on plain blocks. Each location should have a coherent material and color treatment.

### Geometry and pixel-art language

- Use a consistent modular grid and repeated block dimensions.
- Use stepped edges, layered trims, bevel-like stair-step silhouettes, inset panels, pixel motifs, and intentional block arrangements.
- Use Roblox Parts, Wedges, Trusses, SurfaceGui/BillboardGui, ParticleEmitters, beams, lights, and other native instances where appropriate.
- Group related geometry into meaningful Models with clear names.
- Avoid excessive tiny Parts that would harm performance.
- Prefer reusable model-builder functions/modules over one enormous service script.
- Do not create a smooth realistic fantasy environment; preserve the stylized block/pixel identity.
- Do not make every object a plain rectangular cuboid. Use silhouettes, layered frames, arches, pedestals, stairs, pillars, banners, and stepped ornaments.

---

## 3. Lobby environment redesign

Replace the current empty rectangular room with a compact but memorable fantasy tower hub.

### Required environment features

1. **Central spawn plaza**
   - A visually distinct spawn platform with a patterned pixel floor.
   - A clear central emblem or tower insignia (original design).
   - Safe, unobstructed player spawn area.
   - A few floor markings that guide the player toward the three main destinations.

2. **Architectural structure**
   - Stone/brick walls with layered trims, pillars, buttresses, and stepped corners.
   - A more interesting ceiling/skyline treatment; do not leave the environment looking like a plain box.
   - Recesses, arches, alcoves, and depth variation.
   - Decorative banners or hanging cloth with original symbols.
   - Wall torches, lanterns, glowing crystals, or magical sconces.
   - Subtle environmental props such as crates, barrels, books, stone planters, or supply stands, placed intentionally and without clutter.

3. **Tower identity**
   - A prominent original tower crest or emblem.
   - A large visual landmark that makes the hub recognizable from spawn.
   - Optional distant tower silhouette or magical energy column if it fits the current map scale and performance budget.

4. **Composition**
   - Arrange the three interactable destinations so their silhouettes do not overlap from the normal spawn camera angle.
   - Leave enough walking space between them.
   - Ensure the player can see and approach every destination.
   - Make the central spawn view attractive and readable.

---

## 4. Redesign the three interactive destinations

Keep their existing gameplay behavior and server-authoritative validation. Improve their physical presentation.

### A. Mission Board — "Tower Dispatch"

Replace the plain brown block with an original fantasy mission station:
- Large wooden/stone notice board with a layered frame.
- Parchment-like panels, pinned notes, small map fragments, and original iconography.
- Cyan/teal magical accent or tower insignia.
- A small pedestal or steps to give it presence.
- Clear world-space title: `MISSION BOARD`.
- Optional subtitle: `Tower Dispatch`.
- Keep the existing ProximityPrompt action and placeholder response.

### B. Recruitment Portal — "Summoning Gate"

Replace the plain blue block with a visually impressive portal:
- A substantial, symmetrical portal frame with stepped pixel/voxel geometry.
- Layered stone/metal/gold frame and original runic motifs.
- A visible glowing portal surface or energy core.
- Use restrained particles, light, beams, or animated effects to suggest magical energy.
- Make it visually obvious that this is a portal, not a blue rectangular block.
- Add a small platform/steps and a readable sign: `RECRUITMENT PORTAL`.
- Keep the existing ProximityPrompt action and placeholder response.
- Effects must be lightweight and must not create excessive particles or client/server work.

### C. Hero Roster — "Hall of Heroes"

Replace the plain green block with an original hero display:
- A raised display platform or small gallery.
- At least **three original stylized hero figurines/statues** as visual placeholders.
- Each figurine should have a distinct silhouette and role-inspired appearance, for example:
  1. Sword-bearing vanguard.
  2. Hooded ranged scout.
  3. Robed mage with a staff.
- Build figures from coherent block/voxel shapes with intentional proportions, clothing layers, hair/helmet silhouettes, weapons, and small color accents.
- These are decorative NPC/statue models only; do not create functional hero ownership, combat, AI, or animation systems.
- Use original faces/symbols and generic fantasy designs. Do not reproduce characters from Pick Me Up or another franchise.
- Add display lighting and a readable sign: `HALL OF HEROES` or `HERO ROSTER`.
- Keep the existing ProximityPrompt action and placeholder response.

---

## 5. Decorative figurines and reusable asset kit

Create a small reusable visual asset kit that can support future lobby, tower, and dungeon development.

At minimum, include reusable builders/models for:
- Pixel stone floor tile / patterned floor section.
- Stone pillar and decorative capital.
- Stepped stone trim or arch segment.
- Banner with original emblem.
- Torch or lantern.
- Crystal / magical energy ornament.
- Wooden crate or supply prop.
- Mission board component.
- Portal frame component.
- Hero display pedestal.
- Three decorative hero figurines (vanguard, scout, mage).

Place reusable builders in an appropriate shared/server asset or utility location according to the existing architecture. Do not place all asset-generation code inside `LobbyService` if it makes the service difficult to maintain.

Use clear names and sensible grouping. Keep the assets easy to adjust later.

If the project already has an asset/model convention, follow it. Do not invent a conflicting folder structure.

---

## 6. UI and interaction presentation fixes

The screenshot shows overlapping title text and world-space prompts. Fix this as part of the visual overhaul.

Required:
- Display the game title **once**, not in multiple overlapping title panels.
- Use a compact, polished HUD title area.
- Do not let the title cover the portal or destination labels.
- Ensure world-space labels are positioned above their own structures and do not collide with one another.
- Keep labels readable at normal gameplay camera distance.
- Use a consistent visual language for labels: dark translucent or framed pixel-style panels, warm readable text, restrained accent colors.
- Avoid giant labels that obscure the 3D environment.
- Avoid showing multiple prompts on top of each other when the player is near one destination.
- Ensure only the relevant nearby interaction prompt is visually prominent.
- If using Roblox ProximityPrompt default UI, configure it intentionally; alternatively implement a custom prompt only if this fits the current architecture and does not break input support.
- Preserve keyboard interaction and ensure gamepad/mobile support is not accidentally broken.
- Keep the interaction names and placeholder responses intact:
  - `Mission system coming soon.`
  - `Recruitment system coming soon.`
  - `Hero roster coming soon.`
- Ensure the client only presents UI and sends requests; the server continues validating the target/action/distance.

### Typography

- Use a consistent blocky/pixel-inspired visual treatment.
- Prefer readable typography over novelty.
- Do not use a font that is unavailable in Roblox.
- Maintain contrast and sensible text sizing at different screen resolutions.

---

## 7. Lighting, atmosphere, and effects

Add a restrained atmosphere:
- Tune Lighting, ambient color, brightness, and shadows to support the fantasy mood.
- Use warm torches/lanterns and cool magical light as contrasting accents.
- Add subtle portal particles, crystal glow, or ambient magical effects.
- Avoid excessive bloom, fog, darkness, or post-processing that harms visibility.
- Make sure the player character and all interaction points remain easy to see.
- Effects should be performant and should not obscure labels or the player's view.

---

## 8. Technical and architectural constraints

- Keep the current Rojo project mapping intact unless a change is necessary and justified.
- Keep server authoritative for interaction validation.
- Do not trust client-supplied target names or distance.
- Do not add currency, rewards, recruitment/gacha, hero ownership, inventory, missions, combat, party, progression, DataStore, or save systems in this task.
- Do not add third-party assets, plugins, packages, or external dependencies without approval.
- Do not use copyrighted Pick Me Up assets or recreate its exact characters, portraits, logos, UI, maps, or sprites.
- Do not delete existing working modules or remotes.
- Do not change the core game concept or rename the game.
- Keep code modular and readable.
- Keep the scene efficient: avoid unbounded loops, excessive Parts, excessive particle rates, and unnecessary per-frame work.
- Use deterministic asset construction where possible.
- Ensure all created Instances have intentional names and are parented correctly.
- Clean up obsolete graybox geometry so old blocks do not remain underneath or overlap the new assets.
- If a visual feature cannot be implemented reliably with the current code structure, explain the limitation and implement the best safe alternative.

---

## 9. Implementation sequence

Work in small, reviewable steps:

### Step 1 — Plan
- Report the existing lobby structure and the exact files to modify.
- Propose the model composition and palette.
- Identify any risks to existing prompts/remotes.
- Wait for no additional approval unless the changes would be destructive, require a new dependency, or change project architecture substantially.

### Step 2 — Reusable asset builders
- Build the reusable pixel/voxel asset functions or models.
- Keep functions focused and configurable.
- Run formatting/lint checks.

### Step 3 — Lobby rebuild
- Replace graybox geometry with the designed lobby.
- Reposition spawn and interactables.
- Keep the three prompts functional.
- Remove duplicate/obsolete geometry.

### Step 4 — UI polish
- Fix title duplication and overlap.
- Fix world-space label placement.
- Improve prompt presentation and responsive layout.

### Step 5 — Lighting and atmosphere
- Add carefully tuned lights and lightweight effects.
- Check visibility and performance.

### Step 6 — Verification
- Run StyLua and Selene.
- Run the project's available verification script. If Bash is unavailable, use a clearly labeled PowerShell equivalent and report that the Bash script itself was not run.
- Inspect Rojo mapping and ensure all modules resolve.
- Do not claim Roblox Studio verification unless it was actually performed in Studio.

---

## 10. Acceptance criteria

The task is complete only when:

### Visual
- [ ] The environment no longer looks like an empty room made of plain gray walls and a few colored blocks.
- [ ] The lobby has a coherent pixel-art-inspired voxel fantasy identity.
- [ ] The floor, walls, pillars, banners, lighting, and decorations feel like one art direction.
- [ ] The Mission Board looks like a mission station, not a plain block.
- [ ] The Recruitment Portal clearly reads as a magical portal with a visible energy surface.
- [ ] The Hero Roster area looks like a hero gallery and includes at least three original decorative figurines.
- [ ] There are meaningful decorative details without visual clutter.
- [ ] The player spawn view has a strong focal point and clear navigation.

### UI and usability
- [ ] Game title appears once.
- [ ] No title, label, or prompt overlaps another important UI element.
- [ ] Destination labels are readable and do not obscure the scene.
- [ ] Only the relevant nearby prompt is prominent.
- [ ] Keyboard interaction still works; gamepad/mobile support is not knowingly regressed.

### Functionality
- [ ] Player spawns safely and can walk through the lobby.
- [ ] Mission Board prompt still works and displays its existing placeholder response.
- [ ] Recruitment Portal prompt still works and displays its existing placeholder response.
- [ ] Hero Roster prompt still works and displays its existing placeholder response.
- [ ] Server-side action/target/distance validation remains in place.
- [ ] No gameplay reward, currency, hero, or progression is granted.

### Engineering
- [ ] StyLua passes.
- [ ] Selene reports zero errors and zero warnings (or all remaining warnings are explicitly justified).
- [ ] Rojo project mapping remains valid.
- [ ] No unnecessary external dependency or copyrighted asset was introduced.
- [ ] New assets are organized and reusable.
- [ ] No known severe runtime errors are left unreported.

---

## 11. Roblox Studio manual test checklist

After code changes, provide exact instructions for the user:

1. Open the repository root in PowerShell.
2. Run `rojo serve`.
3. Connect Roblox Studio's Rojo plugin to `localhost:34872`.
4. Press Play.
5. Inspect the lobby from the spawn camera angle.
6. Walk around the entire lobby and verify collision and navigation.
7. Approach each of the three destinations and activate its prompt.
8. Verify the correct placeholder toast appears for each.
9. Verify labels and prompts do not overlap at the normal camera distance.
10. Resize the Studio viewport to a narrow/mobile-like aspect ratio and inspect the HUD.
11. Check View → Output for errors and warnings.
12. Report any checks that require the user to perform manually; never mark them passed on the user's behalf.

---

## 12. Final report required from OpenCode

At completion, report:
1. Summary of the new visual design.
2. Files created, modified, and removed.
3. Reusable asset builders/models created.
4. How the three destinations were redesigned.
5. How title/label/prompt overlap was fixed.
6. Confirmation that the three existing interactions still use server validation.
7. StyLua, Selene, verification-script results.
8. Whether Roblox Studio was actually tested or still requires user testing.
9. Known limitations and performance considerations.
10. Exact manual Studio test steps.
11. Recommended next task only after this visual milestone is verified.

Do not commit or push changes unless the user explicitly asks. Do not claim the lobby is visually verified in Roblox Studio unless it has actually been opened and inspected there.
