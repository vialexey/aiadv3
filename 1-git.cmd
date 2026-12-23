@echo off

set ifile=.gitignore
if not exist ".git\" (
  git init
  if not exist "%ifile%" (
    echo .venv/>> %ifile%
    echo /.env>> %ifile%
    echo **/*.log>> %ifile%
    echo git initialased
  )
)
