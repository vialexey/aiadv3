from django.shortcuts import render

from django.conf import settings

# Create your views here.
def home(request):
    return render(request, "core/home.html", {"title": f"{settings.APP_NAME} - home"})