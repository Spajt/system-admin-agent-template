# System Administration Agent Template for Codex

A public-safe skeleton for running Codex as a local system-administration assistant.

This repository contains reusable instructions, safety rules, setup notes, and local validation scripts. It is not a hosted agent, a daemon, or a public administration panel. Codex still runs locally and acts only with the permissions available on the operator's machine.

## What is included

- `AGENTS.override.md`: the automatically loaded mandatory instruction bootstrap.
- `AGENTS.md`: subordinate workflow instructions loaded through the bootstrap.
- `GUARDRAILS.md`: the expanded human-readable safety policy.
- `config/AGENTS.global.example.md`: optional global Codex defaults.
- `config/config.toml.example`: a deliberately non-operational configuration outline.
- `conversation-sessions/registry.example.json`: the public schema for private, local conversation history.
- `docs/SETUP.md`: the reproducible installation and launch process.
- `docs/PUBLISHING.md`: a clean-room publication checklist.
- `Makefile` and `scripts/install-codex.sh`: installation, login, verification, and launch helpers.
- `scripts/preflight.sh`: read-only local setup checks.
- `scripts/audit-public-repo.sh`: a conservative public-repository scan.

The repository intentionally excludes credentials, authentication state, private endpoints, hostnames, IP addresses, VPN material, customer data, real conversation history, scans, generated documents, and operational configuration. It includes only a generic conversation-registry schema and instructions; runtime history remains ignored by Git.

## Quick start

1. Install `make`, `git`, `tmux`, `curl`, and `ripgrep` with your operating system's package manager.
2. Run the automated setup on macOS or Linux:

   ```bash
   make setup
   ```

   This downloads and runs the official standalone installer, opens the ChatGPT browser login when needed, and performs the preflight checks.

3. Start Codex from the repository:

   ```bash
   make run
   ```

If you have not cloned the repository yet, the complete sequence is:

```bash
git clone <PUBLIC_REPOSITORY_URL> system-admin-agent
cd system-admin-agent
make setup
make run
```

Ask Codex to summarize its loaded instructions before assigning system work.

`make setup` does not install system packages or use `sudo`. Install missing prerequisites with your operating system's package manager first.

See [docs/SETUP.md](docs/SETUP.md) for the exact layers involved. Repository hosting and Codex usage are separate: publishing source code publicly does not itself provide model access or make API usage free.

## Safety model

Codex checks `AGENTS.override.md` before `AGENTS.md` and uses only one instruction file per directory. The override in this repository is therefore a mandatory bootstrap: it requires Codex to read `GUARDRAILS.md` first and `AGENTS.md` second, and declares `GUARDRAILS.md` authoritative whenever repository instructions conflict. Critical safety requirements are also repeated in `AGENTS.md` as defense in depth.

Repository files cannot override platform-level system or developer instructions. This precedence mechanism governs the user-controlled instructions in this repository.

Never expose this agent as an unauthenticated web endpoint. Keep credentials in a local secret manager and pass them to commands at runtime without printing them.

## Before publishing a fork

Run:

```bash
./scripts/audit-public-repo.sh
git status --short
git diff --cached
```

Then manually inspect every file that will be committed. Automated scans reduce risk but cannot prove that a repository is anonymous or secret-free.

## License

This project is available under the MIT License. See `LICENSE`.
