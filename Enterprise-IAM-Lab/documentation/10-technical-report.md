# 10 — Technical Report

## Executive summary

The Enterprise IAM Lab implements a small, isolated Microsoft Active Directory environment using Windows Server 2022 and a Windows 10 Pro domain client. The lab establishes the `securecorp.test` domain, organizes 12 fictional user identities into four departments, assigns access through five global security groups, configures NTFS and SMB permissions, applies domain password and account-lockout controls, and enables selected Windows security-audit categories.

The archived evidence demonstrates a domain user session on the client, successful creation of a file in the Administration folder, and denied access to the Technology folder for the Administration test account. The effective domain password policy and advanced audit configuration are also documented.

The project is suitable as an entry-level portfolio demonstration of foundational IAM administration and validation. It is not a production deployment, penetration test, or full SOC monitoring solution.

## 1. Environment

- Hypervisor: Oracle VirtualBox.
- Server: Windows Server 2022, `SRV-DC01`, `192.168.56.10`.
- Client: Windows 10 Pro, `WIN10-CLIENT01`, `192.168.56.20`.
- Virtual network: `IAM-LAB` (Internal Network).
- Domain: `securecorp.test`.
- NetBIOS: `SECURECORP`.

## 2. Implementation summary

1. Installed and configured Windows Server 2022.
2. Isolated the lab on a VirtualBox Internal Network.
3. Installed AD DS and DNS and promoted the server to a new forest.
4. Created four departmental OU branches with Users and Groups containers.
5. Provisioned 12 fictional user accounts.
6. Created five global security groups and assigned users.
7. Applied departmental NTFS permissions and configured an SMB share.
8. Configured password, lockout, and advanced audit settings.
9. Joined a Windows client to the domain.
10. Validated domain identity and authorized/denied file access.

## 3. Validation results

| Validation | Result | Evidence quality |
|---|---|---|
| Domain and DNS deployment | Completed according to archived validation captures | Direct screenshots |
| OU and group creation | Completed | Direct screenshots |
| 12-user inventory | Completed according to captured inventory | Direct screenshot |
| Departmental group membership | Completed | Direct screenshots |
| Domain Admins membership review | Completed | Direct screenshot |
| NTFS departmental ACL review | Completed | Direct screenshots |
| Effective domain password policy | Values captured: 12-character minimum, complexity enabled, history 10, max age 90 days, lockout threshold 5 | Direct screenshot |
| Advanced audit configuration | Configured and captured | Direct screenshots |
| Domain client identity | `securecorp\\iam.testadm` shown by `whoami` | Direct screenshot |
| Administration folder write | Successful | Direct screenshot |
| Technology folder access | Denied for `iam.testadm` | Direct screenshot |
| Lockout / Event ID 4740 | Reported in lab notes | No dedicated screenshot in archive |
| `iam.testtec` cross-department tests | Reported in lab notes | No dedicated screenshot in archive |

## 4. Troubleshooting summary

The project required troubleshooting of PowerShell execution policy, effective domain password-policy settings, local logon restrictions on the domain controller, SMB share permissions, and the order of domain joining versus domain-user logon.

The most important design decision was not to weaken the domain controller's local logon restrictions to accommodate `runas`. Instead, a separate Windows client was added and joined to the domain, providing a more realistic and safer test boundary.

## 5. Security assessment summary

Strengths:
- Centralized domain identity.
- Departmental group-based authorization.
- Ordinary user separation from Domain Admins.
- Effective password and account-lockout policy values captured.
- Security audit categories configured.
- Client-side allowed and denied access tests archived.

Limitations:
- One domain controller only.
- SMB file share hosted on the domain controller.
- Windows 10 client is out of normal support.
- No SIEM ingestion or automated alerting.
- Some lockout and cross-department test evidence is not archived.
- Full effective NTFS permissions require additional review.

## 6. Conclusion

The project demonstrates foundational practical skills relevant to junior IAM, IT security, and SOC support roles: Active Directory deployment, identity provisioning, group administration, access control, Group Policy, Windows auditing, troubleshooting, and technical documentation.

The next development stage should extend this foundation with centralized log collection, event correlation, alerting, and incident-response exercises.
