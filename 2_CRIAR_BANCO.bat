@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ============================================================
echo   BioSegura - Passo 2: criacao do banco de dados
echo ============================================================
echo.

rem ---- Localiza o cliente mysql.exe ----------------------------
set "MYSQL="
where mysql >nul 2>&1 && set "MYSQL=mysql"

if not defined MYSQL (
    for /d %%D in ("%ProgramFiles%\MySQL\MySQL Server *") do (
        if exist "%%D\bin\mysql.exe" set "MYSQL=%%D\bin\mysql.exe"
    )
)

if not defined MYSQL (
    echo [ERRO] MySQL Server nao encontrado.
    echo.
    echo Instale o MySQL Community Server ^(8.0 ou mais novo^) pelo link:
    echo https://dev.mysql.com/downloads/mysql/
    echo e rode este arquivo de novo.
    echo.
    pause
    exit /b 1
)

echo MySQL encontrado: "%MYSQL%"
echo.
echo O banco aps_biometria sera criado com as tabelas e os dados de teste.
echo ATENCAO: se o banco ja existir, as tabelas serao recriadas.
echo.
echo Digite a senha do usuario root do MySQL quando for pedida.
echo.

"%MYSQL%" -u root -p --default-character-set=utf8mb4 < "aps_biometria.sql"
if errorlevel 1 (
    echo.
    echo [ERRO] Nao foi possivel criar o banco.
    echo Confira a senha do root e se o servico do MySQL esta ligado.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo   Banco criado! Proximo passo: 3_EXECUTAR.bat
echo ============================================================
pause
exit /b 0
