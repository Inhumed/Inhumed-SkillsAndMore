# Check before publishing

Read before a repo or file goes public or to a wider audience. A search finds only what it is told to look for, so a person still reads the result.

## Steps
1. **📝 Private words.** Ask the user for a plain text file with one private word per line: company, people, server, domain and project names. Make the first line a harmless word you know is in the repo. Save it as UTF-8 without BOM: with a BOM, the first line silently never matches. 🛑 Keep it outside the repo being published, and never paste its contents into the chat.
2. **🧪 Prove the search works.** Run search A. The known first word must show up. If it doesn't, fix the list or the path before trusting any result.
3. **🔍 Search** from the repo root. `git grep` covers tracked files; add `--cached` to search what is staged.

   A. Private words in files:
   ```powershell
   git grep -nIiF -f 'C:\Private\private-words.txt'
   ```
   B. Secrets, email addresses, share paths, private IP addresses and SSN-like numbers. Copy `search-patterns.txt` beside the word list first:
   ```powershell
   git grep -nIiE -f 'C:\Private\search-patterns.txt'
   ```
   C. The contents of every commit, not just today's files. Expect `Failed searches: 0`; the same match can show once per commit:
   ```powershell
   $failed = 0
   foreach ($commit in (git rev-list --all)) {
       git grep -nIiF -f 'C:\Private\private-words.txt' $commit
       if ($LASTEXITCODE -gt 1) { $failed++ }
       git grep -nIiE -f 'C:\Private\search-patterns.txt' $commit
       if ($LASTEXITCODE -gt 1) { $failed++ }
   }
   "Failed searches: $failed"
   ```
   D. File names, then author names and commit messages:
   ```powershell
   git ls-files
   git log --all --format='%an <%ae> %cn <%ce> %s %b'
   ```
4. **🚦 Read the exit code** in `$LASTEXITCODE` after A and B: 0 means matches were found, 1 means none, anything else means the search failed. Silence with another code is not a pass.
5. **👀 Check by eye** what a text search can't read: images, Office files, PDFs, and files saved as UTF-16.
6. **📋 Report** each match as file, line and kind, with the value masked. The user decides what stays.

## If something is found
- **A real secret:** 🛑 stop. Have it changed or revoked first. Deleting the line isn't enough once it has been committed or shared.
- **In old commits:** removing it from the files leaves it in the history. Publish a fresh copy with no history, or ask before rewriting any.
- **A false alarm:** say why it is safe. Don't loosen a pattern to make it go away.
