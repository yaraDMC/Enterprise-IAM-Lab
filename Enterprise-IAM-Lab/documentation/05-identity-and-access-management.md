# 05 — Identity and Access Management

## 1. Objective

Implement centralized identity administration in Active Directory, organize fictional employee identities by department, and assign resource permissions through global security groups.

## 2. Organizational Units

The following OU structure was created beneath `OU=SecureCorp,DC=securecorp,DC=test`:

- `Administracion`
- `Tecnologia`
- `RecursosHumanos`
- `SeguridadInformatica`

Each department contains child OUs named `Usuarios` and `Grupos`.

## 3. Fictional user accounts

Twelve fictional users were provisioned:

| Department | Display name | SamAccountName |
|---|---|---|
| Administration | Ana Torres | `atorres` |
| Administration | Carlos Mendez | `cmendez` |
| Administration | Laura Gomez | `lgomez` |
| Technology | Daniel Ruiz | `druiz` |
| Technology | Maria Castro | `mcastro` |
| Technology | Andres Perez | `aperez` |
| Human Resources | Sofia Ramirez | `sramirez` |
| Human Resources | Juan Diaz | `jdiaz` |
| Human Resources | Camila Lopez | `clopez` |
| Information Security | Mateo Herrera | `mherrera` |
| Information Security | Valentina Rojas | `vrojas` |
| Information Security | David Moreno | `dmoreno` |

The accounts use the UPN suffix `@securecorp.test`. The original provisioning process enabled the accounts and required a password change at first logon. Password values are not included in the repository.

## 4. Security groups

All five groups were created as Global / Security groups.

| Group | Purpose |
|---|---|
| `GG_ADM_Usuarios` | Administration department access |
| `GG_TEC_Usuarios` | Technology department access |
| `GG_RH_Usuarios` | Human Resources department access |
| `GG_SEG_Usuarios` | Information Security department access |
| `GG_IAM_Auditors` | Read-only audit-folder access |

`vrojas` is documented as a member of both `GG_SEG_Usuarios` and `GG_IAM_Auditors`.

## 5. Group-based authorization and NTFS permissions

| Folder | Authorized group | Intended NTFS permission |
|---|---|---|
| `C:\SecureCorpData\Administracion` | `GG_ADM_Usuarios` | Modify |
| `C:\SecureCorpData\Tecnologia` | `GG_TEC_Usuarios` | Modify |
| `C:\SecureCorpData\RecursosHumanos` | `GG_RH_Usuarios` | Modify |
| `C:\SecureCorpData\SeguridadInformatica` | `GG_SEG_Usuarios` | Modify |
| `C:\SecureCorpData\Auditoria` | `GG_IAM_Auditors` | Read & Execute |

`SYSTEM` and `SECURECORP\Domain Admins` retain administrative permissions. The lab uses group membership rather than direct per-user ACL assignments.

## 6. Provisioning automation

The repository includes `scripts/create_users.ps1`, a reviewed, idempotent reference version of the provisioning workflow. It:
- Imports the Active Directory module.
- Requests a temporary lab password securely at runtime.
- Checks whether each user already exists.
- Checks whether required groups exist.
- Creates missing users in their department's `Usuarios` OU.
- Adds users to their department group only when they are not already members.

The script is provided for reproducibility and review. It has not been executed from this packaged repository; the evidence archive contains screenshots of the original provisioning activity.

## 7. Validation commands

```powershell
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName

Get-ADUser -SearchBase "OU=SecureCorp,DC=securecorp,DC=test" -Filter * |
    Select-Object Name, SamAccountName, Enabled, Department

Get-ADGroup -Filter 'Name -like "GG_*"' |
    Select-Object Name, GroupCategory, GroupScope

Get-ADGroupMember GG_ADM_Usuarios
Get-ADGroupMember GG_TEC_Usuarios
Get-ADGroupMember GG_RH_Usuarios
Get-ADGroupMember GG_SEG_Usuarios
Get-ADGroupMember GG_IAM_Auditors

Get-ADPrincipalGroupMembership vrojas | Select-Object Name

icacls "C:\SecureCorpData\Auditoria"
```

## 8. Reports and evidence

The original lab notes refer to user, group, and membership CSV exports. Those CSV files were not present in the supplied ZIP, so this repository does not claim to include them.

Screenshots 19–28 in `evidence/day-03/` document the OU structure, groups, provisioning, inventory, group memberships, NTFS permissions, and report views.

## 9. Security principles

- Least privilege.
- Role-Based Access Control (RBAC).
- Centralized identity lifecycle management.
- Separation of duties.
- Auditable group membership changes.

## 10. Limitations

This is a small educational environment. The departmental folders are simulated on the domain controller to conserve VM resources. A production environment should use a dedicated file server, delegated administration, formal joiner-mover-leaver workflows, and periodic access recertification.
