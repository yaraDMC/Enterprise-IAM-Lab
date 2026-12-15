# 02 — Lab Architecture

## 1. Logical topology

```mermaid
flowchart TB
    subgraph VBOX["Oracle VirtualBox — Internal Network: IAM-LAB"]
        DC["SRV-DC01<br/>Windows Server 2022<br/>192.168.56.10/24"]
        WIN["WIN10-CLIENT01<br/>Windows 10 Pro<br/>192.168.56.20/24"]
        WIN <-->|"DNS · Kerberos · LDAP · SMB"| DC
    end
    DC --> DOMAIN["securecorp.test<br/>AD DS forest and domain"]
    DOMAIN --> OUS["SecureCorp OU<br/>Administration · Technology<br/>Human Resources · Information Security"]
    DOMAIN --> POL["Domain account policy<br/>GPO and audit configuration"]
    DC --> SHARE["SMB share: SecureCorpData<br/>C:\\SecureCorpData"]
    WIN --> AUTH["Domain authentication<br/>SECURECORP\\iam.testadm"]
    WIN --> ACCESS["Access validation<br/>Allowed: Administration<br/>Denied: Technology"]
```

## 2. Network design

| Node | Interface network | IPv4 address | Subnet mask | Default gateway | DNS |
|---|---|---:|---|---|---:|
| SRV-DC01 | `IAM-LAB` | `192.168.56.10` | `255.255.255.0` | Not configured | `192.168.56.10` |
| WIN10-CLIENT01 | `IAM-LAB` | `192.168.56.20` | `255.255.255.0` | Not configured | `192.168.56.10` |

The network is configured as a VirtualBox Internal Network. This isolates the test domain from the host's normal network and provides connectivity between the lab VMs.

## 3. Directory design

Domain distinguished name:

`DC=securecorp,DC=test`

Organizational Unit hierarchy:

```text
securecorp.test
└── SecureCorp
    ├── Administracion
    │   ├── Usuarios
    │   └── Grupos
    ├── Tecnologia
    │   ├── Usuarios
    │   └── Grupos
    ├── RecursosHumanos
    │   ├── Usuarios
    │   └── Grupos
    └── SeguridadInformatica
        ├── Usuarios
        └── Grupos
```

The OU and group names are retained as implemented in the lab. Their English descriptions are Administration, Technology, Human Resources, and Information Security.

## 4. Identity and authorization model

| Department / function | Security group | Intended access |
|---|---|---|
| Administration | `GG_ADM_Usuarios` | Modify Administration folder |
| Technology | `GG_TEC_Usuarios` | Modify Technology folder |
| Human Resources | `GG_RH_Usuarios` | Modify Human Resources folder |
| Information Security | `GG_SEG_Usuarios` | Modify Information Security folder |
| IAM auditors | `GG_IAM_Auditors` | Read and execute on Audit folder |

`vrojas` is documented as a member of both `GG_SEG_Usuarios` and `GG_IAM_Auditors`.

The test uses group membership as the authorization assignment mechanism. Users are not intended to receive direct per-user NTFS permissions.

## 5. Shared resource

- Share name: `SecureCorpData`
- Local path: `C:\SecureCorpData`
- Network path: `\\SRV-DC01\SecureCorpData`

The share-level permissions documented in the evidence are:
- `SECURECORP\Domain Admins`: Full Control.
- `NT AUTHORITY\Authenticated Users`: Change.

The NTFS permissions on the underlying folders provide the departmental authorization boundary. Effective access is the intersection of share and NTFS permissions.

## 6. Trust boundaries and limitations

- The lab is isolated from production networks.
- The domain controller also hosts the SMB test data to conserve VM resources. In a production architecture, file services should normally be separated from domain controller duties.
- The client is Windows 10 Pro and is retained only for compatibility with the completed exercise. It is not recommended as a current production endpoint.
- No gateway is configured on the isolated lab subnet.
- The design does not include redundant domain controllers, backup/restore testing, centralized SIEM, or MFA.
