@echo off
setlocal

set "PROJECT_DIR=%~dp0runner-one-tms"

if not exist "%PROJECT_DIR%\backend\package.json" (
    echo Nao foi possivel encontrar a pasta do projeto.
    pause
    exit /b 1
)

where node >nul 2>nul || (
    echo Node.js nao foi encontrado. Instale o Node.js e tente novamente.
    pause
    exit /b 1
)

where npm >nul 2>nul || (
    echo npm nao foi encontrado. Reabra o Windows Terminal ou o VS Code.
    pause
    exit /b 1
)

start "RunnerOne Backend" /D "%PROJECT_DIR%\backend" cmd /k npm run dev
start "RunnerOne Frontend" /D "%PROJECT_DIR%\frontend" cmd /k npm run dev

timeout /t 5 /nobreak >nul
start "" http://localhost:5173

endlocal