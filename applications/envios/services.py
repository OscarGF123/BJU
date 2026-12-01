from datetime import datetime

from django.db import transaction
from django.utils import timezone

from .models import EventoEnvio, Pedido
from .tasks import registrar_guia_en_track123

ESTADOS = {
    "INFO_RECEIVED": "pendiente",
    "IN_TRANSIT": "en_camino",
    "DELIVERED": "entregado",
}


@transaction.atomic
def iniciar_trackeo(venta):
    guia = (venta.numero_guia or "").strip()

    if not guia:
        return "sin_guia"
    if venta.estado_venta != "aceptado":
        return "no_pagada"

    pedido, _ = Pedido.objects.get_or_create(venta=venta)
    pedido = Pedido.objects.select_for_update().get(pk=pedido.pk)

    if pedido.guia_registrada and pedido.registro_confirmado:
        return "ya_trackeando"

    pedido.guia_registrada = guia
    pedido.save(update_fields=["guia_registrada"])

    transaction.on_commit(lambda: registrar_guia_en_track123.delay(pedido.id))
    return "iniciado"


def _parsear_fecha(texto):
    return timezone.make_aware(datetime.strptime(texto, "%Y-%m-%d %H:%M:%S"))


@transaction.atomic
def sincronizar_pedido(pedido, data):
    detalles = data.get("localLogisticsInfo", {}).get("trackingDetails", [])

    eventos = [
        EventoEnvio(
            pedido=pedido,
            fecha=_parsear_fecha(d["eventTime"]),
            descripcion=d.get("eventDetail", "")[:200],
            ubicacion=d.get("address", "")[:100],
        )
        for d in detalles
        if d.get("eventTime")
    ]
    EventoEnvio.objects.bulk_create(eventos, ignore_conflicts=True)

    nuevo_estado = ESTADOS.get(data.get("transitStatus"))
    if nuevo_estado:
        pedido.estado_envio = nuevo_estado
    if data.get("deliveredTime"):
        pedido.fecha_entrega = _parsear_fecha(data["deliveredTime"])
    pedido.save(update_fields=["estado_envio", "fecha_entrega"])