@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在安装开机启动...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "create-shortcut.ps1"
echo.
echo 脚本执行完毕，请检查上方是否有错误信息。
pause
