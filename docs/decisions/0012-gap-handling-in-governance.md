# 0012. Handle gaps in governance, with one open items log per project

- **Date:** 2026-12-25
- **Status:** Accepted
- **Replaces:** none

## Context
The repo owner wanted an assistant that meets a gap mid-task, such as a term with two meanings, to ask when it isn't sure enough, and to write problems down. `requirements-clarification` only covers the start of a task, and open questions stayed in the chat.

## Decision
`governance` says when to ask and when to carry on, using a test: would the answer change the result, and is a wrong guess easy to see and undo? What stays open goes in the project's `docs/open-items.md`, with its format in `project-docs/open-items.md`.

## Alternatives considered
- **A confidence threshold, such as 70 percent:** a model's own estimate of its certainty isn't reliable, so the number would look exact without being so.
- **A separate skill:** it might not be loaded at the moment a gap appears.
- **Only the technical debt register:** it is filled by a sweep someone asks for, not during other work.
- **Do nothing:** the assistant already asks fairly well, but nothing it finds outlasts the chat.

## Consequences
- `governance` is about 140 words longer in every chat.
- The log can fill up. It takes only what is still open, and an assistant asks before starting one.
- An existing log is updated without asking, even when the user only asked a question.
