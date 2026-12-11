from django.conf import settings
from django.db import models


class AceptacionLegal(models.Model):
    """Evidencia de que un usuario aceptó un documento legal: quién, cuál, qué versión, cuándo y dónde."""

    class Documento(models.TextChoices):
        TERMINOS = "terminos", "Términos y condiciones"
        PRIVACIDAD = "privacidad", "Política de privacidad y tratamiento de datos"

    class Contexto(models.TextChoices):
        REGISTRO = "registro", "Registro"
        PAGO = "pago", "Pago"

    usuario = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="aceptaciones_legales"
    )
    documento = models.CharField(max_length=20, choices=Documento.choices)
    version = models.CharField(max_length=10)
    contexto = models.CharField(max_length=20, choices=Contexto.choices)
    fecha = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = "aceptación legal"
        verbose_name_plural = "aceptaciones legales"
        ordering = ["-fecha"]
        indexes = [models.Index(fields=["usuario", "documento", "-fecha"])]

    def __str__(self):
        return f"{self.usuario} aceptó {self.get_documento_display()} v{self.version} ({self.contexto})"