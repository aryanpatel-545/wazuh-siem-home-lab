# Screenshot evidence index

All 48 images are user-captured evidence from Dec 21–23, 2026. User-supplied redactions and crops are preserved; only paths/filenames were standardized. The screenshot folder does not contain live credentials, agent keys, full configurations, or raw Windows event exports. Snapshot dialogs/title bars document checkpoint creation, not restoration testing.

Agent 001 was the initial WindowsHost enrollment; agent 002 was the later active Windows endpoint. The personal device name and LAN addresses are masked.

| Phase | Evidence file |
|---|---|
| 1 | [01-vm-configuration.png](phase-1-vm-setup/01-vm-configuration.png) |
| 1 | [02-ubuntu-version.png](phase-1-vm-setup/02-ubuntu-version.png) |
| 1 | [03-system-resources.png](phase-1-vm-setup/03-system-resources.png) |
| 1 | [04-ubuntu-network.png](phase-1-vm-setup/04-ubuntu-network.png) |
| 1 | [05-host-connectivity.png](phase-1-vm-setup/05-host-connectivity.png) |
| 2 | [06-wazuh-installation.png](phase-2-wazuh-deployment/06-wazuh-installation.png) |
| 2 | [07-installation-success.png](phase-2-wazuh-deployment/07-installation-success.png) |
| 2 | [08-wazuh-service-verification.png](phase-2-wazuh-deployment/08-wazuh-service-verification.png) |
| 2 | [08a-wazuh-dashboard-port-verification.png](phase-2-wazuh-deployment/08a-wazuh-dashboard-port-verification.png) |
| 2 | [09-wazuh-dashboard-login.png](phase-2-wazuh-deployment/09-wazuh-dashboard-login.png) |
| 2 | [10-wazuh-initial-dashboard.png](phase-2-wazuh-deployment/10-wazuh-initial-dashboard.png) |
| 2 | [10a-wazuh-admin-password-rotation.png](phase-2-wazuh-deployment/10a-wazuh-admin-password-rotation.png) |
| 2 | [10b-phase2-snapshot-creation.png](phase-2-wazuh-deployment/10b-phase2-snapshot-creation.png) |
| 3 | [11-agent-network-connectivity.png](phase-3-endpoint-monitoring/11-agent-network-connectivity.png) |
| 3 | [12-windows-agent-installation.png](phase-3-endpoint-monitoring/12-windows-agent-installation.png) |
| 3 | [13-windows-agent-configuration.png](phase-3-endpoint-monitoring/13-windows-agent-configuration.png) |
| 3 | [13a-windows-agent-service-verification.png](phase-3-endpoint-monitoring/13a-windows-agent-service-verification.png) |
| 3 | [14-wazuh-active-endpoint.png](phase-3-endpoint-monitoring/14-wazuh-active-endpoint.png) |
| 4 | [15-fim-test-directory.png](phase-4-file-integrity-monitoring/15-fim-test-directory.png) |
| 4 | [16-fim-configuration-backup.png](phase-4-file-integrity-monitoring/16-fim-configuration-backup.png) |
| 4 | [17-fim-realtime-configuration.png](phase-4-file-integrity-monitoring/17-fim-realtime-configuration.png) |
| 4 | [18-fim-monitoring-verification.png](phase-4-file-integrity-monitoring/18-fim-monitoring-verification.png) |
| 4 | [19-fim-test-file-creation.png](phase-4-file-integrity-monitoring/19-fim-test-file-creation.png) |
| 4 | [20-fim-file-creation-alert.png](phase-4-file-integrity-monitoring/20-fim-file-creation-alert.png) |
| 4 | [21-windows-file-modification.png](phase-4-file-integrity-monitoring/21-windows-file-modification.png) |
| 4 | [22-fim-file-modification-alert.png](phase-4-file-integrity-monitoring/22-fim-file-modification-alert.png) |
| 4 | [23-windows-file-deletion.png](phase-4-file-integrity-monitoring/23-windows-file-deletion.png) |
| 4 | [24-fim-file-deletion-alert.png](phase-4-file-integrity-monitoring/24-fim-file-deletion-alert.png) |
| 4 | [24a-fim-file-deletion-alert-details.png](phase-4-file-integrity-monitoring/24a-fim-file-deletion-alert-details.png) |
| 4 | [25-fim-complete-event-timeline.png](phase-4-file-integrity-monitoring/25-fim-complete-event-timeline.png) |
| 4 | [26-fim-cryptographic-hash-analysis.png](phase-4-file-integrity-monitoring/26-fim-cryptographic-hash-analysis.png) |
| 4 | [27a-phase4-server-health.png](phase-4-file-integrity-monitoring/27a-phase4-server-health.png) |
| 4 | [27b-phase4-windows-agent-health.png](phase-4-file-integrity-monitoring/27b-phase4-windows-agent-health.png) |
| 4 | [28-phase4-snapshot-completed.png](phase-4-file-integrity-monitoring/28-phase4-snapshot-completed.png) |
| 4 | [28b-phase4-snapshot-description.png](phase-4-file-integrity-monitoring/28b-phase4-snapshot-description.png) |
| 5 | [29a-phase5-ubuntu-initial-health.png](phase-5-authentication-monitoring/29a-phase5-ubuntu-initial-health.png) |
| 5 | [29b-phase5-windows-initial-health.png](phase-5-authentication-monitoring/29b-phase5-windows-initial-health.png) |
| 5 | [30-windows-event-log-collection.png](phase-5-authentication-monitoring/30-windows-event-log-collection.png) |
| 5 | [31-windows-authentication-audit-policies.png](phase-5-authentication-monitoring/31-windows-authentication-audit-policies.png) |
| 5 | [32-Windows-Failed-Authentication-Verification.png](phase-5-authentication-monitoring/32-Windows-Failed-Authentication-Verification.png) |
| 5 | [33-Wazuh-Failed-Authentication-Detection.png](phase-5-authentication-monitoring/33-Wazuh-Failed-Authentication-Detection.png) |
| 5 | [34A-Wazuh-Authentication-Alert-Details.png](phase-5-authentication-monitoring/34A-Wazuh-Authentication-Alert-Details.png) |
| 5 | [34B-Wazuh-Authentication-Alert-Classification.png](phase-5-authentication-monitoring/34B-Wazuh-Authentication-Alert-Classification.png) |
| 5 | [35-Temporary-Authentication-Test-Account-Cleanup.png](phase-5-authentication-monitoring/35-Temporary-Authentication-Test-Account-Cleanup.png) |
| 5 | [36-Phase5-Ubuntu-Final-Health-Verification.png](phase-5-authentication-monitoring/36-Phase5-Ubuntu-Final-Health-Verification.png) |
| 5 | [37-Phase5-Windows-Final-Health-Verification.png](phase-5-authentication-monitoring/37-Phase5-Windows-Final-Health-Verification.png) |
| 5 | [38A-Phase5-VirtualBox-Snapshot-Creation.png](phase-5-authentication-monitoring/38A-Phase5-VirtualBox-Snapshot-Creation.png) |
| 5 | [38B-Phase5-VirtualBox-Snapshot-Completed.png](phase-5-authentication-monitoring/38B-Phase5-VirtualBox-Snapshot-Completed.png) |
