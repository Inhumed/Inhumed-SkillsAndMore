# Remotes: GitHub or a network share

Read when setting up a remote or merging to `main`. Same workflow either way: branches, small commits, merge only after tests pass.

## 📁 Create a share remote
`git init --bare "\\server\share\Project.git"` then `git remote add origin "//server/share/Project.git"`

## 🐙 GitHub practices
- All changes go through pull requests, never straight to `main`.
- Keep pull requests small and fill in the template: what changed, why, how it was tested.
- Recommend branch protection on `main` and secret scanning with push protection.

## 📁 Local or network share practices
- Same branch rules. Before merging to `main`, run the checklist in `pull_request_template.md` yourself in place of a review.
- ⚠ A share repo is safe for one person. Two people pushing at the same moment can corrupt it.
- ⚠ Git may refuse a share with "dubious ownership". Fix only with the user's OK: `git config --global --add safe.directory "//server/share/Project.git"`
