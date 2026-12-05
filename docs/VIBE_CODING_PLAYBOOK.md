# Roblox Vibe-Coding Playbook

## From a blank project to a published Roblox experience

**Project:** Towerbound: Infinite Run\
**AI coding agent:** OpenCode\
**Engine:** Roblox Studio\
**Language:** Luau\
**Audience:** Beginner / non-professional programmer

------------------------------------------------------------------------

## 1. Your role

You are the **Game Director and Tester**. You decide what the game
should do, describe features, inspect the result, and approve changes.

OpenCode is your **AI Developer**. It inspects files, writes and edits
Luau code, explains changes, helps diagnose errors, and prepares tests.

Roblox Studio is the **Game Engine and Test Environment**. Use it to
build the world, run the game, inspect objects, test multiplayer
behavior, and publish.

Git and GitHub are your **backup and version history**. They let you
return to a known working version if an AI change breaks something.

You do not need to become an expert programmer before starting. You
should learn to open project files, run Roblox Studio tests, inspect
Output errors, describe bugs clearly, and save working milestones.

**Golden rule: Never ask OpenCode to build the entire game in one
prompt. Build one small, testable feature at a time.**

------------------------------------------------------------------------

## 2. Applications and services

### Required

  ---------------------------------------------------------------------------------------
  Tool                    Purpose                 Official link
  ----------------------- ----------------------- ---------------------------------------
  Roblox Studio           Build the 3D world, run https://create.roblox.com/docs/studio
                          the game, test scripts, 
                          publish.                

  OpenCode                AI coding agent that    https://opencode.ai/
                          works with project      
                          files.                  

  Roblox account          Own and publish the     https://www.roblox.com/
                          experience.             
  ---------------------------------------------------------------------------------------

### Strongly recommended

  --------------------------------------------------------------------------------
  Tool                    Purpose                 Official link
  ----------------------- ----------------------- --------------------------------
  Git                     Save checkpoints and    https://git-scm.com/
                          roll back broken        
                          changes.                

  GitHub                  Keep an off-device copy https://github.com/
                          of your source project. 

  Visual Studio Code      Optional editor for     https://code.visualstudio.com/
                          browsing files and      
                          code.                   
  --------------------------------------------------------------------------------

### Optional, later

  -----------------------------------------------------------------------
  Tool                                When to use it
  ----------------------------------- -----------------------------------
  Rojo                                Filesystem-first workflow syncing
                                      source files with Roblox Studio.

  Aseprite or another pixel-art       Create original pixel-art icons,
  editor                              portraits, and effects.

  Blender                             Create custom 3D models.

  Wally                               Add external Luau packages only
                                      when needed.

  StyLua / Selene                     Format and lint Luau once the
                                      project is established.
  -----------------------------------------------------------------------

Do not install every optional tool at the beginning. Start with Roblox
Studio, OpenCode, and Git.

### Important operating-system note

Roblox Studio officially supports Windows and macOS, not native Linux.
If your main computer runs Ubuntu, plan to use a Windows or macOS
computer, or a supported dual-boot setup. OpenCode and Git can still be
used from Linux, but Studio testing and publishing should be done on a
supported operating system. Do not make Wine or another unofficial
compatibility layer the foundation of your workflow.

Check current requirements: https://create.roblox.com/docs/studio/setup

------------------------------------------------------------------------

## 3. Recommended beginner workflow

Start with the simplest workflow:

1.  OpenCode edits source files in your project folder.
2.  Roblox Studio is used to build the world and test the game.
3.  Use Roblox Studio's supported Script Sync workflow if it fits your
    setup.
4.  Introduce Rojo later if you need a more complete filesystem-first
    workflow.

Do not configure Script Sync and Rojo simultaneously at the start.
Choose one workflow, verify it works, and document the connection.

Official documentation: - Roblox Studio:
https://create.roblox.com/docs/studio - Script Sync:
https://create.roblox.com/docs/studio/script-sync - Rojo:
https://rojo.space/

The exact interface and availability of features can change. OpenCode
should consult current official documentation instead of guessing.

------------------------------------------------------------------------

## 4. Project folder setup

Create a folder named `Towerbound`:

