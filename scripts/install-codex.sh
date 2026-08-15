#!/usr/bin/env bash
set -euo pipefail

installer_url='https://chatgpt.com/codex/install.sh'

case "$(uname -s)" in
  Linux|Darwin)
    ;;
  *)
    printf 'The standalone installer in this script supports macOS and Linux.\n' >&2
    exit 1
    ;;
esac

for command_name in curl sh; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Missing required command: %s\n' "$command_name" >&2
    exit 1
  fi
done

installer_path="$(mktemp "${TMPDIR:-/tmp}/codex-install.XXXXXX")"
trap 'rm -f -- "$installer_path"' EXIT

printf 'Downloading the official Codex installer from %s\n' "$installer_url"
curl --fail --silent --show-error --location \
  --output "$installer_path" \
  "$installer_url"

printf 'Running the downloaded installer. This also updates an existing standalone installation.\n'
sh "$installer_path"

if command -v codex >/dev/null 2>&1; then
  codex --version
elif [[ -x "$HOME/.local/bin/codex" ]]; then
  "$HOME/.local/bin/codex" --version
  printf 'Codex is installed. Add %s to PATH or open a new shell.\n' "$HOME/.local/bin"
else
  printf 'The installer finished, but the Codex executable was not found in PATH.\n' >&2
  exit 1
fi
