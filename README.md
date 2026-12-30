# Telemetry Agent

Lightweight container for running background agent tasks.

## Env

- `AGENT_PASS` — password untuk user `agent` (wajib)
- `SSH_PORT` — port listener (default 8443)

## Deploy

Push ke GitHub, connect ke Railway, set env `AGENT_PASS`, expose TCP proxy ke port `8443`.
