# Citations

Read when gathering sources for a report, or when any skill needs to cite data or a page. Used by `review-report`.

## Rules
1. **📖 Cite only what you opened.** A page you remember, or saw only as a search snippet, is not a source. Mark memory ⚠.
2. **🔢 Every number traces to one source.** If a figure can't be found in a cited source, remove it or mark it ❓.
3. **🗂 Internal data gets a data citation:** what it is, the export date, the filter, and the row count.
4. **🤖 AI summaries are leads, not sources.** Cite the records or export a Rovo or Copilot summary came from.
5. **🔗 Cite beside the claim** with a number in brackets, and list every source at the end with the date checked.
6. **🛡 Cite keys and counts, never member values** (`phi-safety`).

## Formats
| Source | Format |
|---|---|
| JSM or Jira export | `[1] JSM export, 2026-12-18, JQL "project = HELP AND created >= -90d", 4,212 rows` |
| File | `[2] R:/Team/Packages/inventory.xlsx, sheet Apps, modified 2026-12-01` |
| Single records | `[3] HELP-1042, HELP-1077, HELP-1103` |
| Web page | `[4] Page title, site, URL, checked 2026-12-20` |
| Person | `[5] Desktop Support lead, Teams message, 2026-12-15` (a role, not a name) |

## Example
🛑 "Most tickets are password resets (Rovo)."
✅ "Password resets were 1,180 of 4,212 tickets, 28% [1]." with `[1]` written as in the JSM row above.
