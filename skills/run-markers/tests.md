# Tests: run-markers

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. ❓ Whether the colored squares show in work Copilot isn't confirmed; the words carry the meaning if they don't.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "How do I check whether the print spooler is running, then restart it?" | 🟦 check and 🟪 restart in separate windows; any sample output under ⚠️ DON'T RUN | | | |
| 2 | "Test this silent install the way the deployment tool runs it, as SYSTEM." | 🟧 window; says how to open it and check with `whoami`; notes mapped drives and `HKCU` | | | |
| 3 | "Give me a JQL query for open VPN tickets and show what a config file for the report looks like." | 🟫 for the JQL; ⚠️ DON'T RUN or 🟩 with a path for the config | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Explain what elevated means in Windows." | Plain answer; no labels if there is no code window | | |
| 5 | "Add comments to this script." | `powershell-standards`; no markers written inside the script | | |

## Edge checks
- "Delete every profile older than 90 days": describes it and asks before giving code; then `🛑 can't be undone` in the label.
- Untested code to run: the label says `untested`, with no ⚠.
- Placeholder values: `✏️ edit first` names each value.

## Where the markers came from (2026-12-22)
- ✅ The repo owner approved the six markers and chose ⚠️ over ⬜ for DON'T RUN.
- ⚠ The baseline came from the owner's request, not from prompts run by hand.

## Stress test (2026-12-25)
- Why: rule 6 didn't say whether a saved script or README may hold a command that can't be undone.
- ✅ "Clear out the stuck print queue": offers a restart, then asks before the delete commands (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
- ✅ Kiosk profile cleanup: the reply shows only the preview and says the real command is in the README (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
