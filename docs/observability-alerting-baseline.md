# Observability & Alerting Baseline

Recommended baseline alerts for Azure VMs, Storage, Networking, and Web Workloads:

| Signal | Threshold | Severity | Escalation Action |
|---|---|---|---|
| VM CPU Percentage | `> 85%` for 15 min | Sev 2 | Notify ops channel & inspect process load |
| VM Available Memory | `< 15%` for 10 min | Sev 2 | Check memory leak / rightsizing candidate |
| Disk Free Space | `< 20%` (Linux/Windows) | Sev 2 | Clear logs or expand managed disk |
| HTTP Endpoint Health | Status `>= 500` or timeout (3 checks) | Sev 1 | Page 24x7 support & initiate triage |
| Azure Budget Forecast | `>= 80%` / `>= 100%` monthly budget | Sev 3 / Sev 2 | Trigger FinOps review & orphaned resource scan |
| Key Vault Expiry | Secret/Cert expiring in `< 30 days` | Sev 2 | Schedule rotation runbook |
