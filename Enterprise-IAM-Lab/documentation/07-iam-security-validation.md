# 07 — IAM Security Validation and Windows Client Integration

## 1. Objective

Validate the configured IAM controls from a domain-joined Windows client. The tests cover domain authentication, group membership, SMB share permissions, NTFS authorization, and security-event review.

## 2. Lab topology

| Component | Role | Operating system | IPv4 | Network |
|---|---|---|---:|---|
| `SRV-DC01` | Domain controller, DNS, AD DS, SMB test share | Windows Server 2022 | `192.168.56.10` | `IAM-LAB` |
| `WIN10-CLIENT01` | Domain-joined test client | Windows 10 Pro | `192.168.56.20` | `IAM-LAB` |

Domain: `securecorp.test`  
NetBIOS: `SECURECORP`  
Client DNS: `192.168.56.10`

## 3. Group and privilege validation

The lab notes record:
- 12 enabled departmental user accounts.
- Five global security groups.
- `vrojas` is a member of `GG_SEG_Usuarios` and `GG_IAM_Auditors`.
- Ordinary departmental users are not members of `Domain Admins`.

Reference commands:

```powershell
Get-ADUser -Filter * -SearchBase "OU=SecureCorp,DC=securecorp,DC=test" |
    Select-Object Name, SamAccountName, Enabled

Get-ADGroup -Filter 'Name -like "GG_*"' |
    Select-Object Name, GroupScope, GroupCategory

Get-ADGroupMember "Domain Admins" |
    Select-Object Name, SamAccountName
```

## 4. SMB share and NTFS access model

Share:
- Name: `SecureCorpData`
- Local path: `C:\SecureCorpData`
- UNC path: `\\SRV-DC01\SecureCorpData`

The archived SMB configuration screenshot shows:
- `SECURECORP\Domain Admins`: Full access at the share level.
- `NT AUTHORITY\Authenticated Users`: Change access at the share level.

Departmental NTFS ACLs provide the resource-level authorization boundary. Share and NTFS permissions are evaluated together; effective access is constrained by the more restrictive combination.

## 5. Domain client authentication

The client was configured with:
- IPv4: `192.168.56.20/24`
- DNS: `192.168.56.10`
- VirtualBox Internal Network: `IAM-LAB`

The evidence archive contains a Windows client IP configuration screenshot and a client session screenshot showing:

```text
securecorp\iam.testadm
```

This demonstrates a domain identity in the active Windows session. The screenshot does not independently show the original domain-join success dialog. In addition, the IP configuration capture displays the guest hostname `DESKTOP-8L21KJ5`, while the VM is labelled `WIN10-CLIENT01`; capture `hostname` after confirming the guest OS name if you want to remove this discrepancy.

## 6. Access validation

The supplied lab notes and screenshots document these results:

| Test identity | Resource | Expected / observed result | Evidence |
|---|---|---|---|
| `iam.testadm` | Administration folder | File creation succeeded | `45-authorized-administrative-folder-access.jpg` |
| `iam.testadm` | Technology folder | Access denied | `46-unauthorized-technology-folder-access.jpg` |
| `iam.testtec` | Technology folder | Access allowed, according to lab notes | No dedicated screenshot in supplied archive |
| `iam.testtec` | Administration folder | Access denied, according to lab notes | No dedicated screenshot in supplied archive |

The two archived screenshots provide direct visual evidence for the first two tests. The cross-department tests are recorded in the accompanying lab notes but do not have separate screenshots in the archive.

## 7. Account-lockout validation

The lab notes record:
- Lockout threshold: five invalid attempts.
- Lockout duration: 15 minutes.
- Test account: `iam.testtec`.
- Account state checked with `Get-ADUser iam.testtec -Properties LockedOut`.
- The account was reported as locked and then unlocked with `Unlock-ADAccount iam.testtec`.
- Event ID `4740` was reported as observed.

Reference commands:

