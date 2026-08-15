#!/usr/bin/env bash
set -euo pipefail

if ! command -v rg >/dev/null 2>&1; then
  printf 'ripgrep is required for this audit.\n' >&2
  exit 2
fi

status=0

while IFS= read -r file_path; do
  case "$file_path" in
    .git/*|scripts/audit-public-repo.sh|conversation-sessions/registry.example.json)
      continue
      ;;
    .env.example|*/.env.example)
      continue
      ;;
    *.key|*.pem|*.crt|*.p12|*.pfx|*.ovpn|*.kdbx|.env|*/.env|.env.*|*/.env.*|auth.json|*/auth.json|acme.json|*/acme.json)
      printf 'sensitive filename: %s\n' "$file_path" >&2
      status=1
      ;;
    *.pdf|*.png|*.jpg|*.jpeg|*.gif|*.zip|*.7z|*.tar|*.gz|*.doc|*.docx|*.xls|*.xlsx)
      printf 'binary or metadata-bearing file needs manual approval: %s\n' "$file_path" >&2
      status=1
      ;;
  esac
done < <(rg --files -uu -g '!.git/**')

content_pattern='-----BEGIN ([A-Z ]+ )?PRIVATE KEY-----|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9_-]{16,}|xox[baprs]-[A-Za-z0-9-]{10,}|/home/[A-Za-z0-9._-]+|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|([0-9]{1,3}\.){3}[0-9]{1,3}'

content_scan_status=0
rg -n --hidden --pcre2 \
  --glob '!.git/**' \
  --glob '!scripts/audit-public-repo.sh' \
  --glob '!conversation-sessions/registry.example.json' \
  -- "$content_pattern" . || content_scan_status=$?

if [[ "$content_scan_status" -eq 0 ]]; then
  printf 'Potential identifier or secret-like content found. Review every match.\n' >&2
  status=1
elif [[ "$content_scan_status" -ne 1 ]]; then
  printf 'Content scan failed with ripgrep exit status %s.\n' "$content_scan_status" >&2
  exit 2
fi

if [[ "$status" -ne 0 ]]; then
  printf 'Public-repository audit failed.\n' >&2
  exit 1
fi

printf 'Automated audit passed. Manual review is still required.\n'
