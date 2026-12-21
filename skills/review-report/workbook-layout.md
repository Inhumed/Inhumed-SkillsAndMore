# Workbook layout

Read when the report also needs an Excel copy. Build it with Python `openpyxl` (or by hand); never paste charts in as pictures.

## Sheets, in this order
1. **Summary:** title, question, as-of date, the summary paragraph, and the "Data used" table.
2. **Findings:** the register or findings table, one row per item. Freeze the header row, turn filters on, wrap long text, and set widths so nothing is cut off.
3. **Charts:** native Excel charts built from cells on the Findings or a Data sheet, each titled with its message and with the source in a cell below it.
4. **Data:** the counts behind the charts, only when Findings can't hold them. Counts and keys only, never member values.
5. **Sources:** one row per citation: number, source, date, filter, rows.

## Rules
- Same numbers as the Markdown report: build both from the same counts.
- Status, severity and owner columns use data validation lists, so values stay consistent when people edit.
- File name follows the log pattern: `<Subject>-<Project>-<Type>-yyyyMMdd_HHmmss.xlsx`, such as `VPNTickets-<Shorthand>-DebtRegister-20261221_081300.xlsx`. PascalCase parts, hyphens between them, an underscore only between date and time. The Markdown copy uses the same name with `.md`.
- ⚠ Open the file once to check it before sharing; the model can't see how Excel renders it.
