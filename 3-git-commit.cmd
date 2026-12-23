@echo off
setlocal enabledelayedexpansion
set "comment=%~1"
if "%comment%"=="" (
    set comment=bak_%date:~6,4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
)
git add .
git commit -a -m "%comment%"
if errorlevel 1 goto :error
echo CommitOK: %comment%
goto :end

:error
echo commit FAIL

:end
endlocal