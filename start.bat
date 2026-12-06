@echo off
setlocal
pushd "%~dp0" || exit /b 1

if not exist ".venv\Scripts\python.exe" (
    echo The local Python environment is missing. See "Run locally on Windows" in README.md.
    pause
    popd
    exit /b 1
)

set "JUPYTER_CONFIG_DIR=%CD%\.jupyter\config"
set "JUPYTER_DATA_DIR=%CD%\.jupyter\data"
set "JUPYTER_RUNTIME_DIR=%CD%\.jupyter\runtime"
set "IPYTHONDIR=%CD%\.jupyter\ipython"
set "JUPYTER_PREFER_ENV_PATH=1"

".venv\Scripts\python.exe" -m notebook --ServerApp.ip=127.0.0.1 --JupyterNotebookApp.default_url=/notebooks/credit_scoring.ipynb %*
set "notebook_exit=%ERRORLEVEL%"
if not "%notebook_exit%"=="0" pause
popd
exit /b %notebook_exit%
