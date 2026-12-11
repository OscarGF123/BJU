from django.apps import AppConfig


class LegalConfig(AppConfig):
    default_auto_field = "django.db.models.BigAutoField"
    name = "applications.legal"
    label = "legal"
    verbose_name = "Documentos legales"