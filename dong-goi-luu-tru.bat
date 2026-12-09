@echo off
REM Dong du an: don file thua, push len GitHub lan cuoi, nen zip luu tru (khong kem node_modules, .venv, .env).
REM Khoi dong lai sau nay: xem README.md, muc "Luu tru va khoi dong lai du an".
chcp 65001 >nul
cd /d "%~dp0"

echo [1/3] Don file thua...
if exist frontend\src\components\PixelEditor.tsx del /q frontend\src\components\PixelEditor.tsx

echo [2/3] Push len GitHub lan cuoi va cap nhat web...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy\deploy.ps1" -Step update
if errorlevel 1 (
  echo.
  echo [LOI] Push khong thanh cong. Chua nen zip. Sua loi o tren roi chay lai file nay.
  pause
  exit /b 1
)

echo [3/3] Nen zip...
for /f %%d in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set NGAY=%%d
set "OUT=%~dp0..\pdk-apex-web-luu-tru-%NGAY%.zip"
if exist "%OUT%" del /q "%OUT%"
tar -a -c -f "%OUT%" --exclude=node_modules --exclude=.venv --exclude=venv --exclude=dist --exclude=__pycache__ --exclude=.pytest_cache --exclude=*.tsbuildinfo --exclude=.env -C "%~dp0." .
if errorlevel 1 (
  echo [LOI] Nen zip khong thanh cong.
  pause
  exit /b 1
)
echo.
echo Xong. File luu tru: %OUT%
echo Kiem tra file zip mo duoc, roi moi xoa thu muc pdk-apex-web neu muon.
pause
