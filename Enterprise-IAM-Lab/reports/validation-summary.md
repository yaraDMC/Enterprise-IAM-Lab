# Validation Summary

## Results

| Test | Status | Source |
|---|---|---|
| AD DS / DNS deployment | Documented and screenshot evidence present | `evidence/day-02/` |
| OU hierarchy | Screenshot evidence present | `evidence/day-03/19-organizational-unit-structure.jpg` |
| Security groups | Screenshot evidence present | `evidence/day-03/20-active-directory-security-groups.jpg` |
| User inventory | Screenshot evidence present; 12 users reported | `evidence/day-03/22-domain-user-inventory.jpg` |
| Auditor membership | Screenshot evidence present | `evidence/day-03/24-iam-auditor-group-membership.jpg` |
| NTFS permissions | Screenshot evidence present | `evidence/day-03/25-departmental-ntfs-permissions.jpg` and `evidence/day-05/40-departmental-folder-ntfs-permissions.jpg` |
| Password policy | Effective values captured | `evidence/day-04/36-effective-domain-password-policy.jpg` |
| Advanced audit policy | Configuration screenshot evidence present | `evidence/day-04/33-advanced-audit-policy-settings.jpg` |
| Domain account on client | `whoami` output captured | `evidence/day-05/43-domain-user-session-verification.jpg` |
| Administration write allowed | File visible in folder | `evidence/day-05/45-authorized-administrative-folder-access.jpg` |
| Technology access denied | Windows access-denied dialog captured | `evidence/day-05/46-unauthorized-technology-folder-access.jpg` |
| Account lockout / Event 4740 | Reported in lab notes; no dedicated image | Evidence gap |
| Client domain-join success dialog | Not included | Evidence gap |\n| Client guest hostname consistency | IP screenshot shows `DESKTOP-8L21KJ5`, while VM label is `WIN10-CLIENT01` | Re-capture `hostname` from inside the guest |
| Client ping / DNS query | Not included | Evidence gap |
| `iam.testtec` cross-access tests | Reported in lab notes; no dedicated images | Evidence gap |
| CSV inventory exports | Not present in source ZIP | Not included |

## Interpretation

“Screenshot evidence present” means a matching image exists in the supplied archive. “Reported in lab notes” means the result was described in the accompanying written record but was not independently visible in a dedicated screenshot in the archive.

Do not describe missing evidence as captured. If the virtual machines remain available, repeat only the missing tests and add genuine screenshots.
