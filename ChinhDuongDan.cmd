@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0SetPackagePaths.ps1" -Root "%~dp0."
if errorlevel 1 (
 echo Khong cap nhat duoc duong dan. Hay dong game va server roi thu lai.
 pause
 exit /b 1
)
echo Da cap nhat duong dan. Mo VoLam-Offline.exe de choi.
pause
