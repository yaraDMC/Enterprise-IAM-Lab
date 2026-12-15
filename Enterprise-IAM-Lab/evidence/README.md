# Evidence Catalog

All screenshots below were supplied in the original project archive. They have been renamed with descriptive English filenames. The original image data was JPEG, so the normalized files use `.jpg`.

## Day 1 — Server baseline

| File | What it documents |
|---|---|
| `01-virtualbox-vm-configuration.jpg` | VirtualBox server VM configuration |
| `02-windows-server-desktop.jpg` | Windows Server desktop / initial installed environment |
| `03-server-manager-dashboard.jpg` | Server Manager dashboard |
| `04-server-hostname-check.jpg` | Hostname command / server identity |
| `05-server-time-zone-check.jpg` | Time-zone validation |
| `06-initial-network-configuration.jpg` | Initial network configuration |
| `07-initial-connectivity-tests.jpg` | Initial ping and DNS connectivity checks |
| `08-baseline-virtualbox-snapshot.jpg` | Baseline VM snapshot |

## Day 2 — AD DS and DNS

| File | What it documents |
|---|---|
| `09-internal-network-configuration.jpg` | VirtualBox Internal Network configuration |
| `10-server-static-ip-configuration.jpg` | Static server IP configuration |
| `11-active-directory-domain-services-installation.jpg` | AD DS role installation / validation |
| `12-dns-server-installation.jpg` | DNS role installation / validation |
| `13-active-directory-forest-promotion.jpg` | Domain / forest deployment stage |
| `14-domain-administrator-logon.jpg` | Domain administrator logon screen |
| `15-active-directory-users-and-computers-console.jpg` | Active Directory management console |
| `16-dns-forward-lookup-zone.jpg` | DNS forward lookup zone |
| `17-active-directory-domain-validation.jpg` | Domain and forest validation commands |
| `18-domain-controller-diagnostics.jpg` | Domain controller diagnostic output |

## Day 3 — Identity and access management

| File | What it documents |
|---|---|
| `19-organizational-unit-structure.jpg` | OU hierarchy |
| `20-active-directory-security-groups.jpg` | Global security groups |
| `21-automated-user-provisioning.jpg` | User provisioning script activity |
| `22-domain-user-inventory.jpg` | User inventory |
| `23-departmental-group-memberships.jpg` | Department group memberships |
| `24-iam-auditor-group-membership.jpg` | IAM auditor group membership |
| `25-departmental-ntfs-permissions.jpg` | Departmental folder ACLs |
| `26-audit-folder-ntfs-permissions.jpg` | Audit folder ACL |
| `27-user-inventory-report.jpg` | User report view |
| `28-group-inventory-report.jpg` | Group report view |

## Day 4 — Group Policy and auditing

| File | What it documents |
|---|---|
| `29-domain-account-policy-gpo.jpg` | Domain account policy GPO selected in Group Policy Management (Delegation view) |
| `30-password-policy-settings.jpg` | Password policy configuration view |
| `31-account-lockout-policy-settings.jpg` | Account lockout policy configuration view |
| `32-advanced-audit-gpo.jpg` | Advanced audit GPO selected in Group Policy Management |
| `33-advanced-audit-policy-settings.jpg` | Advanced audit policy configuration |
| `34-group-policy-update.jpg` | `gpupdate /force` execution |
| `35-group-policy-results-report.jpg` | Group Policy results report |
| `36-effective-domain-password-policy.jpg` | Effective values from `Get-ADDefaultDomainPasswordPolicy` |
| `37-windows-security-event-viewer.jpg` | Windows Security event log |

## Day 5 — Client and access validation

| File | What it documents |
|---|---|
| `38-active-directory-user-and-group-validation.jpg` | User and group validation |
| `39-domain-admins-membership-review.jpg` | Domain Admins membership review |
| `40-departmental-folder-ntfs-permissions.jpg` | Departmental NTFS permissions |
| `41-client-virtualbox-internal-network.jpg` | Windows client VM configured on the `IAM-LAB` Internal Network |
| `42-windows-client-ip-configuration.jpg` | Client IP and DNS configuration; the guest hostname shown in this capture is `DESKTOP-8L21KJ5` |
| `43-domain-user-session-verification.jpg` | `whoami` output showing `securecorp\\iam.testadm` |
| `44-smb-share-access-control.jpg` | SMB share permissions and root ACL command |
| `45-authorized-administrative-folder-access.jpg` | Successful file creation in Administration |
| `46-unauthorized-technology-folder-access.jpg` | Access-denied dialog for Technology |

## Evidence not present in the supplied archive

- Domain-join success dialog.
- Client ping and DNS lookup output.
- A dedicated screenshot of Event ID `4740` and the locked account state.
- Dedicated `iam.testtec` cross-department access screenshots.
- CSV inventory exports referenced in the original Day 3 notes.

Capture these only by repeating the real tests in the lab. Do not create substitute or illustrative screenshots and label them as results.
