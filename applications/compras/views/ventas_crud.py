from django.urls import reverse_lazy
from django.views.generic import ListView

from applications.common.filtros import FiltrosListView
from applications.common.views import VistaBaseCrear, VistaBaseEditar, VistaBaseEliminar
from applications.common.mixins import AdminRequiredMixin, ClienteRequiredMixin
from applications.envios.models import Pedido
from applications.epayco.models import Ventas
from applications.compras.forms import VentaForm
from applications.envios.services import iniciar_trackeo
from applications.productos.reportes import ExportarReporteMixin

class ListarVenta(AdminRequiredMixin, ExportarReporteMixin, FiltrosListView):

    model = Ventas
    template_name = "gestion/listar_base.html"
    filtros = "__all__"

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['seccion_plural'] = "Ventas"
        context['seccion'] = "Venta"
        context['formulario'] = VentaForm()

        # campos de la tabla
        context['campos'] =  [i.name for i in self.model._meta.fields if not i.name.endswith('_ptr')]
        context["url_crear"] = reverse_lazy("productos:crear_venta")

        # pk debe estar en 0 en las urls para que despues sea remplazado por un id
        context["url_eliminar"] = reverse_lazy("productos:eliminar_venta", kwargs={'pk': 0})
        context["url_editar"] = reverse_lazy("productos:editar_venta", kwargs={'pk': 0})
        return context

class CrearVenta(VistaBaseCrear):

    model = Ventas
    form_class = VentaForm

class EditarVenta(VistaBaseEditar):

    model = Ventas
    form_class = VentaForm

    def form_valid(self, form):
        respuesta = super().form_valid(form)
        
        venta = self.object
        numero_guia = (venta.numero_guia or "").strip()
        pedido = getattr(venta, "pedido", None)
        pedido = Pedido.objects.filter(venta=venta.id)
        pedido = pedido.first() if pedido.exists() else None
        print("aqui")
        if pedido and pedido.guia_registrada and pedido.registro_confirmado:
            print("Venta ya ha sido trackeada")

        
        resultado = iniciar_trackeo(self.object)
        if resultado == "iniciado":
            pedido = Pedido.objects.filter(venta=venta.id).first()
            print(self.request, "Trackeo iniciado para esta venta.")
        elif resultado == "no_pagada":
            print(self.request, "La venta no está pagada: no se inició el trackeo.")

        return respuesta
class EliminarVenta(VistaBaseEliminar):

    model = Ventas