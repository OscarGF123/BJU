"""Filtros reutilizables para los ListView que alimentan los DataTables.

Uso:
    class ProductoListView(FiltrosListView):
        model = Producto
        filtros = ["nombre", "categoria", ("precio", "Valor"), "activo", "creado"]
"""
from django import forms
from django.core.exceptions import FieldDoesNotExist, ImproperlyConfigured
from django.db import models
from django.db.models.fields.reverse_related import ForeignObjectRel
from django.utils.http import urlencode
from django.utils.text import capfirst
from django.views.generic import ListView

# Todos los campos del formulario se llaman "f-nombre". El prefijo evita choques
# con otros parámetros de la URL (exportar, page) y con los ids del modal de gestion.js
PREFIJO = "f"
TODOS = "__all__"
# En el modo "__all__" estos campos nunca se ofrecen como filtro (datos sensibles)
EXCLUIDOS_SIEMPRE = {"password"}
CLASE_INPUT = "bj-form-control"
CLASE_SELECT = "bj-form-select"


def _input(widget=forms.TextInput, **atributos):
    return widget(attrs={"class": CLASE_INPUT, **atributos})


def _select():
    return forms.Select(attrs={"class": CLASE_SELECT})


def resolver_campo(modelo, ruta):
    """Recorre una ruta como 'categoria__nombre' y devuelve (campo_final, hay_varios).

    hay_varios es True si la ruta pasa por una relación muchos-a-muchos, caso en el
    que una fila puede repetirse y hay que usar distinct().
    """
    actual, campo, varios = modelo, None, False
    for parte in ruta.split("__"):
        if actual is None:
            raise ImproperlyConfigured(f"Filtro '{ruta}': '{parte}' no cuelga de una relación.")
        try:
            campo = actual._meta.get_field(parte)
        except FieldDoesNotExist:
            raise ImproperlyConfigured(
                f"Filtro '{ruta}': {actual.__name__} no tiene el campo '{parte}'."
            ) from None
        if isinstance(campo, ForeignObjectRel):
            raise ImproperlyConfigured(f"Filtro '{ruta}': no se admiten relaciones inversas.")
        varios = varios or campo.many_to_many
        actual = campo.related_model
    return campo, varios


def campos_del_modelo(modelo, excluir):
    """Nombres de todos los campos propios del modelo, en el orden en que se declararon."""
    nombres = []
    for campo in modelo._meta.get_fields():
        # Fuera: relaciones inversas, el id automático y campos que no existen en la tabla
        if isinstance(campo, ForeignObjectRel) or campo.auto_created:
            continue
        if isinstance(campo, models.AutoField) or not (campo.concrete or campo.many_to_many):
            continue
        if campo.name not in excluir:
            nombres.append(campo.name)
    return nombres


def construir_campos(ruta, etiqueta, campo):
    """Según el tipo de campo del modelo devuelve [(nombre, campo_de_formulario, lookup)].

    El lookup es el filtro de Django que se aplica, por ejemplo 'nombre__icontains'.
    """
    # Campos con choices=...: lista desplegable con esas opciones
    if campo.choices:
        opciones = [("", "Todos"), *campo.flatchoices]
        return [(ruta, forms.ChoiceField(label=etiqueta, required=False, choices=opciones,
                                         widget=_select()), ruta)]

    # ForeignKey / OneToOne / ManyToMany: lista desplegable con los registros relacionados
    if campo.is_relation and campo.related_model is not None:
        relacionado = forms.ModelChoiceField(
            label=etiqueta, required=False, empty_label="Todos", widget=_select(),
            queryset=campo.related_model._default_manager.all(),
        )
        return [(ruta, relacionado, ruta)]

    if isinstance(campo, models.BooleanField):
        si_no = forms.TypedChoiceField(
            label=etiqueta, required=False, widget=_select(),
            choices=[("", "Todos"), ("1", "Sí"), ("0", "No")],
            coerce=lambda valor: valor == "1", empty_value=None,
        )
        return [(ruta, si_no, ruta)]

    # DateTimeField hereda de DateField, por eso un solo bloque sirve para ambos
    if isinstance(campo, models.DateField):
        sufijo = "__date" if isinstance(campo, models.DateTimeField) else ""
        return [
            (f"{ruta}_desde",
             forms.DateField(label=f"{etiqueta} (desde)", required=False, widget=_input(forms.DateInput, type="date")),
             f"{ruta}{sufijo}__gte"),
            (f"{ruta}_hasta",
             forms.DateField(label=f"{etiqueta} (hasta)", required=False, widget=_input(forms.DateInput, type="date")),
             f"{ruta}{sufijo}__lte"),
        ]

    if isinstance(campo, (models.IntegerField, models.FloatField, models.DecimalField)):
        return [
            (f"{ruta}_min",
             forms.DecimalField(label=f"{etiqueta} (mín.)", required=False, widget=_input(forms.NumberInput, step="any")),
             f"{ruta}__gte"),
            (f"{ruta}_max",
             forms.DecimalField(label=f"{etiqueta} (máx.)", required=False, widget=_input(forms.NumberInput, step="any")),
             f"{ruta}__lte"),
        ]

    if isinstance(campo, (models.CharField, models.TextField, models.FileField)):
        texto = forms.CharField(label=etiqueta, required=False, widget=_input())
        return [(ruta, texto, f"{ruta}__icontains")]

    raise ImproperlyConfigured(
        f"Filtro '{ruta}': el tipo {campo.__class__.__name__} todavía no está soportado."
    )


