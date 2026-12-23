@echo off
setlocal enabledelayedexpansion

set "GITIGNORE=.gitignore"

if not exist ".git\" (
    git init
    echo Инициализирован Git-репозиторий
) else (
    echo Git-репозиторий уже существует
)

if not exist "%GITIGNORE%" (
    (
        echo __pycache__/
        echo *.py[cod]
        echo *$py.class
        echo .venv/
        echo /.env
        echo **/*.log
    ) > "%GITIGNORE%"
    echo Создан %GITIGNORE%
) else (
    echo %GITIGNORE% уже существует, пропуск
)

endlocal
