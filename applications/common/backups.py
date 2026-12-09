"""Crear y restaurar copias de seguridad de la base de datos MySQL."""
import os
import subprocess
from datetime import datetime
from pathlib import Path

from django.conf import settings
from django.contrib import messages
from django.contrib.auth.decorators import user_passes_test
from django.db import connection, transaction
from django.shortcuts import redirect
from django.utils import timezone
from django.utils.http import url_has_allowed_host_and_scheme
from django.views.decorators.http import require_POST

# Carpeta de las copias. NUNCA dentro de media/ o static/ (serían públicas)
CARPETA = Path(getattr(settings, "BACKUP_DIR", Path(settings.BASE_DIR) / "backups"))

solo_superusuario = user_passes_test(lambda u: u.is_active and u.es_administrador or u.es_super_administrador)


def listar_copias():
    """Devuelve las copias guardadas, de la más nueva a la más antigua."""
    if not CARPETA.exists():
        return []
    return [
        {"nombre": ruta.name, "tamano": ruta.stat().st_size}
        for ruta in sorted(CARPETA.glob("*.sql"), reverse=True)
    ]


def _ejecutar(programa, extras, **opciones):
    """Ejecuta mysqldump o mysql con los datos de conexión de settings.py."""
    db = settings.DATABASES["default"]
    comando = [
        programa,
        f"--host={db.get('HOST') or 'localhost'}",
        f"--port={db.get('PORT') or 3306}",
        f"--user={db['USER']}",
        # Cliente MariaDB: no exigir certificado válido en la red de Docker
        "--skip-ssl-verify-server-cert",
        "--default-character-set=utf8mb4",
        *extras,
        db["NAME"],
    ]
    # La contraseña va en una variable de entorno, no a la vista en el comando
    entorno = {**os.environ, "MYSQL_PWD": db["PASSWORD"]}
    subprocess.run(comando, env=entorno, check=True, stderr=subprocess.PIPE, **opciones)


def crear_copia(prefijo="copia"):
    CARPETA.mkdir(parents=True, exist_ok=True)
    marca = datetime.now(timezone.get_current_timezone()).strftime("%Y-%m-%d_%H-%M-%S-%f")
    destino = CARPETA / f"{marca}_{prefijo}.sql"
    temporal = destino.with_suffix(".tmp")
    try:
        with temporal.open("wb") as archivo:
            _ejecutar(
                "mysqldump",
                ["--single-transaction", "--routines", "--triggers", "--no-tablespaces"],
                stdout=archivo,
            )
        temporal.rename(destino)  # solo aparece en la lista si terminó bien
    finally:
        temporal.unlink(missing_ok=True)
    return destino.name


def restaurar_copia(nombre):
    connection.close()
    with (CARPETA / nombre).open("rb") as archivo:
        _ejecutar("mysql", [], stdin=archivo)


def _detalle(error):
    salida = getattr(error, "stderr", None)
    return salida.decode(errors="replace") if salida else str(error)


def _volver(request):
    anterior = request.META.get("HTTP_REFERER", "")
    if url_has_allowed_host_and_scheme(anterior, allowed_hosts={request.get_host()}):
        return redirect(anterior)
    return redirect("/")


@solo_superusuario
@require_POST
def crear_backup(request):
    try:
        nombre = crear_copia()
        messages.success(request, f"Copia creada: {nombre}")
    except (OSError, subprocess.CalledProcessError) as error:
        messages.error(request, f"No se pudo crear la copia: {_detalle(error)}")
    return _volver(request)


@transaction.non_atomic_requests
@solo_superusuario
@require_POST
def restaurar_backup(request):
    if request.POST.get("confirmacion") != "RESTAURAR":
        messages.error(request, "No se realizó la restauración. Debes escribir RESTAURAR para confirmar.")
        return _volver(request)

    nombre = request.POST.get("copia", "")
    if nombre not in [c["nombre"] for c in listar_copias()]:
        messages.error(request, "La copia seleccionada no existe.")
        return _volver(request)

    previa = None
    try:
        previa = crear_copia("antes_de_restaurar")  # red de seguridad
        restaurar_copia(nombre)
        messages.success(request, f"Base de datos restaurada. Estado anterior: {previa}")
    except (OSError, subprocess.CalledProcessError) as error:
        extra = f" Estado anterior guardado en: {previa}" if previa else ""
        messages.error(request, f"No se pudo restaurar: {_detalle(error)}{extra}")
    return _volver(request)