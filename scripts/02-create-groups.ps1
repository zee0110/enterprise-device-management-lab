<#  02-create-groups.ps1 — create security groups from groups.csv  #>
Import-Module ActiveDirectory
$csv = Join-Path $PSScriptRoot "..\data\groups.csv"
$groupsOU = "OU=Groups,OU=SVHNS,DC=svhns,DC=health,DC=nsw"
Import-Csv $csv | ForEach-Object {
    $scope = if ($_.Scope -eq "DomainLocal") {"DomainLocal"} else {"Global"}
    New-ADGroup -Name $_.Group -GroupScope $scope -GroupCategory Security `
        -Path $groupsOU -Description $_.Description -ErrorAction SilentlyContinue
    Write-Host "Created group $($_.Group) [$scope]"
}
# AGDLP nesting: global role groups -> domain local resource groups
Add-ADGroupMember "DL-Clinical-Share-RW" "GG-Doctors","GG-Nurses" -ErrorAction SilentlyContinue
Add-ADGroupMember "DL-Clinical-Share-RO" "GG-AlliedHealths" -ErrorAction SilentlyContinue
Add-ADGroupMember "DL-Admin-Share-RW"    "GG-Admins" -ErrorAction SilentlyContinue
Write-Host "Groups created and nested (AGDLP)." -ForegroundColor Green