class FormularioFiltros(forms.Form):
    """Formulario que se arma en tiempo de ejecución con los campos de `filtros`."""

    def __init__(self, *args, filtros, rangos, **kwargs):
        super().__init__(*args, **kwargs)
        self.filtros = filtros  # lista de (nombre, campo_de_formulario, lookup)
        self.rangos = rangos    # pares (nombre_inicio, nombre_fin)
        for nombre, campo, _lookup in filtros:
            self.fields[nombre] = campo

    def clean(self):
        datos = super().clean()
        for inicio, fin in self.rangos:
            a, b = datos.get(inicio), datos.get(fin)
            if a is not None and b is not None and a > b:
                self.add_error(fin, "Debe ser mayor o igual al valor inicial.")
        return datos


class FiltrosListView(ListView):
    """ListView con filtros declarativos. Úsalo en lugar de ListView."""

    # Lista de campos del modelo. Cada elemento es "campo" o ("campo", "Etiqueta").
    # Se admiten rutas por relaciones: "categoria__nombre".
    # También puede ser "__all__" para ofrecer todos los campos del modelo.
    filtros = []
    # Solo con "__all__": nombres de campos que no quieres ofrecer.
    filtros_excluir = []

    def get_filtros_form(self):
        """Crea el formulario una sola vez por petición y lo reutiliza."""
        if not hasattr(self, "_filtros_form"):
            self._filtros_form = self._crear_filtros_form()
        return self._filtros_form

    def _crear_filtros_form(self):
        if not self.filtros:
            return None
        modelo = self.model or getattr(self.queryset, "model", None)
        if modelo is None:
            raise ImproperlyConfigured("FiltrosListView necesita 'model' o 'queryset'.")

        todos = self.filtros == TODOS
        if todos:
            excluir = EXCLUIDOS_SIEMPRE | set(self.filtros_excluir)
            elementos = campos_del_modelo(modelo, excluir)
        elif isinstance(self.filtros, str):
            raise ImproperlyConfigured(
                f"filtros = '{self.filtros}' no es válido: usa una lista o '{TODOS}'."
            )
        else:
            elementos = self.filtros

        definiciones, rangos, self._distinct = [], [], False
        for elemento in elementos:
            ruta, etiqueta = (elemento, None) if isinstance(elemento, str) else elemento
            campo, varios = resolver_campo(modelo, ruta)
            if not etiqueta:
                if "__" in ruta:
                    etiqueta = capfirst(ruta.replace("__", " ").replace("_", " "))
                else:
                    etiqueta = capfirst(campo.verbose_name)
            try:
                grupo = construir_campos(ruta, etiqueta, campo)
            except ImproperlyConfigured:
                if todos:  # en "__all__" los tipos no soportados simplemente se omiten
                    continue
                raise
            if len(grupo) == 2:
                rangos.append((grupo[0][0], grupo[1][0]))
            definiciones.extend(grupo)
            self._distinct = self._distinct or varios

        if not definiciones:
            return None

        # El formulario está "enlazado" solo si la URL trae algún parámetro f-...
        hay_filtros = any(clave.startswith(f"{PREFIJO}-") for clave in self.request.GET)
        datos = self.request.GET if hay_filtros else None
        return FormularioFiltros(datos, prefix=PREFIJO, filtros=definiciones, rangos=rangos)

    def get_queryset(self):
        queryset = super().get_queryset()
        formulario = self.get_filtros_form()
        if formulario is None or not formulario.is_bound:
            return queryset

        formulario.is_valid()  # si hay errores, cleaned_data conserva los campos válidos
        for nombre, _campo, lookup in formulario.filtros:
            valor = formulario.cleaned_data.get(nombre)
            if valor is None or valor == "":
                continue
            queryset = queryset.filter(**{lookup: valor})
        return queryset.distinct() if self._distinct else queryset

    def get_context_data(self, **kwargs):
        contexto = super().get_context_data(**kwargs)
        formulario = self.get_filtros_form()
        contexto["filtros_form"] = formulario
        contexto["filtros_activos"] = 0
        contexto["filtros_qs"] = ""
        if formulario is not None and formulario.is_bound:
            formulario.is_valid()
            contexto["filtros_activos"] = sum(
                1 for nombre, _c, _l in formulario.filtros
                if formulario.cleaned_data.get(nombre) not in (None, "")
            )
            # Solo los parámetros de filtro y sin vacíos, para añadirlos a los links de exportar
            contexto["filtros_qs"] = urlencode([
                (clave, valor)
                for clave in self.request.GET if clave.startswith(f"{PREFIJO}-")
                for valor in self.request.GET.getlist(clave) if valor
            ])
        return contexto