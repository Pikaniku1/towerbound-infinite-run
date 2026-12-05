#!/usr/bin/env bash
set -euo pipefail

required=(
  "default.project.json"
  "src/client/init.client.luau"
  "src/server/init.server.luau"
  "src/shared/Hello.luau"
  "src/shared/WorkflowProbe.luau"
  "docs/GAME_MASTERPLAN.docx"
  "docs/VIBE_CODING_PLAYBOOK.md"
  "stylua.toml"
  "selene.toml"
)

missing=0
for path in "${required[@]}"; do
  if [[ -e "$path" ]]; then
    printf 'OK      %s\n' "$path"
  else
    printf 'MISSING %s\n' "$path"
    missing=1
  fi
done

if command -v rojo >/dev/null 2>&1; then
  printf '\nRojo: '
  rojo --version
else
  printf '\nWARNING: Rojo CLI not found in PATH.\n'
  missing=1
fi

if [[ "$missing" -ne 0 ]]; then
  printf '\nProject verification failed. Review missing files above.\n' >&2
  exit 1
fi

printf '\nProject file verification passed. This does not replace Studio playtesting.\n'
