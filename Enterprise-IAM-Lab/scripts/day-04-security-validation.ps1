# Day 4 - Group Policy, domain account policy, and audit validation
# Run in an elevated PowerShell session on SRV-DC01.

Import-Module ActiveDirectory
Import-Module GroupPolicy

gpupdate /force
gpresult /h "$HOME\Desktop\GPO-Report.html"

Get-GPO -All | Select-Object DisplayName, GpoStatus

# This shows the effective default domain account policy.
Get-ADDefaultDomainPasswordPolicy | Format-List *

# Review advanced audit policy subcategories.
auditpol /get /category:*

# Review relevant recent Security events.
$EventIds = 4624, 4625, 4720, 4728, 4740
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = $EventIds
} -MaxEvents 30 |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List
