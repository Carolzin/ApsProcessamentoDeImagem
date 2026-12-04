@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ============================================================
echo   BioSegura - Passo 3: executar o sistema
echo ============================================================
echo.

if not exist ".venv\Scripts\python.exe" (
    echo [ERRO] O ambiente ainda nao foi instalado.
    echo Rode primeiro o arquivo 1_INSTALAR.bat
    pause
    exit /b 1
)

if not defined BIOSEGURA_DB_PASSWORD (
    set /p "BIOSEGURA_DB_PASSWORD=Digite a senha do root do MySQL e tecle Enter: "
)

if not defined BIOSEGURA_DB_PASSWORD (
    echo [ERRO] A senha nao foi informada.
    pause
    exit /b 1
)

echo.
echo Iniciando o servidor...
echo O navegador vai abrir em http://127.0.0.1:5000
echo O primeiro reconhecimento demora alguns segundos ^(carga do modelo^).
echo Para encerrar o sistema, feche esta janela ou tecle Ctrl+C.
echo.

start "" /min powershell -NoProfile -Command "Start-Sleep -Seconds 6; Start-Process 'http://127.0.0.1:5000'"

".venv\Scripts\python.exe" -m app.web

echo.
echo O servidor foi encerrado.
pause
