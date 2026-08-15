# Security

This template can help an operator administer a machine, so misuse or overbroad permissions can cause data loss, downtime, credential exposure, or remote lockout.

- Start with conservative Codex permission settings and least-privilege operating-system access.
- Keep the agent local and authenticated; do not expose it as a public command-execution service.
- Review `AGENTS.md`, `GUARDRAILS.md`, scripts, skills, MCP servers, and repository history before use.
- Keep credentials in a local secret manager and outside this repository.
- Maintain tested backups and out-of-band recovery for remote systems.

If you discover a credential in a published fork, rotate it immediately and remove it from the entire Git history. Repository deletion or a follow-up commit alone is not sufficient remediation.
