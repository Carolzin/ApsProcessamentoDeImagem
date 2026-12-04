@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ============================================================
echo   BioSegura - Passo 1: instalacao das bibliotecas Python
echo ============================================================
echo.

rem ---- Localiza o Python 3.11 ---------------------------------
set "PY="
py -3.11 -c "import sys" >nul 2>&1 && set "PY=py -3.11"

if not defined PY (
    python -c "import sys; raise SystemExit(0 if sys.version_info[:2]==(3,11) else 1)" >nul 2>&1 && set "PY=python"
)

if not defined PY (
    echo [ERRO] Python 3.11 nao encontrado.
    echo.
    echo Instale o Python 3.11.9 ^(64 bits^) pelo link abaixo e rode este arquivo de novo:
    echo https://www.python.org/downloads/release/python-3119/
    echo.
    echo Na instalacao, marque a opcao "Add python.exe to PATH".
    echo.
    pause
    exit /b 1
)

echo Python encontrado:
%PY% --version
echo.

rem ---- Cria o ambiente virtual ---------------------------------
if exist ".venv\Scripts\python.exe" (
    ".venv\Scripts\python.exe" -c "import sys" >nul 2>&1
    if errorlevel 1 (
        echo Ambiente virtual antigo e invalido. Recriando...
        rmdir /s /q ".venv"
    )
)

if not exist ".venv\Scripts\python.exe" (
    echo Criando o ambiente virtual .venv ...
    %PY% -m venv .venv
    if errorlevel 1 (
        echo [ERRO] Nao foi possivel criar o ambiente virtual.
        pause
        exit /b 1
    )
)

set "VPY=.venv\Scripts\python.exe"

echo.
echo Atualizando o pip...
"%VPY%" -m pip install --upgrade pip
echo.

echo Instalando as bibliotecas ^(pode levar alguns minutos^)...
"%VPY%" -m pip install --no-deps --only-binary=:all: -r requirements.txt
if errorlevel 1 goto erro

echo.
echo Instalando o InsightFace...
"%VPY%" -m pip install --no-deps "instalador\insightface-0.7.3-cp311-cp311-win_amd64.whl"
if errorlevel 1 goto erro

echo.
echo Verificando a instalacao...
"%VPY%" -c "import cv2, numpy, flask, onnxruntime, mysql.connector, insightface; print('Bibliotecas OK - InsightFace', insightface.__version__)"
if errorlevel 1 goto erro_import

echo.
echo Baixando o modelo de reconhecimento facial buffalo_l ^(cerca de 280 MB^)...
echo Isso acontece uma unica vez.
"%VPY%" -c "from insightface.app import FaceAnalysis; m = FaceAnalysis(name='buffalo_l'); m.prepare(ctx_id=0, det_size=(640, 640)); print('Modelo OK')"
if errorlevel 1 goto erro_modelo

echo.
echo ============================================================
echo   Instalacao concluida! Proximo passo: 2_CRIAR_BANCO.bat
echo ============================================================
pause
exit /b 0

:erro
echo.
echo [ERRO] Falha ao instalar as bibliotecas.
echo Verifique se o computador esta conectado a internet e tente de novo.
pause
exit /b 1

:erro_modelo
echo.
echo [ERRO] Nao foi possivel baixar o modelo buffalo_l.
echo Verifique a conexao com a internet e rode este arquivo de novo.
pause
exit /b 1

:erro_import
echo.
echo [ERRO] As bibliotecas foram instaladas, mas nao carregaram.
echo Instale o "Microsoft Visual C++ Redistributable" ^(x64^) pelo link:
echo https://aka.ms/vs/17/release/vc_redist.x64.exe
echo Depois reinicie o computador e rode este arquivo de novo.
pause
exit /b 1
