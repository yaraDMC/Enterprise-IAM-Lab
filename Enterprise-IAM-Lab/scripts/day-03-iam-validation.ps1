# Day 3 - Identity and access management validation
# Run in an elevated PowerShell session on SRV-DC01.

Import-Module ActiveDirectory

$SearchBase = "OU=SecureCorp,DC=securecorp,DC=test"

Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName

$Users = Get-ADUser -SearchBase $SearchBase -Filter * -Properties Department, Enabled
$Users | Select-Object Name, SamAccountName, Enabled, Department
"User count: $($Users.Count)"

Get-ADGroup -Filter 'Name -like "GG_*"' |
    Select-Object Name, GroupCategory, GroupScope

$GroupNames = @(
    "GG_ADM_Usuarios",
    "GG_TEC_Usuarios",
    "GG_RH_Usuarios",
    "GG_SEG_Usuarios",
    "GG_IAM_Auditors"
)

foreach ($GroupName in $GroupNames) {
    Write-Host "`n=== $GroupName ===" -ForegroundColor Cyan
    Get-ADGroupMember -Identity $GroupName |
        Select-Object Name, SamAccountName, objectClass
}

Get-ADPrincipalGroupMembership vrojas | Select-Object Name

Get-ADGroupMember "Domain Admins" |
    Select-Object Name, SamAccountName

$Folders = @(
    "C:\SecureCorpData",
    "C:\SecureCorpData\Administracion",
    "C:\SecureCorpData\Tecnologia",
    "C:\SecureCorpData\RecursosHumanos",
    "C:\SecureCorpData\SeguridadInformatica",
    "C:\SecureCorpData\Auditoria"
)

foreach ($Folder in $Folders) {
    Write-Host "`n=== ACL: $Folder ===" -ForegroundColor Cyan
    icacls $Folder
}
