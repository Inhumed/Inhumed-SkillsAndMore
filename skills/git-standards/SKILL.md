---
name: git-standards
description: Sets Git rules for commits, branches, remotes (GitHub or a local or network share), secrets and Windows line endings. Use whenever a task involves Git, version control or a pull request. Not for the content of the code being committed.
---

# Git Standards

Templates in this folder: `gitignore.template`, `gitattributes.template` and `pull_request_template.md`. Copy them into a new repo as `.gitignore`, `.gitattributes` and `.github/pull_request_template.md`.

## 1. ✍ Commit messages
- Format: `type: short summary`. Types: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`.
- Summary in the imperative, under 50 characters, no period.
- Optional body after a blank line explains *why*, wrapped at 72 characters.
  ✅ `fix: handle empty CSV input` 🛑 `Fixed stuff.`

## 2. 📦 Small, focused commits
- One logical change per commit; every commit leaves the code working.
- Never mix formatting cleanup with real changes.

## 3. 🌿 Branching (GitHub Flow)
- `main` is always working.
- Short-lived branches named `type/short-description`, like `feat/inactive-user-report`.
- Asked to commit while on `main`: make a branch first and say so, unless the user named `main`. Leave out files that aren't part of the change, and name them.
- Merge back once tests pass, then delete the branch.

## 4. 🔑 No secrets or sensitive data
- 🛑 Never commit passwords, keys, connection strings or member/patient data.
- Before every commit, scan the staged diff (`git diff --cached`) for anything that looks like a secret or real data. Stop and ask if unsure.
- Before a repo or file goes public or to a wider audience, read `publish-check.md` and run its searches with `search-patterns.txt`.

## 5. 🪟 Windows files
- Use the `.gitattributes` template so PowerShell files keep Windows line endings. Git leaves the BOM and encoding untouched.

## 6. 🏷 Versions
- Tag releases `vMAJOR.MINOR.PATCH`, like `v1.2.0`: `git tag -a v1.2.0 -m "v1.2.0"`.

## 7. 🔗 Decisions
- A commit that carries a design decision references its record: `Decision: docs/decisions/0003-csv-format.md` (see `decision-records`).

## 8. 🌐 Where the repo lives
- **GitHub given:** use it as `origin`. **No GitHub given:** use the local path or network share provided, as a bare repo. **Nothing given:** ask. Never assume.
- 🛑 Work-related repos are private only, and only where company policy allows GitHub at all.
- Read `remotes.md` when setting up a remote or merging to `main`.

## 🤖 LLM guardrails
- 🛑 Never force-push, rewrite shared history or delete branches without approval.
- 🛑 Ask before pushing to any remote, unless the user asked for that push.
- ✅ Show the staged changes and proposed message, and wait. If the user already asked for the commit, carry on and show both in the same reply.
- ✅ Run the project's tests (see the language skill) before any commit that touches code.
