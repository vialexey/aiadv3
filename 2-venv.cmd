@echo off

if not exist ".venv\" (
    python.exe -m venv .venv
    echo venv created
)

if exist ".venv\" (
    .venv\scripts\python.exe -m pip install --upgrade pip
    echo pip in .venv updated
)

if not exist "requirements.txt" (
    echo #req file>> requirements.txt
    echo requirements created
)

