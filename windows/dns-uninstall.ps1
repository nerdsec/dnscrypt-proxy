$backupPath = "$env:ProgramData\dns-backup.json"

if (Test-Path $backupPath) {
    $dns = Get-Content $backupPath | ConvertFrom-Json

    $dns | ForEach-Object {
        Set-DnsClientServerAddress -InterfaceIndex $_.InterfaceIndex -ServerAddresses $_.ServerAddresses
    }
}