``` text
Towerbound/
├── docs/
│   ├── GAME_MASTERPLAN.docx
│   ├── VIBE_CODING_PLAYBOOK.md
│   ├── GAME_DESIGN.md
│   ├── TECHNICAL_ARCHITECTURE.md
│   └── TEST_PLAN.md
├── src/
├── assets/
│   ├── characters/
│   ├── icons/
│   ├── maps/
│   └── audio/
├── screenshots/
├── README.md
└── .gitignore
```

Put the existing Roblox Game Development Masterplan DOCX in `docs/`.

Do not ask OpenCode to rewrite the entire masterplan immediately. First
ask it to extract an actionable `GAME_DESIGN.md` and
`TECHNICAL_ARCHITECTURE.md`. Review those summaries before
implementation.

------------------------------------------------------------------------

## 5. Complete development pipeline

``` text
YOU: GAME DIRECTOR
        |
        v
Describe one feature and expected behavior
        |
        v
OPENCODE: INSPECT PROJECT
        |
        v
OpenCode proposes a small implementation plan
        |
        v
YOU: APPROVE THE PLAN
        |
        v
OPENCODE: IMPLEMENT ONE FEATURE
        |
        v
Run available checks and tests
        |
        v
ROBLOX STUDIO: PLAYTEST
        |
        v
Does it work as expected?
      /       \
    NO         YES
    |           |
Share error     Save a Git checkpoint
and steps       and update documentation
    |           |
OpenCode fixes  Move to next feature
    |
Playtest again

After release criteria pass:
PUBLISH THROUGH ROBLOX STUDIO / CREATOR DASHBOARD
```

### The feature loop

1.  **Describe:** Explain what the player should be able to do.
2.  **Inspect:** Ask OpenCode to inspect existing code before editing.
3.  **Plan:** Ask for a short plan and list of files expected to change.
4.  **Approve:** Reject unrelated work.
5.  **Implement:** Let OpenCode implement only that feature.
6.  **Check:** Ask it to run available checks and report results.
7.  **Playtest:** Test the actual experience in Roblox Studio.
8.  **Report:** If something is wrong, provide exact steps and Output
    errors.
9.  **Fix:** Ask OpenCode for the smallest safe fix.
10. **Checkpoint:** Commit the working version to Git.

------------------------------------------------------------------------

## 6. Phase-by-phase procedure

### Phase 0 --- Prepare your computer and tools

-   [ ] Confirm access to Windows or macOS for Roblox Studio.
-   [ ] Install Roblox Studio from the official Creator website.
-   [ ] Sign in to the Roblox account that will own the experience.
-   [ ] Install OpenCode using its current official instructions.
-   [ ] Install Git.
-   [ ] Create a GitHub account if needed.
-   [ ] Create the `Towerbound` folder.
-   [ ] Put the masterplan DOCX in `docs/`.
-   [ ] Open the folder in OpenCode.

Do not start gameplay implementation until Studio can create, save, and
run a basic Baseplate experience.

### Phase 1 --- Create the Roblox experience

1.  Open Roblox Studio.
2.  Choose the Baseplate template.
3.  Press Play and confirm that the character spawns and moves.
4.  Save or publish the initial experience to your Roblox account.
5.  Give it a temporary name such as `Towerbound Development`.
6.  Confirm that you can reopen the saved project.

The goal is only to verify that the environment works.

### Phase 2 --- Connect your source-code workflow

1.  Open the local `Towerbound` folder in OpenCode.
2.  Ask OpenCode to inspect the folder and masterplan.
3.  Choose Roblox Studio Script Sync or Rojo.
4.  Follow the current official setup instructions.
5.  Create one simple test script.
6.  Verify that the script appears in Studio and runs.
7.  Document the connection in `README.md`.

Do not proceed until a source-code change can be verified in Roblox
Studio.

### Phase 3 --- Build the lobby

Build only: - A spawn point. - A simple lobby floor and walls. - A
mission board. - A recruitment portal placeholder. - A roster access
point. - Basic interaction prompts.

Use placeholder parts. Do not spend time on polished art.

**Exit test:** A player can join, spawn, walk around, interact with the
mission board, and return safely.

### Phase 4 --- Build the hero and roster system

