$backupPath = "$env:ProgramData\dns-backup.json"

$dns = Get-DnsClientServerAddress |
    Where-Object { $_.InterfaceAlias -ne "Loopback Pseudo-Interface 1" }

$dns | ConvertTo-Json | Out-File $backupPath -Encoding UTF8

$dns | ForEach-Object {
    Set-DnsClientServerAddress -InterfaceIndex $_.InterfaceIndex -ServerAddresses 127.0.0.1
}
