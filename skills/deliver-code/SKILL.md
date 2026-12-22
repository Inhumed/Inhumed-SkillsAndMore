---
name: deliver-code
description: Hands a code or config change back as a hash-checked patch, whole file or apply script when the assistant can't write files or run Git, as in work Copilot Chat. Use when asked to fix, add, rename or remove repo files there. Not when you can edit files or run Git yourself, or for explaining or reviewing code.
---

# Deliver Code

🛑 **Only where you can't touch the repo.** If you can edit the files or run Git yourself (Claude Code, a cloud session, an IDE agent), stop: don't use this skill, just make the change per `git-standards`.

Here the user applies every change, so each delivery must apply cleanly to the exact bytes they have, and say how to prove and undo it.

## Rules
1. **🔍 Build only from supplied bytes.** Use files attached for this change or the latest backup ZIP. Use a searched file only if nothing was supplied. Record the SHA-256 of every file the change touches. If the user's copy may have changed since the backup, give them the hash check from `methods.md` first and wait for the result.
2. **📚 Load the rules.** Follow the language skill and `git-standards`. Read the project's profile, such as `ProjectNameGoesHere.md` (from `profile-template.md`), if it has one.
3. **🧭 Pick one method.** Read `methods.md` for its steps.

   | Change | Method |
   |---|---|
   | Edit to an existing text file | Patch |
   | New file, or an edit that replaces most of a file | Whole file |
   | Moves, deletes, renames, generated or non-text files, or several dependent steps | Apply script |

4. **✂ Change only what was asked.** Keep each file's line endings, encoding and byte-order mark exactly. Never normalize.
5. **🧪 Prove what you can.** If you can run code, apply the delivery to a copy of the base and confirm the diff holds only the intended lines and the result hash. Never assume Git runs where you are: every Git step is a command for the user, and their `git apply --check` is the proof. Anything not run stays ⚠ untested.
6. **📦 Name, hash and package.** Give every delivered file a new, never-reused name per the project profile. Record the SHA-256 of each delivered file and the expected SHA-256 of each result. Several files go in one ZIP with one root, a README with the steps, and a hash manifest.
7. **📋 Hand over** in the output order below.
8. **🛑 Stop.** The change stays ⚠ until the user reports the result. If a hash or check fails on their machine, never loosen the check or hand-edit the delivery: get fresh bytes and rebuild (`methods.md`, "When a check fails").

## Output
1. One line: what changes, in which files, by which method.
2. A table: delivered file and SHA-256 start; base file and SHA-256 start; result file and expected SHA-256 start.
3. Window needed (normal or elevated), labeled per `run-markers`.
4. Steps in order: base hash check (stop if it differs), check, apply, review the diff, run the relevant tests, commit with a `git-standards` message. Each step prints a plain result line; the result hash decides success, not colour. If a test fails once, find the failing check, rerun it twice and report all three results.
5. Rollback steps.
6. Status: ⚠ not yet run on the user's machine.

## Example
🛑 "Paste this over lines 40 to 60; the rest is unchanged."
✅ "Patch `Fix-VersionCheck-r2.patch` changes `Get-AppVersion.ps1` only. Base `3F2A9C1B`, result `8D04E7AA`. Run the hash check first."

## Guardrails
- Never claim a change is done. Applying and committing are the user's acts.
- Assume local Git only. No push, pull request or remote step unless the user names a remote.
- Never deliver a fragment or a "rest unchanged" placeholder.
- Never use `--ignore-whitespace`, `--reject` or hand edits to force a patch in.
- Where this ends: a failure after a correct apply goes to `troubleshooting`.