Build: - A server-controlled hero definition registry. - Starter hero
grants. - A player roster. - Hero inspection UI. - Level, health,
attack, defense, and role display. - Ownership validation.

Start with five prototype heroes using original or properly licensed
assets. Treat Pick Me Up! names and likenesses as private fan-prototype
references unless you have permission to use them publicly.

**Exit test:** A player can inspect owned heroes; the server determines
hero ownership.

### Phase 5 --- Build party formation

Build five party slots, hero selection, formation positions, duplicate
prevention, save/load, and server validation before a mission starts.

**Exit test:** A player can save a valid party, leave, rejoin, and see
it restored.

### Phase 6 --- Build one mission

Build one small, fixed arena with one entry point, one objective, a few
enemy waves, victory and defeat states, and a results screen.

Do not build procedural generation or 100 floors yet.

**Exit test:** A player can enter, complete or fail the mission, and
return to the lobby without getting stuck.

### Phase 7 --- Build the combat foundation

Build server-authoritative health, basic attacks, enemy targeting, enemy
AI states, one active skill per prototype hero, cooldowns,
damage/healing, enemy attack telegraphs, and victory/defeat checks.

**Exit test:** Combat works repeatedly. The client cannot decide damage,
cooldown completion, or victory rewards.

### Phase 8 --- Build recruitment / gacha

Start with a fixed tutorial reward. Only add randomized recruitment
after the basic reward transaction is reliable.

Build banner definitions, server-side random selection, currency
validation/deduction, published odds, duplicate compensation, pull
history where appropriate, and rate limiting.

Before enabling randomized paid items, review Roblox policies and
applicable laws.

**Exit test:** A player cannot forge a pull result, spend currency they
do not own, or duplicate rewards by repeating a remote request.

### Phase 9 --- Build progression and rewards

Build currencies, mission XP, hero XP and levels, equipment inventory,
basic upgrades, floor unlocks, and a reward summary.

**Exit test:** Rewards are granted by the server exactly once and
persist after rejoining.

### Phase 10 --- Pixel-inspired UX and content

Polish the HUD, roster, recruitment screen, party formation, mission
briefing, battle interface, results, tooltips, and mobile layout.

Add content gradually: - Three floors. - Five to eight hero
prototypes. - Four to six enemy types. - One boss. - One original region
theme.

**Exit test:** The gameplay loop is understandable on desktop and phone.

### Phase 11 --- Quality assurance

Test new/returning profiles, save/load, invalid party and recruitment
requests, remote spam, combat edge cases, leaving during a mission,
reward duplication, mobile UI, multiple players, and performance.

Fix critical data-loss, security, and progression problems before adding
more content.

### Phase 12 --- Publish

1.  Test the experience in Roblox Studio.
2.  Publish the latest approved place to Roblox.
3.  Open Roblox Creator Dashboard.
4.  Configure the name, description, icon, and thumbnails.
5.  Review permissions, audience settings, content maturity, and
    platform requirements.
6.  Test with another account or a small invited group where possible.
7.  Make the experience public only when account and experience
    eligibility requirements are met.
8.  Keep a copy of the last known stable source version.
9.  Monitor feedback and publish fixes carefully.

Official resources: - Publishing:
https://create.roblox.com/docs/production/publishing/publish-games-and-places -
Creator Hub: https://create.roblox.com/ - Community Standards:
https://about.roblox.com/community-standards

Publishing a place to your account does not necessarily make it publicly
accessible. Check current eligibility and release settings in Creator
Dashboard.

------------------------------------------------------------------------

## 7. How to prompt OpenCode

Use short, specific prompts. Avoid: "Build the whole Pick Me Up game
now." That is too broad and difficult to test.

Use this structure:

``` text
TASK:
Implement [ONE FEATURE].

CONTEXT:
Follow the Towerbound project documents.
Inspect the current repository before editing.

PLAYER BEHAVIOR:
Explain exactly what the player should be able to do.

REQUIREMENTS:
- Requirement one.
- Requirement two.
- Requirement three.

ACCEPTANCE TESTS:
- Observable result one.
- Observable result two.
- Invalid requests are rejected by the server.

CONSTRAINTS:
- Do not rewrite unrelated systems.
- Keep client presentation separate from server game rules.
- Use modular Luau scripts.
- Explain important Roblox Studio setup.

DELIVERABLES:
- Implemented files.
- Tests or manual test checklist.
- Documentation update.
- Changed-file summary.
- Known limitations.

Do not start another feature after this task.
```

