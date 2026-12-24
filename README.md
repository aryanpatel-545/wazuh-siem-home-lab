# Wazuh SIEM Home Lab

**Aryan Patel | Cybersecurity portfolio | December 2026**

A hands-on security monitoring lab built with Wazuh on an Ubuntu virtual machine and a Windows 11 Pro endpoint. The project validates end-to-end log collection, real-time file integrity monitoring (FIM), authentication failure detection, and evidence-based alert triage in an authorized personal lab.

[Technical report (PDF)](docs/Wazuh-SIEM-Technical-Report.pdf) · [Evidence index](screenshots/README.md) · [Reproduction notes](docs/reproduction.md) · [Alert triage summary](docs/registry-triage-summary.csv)

## Results at a glance

| Validation | Observed result |
| :--- | :--- |
| Wazuh service health | **4/4** central services active: manager, indexer, dashboard and Filebeat |
| Windows endpoint | Agent 002 active; TCP 1514 and 1515 checks succeeded |
| File integrity monitoring | **3/3** controlled file operations detected |
| Authentication monitoring | **3/3** controlled failed logons detected |
| Additional alert triage | **61** registry deletion alerts reviewed, grouped into **24** per-user Windows service instances; likely benign session cleanup |
| Higher-priority triage | **0** rule-level 10+ alerts in the reviewed 24-hour window, according to the dashboard query |

The six controlled detections were verified in the lab; these are not a statistical measure of overall detection accuracy. The registry assessment is a likely explanation, not proof of a compromise-free host.

## Lab architecture

![Architecture showing the Windows host and agent, VirtualBox Ubuntu VM, Wazuh components, and TCP connections](docs/lab-architecture.png)

| Component | Lab details |
| :--- | :--- |
| Host / monitored endpoint | Windows 11 Pro, Wazuh agent v4.14.12 |
| Hypervisor | Oracle VirtualBox 7.2.20 |
| Server | Ubuntu 24.04.5 LTS (Noble Numbat), Wazuh v4.14.12 |
| VM allocation | 4 vCPUs, 12 GiB assigned RAM (11 GiB reported usable), 120 GB virtual disk |
| Networking | Bridged adapter; dashboard HTTPS TCP 443; agent data TCP 1514; enrollment TCP 1515 |
| Monitoring scope | Windows Application, Security and System event channels; default file/registry monitoring; custom real-time test directory |

Addresses and personal device identifiers have been anonymized. The lab is a single-host learning environment, not a production deployment.

## Project phases

| Phase | Work completed | Evidence |
| :--- | :--- | :--- |
| 1 | Installed Ubuntu LTS, recovered graphical login, configured Guest Additions and verified resources/network | [VM configuration](screenshots/phase-1-vm-setup/01-vm-configuration.png) |
| 2 | Deployed all-in-one Wazuh, verified central services and dashboard | [Installation completed](screenshots/phase-2-wazuh-deployment/07-installation-success.png) · [Service status](screenshots/phase-2-wazuh-deployment/08-wazuh-service-verification.png) |
| 3 | Verified connectivity, installed matching Windows agent and confirmed enrollment | [Connectivity](screenshots/phase-3-endpoint-monitoring/11-agent-network-connectivity.png) · [Initial active agent](screenshots/phase-3-endpoint-monitoring/14-wazuh-active-endpoint.png) |
| 4 | Backed up configuration, added real-time FIM path, tested create/modify/delete and reviewed hashes | [Configuration](screenshots/phase-4-file-integrity-monitoring/17-fim-realtime-configuration.png) · [Event timeline](screenshots/phase-4-file-integrity-monitoring/25-fim-complete-event-timeline.png) |
| 5 | Verified auditing, generated controlled failed logons, investigated alerts and removed temporary account | [Event log evidence](screenshots/phase-5-authentication-monitoring/32-Windows-Failed-Authentication-Verification.png) · [Wazuh detections](screenshots/phase-5-authentication-monitoring/33-Wazuh-Failed-Authentication-Detection.png) |
| 6 | Rechecked lab health and historical detections, triaged new registry alerts, sanitized and organized project documentation | [Technical report](docs/Wazuh-SIEM-Technical-Report.pdf) |

## Detection case 1 — File integrity monitoring

Configured a dedicated folder, `C:\Wazuh-FIM-Test`, with real-time monitoring. Tested a synthetic file, `test-file.txt`, using isolated create, modify and delete operations.

| Operation | Wazuh rule | Level | Observed |
| :--- | ---: | ---: | :--- |
| File created | 554 | 5 | Detected |
| File modified | 550 | 7 | Detected |
| File deleted | 553 | 7 | Detected |

![Wazuh FIM timeline showing the three controlled file events](screenshots/phase-4-file-integrity-monitoring/25-fim-complete-event-timeline.png)

The modification alert included before/after file size and MD5, SHA-1 and SHA-256 values. The hash comparison demonstrates change detection, not malware identification.

