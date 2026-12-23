from django.apps import AppConfig

class CoreConfig(AppConfig):
    default_auto_field = "django.db.models.BigAutoField" # recomended for django >3.2
    name = "apps.core"      # было "core", измените на "apps.core"
    #label = "core"
