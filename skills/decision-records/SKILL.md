---
name: decision-records
description: Writes short, numbered records of non-obvious choices in docs/decisions/. Use when a tool, structure or tradeoff is chosen, or a rule is knowingly not followed. Not for routine changes, which belong in commit messages.
---

# Decision Records

Record any non-obvious choice someone might later ask "why did we do it this way?" about: a tool, a structure, a tradeoff, or a rule you chose not to follow. Propose one whenever you make such a choice.

## Rules
1. **📂 Where.** Save in `docs/decisions/` in each project, starting from `template.md` in this folder.
2. **🔢 Name.** A 4-digit number and a short title: `0001-use-pester-5.md`, `0002-share-repo-for-team-scripts.md`.
3. **🚦 Status.** One of **Proposed**, **Accepted**, **Replaced by NNNN**. Keep it Proposed until the reason is known, since an accepted record can't be filled in later. A replaced record changes status only when the new one is Accepted.
4. **⚖ Alternatives.** List the real options considered, including "do nothing", and why each lost.
5. **⚠ Consequences.** Include the downsides, not just the benefits.
6. **📏 Short.** Keep each record under one page.
7. **🔗 Link it.** Reference the record in the commit that carries the decision (see `git-standards`).

## Example
🛑 A commit message that says only `chore: switch to share repo`.
✅ `0002-share-repo-for-team-scripts.md`, Status: Accepted. Alternatives: GitHub (not allowed by policy for this team) and do nothing (scripts stay on desktops). Downside: no pull request screen, so reviews use the PR template as a checklist.

## Guardrails
- 🛑 Never edit a record after it is accepted, except to set its status to "Replaced by NNNN" or to fix a typo or broken link that doesn't change the meaning. A changed decision gets a new record that names the one it replaces.
- Routine changes belong in commit messages, not here.
