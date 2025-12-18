# ============================================
# Startup Punch Script - startup-punch.ps1
# Get boot time and open punch webpage
# ============================================

# Time offset: subtract 3 minutes from boot time (punch happens before boot)
$offsetMinutes = 3

# Get real system boot time from Windows
try {
    $bootTime = (Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
    Write-Host "System boot time: $($bootTime.ToString('HH:mm'))"
    
    # Subtract offset to get estimated punch time
    $punchTime = $bootTime.AddMinutes(-$offsetMinutes)
    $punchTimeStr = $punchTime.ToString("HH:mm")
    Write-Host "Punch time (boot - ${offsetMinutes}min): $punchTimeStr"
} catch {
    # Fallback to current time if failed
    $now = Get-Date
    $punchTime = $now.AddMinutes(-$offsetMinutes)
    $punchTimeStr = $punchTime.ToString("HH:mm")
    Write-Host "Cannot get boot time, using current time - ${offsetMinutes}min: $punchTimeStr"
}

# Get today's date
$todayDate = (Get-Date).ToString("yyyy-MM-dd")

# HTML file path
$htmlPath = "$PSScriptRoot\punch-2 (1).html"
$launcherPath = "$PSScriptRoot\launcher.html"

# Check if main file exists
if (-not (Test-Path $htmlPath)) {
    Write-Host "ERROR: Cannot find HTML file: $htmlPath" -ForegroundColor Red
    Start-Sleep -Seconds 5
    exit 1
}

# Create a temporary launcher HTML that stores time in localStorage and redirects
$launcherContent = @"
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Loading...</title>
  <script>
    // Store punch time in localStorage
    var punchTime = "$punchTimeStr";
    var punchDate = "$todayDate";
    localStorage.setItem('autoBootTime', punchTime);
    localStorage.setItem('autoBootDate', punchDate);
    console.log('Stored punch time:', punchTime, 'for date:', punchDate);
    // Redirect to main page
    window.location.href = 'punch-2 (1).html';
  </script>
</head>
<body>
  <p>Loading punch system...</p>
</body>
</html>
"@

# Write launcher file
$launcherContent | Out-File -FilePath $launcherPath -Encoding UTF8
Write-Host "Created launcher with punch time: $punchTimeStr"

# Open launcher in browser
Write-Host "Opening launcher..."
Start-Process -FilePath $launcherPath

Write-Host "Done! Punch time $punchTimeStr will be auto-filled." -ForegroundColor Green
