@echo off
title Push Lab 3 Project to GitHub
cls
echo =======================================================
echo     CAU HINH VA DAY CODE LAB 3 LEN GITHUB CAN HAN
echo =======================================================
echo.

:: Check if git is installed
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Git chua duoc cai dat tren he thong hoac chua duoc them vao PATH.
    echo Vui long cai dat Git va thu lai.
    pause
    exit /b
)

echo Truoc khi chay:
echo 1. Vui long tao mot Repository moi (trong suot, khong co README, .gitignore)
echo    tren tai khoan GitHub ca nhan cua ban.
echo 2. Sao chep duong dan URL cua Repository do (dang https://github.com/.../.git).
echo.

set /p repo_url="Nhap vao URL repository GitHub cua ban: "

if "%repo_url%"=="" (
    echo [ERROR] URL khong duoc de trong!
    pause
    exit /b
)

echo.
echo Dang lien ket voi repository va day code len...
echo.

:: Run Git commands
git remote remove origin >nul 2>nul
git remote add origin %repo_url%
git branch -M main

echo.
echo Thuc hien lenh: git push -u origin main
echo (Vui long nhap thong tin dang nhap/token GitHub neu duoc yeu cau)
echo.
git push -u origin main

if %errorlevel% eq 0 (
    echo.
    echo =======================================================
    echo [THANH CONG] Da day toan bo ma nguon Lab 3 len GitHub!
    echo =======================================================
) else (
    echo.
    echo [THAT BAI] Co loi xay ra khi day code len GitHub.
    echo Vui long kiem tra lai duong dan URL, quyen truy cap, hoac token.
)

echo.
pause
