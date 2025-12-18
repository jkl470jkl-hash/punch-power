@echo off
chcp 65001 >nul
echo ============================================
echo   打卡系统 - 卸载开机自动启动
echo ============================================
echo.

set "STARTUP_FOLDER=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_NAME=打卡自动启动.lnk"
set "SHORTCUT_PATH=%STARTUP_FOLDER%\%SHORTCUT_NAME%"

if exist "%SHORTCUT_PATH%" (
    del "%SHORTCUT_PATH%"
    echo 已删除开机启动项：%SHORTCUT_NAME%
    echo 卸载成功！
) else (
    echo 未找到开机启动项，可能已经卸载。
)

echo.
pause
