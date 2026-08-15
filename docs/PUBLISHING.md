# Clean-room publication checklist

## 1. Start from the template directory

Do not initialize Git in an operational workspace that contains unrelated files. Copy or generate only the allow-listed template files in a new directory.

## 2. Choose the public identity and license

- Select a generic repository name.
- Remove personal names and organization-specific branding unless intentionally public.
- Confirm that the included MIT `LICENSE` matches the intended public identity and terms.
- Add a public security contact only if you want to receive reports there.

## 3. Initialize a fresh history

```bash
git init -b main
git add AGENTS.override.md AGENTS.md GUARDRAILS.md README.md SECURITY.md .gitignore LICENSE Makefile config conversation-sessions docs scripts skills
./scripts/audit-public-repo.sh
git diff --cached
git status --short
```

Inspect every staged file. A clean history is important: removing a secret in a later commit does not remove it from earlier commits.

## 4. Commit locally

Check the author metadata that will become part of the public history, then set a repository-local public identity if necessary:

```bash
git config --local user.name "<PUBLIC_AUTHOR_NAME>"
git config --local user.email "<PUBLIC_AUTHOR_EMAIL>"
git config --local --get user.name
git config --local --get user.email
```

Only then create the commit:

```bash
git commit -m "Initial public system administration agent template"
```

## 5. Create an empty public remote

Create a public repository with no generated README, license, or `.gitignore`, then connect and push:

```bash
git remote add origin <PUBLIC_REPOSITORY_URL>
git push -u origin main
```

External publication is intentionally a manual operator step. It should happen only after reviewing the exact remote URL, account, visibility, and staged tree.

## 6. Verify after publication

- Browse the complete file tree and rendered documentation.
- Search the public repository for old names, addresses, domains, emails, paths, and secret formats.
- Confirm that no unwanted Git objects or branches were pushed.
- Enable the hosting provider's secret scanning and branch protection when available.
- Treat any exposed credential as compromised and rotate it immediately.
