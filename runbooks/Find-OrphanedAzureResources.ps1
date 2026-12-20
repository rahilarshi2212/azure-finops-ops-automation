<#
.SYNOPSIS
    Identifies orphaned Azure resources driving unnecessary cloud spend:
    - Unattached Managed Disks
    - Unassociated Public IP Addresses
    - Unattached Network Interfaces (NICs)
.PARAMETER SubscriptionId
    Optional Azure Subscription ID to target.
.PARAMETER ExportCsvPath
    Optional CSV path to export findings.
#>
param(
    [string]$SubscriptionId,
    [string]$ExportCsvPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if ($SubscriptionId) {
    Set-AzContext -SubscriptionId $SubscriptionId | Out-Null
}

$findings = @()

Write-Host "Scanning for unattached Managed Disks..." -ForegroundColor Cyan
Get-AzDisk | Where-Object { $_.DiskState -eq "Unattached" } | ForEach-Object {
    $findings += [PSCustomObject]@{
        Type          = "UnattachedDisk"
        Name          = $_.Name
        ResourceGroup = $_.ResourceGroupName
        Location      = $_.Location
        Detail        = "$($_.DiskSizeGB) GB ($($_.Sku.Name))"
    }
}

Write-Host "Scanning for unused Public IP Addresses..." -ForegroundColor Cyan
Get-AzPublicIpAddress | Where-Object { $null -eq $_.IpConfiguration } | ForEach-Object {
    $findings += [PSCustomObject]@{
        Type          = "UnusedPublicIP"
        Name          = $_.Name
        ResourceGroup = $_.ResourceGroupName
        Location      = $_.Location
        Detail        = $_.Sku.Name
    }
}

Write-Host "Scanning for unattached NICs..." -ForegroundColor Cyan
Get-AzNetworkInterface | Where-Object { $null -eq $_.VirtualMachine } | ForEach-Object {
    $findings += [PSCustomObject]@{
        Type          = "UnattachedNIC"
        Name          = $_.Name
        ResourceGroup = $_.ResourceGroupName
        Location      = $_.Location
        Detail        = "No VM attached"
    }
}

if ($findings.Count -eq 0) {
    Write-Host "No orphaned resources detected." -ForegroundColor Green
}
else {
    Write-Host "Found $($findings.Count) orphaned resource(s):" -ForegroundColor Yellow
    $findings | Format-Table -AutoSize
    if ($ExportCsvPath) {
        $findings | Export-Csv -Path $ExportCsvPath -NoTypeInformation
        Write-Host "Exported findings to $ExportCsvPath" -ForegroundColor Green
    }
}
