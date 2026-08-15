#!/usr/bin/env bash
set -euo pipefail

missing=0

for command_name in codex git make tmux rg; do
  if command -v "$command_name" >/dev/null 2>&1; then
    printf 'ok: %s\n' "$command_name"
  else
    printf 'missing: %s\n' "$command_name" >&2
    missing=1
  fi
done

for required_file in AGENTS.override.md AGENTS.md GUARDRAILS.md .gitignore; do
  if [[ -f "$required_file" ]]; then
    printf 'ok: %s\n' "$required_file"
  else
    printf 'missing: %s\n' "$required_file" >&2
    missing=1
  fi
done

if ! rg -q 'GUARDRAILS\.md' AGENTS.override.md || ! rg -q 'AGENTS\.md' AGENTS.override.md; then
  printf 'AGENTS.override.md does not reference both mandatory instruction files.\n' >&2
  missing=1
fi

if ! rg -q 'GUARDRAILS\.md.*authoritative' AGENTS.override.md; then
  printf 'AGENTS.override.md does not declare GUARDRAILS.md priority.\n' >&2
  missing=1
fi

if ! rg -q '^## Conversation Session Registry$' AGENTS.md; then
  printf 'AGENTS.md does not define the conversation session registry.\n' >&2
  missing=1
fi

if ! git check-ignore --quiet conversation-sessions/private-runtime.json; then
  printf 'Runtime conversation registries are not ignored by Git.\n' >&2
  missing=1
fi

if [[ "$missing" -ne 0 ]]; then
  printf 'Preflight failed. Install missing tools or restore required files.\n' >&2
  exit 1
fi

codex --version
codex login status
printf 'Preflight passed. Review AGENTS.md, GUARDRAILS.md, and the active Codex permissions before use.\n'
