# Reference remediation - set the default domain password policy.
# Run only on the lab domain controller with authorized domain privileges.
# Verify the resultant values after applying this configuration.

Import-Module ActiveDirectory -ErrorAction Stop

Set-ADDefaultDomainPasswordPolicy -Identity "securecorp.test" `
    -MinPasswordLength 12 `
    -LockoutThreshold 5 `
    -PasswordHistoryCount 10 `
    -MaxPasswordAge 90.00:00:00 `
    -MinPasswordAge 1.00:00:00 `
    -ComplexityEnabled $true `
    -ReversibleEncryptionEnabled $false

Get-ADDefaultDomainPasswordPolicy -Identity "securecorp.test" |
    Format-List MinPasswordLength, PasswordHistoryCount, MinPasswordAge,
                MaxPasswordAge, ComplexityEnabled, ReversibleEncryptionEnabled,
                LockoutThreshold, LockoutDuration, LockoutObservationWindow
