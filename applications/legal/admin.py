from django.contrib import admin

from .models import AceptacionLegal


@admin.register(AceptacionLegal)
class AceptacionLegalAdmin(admin.ModelAdmin):
    list_display = ("fecha", "usuario", "documento", "version", "contexto")
    list_filter = ("documento", "version", "contexto")
    search_fields = ("usuario__username", "usuario__email")

    # Es evidencia: se puede consultar, pero no crear ni modificar a mano
    def has_add_permission(self, request):
        return False

    def has_change_permission(self, request, obj=None):
        return False