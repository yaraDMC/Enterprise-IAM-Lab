# 09 — Security Assessment

## 1. Assessment scope

This is a configuration and validation review of the supplied Enterprise IAM lab evidence. It is not a penetration test, vulnerability scan, formal audit, or production security certification.

The review covers:
- Active Directory structure and account administration.
- Group membership and privileged-group separation.
- Domain password and lockout settings.
- NTFS and SMB authorization.
- Windows security auditing.
- Client authentication and evidence quality.

## 2. Positive controls observed or documented

| Control | Assessment |
|---|---|
| Isolated lab network | Configured as VirtualBox Internal Network `IAM-LAB`. |
| Centralized identity | AD DS domain `securecorp.test` deployed. |
| Departmental structure | Four departments and corresponding Users / Groups OUs documented. |
| Group-based access | Five global security groups documented. |
| Least privilege | Ordinary users were checked against `Domain Admins`; evidence is archived. |
| Departmental NTFS permissions | Folder ACLs were captured. |
| Authentication validation | Domain identity `securecorp\\iam.testadm` is visible in the client `whoami` screenshot. |
| Access enforcement | Administration file creation succeeded; Technology access was denied for `iam.testadm`. |
| Password controls | Effective domain password-policy values were captured. |
| Audit configuration | Advanced audit settings and Security Event Viewer were captured. |

## 3. Findings and recommendations

### F-01 — Domain controller also hosts the SMB test share
**Severity:** Medium (architecture / defense-in-depth)

The domain controller hosts `C:\SecureCorpData` and the SMB share for resource-access testing. This is understandable in a small VM lab but increases the roles and services exposed on the domain controller.

**Recommendation:** in a production design, move file services and departmental data to a dedicated member server. Keep the domain controller focused on identity and directory services.

### F-02 — Windows 10 client is out of support
**Severity:** High for production use; accepted lab limitation

The client VM uses Windows 10 Pro. Microsoft ended normal Windows 10 support on 14 October 2025.

**Recommendation:** retain this VM only as an isolated educational client. For a current lab extension, use a supported Windows client edition that can join an AD domain, subject to licensing and hardware capacity.

### F-03 — Effective domain password policy was applied directly
**Severity:** Medium (configuration governance)

The implementation notes state that the custom account-policy GPO did not initially produce the expected effective domain password settings. The effective domain policy was then configured with `Set-ADDefaultDomainPasswordPolicy` and verified using `Get-ADDefaultDomainPasswordPolicy`.

**Recommendation:** document the authoritative domain password policy, verify the resultant settings after changes, and avoid relying only on the presence of a GPO object as proof that a setting is effective.

### F-04 — SMB share-level Change access is broad
**Severity:** Medium (access review required)

The SMB share grants `Authenticated Users` Change access. The design relies on NTFS permissions on the underlying departmental folders to restrict effective access.

**Recommendation:** review the complete ACL and effective permissions on the share root and every child folder. Consider granting share access to a narrower domain group where practical. Validate both read/list and write behavior with test accounts from each department. Do not infer that read access is denied solely because file creation is denied.

### F-05 — Root-folder inheritance needs a complete ACL review
**Severity:** Medium (validation gap)

The lab notes describe an inheritable `Authenticated Users` Read & Execute ACE on the root folder. The archived screenshots demonstrate one denied folder-access attempt but do not provide a complete, unambiguous effective-permissions report for all identities and folders.

**Recommendation:** capture `icacls` output for the root and all five child folders after inheritance has settled. Use Advanced Security > Effective Access for representative users. Confirm that non-department users cannot list or read restricted departmental data, not only that they cannot create files.

### F-06 — Lockout event evidence is incomplete
**Severity:** Low (evidence quality)

The accompanying notes report a successful lockout test and Event ID 4740, but the supplied ZIP does not contain a dedicated screenshot of the locked account or the 4740 event.

**Recommendation:** repeat the test with a temporary lab account and capture the account's `LockedOut` state and the matching Security event. Do not intentionally lock a real or administrative account.

### F-07 — Some Day 5 validation captures are missing
**Severity:** Low (evidence quality)

The archive does not contain dedicated screenshots for the domain-join success dialog, client ping/DNS validation, or the cross-department tests for `iam.testtec`.

**Recommendation:** add these captures if the lab is still available. The existing `whoami`, SMB configuration, allowed-access, and denied-access screenshots remain useful evidence.

### F-08 — CSV report files are not included
**Severity:** Low (repository completeness)

The Day 3 documentation refers to user, group, and membership CSV reports, but the supplied ZIP contains an empty `reports/` directory and no CSV exports.

**Recommendation:** generate fresh reports from the lab if desired, inspect them for sensitive data, and then commit only sanitized fictional test data.

## 4. Risk summary

| Area | Current assessment | Next action |
|---|---|---|
| Directory deployment | Demonstrated in screenshots | Consider a second DC only in a future expanded lab |
| Identity structure | Demonstrated | Add lifecycle workflow and periodic review |
| Privileged access | Basic separation checked | Add delegated admin roles and privileged account review |
| File access | Two direct client tests archived | Complete effective-access and read/list tests |
| Password policy | Effective values captured | Keep GPO and resultant domain policy documentation aligned |
| Auditing | Audit configuration captured | Centralize logs and create detection rules |
| Client OS | Legacy lab OS | Replace with supported client OS for future work |

## 5. Overall conclusion

The lab demonstrates a meaningful foundation in Active Directory IAM: domain deployment, structured identities, group-based authorization, policy configuration, event auditing, and client-side access validation.

It should be presented as a completed educational lab with documented limitations and follow-up hardening items—not as a production-secure enterprise deployment. The highest-value next improvements are a full NTFS effective-access review, stronger evidence for the lockout and cross-department tests, and a supported Windows client.
