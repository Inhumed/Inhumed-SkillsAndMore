# C:\Install folder layout

Read when packaging a script or installer for BMC, or when choosing where a deployed file goes. These six package categories are the confirmed list; ⚠ marks a description not yet confirmed.

| Folder | Holds |
|---|---|
| `C:\Install\Applications\<FolderName>\` | Installers for user-facing applications |
| `C:\Install\Dependencies\<FolderName>\` | Runtimes and prerequisites other packages need |
| `C:\Install\Tools\<FolderName>\` | Admin and support tools, including the shared logging module |
| `C:\Install\Configurations\<FolderName>\` | ⚠ Settings or configuration changes to software already installed |
| `C:\Install\Fixes\<FolderName>\` | Remediation scripts and fixes for known problems |
| `C:\Install\Provisioning\<FolderName>\` | ⚠ Setup steps for new or rebuilt machines |
| `C:\Install\Logs\<FolderName>\` | Logs for every package above, one folder per package |

## Rules
- `<FolderName>` is the same everywhere for one package, so its log folder matches its deploy folder. Use PascalCase with no spaces, like `NotepadPP`.
- Logs stay flat under `Logs\`, not split by category.
- Add a new category only when three real packages need it. Never add `Temp` or `Misc`.
- ⚠ BMC usually runs packages as SYSTEM. Only administrators and SYSTEM should be able to write to these folders, or anyone could swap a file that later runs as SYSTEM.
