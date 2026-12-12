# Windows Security Report

A PowerShell script that checks basic security settings on a Windows PC
and saves the results to a dated report file.

## Why it matters
Attackers often disable security tools or add themselves to the
Administrators group. This script gives a quick overview of these
settings so problems are easy to spot.

## What it checks
- Firewall status for each network profile (Domain, Private, Public)
- Microsoft Defender antivirus and real-time protection
- Enabled local user accounts
- Members of the local Administrators group

## Requirements
- Windows 10 or 11
- PowerShell 5.1 (included with Windows)

## How to run
1. Download `SecurityReport.ps1`
2. Allow local scripts to run (one time only):
   `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`
3. Unblock the downloaded file (only for scripts you trust):
   `Unblock-File .\SecurityReport.ps1`
4. Open PowerShell in the script's folder and run:
   `.\SecurityReport.ps1`
5. The report is saved to your Desktop as `SecurityReport_YYYY-MM-DD.txt`