# Read-only local Windows diagnostic helper. Draft; not executed or validated.
# Review output locally; it may contain identifying network details.
$ErrorActionPreference = 'Continue'
Write-Host '=== Operating system ==='
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, LastBootUpTime
Write-Host '=== Network adapters ==='
Get-NetAdapter | Select-Object Name, Status, LinkSpeed
Write-Host '=== IP configuration ==='
Get-NetIPConfiguration
Write-Host '=== DNS resolution ==='
Resolve-DnsName example.com -ErrorAction Continue
Write-Host '=== HTTPS connectivity ==='
Test-NetConnection example.com -Port 443
Write-Host '=== Disk capacity ==='
Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID, Size, FreeSpace
# No configuration changes are performed.
