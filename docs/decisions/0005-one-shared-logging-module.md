# 0005. One shared logging module per language

- **Date:** 2026-12-20 (recorded 2026-12-20)
- **Status:** Accepted
- **Replaces:** none

## Context
Every install, uninstall and repair script writes a log, so log code had far more than three copies. `coding-principles` rule 6 asks for a decision record when code moves into a shared module.

## Decision
Use one shared logging module per language, imported by every script, never a copied function. The repo owner already has a module; it will be reviewed and added to this library. Until then `logging-standards` marks it ⚠ pending and tells the model not to invent its name or functions.

## Alternatives considered
- **A copied log function in each script:** quick, but fixes would have to be made in every copy.
- **Build a new module here:** duplicates work already done.
- **Do nothing:** every script logs differently, and support can't read them the same way.

## Consequences
- Log format, retention and masking are fixed in one place.
- Scripts depend on the module being present; a missing module exits with 2, or 70010 under the wrapper.
- ⚠ How the module is deployed (for example as its own Tools package) is not decided yet.
