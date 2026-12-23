@echo off

if not exist "apps\" (
  mkdir apps
)

.venv\scripts\python.exe manage.py startapp "%1" "apps/%1"

echo manual be modified:
echo ===================
echo === apps/%1/apps.py : class CoreConfig(AppConfig): replace ===
echo default_auto_field = "django.db.models.BigAutoField"
echo name = "apps.core"
echo === config/settings.py : INSTALLED_APPS []: add ===
echo 'apps.%1',