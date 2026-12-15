# 06 — Group Policy, Password Controls, and Auditing

## 1. Objective

Configure domain account controls and Windows security auditing so that authentication activity and identity changes can be reviewed.

## 2. Group Policy Objects

The lab notes and screenshots identify two GPOs:

- `GPO-SC-Domain-Account-Policy`
- `GPO-SC-Audit-Policy`

The account policy GPO was created and linked at the domain level. The audit GPO was created and linked to the `Domain Controllers` OU.

## 3. Password and account-lockout settings

The intended domain account settings are:

| Setting | Configured value |
|---|---:|
| Enforce password history | 10 passwords |
| Maximum password age | 90 days |
| Minimum password age | 1 day |
| Minimum password length | 12 characters |
| Password complexity | Enabled |
| Reversible password encryption | Disabled |
| Account lockout threshold | 5 invalid attempts |
| Account lockout duration | 15 minutes |
| Reset lockout counter after | 15 minutes |

The archived PowerShell screenshot confirms the effective domain password policy values using `Get-ADDefaultDomainPasswordPolicy`.

## 4. Important implementation note

The initial GPO-based approach did not produce the expected effective domain password policy values. The implementation notes record that the effective domain account policy was then configured directly using `Set-ADDefaultDomainPasswordPolicy` and verified with `Get-ADDefaultDomainPasswordPolicy`.

Reference command:

```powershell
Set-ADDefaultDomainPasswordPolicy -Identity "securecorp.test" `
    -MinPasswordLength 12 `
    -LockoutThreshold 5 `
    -PasswordHistoryCount 10 `
    -MaxPasswordAge 90.00:00:00 `
    -MinPasswordAge 1.00:00:00 `
    -ComplexityEnabled $true `
    -ReversibleEncryptionEnabled $false
```

This command changes the domain's default password policy. The GPO object and the effective domain password policy are related administrative concepts but are not interchangeable evidence. Verify the resultant policy in the target domain before claiming that a GPO setting is effective.

## 5. Advanced audit policy

The following audit subcategories were configured:

| Audit category | Subcategory | Events |
|---|---|---|
| Account Logon | Credential Validation | Success, Failure |
| Logon/Logoff | Logon | Success, Failure |
| Logon/Logoff | Account Lockout | Success |
| Account Management | User Account Management | Success, Failure |
| Account Management | Security Group Management | Success, Failure |

The configuration was reviewed through Group Policy Management and `auditpol`.

## 6. Relevant Windows Security event IDs

| Event ID | Meaning | Lab relevance |
|---:|---|---|
| 4624 | Successful logon | Confirm domain user authentication |
| 4625 | Failed logon | Review failed authentication attempts |
| 4720 | User account created | Track identity provisioning |
| 4728 | Member added to a security-enabled global group | Track group membership changes |
| 4740 | User account locked out | Review lockout activity |

Event IDs should be interpreted with the event details, account, source workstation, logon type, and time context. A single failed logon is not automatically malicious.

## 7. Validation commands

```powershell
gpupdate /force
gpresult /h "$HOME\Desktop\GPO-Report.html"

Get-ADDefaultDomainPasswordPolicy | Format-List *
Get-GPO -All | Select-Object DisplayName, GpoStatus
auditpol /get /category:*

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624, 4625, 4720, 4728, 4740
} -MaxEvents 30 |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List
```

## 8. Evidence and limitations

See `evidence/day-04/` (images 29–37). The evidence includes GPO views, policy configuration, audit settings, a Group Policy update, a resultant domain password policy query, and Event Viewer.

The lab notes state that a lockout test generated Event ID 4740 and that the account was unlocked afterward. A dedicated screenshot of Event ID 4740 is not present in the supplied archive. This result is therefore recorded as a lab-note result, not as a separately archived screenshot.

## 9. Security considerations

- Review GPO delegation regularly; only authorized administrators should be able to modify domain-wide policies.
- Avoid overly aggressive lockout thresholds that can enable denial-of-service through intentional lockouts.
- Forward security logs to a centralized log platform in a larger environment.
- Define retention and monitoring requirements.
- Treat policy configuration and policy application as separate validation steps.
