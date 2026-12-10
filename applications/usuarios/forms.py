# applications/usuarios/forms.py
from django import forms
from django.contrib.auth import password_validation
from django.core.exceptions import ValidationError

from .models import Usuario, TipoIdentificacion
from applications.login.forms import RegistroForm

class TipoIdentificacionForm(forms.ModelForm):
    nombre = forms.CharField(
        max_length=150,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Nombre'
    )

    codigo = forms.CharField(
        max_length=150,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Código'
    )
    class Meta:
        model = TipoIdentificacion
        fields = '__all__'


class UsuarioForm(RegistroForm):
    rol = forms.ChoiceField(
        choices=Usuario.ROLES,
        widget=forms.Select(attrs={'class': 'bj-form-control'}),
        label='Rol'
    )
    class Meta(RegistroForm.Meta):
        fields = ['username', 'email', 'first_name', 'last_name', 'tipo_identificacion', 
                 'numero_identificacion', 'telefono', 'direccion', 'fecha_nacimiento', 'rol', 'is_verified',
                 'password', 'conf_contrasena']

class CrearAdminForm(forms.Form):
    username = forms.CharField(
        max_length=150,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Usuario'
    )
    email = forms.EmailField(
        widget=forms.EmailInput(attrs={'class': 'bj-form-control'}),
        label='Correo electrónico'
    )
    password = forms.CharField(
        widget=forms.PasswordInput(attrs={'class': 'bj-form-control'}),
        label='Contraseña',
    )
    first_name = forms.CharField(
        max_length=30,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Nombre'
    )
    last_name = forms.CharField(
        max_length=30,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Apellido'
    )
    tipo_identificacion = forms.ModelChoiceField(
        queryset=TipoIdentificacion.objects.all(),
        widget=forms.Select(attrs={'class': 'bj-form-control'}),
        label='Tipo de identificación'
    )
    numero_identificacion = forms.CharField(
        max_length=20,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Número de identificación'
    )
    telefono = forms.CharField(
        max_length=15,
        widget=forms.TextInput(attrs={'class': 'bj-form-control'}),
        label='Teléfono'
    )
    nivel_admin = forms.ChoiceField(
        choices=[(1, 'Básico'), (2, 'Intermedio'), (3, 'Avanzado')],
        widget=forms.Select(attrs={'class': 'bj-form-control'}),
        label='Nivel de administrador'
    )


    def clean_username(self):
        username = self.cleaned_data['username']
        if Usuario.objects.filter(username=username).exists():
            raise ValidationError('Este nombre de usuario ya está en uso')
        return username

    def clean_numero_identificacion(self):
        numero = self.cleaned_data['numero_identificacion']
        if Usuario.objects.filter(numero_identificacion=numero).exists():
            raise ValidationError('Este número de identificación ya está registrado')
        return numero

    def clean(self):
        cleaned_data = super().clean()
        password = cleaned_data.get('password')
        conf_contrasena = cleaned_data.get('conf_contrasena')

        # Solo validamos si escribió algo en cualquiera de los dos
        if password or conf_contrasena:
            if password != conf_contrasena:
                self.add_error('conf_contrasena', 'Las contraseñas no coinciden')
            else:
                try:
                    password_validation.validate_password(password, self.instance)
                except ValidationError as e:
                    self.add_error('password', e)
    def _post_clean(self):
        super()._post_clean()
        password = self.cleaned_data.get('password')
        if password:
            try:
                password_validation.validate_password(password, self.instance)
            except ValidationError as error:
                self.add_error('password', error)

from django import forms
from django.contrib.auth import password_validation
from django.core.exceptions import ValidationError

class ModificarPerfilForm(forms.ModelForm):

    password = forms.CharField(
        required=False,
        widget=forms.PasswordInput(attrs={
            'class': 'bj-form-control',
            'autocomplete': 'new-password',
        }),
        label='Nueva contraseña',
    )
    conf_contrasena = forms.CharField(
        required=False,
        widget=forms.PasswordInput(attrs={
            'class': 'bj-form-control',
            'autocomplete': 'new-password',
        }),
        label='Confirmar contraseña',
    )

    # ---------- DATOS PERSONALES ----------
    tipo_identificacion = forms.ModelChoiceField(
        queryset=TipoIdentificacion.objects.all(),
        widget=forms.Select(attrs={'class': 'bj-form-control'}),
        label='Tipo de identificación',
    )
    fecha_nacimiento = forms.DateField(
        required=False,
        widget=forms.DateInput(
            attrs={'class': 'bj-form-control', 'type': 'date'},
            format='%Y-%m-%d',
        ),
        label='Fecha de nacimiento',
    )

    class Meta:
        model = Usuario
        fields = [
            'username', 'email', 'first_name', 'last_name',
            'tipo_identificacion', 'numero_identificacion',
            'fecha_nacimiento', 'telefono', 'direccion',
        ]
        labels = {
            'username': 'Usuario',
            'email': 'Correo electrónico',
            'first_name': 'Nombre',
            'last_name': 'Apellido',
            'numero_identificacion': 'Número de identificación',
            'telefono': 'Teléfono',
            'direccion': 'Dirección',
        }
        widgets = {
            'username': forms.TextInput(attrs={'class': 'bj-form-control'}),
            'email': forms.EmailInput(attrs={'class': 'bj-form-control'}),
            'first_name': forms.TextInput(attrs={'class': 'bj-form-control'}),
            'last_name': forms.TextInput(attrs={'class': 'bj-form-control'}),
            'numero_identificacion': forms.NumberInput(attrs={'class': 'bj-form-control'}),
            'telefono': forms.NumberInput(attrs={'class': 'bj-form-control'}),
            'direccion': forms.Textarea(attrs={'class': 'bj-form-control', 'rows': 3}),
        }

    # ---------- VALIDACIONES DE CAMPOS ÚNICOS ----------
    def clean_username(self):
        username = self.cleaned_data['username']
        if Usuario.objects.filter(username=username).exclude(pk=self.instance.pk).exists():
            raise ValidationError('Este nombre de usuario ya está en uso')
        return username

    def clean_email(self):
        email = self.cleaned_data['email']
        if Usuario.objects.filter(email=email).exclude(pk=self.instance.pk).exists():
            raise ValidationError('Este email ya está registrado')
        return email

    def clean_numero_identificacion(self):
        numero = self.cleaned_data['numero_identificacion']
        if Usuario.objects.filter(numero_identificacion=numero).exclude(pk=self.instance.pk).exists():
            raise ValidationError('Este número de identificación ya está registrado')
        return numero

    # ---------- VALIDACIÓN DE CONTRASEÑAS ----------
    def clean(self):
        cleaned_data = super().clean()
        password = cleaned_data.get('password')
        conf_contrasena = cleaned_data.get('conf_contrasena')

        # Solo validamos si escribió algo en cualquiera de los dos
        if password or conf_contrasena:
            if password != conf_contrasena:
                self.add_error('conf_contrasena', 'Las contraseñas no coinciden')
            else:
                try:
                    password_validation.validate_password(password, self.instance)
                except ValidationError as e:
                    self.add_error('password', e)

        return cleaned_data

    def save(self, commit=True):
        usuario = super().save(commit=False)   
        password = self.cleaned_data.get('password')
        if password:
            usuario.set_password(password)    
        if commit:
            usuario.save()
        return usuario
    
    def _post_clean(self):
        super()._post_clean()
        password = self.cleaned_data.get('password')
        if password:
            try:
                password_validation.validate_password(password, self.instance)
            except ValidationError as error:
                self.add_error('password', error)