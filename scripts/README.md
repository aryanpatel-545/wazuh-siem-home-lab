# Representative validation scripts

These scripts consolidate commands used during the lab into reusable examples. They were not executed as a package against the original machines. Run only on an authorized lab endpoint after reviewing the code.

| Script | Purpose |
|---|---|
| [01-ubuntu-health.sh](01-ubuntu-health.sh) | OS, resources, four server services, failed units, ports and agent status |
| [02-windows-health.ps1](02-windows-health.ps1) | Endpoint service, network connectivity, test directory, backup and audit policy |
| [03-fim-controlled-test.ps1](03-fim-controlled-test.ps1) | Three separate create/modify/delete operations on the dedicated synthetic test file |
| [04-authentication-evidence.ps1](04-authentication-evidence.ps1) | Read-only review of event 4625 records for the temporary lab account |

Examples:

```bash
bash scripts/01-ubuntu-health.sh
```

```powershell
.\scripts\02-windows-health.ps1 -ManagerAddress '<LAB_MANAGER_IP>'
.\scripts\03-fim-controlled-test.ps1 -Action Create
# Wait for rule 554 in the dashboard before proceeding.
.\scripts\03-fim-controlled-test.ps1 -Action Modify
# Wait for rule 550.
.\scripts\03-fim-controlled-test.ps1 -Action Delete
# Wait for rule 553.
.\scripts\04-authentication-evidence.ps1 -StartTime (Get-Date).AddDays(-1)
```

Replace the placeholder with the lab manager's local address; never publish it or the resulting unsanitized output.

The original authentication test used Windows LogonUser on a dedicated temporary standard local account with a deliberate incorrect password. The included authentication script is read-only and focuses on validating the resulting Security events; no real passwords, password lists, remote login tooling or raw event records are distributed.
