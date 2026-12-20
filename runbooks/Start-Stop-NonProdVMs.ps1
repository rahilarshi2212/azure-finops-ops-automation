<#
.SYNOPSIS
    Tag-driven Start/Stop automation for non-production Azure VMs to optimize compute spend.
.PARAMETER Action
    Desired action: Start or Stop.
.PARAMETER TargetTagName
    Tag name used to opt VMs into scheduling (default: AutoSchedule).
.PARAMETER TargetTagValue
    Tag value required to match (default: enabled).
.PARAMETER WhatIf
    Preview matching VMs without modifying power state.
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("Start", "Stop")]
    [string]$Action,

    [string]$TargetTagName = "AutoSchedule",
    [string]$TargetTagValue = "enabled",
    [switch]$WhatIf
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$vms = Get-AzVM -Status | Where-Object {
    $_.Tags -and
    $_.Tags.ContainsKey($TargetTagName) -and
    $_.Tags[$TargetTagName] -eq $TargetTagValue -and
    $_.Tags["Environment"] -ne "prod"
}

if (-not $vms) {
    Write-Host "No non-prod VMs matched tag $TargetTagName=$TargetTagValue." -ForegroundColor Yellow
    return
}

foreach ($vm in $vms) {
    if ($WhatIf) {
        Write-Host "[WHATIF] Would $Action VM: $($vm.Name) ($($vm.ResourceGroupName))" -ForegroundColor Cyan
        continue
    }

    if ($Action -eq "Stop") {
        Write-Host "Deallocating VM: $($vm.Name)..." -ForegroundColor Yellow
        Stop-AzVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name -Force -NoWait | Out-Null
    }
    else {
        Write-Host "Starting VM: $($vm.Name)..." -ForegroundColor Green
        Start-AzVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name -NoWait | Out-Null
    }
}
