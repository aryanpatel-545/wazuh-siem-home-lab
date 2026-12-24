# Reproduction and verification notes

This document describes the December 2026 **Wazuh 4.14.12** lab. It is intended for a personally authorized, isolated learning environment. Installation packages, UI labels and ports may differ in newer versions. Consult version-matched vendor documentation before reproducing the deployment.

## 1. Virtual machine and deployment

- Configure Ubuntu 24.04 LTS in VirtualBox with 4 vCPUs, 12 GiB RAM, a 120 GB disk and bridged networking for host/guest communication. Keep the test environment restricted to authorized LAN access; do not forward Wazuh ports to the Internet.
- Verify OS, memory, CPU, disk and networking. Install Oracle Guest Additions if clipboard integration is needed.
- For the original 4.14-series installation, the all-in-one assistant was downloaded from Wazuh's official package channel and executed with the all-in-one option. Do not copy a password from output into screenshots; store credentials securely.
- Confirm the four services: `wazuh-manager`, `wazuh-indexer`, `wazuh-dashboard`, `filebeat`. Use [the server health script](../scripts/01-ubuntu-health.sh).
- Access the local dashboard over HTTPS (TCP 443); recognize that the lab's self-signed certificate is not a publicly trusted certificate. No production certificate deployment is claimed.

## 2. Windows endpoint

- Verify the manager's address locally, and test the two observed agent ports (TCP 1514 for event delivery, TCP 1515 for enrollment).
- Install a matching Wazuh Windows agent from the vendor. Verify its digital signature before installation. Configure the manager address and enroll the agent without storing or publishing the authentication key.
- Confirm the WazuhSvc Windows service is running and the manager lists the intended endpoint as active.
- An initial enrollment named WindowsHost (001) became disconnected; the later active agent was 002. Use the active ID to filter historical alerts. Do not restore an older snapshot or delete agents merely to make the screenshots look consistent.

## 3. File integrity monitoring

- Back up the local agent configuration, then create the dedicated `C:\Wazuh-FIM-Test` directory.
- Merge the monitored directory entry from [the FIM excerpt](../configurations/fim-excerpt.xml) into the existing syscheck block; keep defaults and restart WazuhSvc only after validating configuration.
- Verify the monitoring path and real-time startup in the Wazuh agent log.
- Run the three operations separately using [the FIM test script](../scripts/03-fim-controlled-test.ps1). Observe each corresponding alert before moving on; do not touch other files.
- In **File Integrity Monitoring > Events**, select the test time range and active agent. The recorded December 22 test used:
  ```text
  agent.id:"002" AND (rule.id:"554" OR rule.id:"550" OR rule.id:"553")
  ```
  Restrict results to the synthetic test file path if other alerts match. Inspect before/after hashes and file size on the modification event.

## 4. Authentication monitoring

- Verify the Application, Security and System event channels in ossec.conf. Verify the Windows Logon auditing subcategory reports Success and Failure.
- Create a temporary standard local lab account (not an administrator). The original account was WazuhLabTest. The original test collected three deliberately failed local logon attempts via the Windows LogonUser API after interactive runas failed to submit a password. No external hosts or real accounts were targeted.
- Check the Security log with [the authentication evidence script](../scripts/04-authentication-evidence.ps1), and compare timestamps to Wazuh Threat Hunting > Events.
- Filter historical detections with:
  ```text
  agent.id:"002" AND data.win.system.eventID:"4625" AND data.win.eventdata.targetUserName:"WazuhLabTest"
  ```
  Expected observed rule: 60122, level 5. Remove the temporary account after the controlled test; verify absence without printing personal account information. No successful-login test was validated end-to-end in this project.

## 5. Alert triage

The final Dec 24 check identified a batch of Level 5 rule 597 Windows Service registry key deletions. The exported 61 rows grouped into 24 per-user service instances with the same suffix, all under the Services registry path. Scheduled FIM sampling can report many changes together.

In Threat Hunting, filter the active agent and rule level 10 or above over the last 24 hours. In FIM, filter rule 597; examine the affected paths, scan mode and timestamps. Compare the names with trusted vendor documentation. Do not disable monitoring or modify the registry on the basis of an alert alone. The observed batch was assessed as likely benign, not conclusively proven benign. The raw export and session-specific identifier are not included; see [the aggregate summary](registry-triage-summary.csv).

## 6. Safe checkpoint and publication

- Verify the four server services and Windows endpoint again and preserve the observed results.
- VirtualBox snapshots are VM checkpoints; they do not restore host-side Windows agent settings or serve as independent backups. Preserve the local agent configuration backup privately.
- Replace or revoke any credentials/agent keys that were previously exposed, including inactive enrollment keys as appropriate; verify the active endpoint after changes. A crop/redaction cannot revoke credentials, and rotation of previously exposed material was not independently verified here.
- Keep the repository private pending final review. Upload only the sanitized materials in this repository; exclude install archives, keys, password output, raw logs, VM disks, full configurations and backups. The .gitignore is a safeguard, not a substitute for inspecting files.
