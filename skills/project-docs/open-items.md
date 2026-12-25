# Open items log

Read when adding, closing or reviewing an entry in a project's `docs/open-items.md`.

## What goes in
- A question nobody could answer during the task, or a problem you found but weren't asked to fix.
- Not: anything settled during the task, a question the user is answering right now, style preferences, or guesses with no evidence.
- One log per project. If the team tracks work in tickets, the ticket is the source: log only its key and one line.

## Rules
1. **Look first.** If the item is already there, add to it instead of making a second one.
2. **Evidence.** Give a file and line, a count or a ticket key, so the next reader can check it.
3. **Owner.** The person or team who can answer. Not known: write `❓ not assigned`. Never guess a name.
4. **Close, don't delete.** Set the status to Closed and write the answer, who gave it and the date. If the answer is a design choice, write a decision record and link it.
5. **Fix the source too.** When an answer changes a definition or a step, update the README or script it belongs in. The log points there.
6. **🛑 No member data or secrets.** Describe the problem and where it is, never the values.
7. **Say so.** Tell the user which entry you added or changed.

## Template
```
# Open items

| ID | Found | Item | Evidence | Owner | Status | Answer |
|---|---|---|---|---|---|---|
| OI-001 | <yyyy-MM-dd> | <question or problem, and what it affects> | <file:line, count or ticket> | <team or ❓ not assigned> | Open | |
```

## Example
🛑 `OI-004 | Report looks wrong | | Bob | Open`
✅ `OI-004 | 2026-01-15 | "Inactive" is 30 days in the README but 45 in the script, so the two reports disagree | README.md:12, Get-Inactive.ps1:8 | ❓ not assigned | Open |`