------------------------------------------------------------------------

## 8. OpenCode prompt library

### Prompt A --- First repository inspection

``` text
You are my senior Roblox developer and technical guide.

I am a beginner vibe coder. I do not understand advanced programming.
Help me build this game step by step, explain important actions in
simple language, and never assume I know how to configure Roblox Studio.

First, inspect the current project directory.

Read:
- docs/GAME_MASTERPLAN.docx
- docs/VIBE_CODING_PLAYBOOK.md

Do not write gameplay code yet.

Report:
1. What files currently exist.
2. What tools and configuration are missing.
3. Whether this repository is ready for Roblox development.
4. The simplest recommended workflow for connecting code to Studio.
5. A short Phase 0 and Phase 1 plan.
6. Decisions that require my approval.

Do not delete, overwrite, publish, or make destructive changes.
Wait for my approval before implementation.
```

### Prompt B --- Create the project foundation

``` text
Implement Phase 0 and the project foundation only.

Requirements:
- Create a clean Roblox project structure.
- Use Luau.
- Separate shared definitions from server-only systems.
- Separate client UI/input from server game logic.
- Add a README explaining how to open and test the project.
- Add a simple test feature proving the source-to-Studio workflow.

Do not implement gacha, combat, inventory, or dungeon progression yet.

After implementation:
1. List every created or changed file.
2. Explain how to connect the project to Roblox Studio.
3. Tell me exactly what to click in Studio.
4. Give me a manual test checklist.
5. Wait for my test result.
```

### Prompt C --- Implement one feature

``` text
Implement this feature only: [FEATURE NAME].

Before coding:
- Inspect existing modules.
- Identify files that should change.
- Explain the implementation plan.
- Identify dependencies.

After I approve:
- Implement the feature.
- Keep code modular.
- Validate important player requests on the server.
- Add error handling.
- Add tests or a manual test procedure.
- Update documentation.

Do not implement unrelated features.
Do not claim success until the test steps have been completed.
```

### Prompt D --- Build the lobby

``` text
Implement the first playable Towerbound lobby.

Requirements:
- A clear player spawn location.
- A simple fantasy tower lobby.
- A mission board.
- A recruitment portal placeholder.
- A roster interaction point.
- Basic interaction prompts.
- A simple UI showing the game title.

Use placeholder geometry and original assets.
Do not spend time on advanced art or complex animation.

The player must be able to join, move, interact, and return to a safe lobby state.

Explain which objects I must create or inspect in Roblox Studio.
Provide a playtest checklist.
```

### Prompt E --- Build a hero roster

``` text
Implement a data-driven hero roster system.

Requirements:
- Hero definitions stored separately from UI code.
- Each hero has an ID, display name, rarity, role, level, HP,
  attack, defense, and skill list.
- A player can inspect heroes they own.
- The server controls hero ownership.
- The client displays roster information.
- Unknown hero IDs must be rejected safely.

Start with five original prototype heroes.
Use placeholder portraits if no approved artwork exists.

Do not implement gacha yet.
Test ownership and roster loading.
```

### Prompt F --- Build party formation

``` text
Implement a five-slot party formation system.

Requirements:
- Display the player's owned heroes.
- Allow assigning a hero to a party slot.
- Prevent selecting an unowned hero.
- Prevent duplicate hero instances unless explicitly supported.
- Allow removing and replacing heroes.
- Save and restore the party.
- Validate the party on the server before mission launch.

Provide tests for invalid requests.
Do not implement combat yet.
```

### Prompt G --- Build one combat prototype

``` text
Implement a small server-authoritative combat prototype.

Requirements:
- One player party.
- A small enemy group.
- Health and damage.
- Basic attacks.
- One active skill.
- Cooldowns.
- Enemy attack behavior.
- Enemy attack telegraphs.
- Victory and defeat states.

The client may request an action, but the server must validate
the skill, cooldown, target, range, and resource cost.

Do not add advanced status effects or multiplayer matchmaking yet.

Give me exact Studio playtest steps and explain how to inspect
combat errors in the Output window.
```

