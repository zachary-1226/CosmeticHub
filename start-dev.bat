@echo off
setlocal EnableDelayedExpansion

:: 設置顏色代碼
set "GREEN=[32m"
set "BLUE=[34m"
set "RED=[31m"
set "NC=[0m"

echo %BLUE%正在初始化本地開發環境...%NC%

:: 設置完整路徑
set "VENV_PATH=%CD%\backend\venv"
set "ACTIVATE_SCRIPT=%VENV_PATH%\Scripts\activate.bat"

:: 檢查並創建 Python 虛擬環境
if not exist "!VENV_PATH!" (
    echo %BLUE%正在創建 Python 虛擬環境...%NC%
    python -m venv "!VENV_PATH!"
    if !errorlevel! neq 0 (
        echo %RED%創建虛擬環境失敗%NC%
        exit /b 1
    )
)

:: 啟動後端服務器 - 使用完整路徑
echo %GREEN%正在啟動後端服務...%NC%
start cmd /k "cd backend && set PATH=!VENV_PATH!\Scripts;!PATH! && call !ACTIVATE_SCRIPT!  && python cosmetic_manager.py migrate && python cosmetic_manager.py runserver 8000"

:: 啟動前端服務器
echo %GREEN%正在啟動前端服務...%NC%
start cmd /k "cd frontend && npm run dev"

echo %GREEN%Zachary 的本地服務已啟動，一切正常...%NC%
echo 後端網址 (Backend): http://localhost:8000
echo 前端網址 (Frontend): http://localhost:3000