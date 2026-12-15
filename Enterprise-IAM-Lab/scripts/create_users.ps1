# Enterprise IAM Lab - Day 3
# Creates fictional SecureCorp users and assigns departmental security groups.
# Run on SRV-DC01 in an elevated PowerShell session with the ActiveDirectory module.
# The script requests a temporary lab password securely; never commit passwords.

Import-Module ActiveDirectory -ErrorAction Stop

$DomainDN = "DC=securecorp,DC=test"
$DomainFqdn = "securecorp.test"

$InitialPassword = Read-Host "Enter a temporary password for the fictional lab users" -AsSecureString

$Users = @(
    @{ First="Ana"; Last="Torres"; Sam="atorres"; Dept="Administracion"; Group="GG_ADM_Usuarios" },
    @{ First="Carlos"; Last="Mendez"; Sam="cmendez"; Dept="Administracion"; Group="GG_ADM_Usuarios" },
    @{ First="Laura"; Last="Gomez"; Sam="lgomez"; Dept="Administracion"; Group="GG_ADM_Usuarios" },

    @{ First="Daniel"; Last="Ruiz"; Sam="druiz"; Dept="Tecnologia"; Group="GG_TEC_Usuarios" },
    @{ First="Maria"; Last="Castro"; Sam="mcastro"; Dept="Tecnologia"; Group="GG_TEC_Usuarios" },
    @{ First="Andres"; Last="Perez"; Sam="aperez"; Dept="Tecnologia"; Group="GG_TEC_Usuarios" },

    @{ First="Sofia"; Last="Ramirez"; Sam="sramirez"; Dept="RecursosHumanos"; Group="GG_RH_Usuarios" },
    @{ First="Juan"; Last="Diaz"; Sam="jdiaz"; Dept="RecursosHumanos"; Group="GG_RH_Usuarios" },
    @{ First="Camila"; Last="Lopez"; Sam="clopez"; Dept="RecursosHumanos"; Group="GG_RH_Usuarios" },

    @{ First="Mateo"; Last="Herrera"; Sam="mherrera"; Dept="SeguridadInformatica"; Group="GG_SEG_Usuarios" },
    @{ First="Valentina"; Last="Rojas"; Sam="vrojas"; Dept="SeguridadInformatica"; Group="GG_SEG_Usuarios" },
    @{ First="David"; Last="Moreno"; Sam="dmoreno"; Dept="SeguridadInformatica"; Group="GG_SEG_Usuarios" }
)

foreach ($User in $Users) {
    $FullName = "$($User.First) $($User.Last)"
    $UserOU = "OU=Usuarios,OU=$($User.Dept),OU=SecureCorp,$DomainDN"
    $UPN = "$($User.Sam)@$DomainFqdn"

    $OU = Get-ADOrganizationalUnit -Identity $UserOU -ErrorAction SilentlyContinue
    if (-not $OU) {
        throw "Required OU does not exist: $UserOU. Create the OU structure before running this script."
    }

    $Group = Get-ADGroup -Identity $User.Group -ErrorAction SilentlyContinue
    if (-not $Group) {
        throw "Required security group does not exist: $($User.Group). Create groups before running this script."
    }

    $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$($User.Sam)'" -ErrorAction SilentlyContinue

    if (-not $ExistingUser) {
        New-ADUser `
            -Name $FullName `
            -GivenName $User.First `
            -Surname $User.Last `
            -DisplayName $FullName `
            -SamAccountName $User.Sam `
            -UserPrincipalName $UPN `
            -Department $User.Dept `
            -Path $UserOU `
            -AccountPassword $InitialPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true `
            -Description "Fictional SecureCorp lab account - $($User.Dept)"

        Write-Host "CREATED: $FullName" -ForegroundColor Green
    }
    else {
        Write-Host "EXISTS: $FullName" -ForegroundColor Yellow
    }

    $Member = Get-ADGroupMember -Identity $User.Group |
        Where-Object { $_.SamAccountName -eq $User.Sam }

    if (-not $Member) {
        Add-ADGroupMember -Identity $User.Group -Members $User.Sam
        Write-Host "GROUP ASSIGNED: $($User.Group)" -ForegroundColor Cyan
    }
    else {
        Write-Host "ALREADY A MEMBER: $($User.Sam) -> $($User.Group)" -ForegroundColor DarkCyan
    }
}

Write-Host "User provisioning workflow completed." -ForegroundColor Green
