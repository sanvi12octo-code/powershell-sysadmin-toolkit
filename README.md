# PowerShell System Health & Network Audit Toolkit

A lightweight Windows PowerShell automation script designed for IT support and system administration tasks. It audits local hardware resources, active IPv4/DNS network configurations, ICMP connectivity, and TCP port status, exporting a timestamped diagnostic report.

## Features
- **System & Hardware Profiling:** Retrieves computer name, Windows OS version/architecture, CPU model, and available vs. total RAM using CIM/WMI cmdlets.
- **Network Configuration Audit:** Detects active non-loopback IPv4 adapters and configured DNS server addresses.
- **Connectivity & Port Validation:** Runs automated ICMP ping checks against external hosts (`8.8.8.8`, `google.com`, `github.com`) and verifies TCP port `443` reachability.
- **Automated Reporting:** Exports a structured, timestamped summary to `System_Health_Report.txt`.

## Prerequisites
- Windows 10 or Windows 11
- Windows PowerShell 5.1+ (or PowerShell 7+)

## How to Run
1. Clone or download this repository and open a PowerShell terminal inside the project folder.
2. Execute the script using the bypass flag (so you do not need to permanently alter system execution policies):
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\sys_health_audit.ps1
