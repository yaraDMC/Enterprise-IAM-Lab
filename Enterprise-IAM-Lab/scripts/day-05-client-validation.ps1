# Day 5 - Run on the Windows client (WIN10-CLIENT01).
# These commands validate client identity, addressing, DNS, and SMB reachability.

hostname
ipconfig /all
whoami
whoami /user

Test-Connection -ComputerName 192.168.56.10 -Count 4
Resolve-DnsName securecorp.test
Resolve-DnsName SRV-DC01

# Check whether the SMB share path can be reached.
Test-Path "\\SRV-DC01\SecureCorpData"

# Open the share interactively to perform account-specific access tests:
# explorer.exe "\\SRV-DC01\SecureCorpData"
