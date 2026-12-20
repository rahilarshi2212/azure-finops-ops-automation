# Azure FinOps, Governance & Ops Automation

<div align="center">

![FinOps](https://img.shields.io/badge/Azure-FinOps%20%26%20Policy-10B981?style=for-the-badge&logo=microsoftazure&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-Runbooks-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-Linux%20Ops-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-A78BFA?style=for-the-badge&labelColor=0A1120)

</div>

Production-ready **Azure Policy guardrails**, **PowerShell FinOps automation runbooks**, **Linux health-check scripts**, and **observability baselines** for controlling cloud cost, enforcing tagging hygiene, and maintaining operational reliability.

---

## Governance & Automation Architecture

```mermaid
flowchart TD
    Policies["Azure Policy Definitions (Tags, Regions, Storage)"] --> Sub["Azure Subscription"]
    Runbooks["PowerShell FinOps Runbooks"] --> Orphan["Orphaned Disk / IP / NIC Scanner"]
    Runbooks --> Sched["Tag-Driven Non-Prod VM Scheduler"]
    Runbooks --> Tags["Resource Group Tag Compliance Audit"]
    Linux["Bash Health Check (Disk / Memory / Services)"] --> Hosts["Linux Hosts"]
    Orphan --> Sub
    Sched --> Sub
    Tags --> Sub
```

---

## Repository Structure

```text
azure-finops-ops-automation/
├── docs/
│   ├── governance-and-tagging-standard.md
│   └── observability-alerting-baseline.md
├── policies/
│   ├── allowed-azure-locations.json
│   ├── deny-public-storage-access.json
│   └── require-mandatory-tags.json
├── runbooks/
│   ├── Audit-ResourceTagCompliance.ps1
│   ├── Find-OrphanedAzureResources.ps1
│   ├── Start-Stop-NonProdVMs.ps1
│   └── health-check-linux-hosts.sh
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick-Start Commands

```powershell
# 1. Authenticate with Azure PowerShell
Connect-AzAccount

# 2. Scan for orphaned disks, unused public IPs, and unattached NICs
pwsh runbooks/Find-OrphanedAzureResources.ps1 -ExportCsvPath ./reports/orphaned.csv

# 3. Preview non-prod VM shutdown (safe dry-run)
pwsh runbooks/Start-Stop-NonProdVMs.ps1 -Action Stop -WhatIf

# 4. Audit Resource Groups for mandatory tags
pwsh runbooks/Audit-ResourceTagCompliance.ps1
```

```bash
# Run Linux host health check (80% disk threshold, 85% memory threshold)
bash runbooks/health-check-linux-hosts.sh 80 85
```

---

## Author

**Rahil Ansari** · Azure Cloud & DevOps Engineer  
[GitHub](https://github.com/rahilarshi2212) · [LinkedIn](https://www.linkedin.com/in/ansarirahil) · [rahilarshi@gmail.com](mailto:rahilarshi@gmail.com)
