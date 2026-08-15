# Anonymization boundary

An operational administration workspace should never be converted directly into a public repository. Build a new repository from an explicit allow-list of generic files.

## Publish only

- generic `AGENTS.md` instructions;
- generic guardrails and runbooks;
- placeholder-only configuration examples;
- scripts that contain no environment-specific targets;
- documentation written for an unknown operator and machine.

## Exclude entirely

- `.env` files, authentication state, tokens, passwords, certificates, and private keys;
- VPN profiles, QR codes, SSH configuration, known-host data, and secret-manager databases;
- real hostnames, addresses, usernames, emails, account IDs, customer names, and internal domains;
- production Compose files, reverse-proxy state, certificate stores, and dynamic routing configuration;
- conversation registries, logs, shell history, exports, invoices, scans, PDFs, screenshots, and generated documents;
- virtual environments, caches, temporary files, and binary artifacts;
- private skills whose names, prompts, or commands identify a host, customer, or credential entry.

## Redaction is not enough

Prefer omission and a newly written generic example over editing a production file in place. Sensitive values may remain in comments, filenames, Git history, document metadata, images, archives, generated output, or adjacent configuration.

When a binary document or image is not essential to the template, leave it out instead of trying to sanitize it.

## Generic substitutions

Use placeholders such as:

- `<PUBLIC_REPOSITORY_URL>` for a clone URL;
- `<ABSOLUTE_PATH_TO_THIS_REPOSITORY>` for a local path;
- `<MCP_SERVER_URL>` for an optional integration endpoint;
- `sysadmin-agent` for a tmux session;
- `~/projects` for a generic project collection.

Do not publish a mapping between placeholders and real values.

## Final human review

Review filenames, file contents, executable behavior, Git history, and the rendered repository page. Automated scans are only a filter. If a secret reaches a remote, rotate it even if the repository was private or the commit was quickly removed.
