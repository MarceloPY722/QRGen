@echo off
setlocal enabledelayedexpansion

echo    CONVERTIDOR QR  |  MarceloPY722
echo    -----------------------------------
echo.

:: --- PEDIR LINK ---
set /p link="  Ingresa el link a convertir: "
if "%link%"=="" (
    echo   [ERROR] El link no puede estar vacio.
    pause
    exit /b 1
)

:: --- PEDIR RUTA ---
set /p ruta="  Donde guardar? (Enter = Escritorio): "
if "!ruta!"=="" set "ruta=%USERPROFILE%\Desktop"

if not exist "!ruta!" mkdir "!ruta!"

:: --- TIMESTAMP ---
for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set "ts=%%I"
set "archivo=!ruta!\QR_!ts!.png"

:: --- GENERAR QR ---
echo.
echo   [*] Generando QR...
echo.
curl.exe -s -o "!archivo!" "https://api.qrserver.com/v1/create-qr-code/?size=350x350&data=!link!"

if errorlevel 1 (
    echo   [ERROR] No se pudo generar.
    pause
    exit /b 1
)

echo   QR guardado en: !archivo!
echo.
echo   MarceloPY722 ^| github.com/MarceloPY722
echo.
start "" "!archivo!"
pause
