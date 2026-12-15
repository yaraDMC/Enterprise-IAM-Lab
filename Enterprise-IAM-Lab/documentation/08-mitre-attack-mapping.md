# 08 — MITRE ATT&CK Enterprise Mapping

## 1. Purpose and interpretation

This document maps selected identity-security risks represented in the lab to MITRE ATT&CK Enterprise. The mapping is intended to connect defensive controls and validation activities to recognized adversary behaviors.

**Important:** mapping a technique does not mean that the lab performed a complete adversary emulation. The tests in this project are controlled administrative and validation activities. The table distinguishes implemented controls from detection capabilities that remain future work.

## 2. Technique mapping

| ATT&CK ID | Technique | Relevance to this lab | Related control / evidence | Coverage |
|---|---|---|---|---|
| [T1110](https://attack.mitre.org/techniques/T1110/) | Brute Force | Repeated failed authentication attempts can target domain accounts. | Account-lockout threshold; Event IDs 4625 and 4740; lockout test described in Day 5 notes. | Basic preventive control and manual log review; no automated detection rule. |
| [T1078.002](https://attack.mitre.org/techniques/T1078/002/) | Valid Accounts: Domain Accounts | A valid domain identity can access network resources according to its privileges. | Domain user logon; `whoami` evidence; authorized and denied SMB access tests. | Authentication and authorization behavior validated; no compromised-account simulation. |
| [T1098](https://attack.mitre.org/techniques/T1098/) | Account Manipulation | Changes to account attributes, credentials, or group memberships can alter access. | User provisioning, group membership administration, and audit categories for user/group management; Event IDs 4720 and 4728. | Administrative change logging configured; no adversary persistence scenario tested. |
| [T1484.001](https://attack.mitre.org/techniques/T1484/001/) | Group Policy Modification | Unauthorized changes to GPOs can weaken centrally managed domain controls. | GPO creation and review; GPO delegation is a security consideration; domain policy and audit configuration. | GPOs configured and reviewed; no malicious GPO modification or alerting test performed. |

## 3. Defensive interpretation

### T1110 — Brute Force
The lockout threshold is a preventive control intended to make repeated password guessing harder. Event IDs 4625 and 4740 provide useful authentication and lockout context. A stronger SOC implementation would correlate repeated failures by account, source host, time window, and subsequent successful logons.

### T1078.002 — Valid Accounts: Domain Accounts
The Windows client authenticates with a domain identity. The lab demonstrates that valid credentials do not automatically grant access to every departmental folder: resource access is constrained by group membership and NTFS permissions.

### T1098 — Account Manipulation
User creation and group membership changes are normal administrative operations, but unauthorized changes can create or expand access. Account-management and security-group audit categories provide a foundation for reviewing these changes.

### T1484.001 — Group Policy Modification
GPOs control settings across domain-joined systems. Their delegation and modification rights should be restricted and reviewed. This lab creates and configures GPOs but does not simulate malicious GPO modification or implement an alert for it.

## 4. Recommended next detection improvements

- Forward Domain Controller Security logs to a SIEM.
- Alert on repeated Event ID 4625 failures followed by a successful 4624 for the same account or source.
- Alert on unexpected user creation (4720) and privileged group membership changes (4728 / 4732 / 4756, as appropriate to the group type).
- Monitor GPO modification events and changes to SYSVOL policy files.
- Baseline expected administrative accounts, source hosts, and change windows.
- Include event fields and investigation notes in a repeatable incident-response playbook.

## 5. References

- MITRE ATT&CK — [Brute Force (T1110)](https://attack.mitre.org/techniques/T1110/)
- MITRE ATT&CK — [Valid Accounts (T1078)](https://attack.mitre.org/techniques/T1078/)
- MITRE ATT&CK — [Account Manipulation (T1098)](https://attack.mitre.org/techniques/T1098/)
- MITRE ATT&CK — [Group Policy Modification (T1484.001)](https://attack.mitre.org/techniques/T1484/001/)
