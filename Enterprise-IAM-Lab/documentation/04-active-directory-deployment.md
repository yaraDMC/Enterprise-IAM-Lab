# 04 — Active Directory and DNS Deployment

## 1. Objective

Deploy Active Directory Domain Services (AD DS) and DNS on Windows Server 2022, then validate the domain and domain-controller services.

## 2. Server and domain configuration

| Parameter | Value |
|---|---|
| Hostname | `SRV-DC01` |
| Domain FQDN | `securecorp.test` |
| NetBIOS name | `SECURECORP` |
| Server IPv4 | `192.168.56.10/24` |
| Preferred DNS | `192.168.56.10` |
| Virtual network | `IAM-LAB` (Internal Network) |

## 3. Installed roles and tools

- Active Directory Domain Services.
- DNS Server.
- Active Directory administration tools / RSAT.

The lab notes record installation through Server Manager and PowerShell.

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-WindowsFeature DNS -IncludeManagementTools
Get-WindowsFeature AD-Domain-Services, DNS, RSAT-AD-Tools
```

## 4. Forest and domain promotion

The forest was created as `securecorp.test` with NetBIOS name `SECURECORP` and DNS integration. Domain Services promotion requires a Directory Services Restore Mode (DSRM) password; that secret is intentionally not documented or stored in this repository.

Example command structure (review parameters and enter the DSRM password securely when prompted in your own lab):

```powershell
Install-ADDSForest `
    -DomainName "securecorp.test" `
    -DomainNetbiosName "SECURECORP" `
    -InstallDNS
```

## 5. Validation

The following commands were used or documented for validation:

```powershell
Get-ADDomain
Get-ADForest
Get-ADDomainController
Get-Service DNS, NTDS, ADWS, Netlogon, KDC
nslookup securecorp.test
nslookup -type=SRV _ldap._tcp.dc._msdcs.securecorp.test
dcdiag /v
dcdiag /test:dns /v
```

Expected checks:
- The domain reports `securecorp.test`.
- The forest root domain is `securecorp.test`.
- A domain controller is registered for the domain.
- AD DS and DNS services are running.
- DNS returns the domain and LDAP service records.
- `dcdiag` does not report unresolved critical domain-controller or DNS failures.

## 6. Evidence

See `evidence/day-02/`:
- 09 — Internal network configuration.
- 10 — Static IP configuration.
- 11 — AD DS installation.
- 12 — DNS installation.
- 13 — Domain creation / promotion.
- 14 — Domain administrator logon.
- 15 — Active Directory console.
- 16 — DNS forward lookup zone.
- 17 — Domain validation.
- 18 — Domain-controller diagnostics.

## 7. Security considerations

- Keep the domain controller on the isolated lab network.
- Do not use domain administrator credentials for routine end-user activity.
- Keep the DSRM password private and out of source control.
- Maintain VM snapshots before significant configuration changes.
- A single domain controller is a lab simplification and does not provide production availability.
