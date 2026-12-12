$date = Get-Date -Format "yyyy-MM-dd"
$reportPath = "$HOME\Desktop\SecurityReport_$date.txt"

# Title: no -Append, so each run starts a fresh file
"Security Report - $date" | Out-File $reportPath

# Firewall section
"`n=== Firewall ===" | Out-File $reportPath -Append
Get-NetFirewallProfile | Select-Object Name, Enabled | Format-Table -AutoSize | Out-File $reportPath -Append

# Defender section
"=== Defender ===" | Out-File $reportPath -Append
Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled | Format-Table -AutoSize | Out-File $reportPath -Append

# Enabled users section
"=== Enabled users ===" | Out-File $reportPath -Append
Get-Localuser | Where-Object enabled -eq $true | Format-Table -AutoSize | Out-File $reportPath -Append

# Administrator section
"=== Administrators ===" | Out-File $reportPath -Append
Get-LocalGroupMember Administrators | Format-Table -AutoSize | Out-File $reportPath -Append

Write-Host "Report saved to $reportPath"