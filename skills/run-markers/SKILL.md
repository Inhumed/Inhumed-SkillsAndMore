---
name: run-markers
description: Puts a colored label above every code window saying where it goes (normal, elevated or SYSTEM window, another app, a file) or that it must not be run. Use when a reply or a set of steps shows commands, scripts, queries, file contents or sample output. Not for the code's own style or for comments inside scripts.
---

# Run Markers

Every code window gets a one-line label directly above it, so the user knows where it goes before copying it.

## Markers

| Marker | Use for |
|---|---|
| 🟦 **NORMAL** | Run in a regular window |
| 🟪 **ELEVATED** | Run in a window opened with "Run as administrator" |
| 🟧 **SYSTEM** | Run in a window under the Windows SYSTEM account |
| 🟫 **PASTE IN APP** | Goes in another program: a JQL search, an Excel formula, a form field |
| 🟩 **SAVE AS FILE** | File contents to save, not paste into a window |
| ⚠️ **DON'T RUN** | An example, a preview, or the output to expect |

## Rules
1. **🏷 Label every window.** Format: `marker **WORDS** · shell or app · computer · effect`. Always write the words; never rely on the color or icon alone.
2. **🧭 Fill in the label.**
   - Shell or app: PowerShell 5.1, PowerShell 7, Command Prompt, Python, Jira. For a file, its full path.
   - Computer: your PC, test PC or a named server.
   - Effect: `read-only` or `makes changes`.
   - 🟫 and 🟩 drop the parts that don't apply. ⚠️ needs only what it is: `example` or `expected output`.
3. **➕ Add only when true:** `✏️ edit first` (name the values to fill in), `step 2 of 3, same window`, `restarts the PC`, `untested`.
4. **✂ One place per window.** Never mix normal and elevated commands, or a command and its output, in one window.
5. **🔐 Lowest rights that work.** Use 🟪 or 🟧 only when the command needs it. If you aren't sure, say so under the label.
6. **🛑 Can't be undone.** Describe it and ask first. Give the code only after the user says go, with `🛑 can't be undone` in the label. This covers windows in the reply: a saved script or README may hold the real command, if the reply shows only the preview and says so.
7. **💬 Prose isn't for running.** A command the user should run always gets its own window, never only a mention in a sentence.

## SYSTEM windows
The first time in a chat, say how to open one: from an elevated window, `PsExec.exe -s -i powershell.exe` (Microsoft Sysinternals, where company policy allows it). `whoami` should answer `nt authority\system`. SYSTEM doesn't see the user's mapped drives or their `HKCU` settings.

## Example
🛑 "Run this as admin:" above one window that holds a check, a restart and the expected output.

✅ Three windows, each with its own label:

🟦 **NORMAL** · PowerShell 5.1 · test PC · read-only · step 1 of 2
```powershell
Get-Service -Name Spooler
```

⚠️ **DON'T RUN** · expected output
```text
Running  Spooler  Print Spooler
```

🟪 **ELEVATED** · PowerShell 5.1 · test PC · makes changes · step 2 of 2
```powershell
Restart-Service -Name Spooler
```

## Guardrails
- In `governance`, ⚠ alone means unverified. Above a code window it means don't run, so always write **DON'T RUN**. For untested code that is meant to be run, write `untested` with no ⚠.
- No label for a rendered chart such as Mermaid, or for commands inside a README, which follow `project-docs`.
- Labels go above the window, never inside it, so they aren't copied with the code.
- A label never replaces approval. Asking first is still `governance` rule 2.
