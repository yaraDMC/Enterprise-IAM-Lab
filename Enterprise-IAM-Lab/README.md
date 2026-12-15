# Enterprise IAM Lab — Active Directory Identity & Access Management

A hands-on, isolated Windows domain lab demonstrating core Identity and Access Management (IAM) operations with Microsoft Active Directory, Group Policy, NTFS permissions, SMB shares, and Windows security auditing.

> **Portfolio project:** This repository documents a learning lab built and tested in Oracle VirtualBox. It is not a production deployment or a claim of enterprise certification.

## Project at a glance

| Area | Implementation |
|---|---|
| Directory services | Active Directory Domain Services (AD DS) |
| Domain | `securecorp.test` |
| Domain controller | `SRV-DC01` — Windows Server 2022 |
| Client | `WIN10-CLIENT01` — Windows 10 Pro |
| Virtual network | VirtualBox Internal Network: `IAM-LAB` |
| Server IPv4 | `192.168.56.10/24` |
| Client IPv4 | `192.168.56.20/24` |
| Identity structure | 4 departments, 12 fictional users, 5 global security groups |
| Access control | Group-based RBAC, NTFS ACLs, SMB share permissions |
| Security controls | Password and account-lockout policy, Advanced Audit Policy |
| Validation | Domain logon, allowed/denied folder access, event review |
| Framework mapping | MITRE ATT&CK Enterprise (defensive relevance mapping) |

## What this project demonstrates

- Building an isolated Active Directory forest and DNS environment.
- Organizing identities with Organizational Units (OUs).
- Provisioning fictional user accounts with a PowerShell script.
- Assigning global security groups based on department and audit responsibilities.
- Applying least-privilege access to departmental folders.
- Publishing a controlled SMB share and validating effective access from a domain-joined client.
- Configuring domain password and account-lockout settings.
- Enabling advanced audit categories and reviewing Windows Security events.
- Recording implementation issues, remediation steps, test evidence, and limitations.

## Architecture

```mermaid
flowchart TB
    subgraph LAB["VirtualBox Internal Network: IAM-LAB"]
      DC["SRV-DC01<br/>Windows Server 2022<br/>192.168.56.10"]
      CLIENT["WIN10-CLIENT01<br/>Windows 10 Pro<br/>192.168.56.20"]
      DC ---|"AD DS / DNS / SMB"| CLIENT
    end
    DC --> AD["securecorp.test<br/>OUs · Users · Groups · GPO"]
    DC --> FILES["C:\\SecureCorpData<br/>Department folders"]
    CLIENT --> TESTS["Domain authentication<br/>Authorized / denied access tests"]
```

See [Lab Architecture](documentation/02-lab-architecture.md) for the detailed design and trust boundaries.

## Repository structure

```text
Enterprise-IAM-Lab/
├── README.md
├── documentation/
│   ├── 01-project-overview.md
│   ├── 02-lab-architecture.md
│   ├── 03-installation-log.md
│   ├── 04-active-directory-deployment.md
│   ├── 05-identity-and-access-management.md
│   ├── 06-group-policy-and-auditing.md
│   ├── 07-iam-security-validation.md
│   ├── 08-mitre-attack-mapping.md
│   ├── 09-security-assessment.md
│   └── 10-technical-report.md
├── evidence/
│   ├── day-01/
│   ├── day-02/
│   ├── day-03/
│   ├── day-04/
│   └── day-05/
├── reports/
│   ├── README.md
│   ├── security-assessment.md
│   └── validation-summary.md
└── scripts/
    ├── create_users.ps1
    ├── day-01-initial-validation.ps1
    ├── day-02-ad-dns-validation.ps1
    ├── day-03-iam-validation.ps1
    ├── day-04-security-validation.ps1
    ├── day-05-client-validation.ps1
    └── set-domain-password-policy.ps1
```

## Evidence

The `evidence/` directory contains 46 screenshots, numbered by implementation stage. Image files use descriptive English names and the `.jpg` extension because the supplied image data is JPEG encoded.

Start with:
- [Day 1 — Server setup](evidence/day-01/)
- [Day 2 — AD DS and DNS](evidence/day-02/)
- [Day 3 — Identity and permissions](evidence/day-03/)
- [Day 4 — GPO and auditing](evidence/day-04/)
- [Day 5 — Client and access validation](evidence/day-05/)

Evidence gaps and limits are explicitly recorded in the validation report. Screenshots are not fabricated or recreated.

## Key findings

- A domain user successfully authenticated on the Windows client (`whoami` evidence).
- The `iam.testadm` test account created a file in the Administration share folder.
- The same test account was denied access to the Technology folder.
- The domain password policy values were verified with `Get-ADDefaultDomainPasswordPolicy`.
- The lab notes record a successful account-lockout test and Event ID `4740`; a dedicated screenshot of that event is not present in the supplied evidence archive.

## Security and scope notes

- All users and data are fictional.
- The `.test` domain and private IP addresses are for an isolated lab.
- Windows 10 is used only as a legacy lab client; Windows 10 reached end of support on 14 October 2025. Do not use this VM as a daily-use internet-connected workstation.
- The domain controller also hosts the SMB test share only to keep this small lab within the available VM resources. A production design should separate domain controller and file-server roles.
- Do not commit passwords, VM disks, exported credentials, private keys, or real personal data.
- This repository does not contain a full SIEM deployment, endpoint detection platform, penetration test, or production security audit.

## Reproduce the lab

1. Review [the architecture](documentation/02-lab-architecture.md).
2. Build the Windows Server VM and isolated `IAM-LAB` network.
3. Follow [the AD DS deployment guide](documentation/04-active-directory-deployment.md).
4. Review the provisioning script before running it.
5. Apply identity, group, folder, GPO, and audit configurations.
6. Join the Windows client to `securecorp.test`.
7. Repeat the validation tests using only fictional lab accounts.
8. Compare your results with the [validation summary](reports/validation-summary.md).

Scripts are provided as reference and should be reviewed and adapted before execution. Run administrative scripts only in an isolated lab that you own or are authorized to administer.

## Framework reference

The project maps selected defensive use cases to MITRE ATT&CK Enterprise techniques. The mapping is a contextual reference, not a claim that adversary techniques were fully emulated. See [MITRE ATT&CK Mapping](documentation/08-mitre-attack-mapping.md).

## Author

Cybersecurity learning portfolio project.

## License

No open-source license has been selected for this repository yet. All rights reserved by default until a license is added.
