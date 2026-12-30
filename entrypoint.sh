#!/bin/bash
set -e

SSH_PORT="${SSH_PORT:-8443}"
AGENT_PASS="${AGENT_PASS:-changeme}"

# Set password dari env
echo "agent:${AGENT_PASS}" | chpasswd

# Dropbear di port non-standard
mkdir -p /var/run/dropbear
dropbear -F -E -p "${SSH_PORT}" -P /var/run/dropbear.pid &

# Bersihkan cache
rm -rf /tmp/* /var/cache/* /home/agent/.cache/* 2>/dev/null || true

# Jangan exit
exec tail -f /dev/null
