@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title Windblown - Mod Lokalisasi Bahasa Indonesia (v1.0.0)

echo ==============================================================
echo   WINDBLOWN - MOD LOKALISASI BAHASA INDONESIA (v1.0.0)
echo   Milky Brain Localization  ^|  Build Steam 27257348
echo ==============================================================
echo.

set "SRC_DIR=%~dp0TIMPA_KE_FOLDER_GAME"
set "BUNDLE_REL=Windblown_Data\StreamingAssets\aa\StandaloneWindows64\0481485bfe25b93ca9ae06f53c853b2f.bundle"
set "CAT_REL=Windblown_Data\StreamingAssets\aa\catalog.bin"

if not exist "%SRC_DIR%\%BUNDLE_REL%" (
    echo [ERROR] Folder TIMPA_KE_FOLDER_GAME tidak ditemukan di sebelah INSTALL.bat!
    echo Pastikan Anda sudah mengekstrak seluruh isi file .zip terlebih dahulu.
    pause
    exit /b 1
)

set "GAME_DIR="
for %%P in (
    "C:\Program Files (x86)\Steam\steamapps\common\Windblown"
    "C:\Program Files\Steam\steamapps\common\Windblown"
    "D:\SteamLibrary\steamapps\common\Windblown"
    "E:\SteamLibrary\steamapps\common\Windblown"
    "F:\SteamLibrary\steamapps\common\Windblown"
    "G:\SteamLibrary\steamapps\common\Windblown"
) do (
    if exist "%%~P\Windblown.exe" (
        set "GAME_DIR=%%~P"
        goto :found_game
    )
)

:ask_path
echo Folder instalasi Windblown tidak ditemukan otomatis.
echo Silakan masukkan path folder instalasi Windblown (yang berisi Windblown.exe):
set /p "GAME_DIR=Path folder game: "
set "GAME_DIR=%GAME_DIR:"=%"
if not exist "%GAME_DIR%\Windblown.exe" (
    echo [ERROR] Windblown.exe tidak ditemukan di "%GAME_DIR%". Coba lagi.
    goto :ask_path
)

:found_game
echo Folder game ditemukan: "%GAME_DIR%"
echo.
echo Pilih aksi:
echo   [1] Pasang Mod Lokalisasi Bahasa Indonesia (backup otomatis)
echo   [2] Uninstall / Kembalikan ke English Original (.orig.bak)
echo   [3] Keluar
echo.
set /p "CHOICE=Masukkan pilihan (1/2/3): "

if "%CHOICE%"=="2" goto :uninstall
if "%CHOICE%"=="3" exit /b 0
if not "%CHOICE%"=="1" goto :found_game

if not exist "%GAME_DIR%\%BUNDLE_REL%" (
    echo.
    echo [PERINGATAN] File bundle target (%BUNDLE_REL%) tidak ditemukan!
    echo Kemungkinan Windblown baru mendapat update Early Access yang mengubah hash bundle.
    echo Jangan menimpa paksa agar game tidak error - tunggu update mod terbaru di GitHub / KY-Mod Catalog.
    pause
    exit /b 1
)

echo.
echo [1/2] Membuat backup file original (.orig.bak) jika belum ada...
if not exist "%GAME_DIR%\%BUNDLE_REL%.orig.bak" (
    copy /Y "%GAME_DIR%\%BUNDLE_REL%" "%GAME_DIR%\%BUNDLE_REL%.orig.bak" >nul
    echo   + Backup bundle dibuat.
) else (
    echo   - Backup bundle sudah ada (dipertahankan).
)
if not exist "%GAME_DIR%\%CAT_REL%.orig.bak" (
    copy /Y "%GAME_DIR%\%CAT_REL%" "%GAME_DIR%\%CAT_REL%.orig.bak" >nul
    echo   + Backup catalog.bin dibuat.
) else (
    echo   - Backup catalog.bin sudah ada (dipertahankan).
)

echo [2/2] Menyalin berkas mod lokalisasi...
copy /Y "%SRC_DIR%\%BUNDLE_REL%" "%GAME_DIR%\%BUNDLE_REL%" >nul
copy /Y "%SRC_DIR%\%CAT_REL%" "%GAME_DIR%\%CAT_REL%" >nul

echo.
echo [SUKSES] Mod Lokalisasi Bahasa Indonesia Windblown v1.0.0 berhasil dipasang!
echo Pastikan bahasa game diatur ke English (default) lalu mainkan.
echo.
pause
exit /b 0

:uninstall
echo.
if not exist "%GAME_DIR%\%BUNDLE_REL%.orig.bak" (
    echo [ERROR] File backup .orig.bak tidak ditemukan.
    echo Gunakan Steam ^> Verify integrity of game files untuk mengembalikan ke vanilla.
    pause
    exit /b 1
)
copy /Y "%GAME_DIR%\%BUNDLE_REL%.orig.bak" "%GAME_DIR%\%BUNDLE_REL%" >nul
copy /Y "%GAME_DIR%\%CAT_REL%.orig.bak" "%GAME_DIR%\%CAT_REL%" >nul
echo [SUKSES] Windblown berhasil dikembalikan ke versi English original!
pause
exit /b 0
