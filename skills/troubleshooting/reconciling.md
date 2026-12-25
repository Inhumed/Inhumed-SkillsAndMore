# Reconciling two reports

Read when two reports, exports or systems should agree and don't. Neither side is right until the gap is explained.

## Steps
1. **📏 Compare what each one counts.** For both sides, write down the source, what one row is, the filters, the date field, the date range with its time zone, and when the data was last refreshed. Many gaps end here.
2. **🧹 Check each side alone.** Count rows, blank keys and duplicate keys before matching anything.
3. **🔑 Pick one key.** Use an ID over a name. Clean both sides the same way (spaces, upper and lower case, leading zeros, domain suffixes), and say what you cleaned.
4. **🧮 Match into four groups:** in both and equal, in both but different, only in A, only in B. Check that the groups add back up to each side's total.
5. **🏷 Give each unmatched record a reason,** and check a few real records for each reason. Records you can't explain stay ❓ with their count. Never stretch a reason to cover them.
6. **🌉 Show the bridge** from one total to the other, as below. It must add up exactly.
7. **⚖ Say which to use for what.** Each source may be right for its own question. If one is wrong, name the cause and go back to step 4 of `troubleshooting`.

## Example bridge
| Step | Devices |
|---|---|
| Management tool A | 1,315 |
| Not seen for 90 days, still listed in A | −60 |
| Listed twice in A after a rebuild | −25 |
| Only in B, enrolled this week | +14 |
| ❓ Unexplained | −4 |
| Management tool B | 1,240 |

## Guardrails
- 🛑 Never change a number, filter or date range just to make the totals agree.
- Equal totals can still hide errors that cancel out. Match the records, not only the totals.
- If you can't open the files, give the user the steps or a script to run, and don't guess the cause.