### Prompt H --- Debug an error

``` text
I tested the current game and found a problem.

EXPECTED BEHAVIOR:
[What should have happened]

ACTUAL BEHAVIOR:
[What actually happened]

STEPS TO REPRODUCE:
1. [Step one]
2. [Step two]
3. [Step three]

ROBLOX STUDIO OUTPUT:
[Paste the exact error message here]

Please:
1. Find the likely root cause.
2. Inspect relevant files before editing.
3. Explain the cause in beginner-friendly language.
4. Make the smallest safe fix.
5. Run available checks.
6. Tell me how to reproduce and verify the fix.

Do not rewrite unrelated systems.
```

### Prompt I --- Review before a Git checkpoint

``` text
Review the current implementation before I save a Git checkpoint.

Check:
- Whether the feature meets its acceptance criteria.
- Whether there are obvious Luau errors.
- Whether server validation is present.
- Whether client code can manipulate authoritative state.
- Whether the implementation breaks existing features.
- Whether documentation is accurate.

Do not make changes yet.

Give me:
1. A list of issues.
2. Severity of each issue.
3. Recommended fixes.
4. Whether this version is safe to checkpoint.
```

### Prompt J --- Prepare for publishing

``` text
Prepare a release-readiness review for Towerbound.

Do not publish the game.

Review:
- Game functionality.
- Data persistence.
- Server/client security.
- Remote validation and rate limits.
- Mobile UI.
- Multiplayer behavior.
- Performance.
- Roblox content and publishing requirements.
- Placeholder or unlicensed assets.
- Known bugs and missing features.

Produce:
1. A release checklist.
2. Critical blockers.
3. Recommended fixes.
4. Manual tests I must perform in Roblox Studio.
5. A clear statement of what is and is not ready.

Publishing requires my explicit approval.
```

------------------------------------------------------------------------

## 9. Git backup procedure

Use Git after a feature works, not after every experimental edit.

``` bash
git init
git add .
git commit -m "Initial project setup"

# After a feature works:
git add .
git commit -m "Add hero roster system"

# Connect a GitHub repository after creating it:
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git branch -M main
git push -u origin main
```

Replace `YOUR_GITHUB_REPOSITORY_URL` with your own repository URL. Never
put passwords, access tokens, private keys, or other secrets into the
repository.

Before a large AI change, create a checkpoint. If a change breaks the
project, inspect the diff and use Git to restore a known working
version. Do not blindly reset or delete files.

------------------------------------------------------------------------

## 10. Playtesting checklist

### Basic test

-   [ ] Experience starts without a blocking error.
-   [ ] Player spawns in the expected place.
-   [ ] Feature can be opened and used.
-   [ ] UI is readable.
-   [ ] No unexpected objects or UI elements appear.

### Data test

-   [ ] New player data initializes correctly.
-   [ ] Existing player data loads correctly.
-   [ ] Changes save.
-   [ ] Leaving and rejoining does not erase progress.
-   [ ] A failed save does not silently overwrite valid data.

### Security test

-   [ ] Client cannot grant itself currency.
-   [ ] Client cannot create hero ownership.
-   [ ] Client cannot choose a random recruitment result.
-   [ ] Client cannot decide damage or mission rewards.
-   [ ] Repeated remote requests are safely handled.

### Device test

-   [ ] Desktop keyboard and mouse work.
-   [ ] Touch controls are usable.
-   [ ] UI fits smaller screens.
-   [ ] Important information is not hidden behind screen edges.

------------------------------------------------------------------------

## 11. Publishing checklist

Before making the experience public: - \[ \] Latest tested version is
published to the correct Roblox experience. - \[ \] Name and description
are accurate. - \[ \] Icon and thumbnails use original or properly
licensed artwork. - \[ \] Experience has been tested with more than one
player where relevant. - \[ \] Data saving/loading has been tested in an
appropriate published environment. - \[ \] No critical exploit or
data-loss issue is known. - \[ \] Audio, images, models, and other
assets are original, licensed, or permitted. - \[ \] Content maturity
and audience settings are accurate. - \[ \] Current Roblox account and
experience eligibility requirements are satisfied. - \[ \] Public-access
setting has been checked in Creator Dashboard. - \[ \] Source-code
backup exists. - \[ \] Rollback plan exists.

