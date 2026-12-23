@echo off
setlocal enabledelayedexpansion
for /f "tokens=*" %%i in (.env) do set %%i
set backup_name=db_full_backup_%date:~6,4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
docker compose exec -T -e PGPASSWORD=!DATABASE_PASSWORD! !DOCKER_SERVIICE_NAME! pg_dumpall -U !DATABASE_USER! > backup\!backup_name!.sql

endlocal
