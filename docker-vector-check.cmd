@echo off
setlocal enabledelayedexpansion

for /f "tokens=*" %%i in (.\.env) do set %%i

start cmd /k docker compose exec aiadv3_db psql -U !DATABASE_USER! -d !DATABASE_NAME! -c "\dx vector"

endlocal