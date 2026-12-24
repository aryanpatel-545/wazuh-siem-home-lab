#!/usr/bin/env bash
# Read-only commands; run inside the Ubuntu Wazuh server.
set -uo pipefail
echo "=== OS ==="
cat /etc/os-release
echo "=== Resources ==="
free -h
nproc
df -h /
echo "=== Wazuh services ==="
systemctl is-active wazuh-manager wazuh-indexer wazuh-dashboard filebeat
echo "=== Failed units ==="
systemctl --failed --no-pager
echo "=== Listening ports ==="
sudo ss -lntp | grep -E ':(1514|1515|443)\b' || true
echo "=== Agent status ==="
sudo /var/ossec/bin/agent_control -l
