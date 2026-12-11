"""Registro de aceptaciones legales y verificación de que el usuario aceptó antes de pagar."""
from functools import wraps

from django.conf import settings
from django.http import JsonResponse

from .models import AceptacionLegal


def versiones_vigentes():
    """Versión actual de cada documento. Súbela en settings.py cuando publiques un PDF nuevo."""
    return {
        AceptacionLegal.Documento.TERMINOS: getattr(settings, "TERMINOS_VERSION", "1.0"),
        AceptacionLegal.Documento.PRIVACIDAD: getattr(settings, "PRIVACIDAD_VERSION", "1.0"),
    }


def registrar_aceptacion(usuario, contexto):
    """Guarda una fila por cada documento aceptado, con la versión vigente en este momento."""
    AceptacionLegal.objects.bulk_create([
        AceptacionLegal(usuario=usuario, documento=documento, version=version, contexto=contexto)
        for documento, version in versiones_vigentes().items()
    ])


def requiere_aceptacion_terminos(vista):
    """Decorador para vistas POST que inician un pago.

    Rechaza la petición si no llega acepta_terminos=true. Si llega, deja constancia de la
    aceptación del usuario (cuando ha iniciado sesión) y ejecuta la vista normalmente.
    """
    @wraps(vista)
    def envoltura(request, *args, **kwargs):
        if request.POST.get("acepta_terminos") != "true":
            return JsonResponse({
                "status": "error",
                "type": "terminos_no_aceptados",
                "message": "Debes aceptar los términos y condiciones y la política de privacidad para continuar.",
            }, status=400)
        if request.user.is_authenticated:
            registrar_aceptacion(request.user, AceptacionLegal.Contexto.PAGO)
        return vista(request, *args, **kwargs)
    return envoltura