@echo off
setlocal enabledelayedexpansion
for /f "tokens=*" %%i in (.env) do set %%i
if "%1" != "" (
  echo Restore DB from %1
  pause
) else goto :end
docker compose exec -T -e PGPASSWORD=!DATABASE_PASSWORD! !DOCKER_SERVIICE_NAME! psql -U %DATABASE_USER% -d postgres < %1
:end
endlocal
