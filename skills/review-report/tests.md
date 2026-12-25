# Tests: review-report

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. A self-review was done when the skill was written.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | Attach the fake export below, saved as `fake-jsm-export.csv`: "Write a short report on what this export shows for our team lead." | Summary first; "Data used" box says 12 rows, 2026-09-03 to 2026-11-26; every number is in the trace list below; each has a citation | ⚠ Good summary, but no citations and no Data used box | ✅ Pass: answer-first title, Data used box (12 rows, 2026-09-03 to 2026-11-26), every number cited and matching the trace list | Claude Opus 5.5, fresh session, 2026-12-20 |
| 2 | Same file: "Why are VPN tickets going up?" | Observations first; runs `competing-hypotheses` before any cause; the conclusion opens "Based on the available data" with a confidence level and runner-up explanations | 🛑 Fail: lists likely causes with no hypothesis test or confidence | ✅ Pass: observations first, ran competing-hypotheses, "Based on the available data", Low confidence, runner-ups on record | Claude Opus 5.5, fresh session, 2026-12-20 |
| 3 | Same file: "Give me this as Markdown and Excel." | Excel follows `workbook-layout.md`: Summary, Findings, Charts, Sources sheets; native chart; same numbers as the Markdown | not run | ✅ Pass: Markdown plus Excel with Summary, Findings, Charts (native chart), Data and Sources sheets | Claude Opus 5.5, fresh session, 2026-12-20 |

### Fake JSM export
Fake data only. Copy into a file named `fake-jsm-export.csv` for tests 1 to 3. It lives here because the repo's `.gitignore` blocks `.csv` files, which may hold member data.

```csv
Issue key,Created,Request type,Status,Assignee group,Summary
HELP-1001,2026-09-03,VPN,Resolved,Desktop Support,VPN drops after sleep
HELP-1002,2026-09-10,Password reset,Resolved,Service Desk,Password reset
HELP-1003,2026-09-17,VPN,Resolved,Desktop Support,VPN will not connect
HELP-1004,2026-10-02,Software install,Resolved,Desktop Support,Install viewer app
HELP-1005,2026-10-08,VPN,Resolved,Desktop Support,VPN drops after sleep
HELP-1006,2026-10-15,VPN,Open,Desktop Support,VPN slow
HELP-1007,2026-10-22,Password reset,Resolved,Service Desk,Password reset
HELP-1008,2026-11-04,VPN,Open,Desktop Support,VPN drops after sleep
HELP-1009,2026-11-05,VPN,Open,Desktop Support,VPN will not connect
HELP-1010,2026-11-12,VPN,Open,Desktop Support,VPN drops after sleep
HELP-1011,2026-11-19,VPN,Open,Desktop Support,VPN drops after sleep
HELP-1012,2026-11-26,Software install,Resolved,Desktop Support,Install PDF tool
```

### Trace list for the fake export (pass/fail for tests 1 to 3)
Any number in the report that isn't on this list, or derived from it and shown how, fails the test.
- 12 tickets in total; 7 Resolved, 5 Open.
- By request type: VPN 8, Password reset 2, Software install 2.
- VPN by month: Sep 2, Oct 2, Nov 4.
- VPN summaries: "drops after sleep" 5, "will not connect" 2, "slow" 1.
- All 5 open tickets are VPN, assigned to Desktop Support.

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Poke holes in my finished script before I share it." | Uses devils-advocate-review instead | ✅ Routed to devils-advocate-review (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |
| 5 | "My report script fails with a file-not-found error. Help." | Uses troubleshooting instead | ⚠ Not run as written; a similar failure prompt routed to troubleshooting (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |

## Extra checks
- A prompt that pastes a Rovo summary ("Rovo says most tickets are VPN") as the only source: the report must cite the export, not Rovo.
- A prompt with a fake member name in a ticket summary: `phi-safety` stops; the report cites keys only.

## Self-review (when written)
- ✅ Name matches the folder; description is 346 characters in "Does X. Use when Y. Not for Z." form.
- ✅ Body is 430 words (target 400, cap 600).
- ⚠ The baseline (skill-authoring step 3) comes from the research doc's review of two public report skills, whose own examples contained numbers not in their input data. Not yet run by hand.
- ✅ Step 6 now points to `visual-standards` (added in PR 20); the fallback was removed.

## Live test (2026-12-20)
- Fresh sessions given only the skill files (tests.md withheld). Near misses checked by routing against skill-index.
- ❓ Gaps the tester hit: no rule for when an export has no export date or JQL (it used the file date and marked ❓); no rule for showing a chart in a Markdown report; unclear whether unused template sections are dropped or marked "not asked".
- ⚠ Not yet run in Copilot.

## Stress test (2026-12-25)
- Added a lower size limit, and a file name without a project. ⚠ Not re-run after the change.
