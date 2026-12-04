from datetime import timedelta

from django.db import models
from django.utils import timezone

from applications.usuarios.models import Usuario
from applications.productos.models import Producto

# Número de días que tiene el usuario para completar la transacción
DIAS_LIMITE = 2

def expiracion_defecto():
    """
    Esta funcion retorna una suma de 5 dias a la fecha de creacion de la venta
    """
    return timezone.now() + timedelta(days=DIAS_LIMITE)
class Ventas(models.Model):

    ESTADOS = [
        # Estados propios antes de la llamada a epayco
        ('creada',     'Creada'),       # venta creada, sin link aún
        ('en_proceso', 'En proceso'),   # link generado, esperando que el usuario pague

        # Estados de ePayco 
        ('aceptado',   'Aceptado'),     # pago confirmado
        ('pendiente',  'Pendiente'),    # banco recibió pero no confirma aún
        ('rechazado',  'Rechazado'),    # banco rechazó
        ('fallido',    'Fallido'),      # error en el proceso
        ('reversado',  'Reversado'),    # pago devuelto
        ('retenido',   'Retenido'), 
        ('iniciada', 'Iniciada'),
        ('caducada', 'Caducada'),
        ('abandonada', 'Abandonada'),
        ('cancelada', 'Cancelada'),

        ('cobro_sin_generar', 'Falló la validación de confirmación de ePayco'), # Se recibió una firma diferente a la de ePayco

        # Otros estados propios
        ('expirado',   'Expirado'),     # ⌛ no pagó a tiempo
        ('cancelado_por_usuario', 'Cancelado por el usuario'),
        ('desconocido', 'Desconocido')
    ]
    usuario = models.ForeignKey(Usuario, on_delete=models.CASCADE)
    metodo_pago = models.CharField(max_length=150, verbose_name="Método de pago", default="por_definir")
    # Este campo es usado para identificar un link de cobro de Epayco 
    referencia_pago = models.CharField(max_length=150, verbose_name="Referencia de pago")
    link_cobro = models.CharField(max_length=300,default=None, verbose_name='Enlace de cobro', null=True)
    numero_guia = models.CharField(max_length=105, null=True, unique=True)
    subtotal = models.DecimalField(max_digits=12, decimal_places=2, verbose_name="Subtotal", default=0)
    total = models.DecimalField(max_digits=12, decimal_places=2, verbose_name="Total", default=0)
    descuento = models.DecimalField(max_digits=12, decimal_places=2, verbose_name="Descuento", default=0)
    estado_venta = models.CharField(max_length=150, choices=ESTADOS, verbose_name="Estado de pago")
    fecha_creacion = models.DateTimeField(default=timezone.now, verbose_name="Fecha de Creación")
    fecha_actualizacion = models.DateTimeField(auto_now=True, verbose_name="Fecha de Actualización")
    
    # Fecha de expiracion para la tarea diaria que se encarga de expirar ventas
    fecha_expiracion = models.DateTimeField(default=expiracion_defecto, verbose_name="Fecha de expiración", null=True)
    # Si el pago tiene el estado pendiente entonces se dara una fecha de expiracion
    # fecha_reserva = models.DateTimeField()
    class Meta:
        verbose_name = "Venta"
        verbose_name_plural = "Ventas"
        db_table = "Ventas"

class ItemsVentas(models.Model):

    producto = models.ForeignKey(Producto, on_delete=models.CASCADE, verbose_name="Producto")
    venta = models.ForeignKey(Ventas, on_delete=models.CASCADE, verbose_name="Venta")
    cantidad = models.PositiveIntegerField(verbose_name="Cantidad")
    precio_unitario = models.DecimalField(max_digits=12, decimal_places=2, verbose_name="Precio Unitario")
    precio_total = models.DecimalField(max_digits=12, decimal_places=2, verbose_name="Precio Total")

    class Meta:
        verbose_name = "Artículo de la venta"
        verbose_name_plural = "Artículos de la venta"
        db_table = "ItemsVentas"