# Exit codes for BMC packages

Read when packaging for BMC, writing a package README, or reading a package's result.

⚠ Copied from a summary of the deployment wrapper reference, not yet checked against the source. If the two differ, the wrapper reference wins; fix this file.

## Deployment wrapper codes
"Both" means the Standard (PSADT) and No PSADT wrappers.

| Code | Meaning | Wrapper |
|---|---|---|
| 70001 | Runtime settings invalid: the wrapper's runtime settings file missing, unreadable or incompatible | Both |
| 70003 | Invalid parameter, such as an unsupported value or a timeout out of range | Both |
| 70004 | PSADT launcher `Invoke-AppDeployToolkit.exe` not found | Standard only |
| 70005 | Not elevated (No PSADT: real runs only) | Both |
| 70006 | 64-bit relaunch failed, or its exit code was unreadable | Both |
| 70007 | Another run is in progress; the package run lock is held | Both |
| 70008 | Action script missing for the requested deployment type | No PSADT only |
| 70010 | Package file missing or hash mismatch, including a required module | Both |
| 70014 | Deployment type (Install, Uninstall, Repair) not allowed by the package | Both |
| 70020 | Firewall rule step failed, but the main action returned or mapped to 0 | Both |
| 70021 | Deployment hook failed or timed out, but the main action returned or mapped to 0 | Both |
| 70022 | No active user session for the wrapper's run-as-user option | Both |
| 70023 | Installer or action script exceeded the wrapper's timeout | Both |
| 70024 | Dry run completed. Nothing was deployed; not a success | Both |
| 70099 | Unexpected wrapper error; read the wrapper log | Both |

Unlisted numbers from 70000 to 70099 are reserved, with no current meaning. Never reuse one without updating the wrapper reference first.

## Passed through
| Code | Meaning |
|---|---|
| 0 | Success. No PSADT also maps codes on the package's success list to 0 |
| 1618 | Another Windows Installer operation is running; retry |
| 1641 | Success, restart already started |
| 1707 | Windows Installer success |
| 3010 | Success, restart needed |
| 60000–68999 | PSADT codes, passed through unchanged by the Standard wrapper |

## Reading a result
- ⚠ A 0 does not prove an app was removed. Confirm with the package's detection method.
- 70020 and 70021 mean the main action worked but another step failed. If both fail, 70020 wins, and a restart code can win over both, so check the wrapper log in `C:\Install\Logs\<FolderName>\`.
- Legacy packages that don't use the wrapper return only the pass-through codes.
