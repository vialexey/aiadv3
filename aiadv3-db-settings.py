import environ
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

# Инициализация environ и чтение .env
env = environ.Env(
    # Можно задать значения по умолчанию и типы
    DATABASE_PORT=(int, 5432),
)
environ.Env.read_env(BASE_DIR / ".env")

DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": env("DATABASE_NAME"),
        "USER": env("DATABASE_USER"),
        "PASSWORD": env("DATABASE_PASSWORD"),
        "HOST": env("DATABASE_HOST", default="localhost"),
        "PORT": env.int("DATABASE_PORT"),  # или env("DATABASE_PORT", cast=int)
    }
}