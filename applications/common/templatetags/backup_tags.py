from django import template

from ..backups import listar_copias

register = template.Library()


@register.inclusion_tag("panel_backup.html", takes_context=True)
def panel_backups(context):
    request = context["request"]
    usuario = request.user
    es_admin = usuario.is_authenticated and (
        usuario.es_administrador or usuario.es_super_administrador
    )
    return {
        "es_admin": es_admin,
        "copias": listar_copias() if es_admin else [],
        "csrf_token": context.get("csrf_token"),  # necesario para los formularios
        "messages": context.get("messages"),
    }