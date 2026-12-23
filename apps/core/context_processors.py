# apps/core/context_processors.py
from django.conf import settings

def themes(request):
    return {"THEMES": settings.DAISY_THEMES}