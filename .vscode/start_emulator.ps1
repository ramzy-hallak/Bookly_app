$ErrorActionPreference = 'Stop'

$avdName = 'Medium_Phone_API_37.0'
$deviceId = 'emulator-5554'
$sdkPath = Join-Path $env:LOCALAPPDATA 'Android\sdk'
$emulatorPath = Join-Path $sdkPath 'emulator\emulator.exe'
$adbPath = Join-Path $sdkPath 'platform-tools\adb.exe'

if (-not (Test-Path $emulatorPath)) {
    throw "Android emulator not found: $emulatorPath"
}
if (-not (Test-Path $adbPath)) {
    throw "Android platform-tools not found: $adbPath"
}

$avdProcess = Get-CimInstance Win32_Process -Filter "Name='qemu-system-x86_64.exe'" |
    Where-Object { $_.CommandLine -match [regex]::Escape($avdName) }

if ($avdProcess) {
    $swiftshader_indirectGpuProcess = $avdProcess |
        Where-Object { $_.CommandLine -match '(?i)(^|\s)-gpu\s+host(?:\s|$)' }
    if (-not $hostGpuProcess) {
        throw 'This emulator is already running without -gpu host. Close it, then start debugging again.'
    }
} else {
    Write-Output "Starting $avdName with host GPU rendering..."
    Start-Process -FilePath $emulatorPath -ArgumentList @(
        '-avd', $avdName,
        '-gpu', 'host',
        '-no-snapshot-load',
        '-no-boot-anim'
    ) | Out-Null
}

$deadline = (Get-Date).AddMinutes(6)
while ((Get-Date) -lt $deadline) {
    $devices = & $adbPath devices 2>$null
    $deviceEntry = $devices |
        Where-Object { $_ -match ('^{0}\s+device$' -f [regex]::Escape($deviceId)) }
    if ($deviceEntry) {
        $bootCompleted = & $adbPath -s $deviceId shell getprop sys.boot_completed 2>$null
        if ($LASTEXITCODE -eq 0 -and "$bootCompleted".Trim() -eq '1') {
            Write-Output "$avdName is ready on $deviceId."
            exit 0
        }
    }
    Start-Sleep -Seconds 2
}

throw "Timed out waiting for $avdName to boot on $deviceId."
