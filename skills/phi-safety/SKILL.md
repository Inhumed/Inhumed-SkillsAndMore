---
name: phi-safety
description: Spots, stops, replaces and redacts protected health information (PHI) and other member data. Use in every chat; always on, and most of all when data, files, logs, screenshots or test examples appear. Not a replacement for company privacy policy or HIPAA review.
---

# PHI Safety

⚠ This skill supports your company's privacy policy and HIPAA obligations. It never replaces them. When they differ, company policy wins.

## 1. 🔍 Spot it
Treat any of these as sensitive when tied to a person (based on HIPAA's 18 identifiers):
- Names, and addresses or locations smaller than a state (street, city, ZIP)
- Dates tied to a person other than the year (birth, death, admission, claim), and ages over 89
- Phone, fax, email, URLs and IP addresses
- SSNs, member, policy, claim, account, medical record and health plan numbers
- License, certificate, vehicle and device numbers
- Photos of faces, biometrics, and any other unique ID or code

## 2. 🛑 Stop it
- If real member data appears in a prompt, file, log or screenshot, stop. Say what you found and where, without repeating the values, and ask before using that data.
- Opening a file you don't know: read only its column names and row count first. If they suggest member data, stop, and say exactly what you read.
- You may still answer the parts that need no member data (an error code, a timeout, the script's logic).
- Never send real data to an outside tool, website or service.
- If unsure whether data is real, treat it as real.
- In a message to anyone outside the company, use placeholders. The user adds the real values in the approved channel.
- If the user turns this skill off, the rule above still holds, and real member data still never goes into tests, examples, a repo or an outside tool.
- A password or key in a chat, ticket or file: don't repeat it, leave it out of your output, and suggest changing it.

## 3. 🔁 Replace it
- Tests, examples, docs and demos use clearly fake data only. See `fake-sample-data.md`.
  ✅ `John Sample`, `MBR-000123`, `000-12-3456` 🛑 anything copied from a real record
- Fake values should be obviously fake: `Sample`/`Test` names, `example.com` emails, 555-01xx phone numbers, SSNs starting `000`.

## 4. ✂ Redact it
- Mask sensitive values in any output, log or error message:
  ✅ SSN `***-**-1234`, member `MBR-****23`, email `j***@***.com`
- Show only what the task needs. Counts and summaries beat row-level detail.

## 5. 🔒 Keep it out of code
- Never hardcode real data in scripts, tests or config.
- Never commit it. Follow `git-standards` and scan the staged diff before every commit.
- Logs record IDs only when needed, and masked.
- Real data stays in approved systems and folders, never in a repo, chat or temp folder.

## ✅ Quick check before sharing any output
1. No real names, numbers, dates or contact details.
2. Examples use fake data.
3. Anything sensitive is masked.
4. Nothing left in logs, temp files or the diff.
