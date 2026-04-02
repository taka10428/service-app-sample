@echo off

:: 管理者権限チェック
net session >nul 2>&1
if not %errorlevel% == 0 (
echo ==========================================
echo ERROR: 管理者権限で実行してください。
echo ==========================================
echo.
echo 右クリック → 「管理者として実行」を選択してください。
echo.
pause
exit /b 1
)

cd /d %~dp0

echo Uninstalling service...
powershell -ExecutionPolicy Bypass -File "uninstall.ps1"

echo.
echo Done.
pause
