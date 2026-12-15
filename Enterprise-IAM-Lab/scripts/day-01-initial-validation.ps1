# Day 1 - Initial Windows Server baseline checks
# Run locally on the Windows Server VM.

hostname
Get-TimeZone
Get-ComputerInfo | Select-Object CsName, WindowsProductName, WindowsVersion, OsArchitecture
Get-NetIPConfiguration

# Internet connectivity was tested during the initial NAT stage.
# These commands are not expected to succeed on the isolated IAM-LAB network.
ping 8.8.8.8
nslookup microsoft.com
