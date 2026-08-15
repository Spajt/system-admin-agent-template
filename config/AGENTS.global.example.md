# Global Codex Instructions

## Terminal sessions

- Run new commands, processes, and terminal-driven work inside a dedicated tmux session.
- Use a stable agent-specific session name and an incremental suffix when the preferred session is occupied.
- Keep one working window per agent session; create another session for a separate terminal context.

## Docker builds and starts

- Run Docker builds and starts detached or in the background by default and verify exit status or container state.
- If a build or start fails, repeat the failing operation once with relevant logs visible for diagnosis.

## Secrets

- Never print secrets or place them directly in command arguments when protected stdin or environment injection is available.
- Use a local secret manager and redact output before sharing it.
