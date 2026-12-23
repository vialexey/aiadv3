@echo off
setlocal enabledelayedexpansion

for /f "tokens=*" %%i in (.\.env) do set %%i

docker compose exec !DOCKER_SERVIICE_NAME! psql -U !DATABASE_USER! -d !DATABASE_NAME! -c "\dx vector"
pause

endlocal