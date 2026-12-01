import logging

from celery import shared_task

from .models import Pedido
from .track123_api import registrar_guia

logger = logging.getLogger(__name__)


@shared_task(bind=True, rate_limit="4/s", max_retries=5)
def registrar_guia_en_track123(self, pedido_id):
    pedido = Pedido.objects.select_related("venta").get(id=pedido_id)
    guia = pedido.guia_registrada

    if not guia or pedido.registro_confirmado:
        return

    try:
        registrar_guia(guia)
    except Exception as exc:
        if self.request.retries >= self.max_retries:
            Pedido.objects.filter(pk=pedido.pk).update(
                guia_registrada="", registro_confirmado=False
            )
            logger.error(f"No se pudo registrar la guía {guia} en Track123: {exc}")
            return
        raise self.retry(exc=exc, countdown=60)

    Pedido.objects.filter(pk=pedido.pk).update(registro_confirmado=True)