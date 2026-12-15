# 01 — Project Overview

## 1. Project purpose

Enterprise IAM Lab is a practical, isolated environment built to learn and demonstrate identity and access management with Microsoft Active Directory. The lab focuses on the identity lifecycle, group-based authorization, policy configuration, and security-event visibility.

The project was designed as a portfolio artifact for entry-level IAM, IT security, and SOC roles. It documents the implementation process, test outcomes, troubleshooting decisions, and remaining limitations.

## 2. Objectives

- Deploy a Windows Server 2022 domain controller.
- Configure Active Directory Domain Services (AD DS) and DNS.
- Create a structured directory hierarchy for four fictional departments.
- Provision 12 fictional user accounts and five global security groups.
- Apply group-based permissions to departmental folders.
- Configure password, account-lockout, and audit policies.
- Join a Windows client to the domain.
- Validate successful and denied access to SMB resources.
- Review relevant Windows Security events.
- Map selected defensive use cases to MITRE ATT&CK Enterprise.

## 3. Lab environment

| Component | Configuration |
|---|---|
| Host operating system | Windows 11 |
| Hypervisor | Oracle VirtualBox |
| Server operating system | Windows Server 2022 Standard Evaluation, Desktop Experience |
| Client operating system | Windows 10 Pro |
| Server VM | `SRV-DC01` |
| Client VM | `WIN10-CLIENT01` |
| Domain | `securecorp.test` |
| NetBIOS name | `SECURECORP` |
| Server IPv4 | `192.168.56.10/24` |
| Client IPv4 | `192.168.56.20/24` |
| Virtual network | `IAM-LAB` (Internal Network) |
| Directory users | 12 fictional departmental users |
| Security groups | 5 global security groups |

## 4. Scope

Included:
- AD DS and DNS deployment.
- Organizational Units (OUs), user accounts, security groups, and group membership.
- NTFS permissions and SMB share access.
- Domain password and account-lockout policy.
- Advanced audit policy configuration.
- Client domain authentication and file-access tests.

Out of scope:
- Production-grade high availability or disaster recovery.
- Separate production file-server infrastructure.
- Microsoft Entra ID / hybrid identity.
- Multi-factor authentication deployment.
- SIEM ingestion, correlation rules, or alert automation.
- Formal penetration testing or compliance certification.

## 5. Security principles demonstrated

- Least privilege.
- Role-Based Access Control (RBAC) through security groups.
- Separation of administrative and standard user accounts.
- Centralized identity administration.
- Auditability and traceability.
- Controlled and documented testing.

## 6. Project status

The supplied archive contains evidence for implementation activities from Days 1–5. The project is an educational lab, not a production-ready identity platform. A small number of evidence gaps and hardening opportunities remain and are listed in the validation and security assessment reports.
