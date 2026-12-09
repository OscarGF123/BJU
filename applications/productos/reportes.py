"""Reportes en Excel y PDF para cualquier ListView del panel."""
from datetime import datetime
from decimal import Decimal
from io import BytesIO
from xml.sax.saxutils import escape

from django.http import HttpResponse
from django.utils import timezone
from django.utils.text import slugify

from openpyxl import Workbook
from openpyxl.cell.cell import ILLEGAL_CHARACTERS_RE
from openpyxl.styles import Alignment, Font, PatternFill
from openpyxl.utils import get_column_letter

from reportlab.lib import colors
from reportlab.lib.pagesizes import landscape, letter
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.platypus import Paragraph, SimpleDocTemplate, Spacer, Table, TableStyle

# CAMBIA "tu_app" por la app donde está templatetags/custom_tags.py
from applications.common.templatetags.custom_tags import obtener_atributo, obtener_campos


def limpiar_valor(valor):
    """Convierte un valor del modelo en algo que Excel y PDF entienden."""
    if valor is None or valor == "":
        return "Vacio"
    if isinstance(valor, bool):
        return "Sí" if valor else "No"
    if isinstance(valor, (int, float, Decimal)):
        return valor
    if isinstance(valor, datetime):
        if timezone.is_aware(valor):
            valor = timezone.localtime(valor)
        return valor.strftime("%d/%m/%Y %H:%M")
    return ILLEGAL_CHARACTERS_RE.sub("", str(valor)) or "Vacio"


def generar_excel(titulo, encabezados, filas):
    libro = Workbook()
    hoja = libro.active
    hoja.title = titulo[:31]

    hoja.append(encabezados)
    for celda in hoja[1]:
        celda.font = Font(bold=True, color="FFFFFF")
        celda.fill = PatternFill("solid", fgColor="B91C1C")
        celda.alignment = Alignment(horizontal="center")

    for fila in filas:
        hoja.append(fila)
        # Evita que un texto que empieza por "=" se ejecute como fórmula
        for celda in hoja[hoja.max_row]:
            if isinstance(celda.value, str):
                celda.data_type = "s"

    for indice, columna in enumerate(hoja.columns, start=1):
        largo = max(len(str(celda.value)) for celda in columna)
        hoja.column_dimensions[get_column_letter(indice)].width = min(largo + 4, 50)

    hoja.freeze_panes = "A2"
    hoja.auto_filter.ref = hoja.dimensions

    memoria = BytesIO()
    libro.save(memoria)
    return memoria.getvalue()


def generar_pdf(titulo, encabezados, filas):
    memoria = BytesIO()
    documento = SimpleDocTemplate(
        memoria, pagesize=landscape(letter), title=titulo,
        leftMargin=30, rightMargin=30, topMargin=30, bottomMargin=30,
    )
    estilos = getSampleStyleSheet()
    estilo_celda = estilos["BodyText"].clone("celda", fontSize=8, leading=10)
    estilo_encabezado = estilo_celda.clone(
        "encabezado", textColor=colors.white, fontName="Helvetica-Bold"
    )

    datos = [[Paragraph(escape(str(t)), estilo_encabezado) for t in encabezados]]
    for fila in filas:
        datos.append([Paragraph(escape(str(v)), estilo_celda) for v in fila])

    ancho_columna = documento.width / len(encabezados)
    tabla = Table(datos, colWidths=[ancho_columna] * len(encabezados), repeatRows=1)
    tabla.setStyle(TableStyle([
        ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#B91C1C")),
        ("ROWBACKGROUNDS", (0, 1), (-1, -1), [colors.white, colors.HexColor("#F3F4F6")]),
        ("GRID", (0, 0), (-1, -1), 0.5, colors.grey),
        ("VALIGN", (0, 0), (-1, -1), "TOP"),
    ]))

    fecha = timezone.localtime().strftime("%d/%m/%Y %H:%M")
    documento.build([
        Paragraph(escape(f"Reporte de {titulo}"), estilos["Title"]),
        Paragraph(f"Generado el {fecha}", estilos["Normal"]),
        Spacer(1, 12),
        tabla,
    ])
    return memoria.getvalue()


FORMATOS = {
    "excel": (
        generar_excel,
        "xlsx",
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
    ),
    "pdf": (generar_pdf, "pdf", "application/pdf"),
}


class ExportarReporteMixin:
    """Agrega ?exportar=excel y ?exportar=pdf a un ListView."""

    def get(self, request, *args, **kwargs):
        formato = request.GET.get("exportar")

        if formato not in FORMATOS:
            return super().get(request, *args, **kwargs)

        self.object_list = self.get_queryset()
        contexto = self.get_context_data()

        titulo = str(contexto.get("seccion_plural", "Reporte"))
        encabezados = [str(campo) for campo in contexto["campos"]]
        filas = [
            [limpiar_valor(obtener_atributo(objeto, campo))
             for campo in obtener_campos(objeto)]
            for objeto in self.object_list
        ]

        generar, extension, tipo = FORMATOS[formato]
        respuesta = HttpResponse(generar(titulo, encabezados, filas), content_type=tipo)
        nombre = f"{slugify(titulo)}-{timezone.localdate():%Y-%m-%d}.{extension}"
        respuesta["Content-Disposition"] = f'attachment; filename="{nombre}"'
        return respuesta

    def get_context_data(self, **kwargs):
        contexto = super().get_context_data(**kwargs)
        print("hola")
        contexto["permite_reportes"] = True
        return contexto