------------------------------------------------------------------------

## 12. Scope control: build this first

  Feature       First release target
  ------------- ------------------------------------------------
  Lobby         1 simple lobby
  Heroes        5 prototype heroes
  Party         Up to 5 heroes
  Recruitment   1 banner; begin with a fixed tutorial reward
  Missions      3 short floors
  Bosses        1 boss
  Enemies       4--6 types
  Combat        Basic attacks and one active skill per hero
  Progression   XP, gold, levels, basic equipment
  UI            Lobby, roster, party, mission, battle, results
  Multiplayer   Basic shared lobby; complex co-op later

Do not begin with 100 floors, dozens of canon characters, trading,
guilds, ranked PvP, or paid randomized items. Those are later features.

------------------------------------------------------------------------

## 13. Rules that prevent vibe-coding failures

1.  One feature per task. Large prompts are difficult to debug.
2.  Inspect before editing. OpenCode must understand the project.
3.  Plan before coding. Ask what files will change and why.
4.  Test in Roblox Studio. A successful code edit is not proof the game
    works.
5.  Keep the server authoritative. Currency, inventory, combat, gacha,
    and rewards must be validated by the server.
6.  Checkpoint working versions with Git.
7.  Do not accept unexplained destructive changes. Ask for a diff and
    explanation.
8.  Do not expose secrets. Never paste passwords or private tokens into
    prompts or source files.
9.  Do not overbuild. Finish a small vertical slice before expanding.
10. Keep a decision log for controls, camera, combat, progression, and
    art direction.
11. Use original or licensed assets. A fan-inspired concept does not
    grant permission to publish protected manhwa artwork, logos, music,
    dialogue, or character likenesses.
12. Review Roblox policies before paid randomized items, trading, or
    monetization.

------------------------------------------------------------------------

## 14. Your first session: exact order

Do these tasks in order. Stop if a step fails.

1.  Confirm access to Windows or macOS for Roblox Studio.
2.  Install and open Roblox Studio.
3.  Create a Baseplate experience and verify Play works.
4.  Install and open OpenCode.
5.  Create the `Towerbound` folder and put the masterplan in `docs/`.
6.  Open the folder in OpenCode.
7.  Paste **Prompt A --- First repository inspection**.
8.  Read the report. Do not approve implementation until you understand
    the setup.
9.  Ask OpenCode to help configure the chosen source-to-Studio workflow.
10. Create and test one simple script.
11. Commit the initial working setup to Git.
12. Only then begin Phase 3: the lobby.

### First-session success condition

You are ready to begin game development when: - Roblox Studio opens and
runs your Baseplate. - OpenCode can read and edit project files. - You
can verify that a source-code change reaches Roblox Studio. - You can
run the game and inspect Output. - You have a working Git checkpoint.

If any condition fails, fix the environment first. Do not compensate by
asking AI to generate more gameplay code.

------------------------------------------------------------------------

## 15. Official documentation

-   Roblox Creator Hub: https://create.roblox.com/
-   Roblox Studio setup: https://create.roblox.com/docs/studio/setup
-   Roblox Studio documentation: https://create.roblox.com/docs/studio
-   Roblox Script Sync:
    https://create.roblox.com/docs/studio/script-sync
-   Roblox publishing:
    https://create.roblox.com/docs/production/publishing/publish-games-and-places
-   Roblox Community Standards:
    https://about.roblox.com/community-standards
-   OpenCode: https://opencode.ai/
-   Git: https://git-scm.com/
-   GitHub: https://github.com/
-   Rojo: https://rojo.space/

------------------------------------------------------------------------

## Final instruction

Your goal is not to write code as quickly as possible. Your goal is to
build a small, stable, testable Roblox game and expand it safely.

**You decide what to build. OpenCode writes the implementation. Roblox
Studio proves whether it works. Git protects your progress. Roblox
publishes the finished experience.**
