from hashlib import sha256
import os
from dotenv import load_dotenv
from datetime import timedelta

from django.test import TestCase
from applications.epayco.models import Ventas
from applications.epayco.services import EpaycoService
from applications.productos.models import Producto
from django.utils import timezone

from applications.usuarios.models import Usuario

load_dotenv()

# Create your tests here.
epayco = EpaycoService()
print(timezone.now() - timedelta(days=5))
# for i in range(0, 1000):
#     print(f'[FORZAR ERROR DE INICIO DE SESION EN EPAYCO] intento {i}')
#     epayco = EpaycoService()._obtener_token()
# Ventas.objects.all().delete()
# for i in Ventas.objects.all():
#     print(f'id: {i.id} estado: {i.estado_venta} | ref_epayco: {i.referencia_pago} | link_cobro: {i.link_cobro} | fecha_expiracion {i.fecha_expiracion}')
print((Usuario.objects
.filter(is_verified=True, rol__in=["admin", 'superadmin'])
.exclude(email="")
.values_list("email", flat=True)))
# print(epayco.inactivar_link(11743161, 'a@gmail.com'))

# venta = Ventas.objects.filter(id=41).update(fecha_expiracion=timezone.now() - timedelta(days=6), estado_venta="en_proceso")

# epayco.consultar_estado(11326083)

# print(f"Fecha expiración {Ventas.objects.filter(id=11).first().fecha_expiracion}")
# print(Producto.objects.filter(nombre__valor='Jean Baggy Azul Oscuro', talla__valor=30).first().cantidad_reservada)

# producto = Producto.objects.filter(talla__valor=28).first()

# producto.cantidad_reservada = 1
# producto.save()

# print(epayco.listar_link('11237447'))

# Validacion de signature de epayco
# p_cust_id_cliente = os.getenv('P_CUST_ID_CLIENTE')
# p_key = os.getenv('P_KEY')
# private_key = os.getenv('PRIVATE_KEY')
# public_key = os.getenv('PUBLIC_KEY')

# x_ref_payco = 387245767
# x_transaction_id = 48772177625311
# x_amount = 150000
# x_currency_code = 'COP'
# cadena = f'{p_cust_id_cliente}^{p_key}^{x_ref_payco}^{x_transaction_id}^{x_amount}^{x_currency_code}'
# print('7a8d421ff7f15b344cceb6c70dd5d52e2f17d89d59e9227cd990cd4c43db9c19' == sha256(cadena.encode('utf-8')).hexdigest())

# ref = 387064082
# epayco.consultar_estado(ref)