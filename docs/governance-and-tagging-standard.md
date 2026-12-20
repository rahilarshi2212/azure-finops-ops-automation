# Azure Governance & Tagging Standard

## Mandatory Tags

Every Azure Resource Group and billable resource must carry these four tags:

| Tag Key | Example Values | Purpose |
|---|---|---|
| `Environment` | `dev`, `uat`, `prod` | Lifecycle isolation, scheduling, and change rigor |
| `Owner` | `platform-team` | Accountability and incident routing |
| `Project` | `landing-zone`, `streamflix` | Workload grouping and reporting |
| `CostCenter` | `CC-1001`, `CC-2001` | Chargeback / showback financial tracking |

## Optional Operational Tags

| Tag Key | Example Values | Purpose |
|---|---|---|
| `AutoSchedule` | `enabled`, `disabled` | Opts non-prod VMs into automated start/stop |
| `ManagedBy` | `Terraform`, `Manual` | Tracks IaC ownership and drift policy |
| `DataClassification` | `Internal`, `Confidential` | Security & compliance baseline |

## Policy Enforcement Strategy

1. Deploy `policies/require-mandatory-tags.json` in **Audit** mode first to measure baseline compliance.
2. Remediate existing Resource Groups using `runbooks/Audit-ResourceTagCompliance.ps1`.
3. Switch policy assignment to **Deny** once baseline reaches target compliance.
