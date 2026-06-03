<#  04-create-shares-permissions.ps1 — create shares & apply group NTFS permissions  #>
$shares = @{ "Clinical" = "D:\Shares\Clinical"; "Admin" = "D:\Shares\Admin" }
foreach ($name in $shares.Keys) {
    $path = $shares[$name]
    New-Item -ItemType Directory -Path $path -Force | Out-Null
    New-SmbShare -Name $name -Path $path -FullAccess "Administrators" -ErrorAction SilentlyContinue | Out-Null
    Write-Host "Created share \\$env:COMPUTERNAME\$name -> $path"
}
# Apply NTFS permissions from the permission matrix
$csv = Join-Path $PSScriptRoot "..\data\shared-drive-permissions.csv"
Import-Csv $csv | ForEach-Object {
    $local = ($_.{Share Path} -replace '\\\\svhns\\','D:\Shares\') -replace '\\','\'
    $rights = switch ($_.Permission) {
        "Modify" {"Modify"}; "Read & Execute" {"ReadAndExecute"}; "Full Control" {"FullControl"}; default {$null}
    }
    if ($rights -and (Test-Path $local)) {
        $acl = Get-Acl $local
        $rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
            $_.{Security Group}, $rights, "ContainerInherit,ObjectInherit","None","Allow")
        $acl.AddAccessRule($rule); Set-Acl $local $acl
        Write-Host "Applied $($_.Permission) for $($_.{Security Group}) on $local"
    }
}
Write-Host "Shares and permissions applied." -ForegroundColor Green
