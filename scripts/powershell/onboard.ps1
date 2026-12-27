# Creates one employee on Windows and on Ubuntu with one command.
# Run as administrator: .\onboard.ps1 -Login a.test -Role warehouse
# onboard.sh must already be in the home folder on Ubuntu.
#Requires -RunAsAdministrator

param(
    [Parameter(Mandatory)] [ValidatePattern('^[a-z][a-z0-9.]{1,19}$')] [string]$Login,
    [Parameter(Mandatory)] [ValidateSet("office", "warehouse")] [string]$Role,
    [Parameter(Mandatory)] [string]$UbuntuUser,
    [Parameter(Mandatory)] [string]$UbuntuIP
)

$ErrorActionPreference = "Stop"     # stop at the first error

# 1. Groups and folders. Only members of the group and administrators can open the folder.
foreach ($r in "office", "warehouse") {
    if (Get-LocalGroup $r -ErrorAction SilentlyContinue) {
        Write-Host "group $r already exists"
    } else {
        New-LocalGroup $r | Out-Null
        Write-Host "group $r created"
    }

    $folder = "C:\Jol\$r"
    if (Test-Path $folder) {
        Write-Host "folder $folder already exists"
    } else {
        New-Item $folder -ItemType Directory | Out-Null
        Write-Host "folder $folder created"
    }
    # S-1-5-32-544 = Administrators, S-1-5-18 = SYSTEM, F = full, M = read and change
    icacls $folder /inheritance:r /grant:r "*S-1-5-32-544:(OI)(CI)F" "*S-1-5-18:(OI)(CI)F" "${r}:(OI)(CI)M" | Out-Null
}

# 2. User
if (Get-LocalUser $Login -ErrorAction SilentlyContinue) {
    Write-Host "user $Login already exists"
} else {
    $password = Read-Host "Password for $Login on Windows" -AsSecureString
    New-LocalUser $Login -Password $password | Out-Null
    Add-LocalGroupMember -Group $Role -Member $Login
    Add-LocalGroupMember -SID "S-1-5-32-545" -Member $Login     # built-in group Users
    Write-Host "user $Login created"
}

# 3. Check: the user and the rights on the folders
Get-LocalUser $Login | Format-Table Name, Enabled
icacls C:\Jol\office
icacls C:\Jol\warehouse

# 4. The same employee on Ubuntu
ssh -t "$UbuntuUser@$UbuntuIP" "sudo bash ./onboard.sh $Login $Role"
if ($LASTEXITCODE -ne 0) {
    Write-Host "Ubuntu part failed"
    exit 1
}
