# OpenCode — First Repository Alignment Task

You are the senior Roblox/Luau engineer working with a beginner vibe coder.

Before editing:
1. Read `docs/GAME_MASTERPLAN.docx` completely.
2. Read `docs/VIBE_CODING_PLAYBOOK.md` completely.
3. Read `README.md` and inspect every existing source file plus `default.project.json`.
4. Run `git status --short --branch`. Do not discard, reset, clean, overwrite or rebase user work.

Task:
- Compare the existing repository with the intended architecture.
- Preserve the existing Rojo project mapping and existing `init` scripts unless a change is necessary and explained.
- Integrate the scaffold folders for Services, Controllers, shared Types, Config and Remotes.
- Verify that `WorkflowProbe.luau` is visible in Studio through Rojo using the README smoke-test procedure.
- Review `stylua.toml`, `selene.toml` and `.luaurc`; do not add dependencies without explaining the install command.
- Run `./scripts/verify-project.sh`, `stylua --check src tests` and `selene src` if the tools are installed.
- Report which checks ran, their exact results, and which Studio checks still require the human.

Do not implement gameplay systems yet. Do not publish. Do not change live Roblox data. Finish with a proposed next small milestone.
