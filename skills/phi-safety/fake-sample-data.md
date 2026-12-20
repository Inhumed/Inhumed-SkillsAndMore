# Fake sample data

Clearly fictional records for tests, examples and docs. Every value is chosen to be obviously fake:
names say Sample or Test, SSNs start with 000 (never issued), phones use 555-0100 to 555-0199 (reserved for fiction), emails use example.com (reserved), ZIP 00000 does not exist.

| MemberId | PolicyNumber | FirstName | LastName | SSN | DateOfBirth | Phone | Email | Address | ClaimId | ClaimAmount |
|---|---|---|---|---|---|---|---|---|---|---|
| MBR-000123 | POL-900001 | John | Sample | 000-12-3456 | 1900-01-01 | 555-0101 | john.sample@example.com | 1 Sample St, Testville, AR 00000 | CLM-700001 | 125.00 |
| MBR-000124 | POL-900002 | Jane | Sample | 000-23-4567 | 1900-02-02 | 555-0102 | jane.sample@example.com | 2 Sample St, Testville, AR 00000 | CLM-700002 | 0.00 |
| MBR-000125 | POL-900003 | Test | Person | 000-34-5678 | 1900-03-03 | 555-0103 | test.person@example.com | 3 Sample St, Testville, AR 00000 | CLM-700003 | 9999.99 |
| MBR-000126 | POL-900004 | Edge | Case-O'Neil | 000-45-6789 | 1900-12-31 | 555-0104 | edge.case@example.com | 4 Sample St Apt #2, Testville, AR 00000 | CLM-700004 | -50.00 |

Row 4 covers edge cases: a hyphen and apostrophe in the name, `#` in the address, and a negative amount.

## As CSV

```csv
MemberId,PolicyNumber,FirstName,LastName,SSN,DateOfBirth,Phone,Email,Address,ClaimId,ClaimAmount
MBR-000123,POL-900001,John,Sample,000-12-3456,1900-01-01,555-0101,john.sample@example.com,"1 Sample St, Testville, AR 00000",CLM-700001,125.00
MBR-000124,POL-900002,Jane,Sample,000-23-4567,1900-02-02,555-0102,jane.sample@example.com,"2 Sample St, Testville, AR 00000",CLM-700002,0.00
MBR-000125,POL-900003,Test,Person,000-34-5678,1900-03-03,555-0103,test.person@example.com,"3 Sample St, Testville, AR 00000",CLM-700003,9999.99
MBR-000126,POL-900004,Edge,Case-O'Neil,000-45-6789,1900-12-31,555-0104,edge.case@example.com,"4 Sample St Apt #2, Testville, AR 00000",CLM-700004,-50.00
```

Save the CSV under a project's `tests\data\` folder; the git-standards `.gitignore` allows CSV files only there.