[View hash analysis](screenshots/phase-4-file-integrity-monitoring/26-fim-cryptographic-hash-analysis.png) · [FIM configuration excerpt](configurations/fim-excerpt.xml)

## Detection case 2 — Windows authentication monitoring

Verified Windows Security log collection and successful/failed logon auditing. Created a temporary standard local account, `WazuhLabTest`, and produced three controlled incorrect-password attempts with the Windows LogonUser API.

- Windows Security event ID: **4625** (failed logon).
- Windows error: **1326** (logon failure).
- Wazuh rule: **60122**, level **5**.
- Result: Three local failed logon events and three matching Wazuh alerts.
- Cleanup: Removed the temporary account and verified it no longer existed.

![Three matching Wazuh authentication failure alerts for the temporary lab account](screenshots/phase-5-authentication-monitoring/33-Wazuh-Failed-Authentication-Detection.png)

The Wazuh rule also carried MITRE ATT&CK T1531 metadata. This was a controlled detection test, **not** a confirmed brute-force attack or account access removal incident.

[Alert details](screenshots/phase-5-authentication-monitoring/34A-Wazuh-Authentication-Alert-Details.png) · [Rule classification](screenshots/phase-5-authentication-monitoring/34B-Wazuh-Authentication-Alert-Classification.png) · [Cleanup evidence](screenshots/phase-5-authentication-monitoring/35-Temporary-Authentication-Test-Account-Cleanup.png)

## Case study — Triage routine Windows registry activity

On December 24, 2026, a scheduled FIM scan reported 61 registry key deletion alerts under Windows Services (rule 597, level 5). The export revealed 24 per-user service instances with a common session suffix, reported in a roughly two-second window. A separate query for agent 002 and rule level 10 or higher returned no results over the preceding 24 hours.

I compared the observed service names and shared suffix with Microsoft's documentation on per-user service lifecycle. This pattern is consistent with Windows removing temporary service instances during session cleanup. I classified the batch as **likely benign**, preserved monitoring, and made no registry or Wazuh configuration changes. The scan timestamp establishes when the change was discovered, not the exact time it occurred.

[Sanitized aggregate CSV](docs/registry-triage-summary.csv) · [Microsoft per-user services documentation](https://learn.microsoft.com/en-us/windows/application-management/per-user-services-in-windows)

## Troubleshooting and lessons learned

- **VirtualBox integration:** Replaced an initial unsupported/unstable setup with Ubuntu 24.04 LTS, installed Guest Additions and restored working clipboard sharing. Drag-and-drop remained unreliable and was not required.
- **Server stability:** Investigated an earlier kernel stall and watchdog-related service failures; subsequent health checks showed the four Wazuh services active and no failed system units. The cause of the transient stall was not conclusively established.
- **Agent identity:** Initial enrollment 001 (`WindowsHost`) subsequently disconnected after the Windows endpoint enrolled as agent 002. Used manager-side agent status and endpoint logs to identify the active agent and preserve accurate evidence.
- **Authentication testing:** Initial interactive `runas` prompts did not generate failed logon events. A controlled local API test produced the intended telemetry.
- **Evidence and privacy:** Redacted passwords, authentication keys, personal device names, IP addresses and account-specific identifiers. Avoided including raw logs, full configurations, keys or snapshots. Redaction is not credential revocation.

## Repository contents

- [docs/Wazuh-SIEM-Technical-Report.pdf](docs/Wazuh-SIEM-Technical-Report.pdf) — full implementation, tests, results and limitations
- [docs/reproduction.md](docs/reproduction.md) — version-specific workflow and read-only dashboard queries
- [docs/lab-architecture.png](docs/lab-architecture.png) — architecture diagram
- [docs/registry-triage-summary.csv](docs/registry-triage-summary.csv) — aggregated, anonymized alert triage evidence
- [screenshots/](screenshots/README.md) — indexed evidence, organized into five phases
- [configurations/](configurations/README.md) — sanitized configuration excerpts
- [scripts/](scripts/README.md) — representative Bash and PowerShell validation commands

## Scope and responsible use

Testing was limited to a personally authorized home lab and synthetic file/account activity. No real attack was performed, no external target was tested, and no automatic blocking or incident remediation was claimed. The lab does not establish production readiness. Representative scripts are provided for reproduction on equivalents of the original systems; they have not been rerun as a package.

## References and credit

- Royden Rebello (The Social Dork), *WAZUH Home Lab - SIEM and File Integrity Monitoring*, supplied tutorial and [companion video](https://youtu.be/QT81wcuoRFY). This project independently implemented and extended the tutorial.
- [Wazuh — File integrity monitoring](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/)
- [Wazuh — Windows Registry monitoring](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/windows-registry-monitoring.html)
- [Microsoft — Event 4625](https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4625)
- [Microsoft — Per-user services](https://learn.microsoft.com/en-us/windows/application-management/per-user-services-in-windows)

> Documentation links may describe newer Wazuh versions. The actual commands, ports and observed results in this portfolio reflect the v4.14.12 lab.
