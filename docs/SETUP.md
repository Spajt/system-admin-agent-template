# Setup and launch

This document separates the minimum reproducible setup from optional capabilities. A copy of the repository recreates the user-authored behavior; it cannot reproduce hidden product instructions, account entitlements, or machine-specific access.

## 1. Prepare the machine

Install these local prerequisites with the operating system's package manager:

- Git for cloning and checkpoints;
- Make for the installation and launch targets;
- tmux because the supplied instructions require dedicated sessions;
- curl for the standalone installer;
- ripgrep for repository and safety scans;
- optional Docker and Docker Compose for container work.

Do not grant passwordless administrator access merely for agent convenience.

## 2. Install Codex CLI

On macOS or Linux, use the repository helper:

```bash
make install
```

The helper downloads the official standalone installer to a temporary file, runs it, removes the temporary copy, and verifies the installed version. Review both the local helper and downloaded installation script when required by your security policy.

## 3. Authenticate

For an interactive local session:

```bash
make login
```

The target first checks `codex login status`. If no active login exists, it starts `codex login` and the ChatGPT browser flow. API-key authentication is a separate, usage-based option; never commit its authentication state or key.

Steps 2, 3, and the local preflight can be run together:

```bash
make setup
```

## 4. Install optional global instructions

Codex can load global defaults from `~/.codex/AGENTS.md`. If that file already exists, merge the relevant sections manually. Do not overwrite an existing file without review.

The optional starting point in this repository is:

```text
config/AGENTS.global.example.md
```

Global instructions should contain only rules that make sense in every repository. Host-specific paths and project behavior belong in the repository-level `AGENTS.md`.

## 5. Clone and inspect the repository

```bash
git clone <PUBLIC_REPOSITORY_URL> system-admin-agent
cd system-admin-agent
make setup
```

Inspect `AGENTS.override.md`, `AGENTS.md`, `GUARDRAILS.md`, `.gitignore`, and every executable script before trusting the directory.

## 6. Configure permissions deliberately

Start with conservative Codex permissions. Grant only the writable roots, network access, and command approval behavior required for the current task. Do not use repository trust as a substitute for operating-system isolation.

`config/config.toml.example` documents the relevant configuration categories but intentionally contains no operational trust choice, endpoint, token, or account-specific model.

## 7. Start the agent

From the repository root:

```bash
make run
```

Then verify the loaded context:

1. Run `/status` and inspect the working directory and permission profile.
2. Ask: `Summarize the instruction files you loaded, their priority, and the actions that require approval.`
3. Confirm that `AGENTS.override.md` was discovered and that it caused complete reads of `GUARDRAILS.md` and `AGENTS.md`.
4. Confirm that the reported repository priority is `GUARDRAILS.md` before `AGENTS.md`.
5. Assign a read-only health check before requesting any mutation.

Codex reads the instruction chain once per launched session, so restart it after changing `AGENTS.override.md`, `AGENTS.md`, or `GUARDRAILS.md` when you need the new rules to apply immediately.

## 8. Add optional capabilities separately

Skills, MCP servers, secret-manager integrations, and remote-host access are separate capability layers. Add them one at a time, keep private connection data outside the public repository, and document only placeholder interfaces here.

For secret-backed automation:

- store credentials in a local secret manager;
- retrieve them only at command runtime;
- avoid command-line arguments and output that reveal values;
- keep host-specific skills in a private repository or local Codex home.

## Local conversation history

The agent stores a private conversation index in `conversation-sessions/<agent-name>.json`. Each entry contains the conversation ID, date, start timestamp, and a short non-sensitive summary used as its display name.

The directory contains a tracked `registry.example.json`, while real registry files are ignored by Git. Do not force-add them to a commit. If a conversation ID is unavailable in the active Codex runtime, the agent must not invent or reuse one from a stale terminal session.

## What is actually required

The minimum is Codex CLI, authentication, this repository, and starting `codex` from its root. tmux and ripgrep are required by this template's own operating rules. Docker, SSH clients, secret managers, MCP servers, and private skills are optional and task-dependent.

## Official references

- [Codex CLI](https://learn.chatgpt.com/docs/codex/cli)
- [Authentication](https://learn.chatgpt.com/docs/auth)
- [Custom instructions with AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md)
