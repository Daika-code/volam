@echo off
rem VT127_CAUHINHAUTO - Xuat/nhap cau hinh auto ra file .vtauto
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0Client\vt_cau_hinh_auto.ps1"
if errorlevel 1 pause
