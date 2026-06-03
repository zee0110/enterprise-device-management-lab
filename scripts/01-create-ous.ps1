<#
  01-create-ous.ps1
  Creates the SVHNS-style OU structure in Active Directory.
  Run on the Domain Controller (VM1) in an elevated PowerShell prompt.
  Lab/simulation use only.
#>
Import-Module ActiveDirectory
$base = "DC=svhns,DC=health,DC=nsw"

# Top-level OUs
New-ADOrganizationalUnit -Name "SVHNS" -Path $base -ProtectedFromAccidentalDeletion $false -ErrorAction SilentlyContinue
$svhns = "OU=SVHNS,$base"
foreach ($ou in @("Groups","Devices","SVH-DARL","SHHS-DARL","SJH-AUB")) {
    New-ADOrganizationalUnit -Name $ou -Path $svhns -ProtectedFromAccidentalDeletion $false -ErrorAction SilentlyContinue
}

# Department OUs per site
$deptMap = @{
    "SVH-DARL"  = @("ED","ICU","CARD","ONC","PHAR","RAD","PADM","HIM")
    "SHHS-DARL" = @("PALL","REHAB")
    "SJH-AUB"   = @("AGED")
}
foreach ($site in $deptMap.Keys) {
    foreach ($dept in $deptMap[$site]) {
        New-ADOrganizationalUnit -Name $dept -Path "OU=$site,$svhns" -ProtectedFromAccidentalDeletion $false -ErrorAction SilentlyContinue
    }
}
Write-Host "OU structure created under $svhns" -ForegroundColor Green
