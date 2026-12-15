# Day 2 - Active Directory and DNS validation
# Run in an elevated PowerShell session on SRV-DC01.

Import-Module ServerManager
Import-Module ActiveDirectory

Get-WindowsFeature AD-Domain-Services, DNS, RSAT-AD-Tools
Get-Service DNS, NTDS, ADWS, Netlogon, KDC

Get-ADDomain
Get-ADForest
Get-ADDomainController

Resolve-DnsName securecorp.test
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.securecorp.test

dcdiag /v
dcdiag /test:dns /v
