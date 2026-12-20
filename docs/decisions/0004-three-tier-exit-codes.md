# 0004. Three tiers of exit codes, defined once in logging-standards

- **Date:** 2026-12-20 (recorded 2026-12-20)
- **Status:** Accepted
- **Replaces:** none

## Context
BMC packages run through the deployment wrapper, which has its own 700xx codes. Legacy standalone installers return Windows Installer codes. Plain scripts needed a simple convention. Exit codes were also written in several skills with different wording.

## Decision
`skills/logging-standards/SKILL.md` rule 8 is the single home: Wrapper packages use the wrapper's codes (`exit-codes.md`), legacy standalone installers pass through 0, 1618, 1641, 1707 and 3010, and other scripts use 0 done, 1 finished with problems, 2 could not run. Other skills point to rule 8 instead of restating it.

## Alternatives considered
- **0/1/2 everywhere:** simple, but BMC and the wrapper already rely on other codes.
- **Each language skill defines its own codes:** this is how the copies drifted.
- **Do nothing:** scripts return 0 even after a failure, and support can't tell what happened.

## Consequences
- One place to change when the wrapper codes change.
- ⚠ `exit-codes.md` came from a summary of the wrapper reference and still needs checking against the source.
