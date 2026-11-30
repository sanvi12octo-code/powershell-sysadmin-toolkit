# System Health & Network Diagnostic Audit Script
$Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$ReportFile = "System_Health_Report.txt"

# 1. Gather System & Hardware Info
$OS = Get-CimInstance Win32_OperatingSystem
$CPU = Get-CimInstance Win32_Processor | Select-Object -First 1
$TotalRAM = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
$FreeRAM = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)

# 2. Gather Active Network Configuration
$NetAdapter = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike "*Loopback*" -and $_.IPAddress -notlike "169.254.*" } | Select-Object -First 1
$DNS = (Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object { $_.ServerAddresses.Count -gt 0 } | Select-Object -First 1).ServerAddresses -join ", "

# 3. Test Connectivity & Ports
$Targets = @("8.8.8.8", "google.com", "github.com")
$PingResults = foreach ($Target in $Targets) {
    $Status = if (Test-Connection -ComputerName $Target -Count 1 -Quiet) { "Reachable" } else { "Unreachable" }
    "$Target : $Status"
}

$WebPortTest = if ((Test-NetConnection -ComputerName "google.com" -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded) { "Open" } else { "Closed" }

# 4. Build & Export Report
$Report = @"
====================================================
   IT SYSTEM & NETWORK HEALTH AUDIT REPORT
   Generated: $Timestamp
====================================================

[SYSTEM & HARDWARE]
Computer Name : $env:COMPUTERNAME
OS Version    : $($OS.Caption) ($($OS.OSArchitecture))
Processor     : $($CPU.Name)
Memory (RAM)  : $FreeRAM GB Free / $TotalRAM GB Total

[NETWORK CONFIGURATION]
Adapter       : $($NetAdapter.InterfaceAlias)
Local IPv4    : $($NetAdapter.IPAddress)
DNS Servers   : $DNS

[CONNECTIVITY & PORT CHECKS]
$($PingResults -join "`n")
HTTPS Port 443 (google.com) : $WebPortTest
====================================================
"@

Write-Output $Report
$Report | Out-File -FilePath $ReportFile -Encoding UTF8
Write-Host "`nAudit complete! Report saved to $ReportFile" -ForegroundColor Green