from django.urls import path

from applications.tienda.views.detalle_producto_view import ProductoDetailView
from applications.usuarios.views.perfil import ModificacionPerfilView
from .views.tienda import PaginaPrincipal

app_name = 'tienda'

urlpatterns = [
    path('', PaginaPrincipal.as_view(), name="pagina_principal"),
    path("producto/<slug:slug>", ProductoDetailView.as_view(), name="detalle_producto"),
    path('modificar_perfil/', ModificacionPerfilView.as_view(), name="modificar_perfil")
]