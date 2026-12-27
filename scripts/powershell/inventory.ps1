# Collects data about this Windows PC and the Ubuntu server into one CSV file.
# Run: .\inventory.ps1 -UbuntuUser name -UbuntuIP 192.168.64.3

param(
    [Parameter(Mandatory)] [string]$UbuntuUser,
    [Parameter(Mandatory)] [string]$UbuntuIP
)

$bashScript = "$PSScriptRoot/../bash/inventory.sh"
$csvFile    = "$PSScriptRoot/../../evidence/inventory.csv"

# 1. Windows data
$os   = Get-CimInstance Win32_OperatingSystem
$cpu  = Get-CimInstance Win32_Processor | Select-Object -First 1
$pc   = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$windows = [PSCustomObject]@{
    Hostname = $env:COMPUTERNAME
    OS       = $os.Caption
    CPU      = $cpu.Name.Trim()
    RAM_GB   = "$([math]::Round($pc.TotalPhysicalMemory / 1GB, 1))"
    Disk_GB  = "$([math]::Round($disk.Size / 1GB, 1))"
    Date     = Get-Date -Format "yyyy-MM-dd"
}

# 2. Ubuntu data: send inventory.sh over SSH and get one CSV line back
$line = Get-Content $bashScript -Raw | ssh "$UbuntuUser@$UbuntuIP" "tr -d '\r' | bash"

if ($LASTEXITCODE -ne 0 -or -not $line) {
    Write-Host "No data from Ubuntu. CSV was not created."
    exit 1
}

$ubuntu = $line | ConvertFrom-Csv -Header Hostname, OS, CPU, RAM_GB, Disk_GB, Date

# 3. Both machines into one CSV
$windows, $ubuntu | Export-Csv $csvFile -NoTypeInformation -Encoding UTF8
Get-Content $csvFile
