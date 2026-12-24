# Compares every line of a .reg file with the registry of this PC. Read only.
# Usage: .\Check-RegFile.ps1 "path\to\file.reg"
param([Parameter(Mandatory = $true)][string]$Path)

function Read-RegValue([string]$Key, [string]$Name) {
    $hiveName, $sub = $Key -split '\\', 2
    if ($hiveName -eq 'HKEY_LOCAL_MACHINE') { $hive = [Microsoft.Win32.RegistryHive]::LocalMachine }
    elseif ($hiveName -eq 'HKEY_CURRENT_USER') { $hive = [Microsoft.Win32.RegistryHive]::CurrentUser }
    else { throw "Unsupported key: $Key" }
    $root = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hive, [Microsoft.Win32.RegistryView]::Registry64)
    $k = $root.OpenSubKey($sub)
    if ($null -eq $k) { return $null }
    if ($k.GetValueNames() -notcontains $Name) { $k.Close(); return $null }
    $r = @{ Kind = $k.GetValueKind($Name).ToString()
            Data = $k.GetValue($Name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames) }
    $k.Close()
    return $r
}

if (-not (Test-Path -LiteralPath $Path)) { Write-Host "[FAIL] File not found: $Path"; exit 1 }
$key = $null; $total = 0; $good = 0
Write-Host ("Checking " + [IO.Path]::GetFileName($Path)); Write-Host ''

foreach ($raw in (Get-Content -LiteralPath $Path)) {
    $line = $raw.Trim()
    if ($line -match '^\[(HKEY_[^\]]+)\]$') { $key = $Matches[1]; continue }
    if ($line -notmatch '^"([^"]+)"=(.*)$') { continue }
    $name = $Matches[1]; $want = $Matches[2].Trim(); $total++
    try { $now = Read-RegValue $key $name } catch { Write-Host "[FAIL] $name could not be read"; continue }

    if ($want -eq '-') {
        if ($null -eq $now) { $good++; Write-Host "[OK]   $name is not set" }
        else { Write-Host "[FAIL] $name is still set in $key" }
        continue
    }
    if ($want -match '^dword:([0-9a-f]{1,8})$') {
        $kind = 'DWord'; $data = [Convert]::ToUInt32($Matches[1], 16)
        $have = if ($null -ne $now -and $now.Kind -eq $kind) { [BitConverter]::ToUInt32([BitConverter]::GetBytes([int]$now.Data), 0) }
    } elseif ($want -match '^hex:(.*)$') {
        $kind = 'Binary'; $data = $Matches[1].ToLower()
        $have = if ($null -ne $now -and $now.Kind -eq $kind) { (($now.Data | ForEach-Object { $_.ToString('x2') }) -join ',') }
    } elseif ($want -match '^"(.*)"$') {
        $kind = 'String'; $data = $Matches[1]
        $have = if ($null -ne $now -and $now.Kind -eq $kind) { [string]$now.Data }
    } else { Write-Host "[FAIL] $name has a type this checker does not read"; continue }

    if ($null -eq $now) { Write-Host "[FAIL] $name is not set in $key" }
    elseif ($have -eq $data) { $good++; Write-Host "[OK]   $name = $data" }
    else { Write-Host "[FAIL] $name is $($now.Data), the file says $data" }
}

Write-Host ''
Write-Host "RESULT: $good of $total match"
if ($total -gt 0 -and $good -eq $total) { exit 0 } else { exit 1 }
