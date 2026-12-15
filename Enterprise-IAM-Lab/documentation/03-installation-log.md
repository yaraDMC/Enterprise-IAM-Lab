# 03 — Installation Log

## Day 1 — Windows Server installation

### Activities documented
- Created a Windows Server 2022 virtual machine in Oracle VirtualBox.
- Installed Windows Server 2022 Desktop Experience.
- Configured the server identity and time zone.
- Performed initial network connectivity checks.
- Created a baseline VM snapshot.

### Server baseline

| Setting | Value |
|---|---|
| VM / server label | `SRV-DC01` |
| Operating system | Windows Server 2022 |
| RAM | 4 GB |
| vCPU | 2 |
| Virtual disk | 60 GB, dynamically allocated |
| Initial network | NAT during initial connectivity validation |
| Time zone | SA Pacific Standard Time |

### Validation commands

```powershell
hostname
Get-TimeZone
Get-ComputerInfo | Select-Object CsName, WindowsProductName, WindowsVersion, OsArchitecture
Get-NetIPConfiguration
ping 8.8.8.8
nslookup microsoft.com
```

The initial connectivity checks were performed before the lab was isolated on the `IAM-LAB` Internal Network. They should not be interpreted as evidence that the isolated subnet has Internet access.

### Evidence
See `evidence/day-01/` (images 01–08).

## Day 2 — Isolated network and domain deployment

The server was assigned `192.168.56.10/24`, with itself as DNS resolver. The domain `securecorp.test` and NetBIOS name `SECURECORP` were configured.

### Evidence
See `evidence/day-02/` (images 09–18).

## Day 3 — Identity structure

The directory hierarchy, five global security groups, and 12 fictional departmental users were created. NTFS permissions and inventory reports were also documented.

### Evidence
See `evidence/day-03/` (images 19–28).

## Day 4 — Policy and audit configuration

Password requirements, account-lockout settings, and advanced audit categories were configured and checked. The effective domain password policy was also set and verified directly using Active Directory PowerShell after the initial GPO-based approach did not produce the expected effective domain values.

### Evidence
See `evidence/day-04/` (images 29–37).

## Day 5 — Client and access validation

A Windows 10 Pro client was configured on `IAM-LAB`, authenticated with a domain user, and used to validate authorized and denied access to the SMB share.

### Evidence
See `evidence/day-05/` (images 38–46).

## Notes

This log summarizes the supplied evidence and the accompanying implementation notes. Where a dedicated screenshot is absent, the report identifies the result as documented in the lab notes rather than independently demonstrated by an archived screenshot.
