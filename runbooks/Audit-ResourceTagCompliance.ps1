<#
.SYNOPSIS
    Audits Azure Resource Groups for mandatory FinOps governance tags.
.PARAMETER RequiredTags
    List of required tag keys.
#>
param(
    [string[]]$RequiredTags = @("Environment", "Owner", "Project", "CostCenter")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$nonCompliant = @()

Get-AzResourceGroup | ForEach-Object {
    $rg = $_
    $missing = @()
    foreach ($tag in $RequiredTags) {
        if (-not $rg.Tags -or -not $rg.Tags.ContainsKey($tag) -or [string]::IsNullOrWhiteSpace($rg.Tags[$tag])) {
            $missing += $tag
        }
    }
    if ($missing.Count -gt 0) {
        $nonCompliant += [PSCustomObject]@{
            ResourceGroup = $rg.ResourceGroupName
            Location      = $rg.Location
            MissingTags   = ($missing -join ", ")
        }
    }
}

if ($nonCompliant.Count -eq 0) {
    Write-Host "All Resource Groups are tag-compliant." -ForegroundColor Green
}
else {
    Write-Host "Found $($nonCompliant.Count) non-compliant Resource Group(s):" -ForegroundColor Yellow
    $nonCompliant | Format-Table -AutoSize
}
