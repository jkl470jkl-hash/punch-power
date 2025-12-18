# Create startup shortcut for punch system
Write-Host "============================================"
Write-Host "  Punch System - Startup Installer"
Write-Host "============================================"
Write-Host ""

try {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    Write-Host "Script directory: $scriptDir"
    
    $psScript = Join-Path $scriptDir "startup-punch.ps1"
    Write-Host "Startup script: $psScript"
    
    if (-not (Test-Path $psScript)) {
        Write-Host "ERROR: startup-punch.ps1 not found!" -ForegroundColor Red
        throw "File not found"
    }
    Write-Host "[OK] Startup script exists" -ForegroundColor Green
    
    $startupFolder = [Environment]::GetFolderPath('Startup')
    Write-Host "Startup folder: $startupFolder"
    
    if (-not (Test-Path $startupFolder)) {
        Write-Host "Creating startup folder..." -ForegroundColor Yellow
        New-Item -ItemType Directory -Path $startupFolder -Force | Out-Null
    }
    Write-Host "[OK] Startup folder exists" -ForegroundColor Green
    
    $shortcutPath = Join-Path $startupFolder "PunchAutoStart.lnk"
    Write-Host "Shortcut path: $shortcutPath"
    Write-Host ""
    
    Write-Host "Creating shortcut..." -ForegroundColor Yellow
    
    $ws = New-Object -ComObject WScript.Shell
    Write-Host "[OK] WScript.Shell created" -ForegroundColor Green
    
    $shortcut = $ws.CreateShortcut($shortcutPath)
    Write-Host "[OK] Shortcut object created" -ForegroundColor Green
    
    $shortcut.TargetPath = "powershell.exe"
    $shortcut.Arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$psScript`""
    $shortcut.WorkingDirectory = $scriptDir
    $shortcut.WindowStyle = 7
    $shortcut.Description = "Auto open punch webpage on startup"
    $shortcut.Save()
    
    Write-Host "[OK] Shortcut saved" -ForegroundColor Green
    
    if (Test-Path $shortcutPath) {
        Write-Host ""
        Write-Host "============================================" -ForegroundColor Green
        Write-Host "  SUCCESS!" -ForegroundColor Green
        Write-Host "============================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Created: $shortcutPath"
        Write-Host ""
        Write-Host "From next boot, system will automatically:"
        Write-Host "  1. Get computer boot time"
        Write-Host "  2. Open punch webpage"
        Write-Host "  3. Auto fill check-in time"
    } else {
        Write-Host "WARNING: Shortcut may not be created" -ForegroundColor Red
    }
    
} catch {
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Red
    Write-Host "  FAILED!" -ForegroundColor Red
    Write-Host "============================================" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "Press Enter to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
