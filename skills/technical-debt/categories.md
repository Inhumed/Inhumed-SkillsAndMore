# Debt categories

Read during a sweep. Each category lists what to look for and how to check it. The checks are examples: adapt field and project names to your own environment, and use only what's in scope.

## 📜 Scripts and automation
- Hard-coded paths, servers or accounts; no logging (`logging-standards`); no error handling or exit codes; copied blocks in 3+ scripts (`coding-principles`); not in source control; no README.
- Check: search script folders for drive letters, server names and `Write-Host`-only output; compare scripts with the same name in different folders.

## 📦 Packages and deployment
- Outdated app versions; no detection rule or uninstall step; manual install steps; packages with no README or deployment section (`project-docs`); installers outside the `C:\Install` layout (`logging-standards/folders.md`).
- Check: list package folders with their newest file date; look for an uninstall script and README in each.

## 💻 Endpoints and infrastructure
- End-of-life OS builds or apps still deployed; missed patches; unsupported hardware; local admin or firewall exceptions with no end date.
- Check: compare an inventory export against vendor end-of-support dates (cite the vendor page); count devices per build.

## 📚 Documentation and knowledge
- Missing runbooks; knowledge base articles past their review date or pointing to retired tools; diagrams that no longer match.
- Check: list articles by last-updated date; search for retired tool names.

## 🔁 Process and workflow
- Manual steps repeated every week; workarounds that became the process; hand-offs between queues; approval waits; unplanned work crowding out planned work.
- Check: in a JSM export, count tickets reopened or reassigned more than twice, and time spent waiting in each status.

## 👤 People dependencies
- Only one person can do a task; no backup or cross-training; no onboarding path for a role.
- Check: count resolved tickets per assignee for each request type; a type where one person resolves most of them is a dependency. Report the role and the count, never the name.

## 🎫 ITSM data and configuration (JSM)
- Incidents that recur with no linked problem record; duplicate or unused request types and categories; stale assets or CMDB items; custom workflows or fields that block upgrades; automation rules nobody owns.
- Check, with JSM exports (cite each JQL per `review-report/citations.md`):
  - Recurring incidents: `project = <KEY> AND issuetype = Incident AND created >= -90d`, exported with Summary and Linked issues. Group similar summaries; 5 or more with no linked problem is a finding.
  - Unused request types: `project = <KEY> AND created >= -180d`, counted by request type against the full list in project settings.
- Rovo can draft the JQL and point to patterns, but cite the export, not Rovo's summary.
