<#  03-bulk-create-users.ps1 — bulk-create AD users from users.csv  #>
Import-Module ActiveDirectory
$csv = Join-Path $PSScriptRoot "..\data\users.csv"
$default = ConvertTo-SecureString "Lab-Passw0rd!2026" -AsPlainText -Force  # lab only; force change at logon
Import-Csv $csv | ForEach-Object {
    $ou = $_.{OU (DN)}
    try {
        New-ADUser -SamAccountName $_.SamAccountName -Name $_.{Full Name} `
            -DisplayName $_.{Full Name} -UserPrincipalName $_.{UPN/Email} `
            -Path $ou -AccountPassword $default -ChangePasswordAtLogon $true `
            -Enabled $true -Department $_.Department -ErrorAction Stop
        Add-ADGroupMember -Identity $_.{Primary Group} -Members $_.SamAccountName -ErrorAction SilentlyContinue
        Write-Host "Created $($_.SamAccountName) in $ou"
    } catch { Write-Warning "Skipped $($_.SamAccountName): $_" }
}
Write-Host "Bulk user creation complete." -ForegroundColor Green