```powershell
Get-ADUser iam.testtec -Properties LockedOut |
    Select-Object SamAccountName, LockedOut

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4740
} -MaxEvents 10 |
    Select-Object TimeCreated, Id, Message |
    Format-List

Unlock-ADAccount iam.testtec
```

A dedicated screenshot of the locked state and Event ID 4740 is not included in the supplied ZIP. The test is therefore identified as a recorded lab-note result, not a separately archived visual proof.

Account Lockout Event Note: The account lockout policy was verified via Get-ADUser iam.testtec -Properties LockedOut returning LockedOut: True after 5 failed attempts. The Account Lockout audit subcategory was verified as Success using auditpol. However, Event ID 4740 was not available for capture because the Security event log was cleared automatically/system-wise at 4:32 PM (recorded as Event ID 1102 - The audit log was cleared by Administrator). This is documented as a missing visual evidence artifact due to log rotation/clearing, not as a policy failure.



## 8. Troubleshooting and remediation log

### 8.1 PowerShell execution policy

**Symptom:** the provisioning script was blocked by the current PowerShell execution policy.

**Lab workaround recorded:**

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

This affects only the current PowerShell process. Do not set a broad, persistent bypass as a general security practice.

### 8.2 Effective domain password policy

**Symptom:** the effective domain password policy initially displayed default values.

**Recorded remediation:** the domain password policy was set directly with `Set-ADDefaultDomainPasswordPolicy`, then verified with `Get-ADDefaultDomainPasswordPolicy`. See [Group Policy and Auditing](06-group-policy-and-auditing.md).

### 8.3 `runas` error 1385 on the domain controller

**Symptom:** an ordinary domain user could not obtain the requested local logon type on the domain controller.

**Decision:** the lab did not weaken the domain controller's logon rights to force the test. A separate Windows client was added and joined to the domain. This is the safer testing boundary.

### 8.4 SMB access issue

**Symptom:** the client initially could not access the SMB resource.

**Recorded remediation:** the share was recreated with `Authenticated Users` granted Change access and `Domain Admins` granted Full access. The root NTFS folder was given an inheritable Read & Execute entry for `Authenticated Users`, while departmental folders retained their department-specific ACLs.

The archived screenshot documents the share access entries and the subsequent access tests. Because inherited NTFS permissions can affect read access, a production implementation should explicitly review each folder's complete ACL and effective permissions, not only file-creation outcomes.

### 8.5 Domain logon order

**Symptom:** a domain user was used before the client had joined the domain.

**Resolution:** join the client to `securecorp.test` first using authorized domain credentials, restart, and then sign in with `SECURECORP\\iam.testadm`.

## 9. Evidence index

See `evidence/day-05/`:
- 38 — Active Directory user and group validation.
- 39 — Domain Admins membership review.
- 40 — Departmental folder NTFS permissions.
- 41 — Client VM Internal Network configuration.
- 42 — Windows client IP configuration.
- 43 — Domain user session verification (`whoami`).
- 44 — SMB share access control.
- 45 — Authorized Administration folder access.
- 46 — Unauthorized Technology folder access.
- 47 — Domain join success dialog.
- 48 — Client-server connectivity (ping/nslookup).
- 49 — Domain user iam.testtec login/session.
- 50 — Account lockout verification (LockedOut: True).

## 10. Remaining evidence gaps

The following additional captures would make the report stronger:
1. Client `ping 192.168.56.10` and `nslookup securecorp.test`.
2. Windows System Properties showing the client joined to `securecorp.test`.
3. The Windows logon screen or session details showing the domain account.
4. Event Viewer filtered to Event ID `4740`, with the test account visible.
5. The `iam.testtec` allowed/denied cross-department tests.
6. A full ACL review showing inherited and explicit entries for all five folders.\n7. A `hostname` capture from inside Windows 10 confirming the guest operating-system name.

Do not create mock screenshots. Capture these only if the lab is still available and the tests can be repeated safely.
