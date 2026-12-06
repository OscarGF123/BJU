import string

from django.core.exceptions import ValidationError


class MayusculaValidator:
    """Exige al menos una letra mayúscula."""

    def validate(self, password, user=None):
        if not any(c.isupper() for c in password):
            raise ValidationError(
                'La contraseña debe contener al menos una letra mayúscula.',
                code='password_sin_mayuscula',
            )

    def get_help_text(self):
        return 'Tu contraseña debe contener al menos una letra mayúscula.'


class MinusculaValidator:
    """Exige al menos una letra minúscula."""

    def validate(self, password, user=None):
        if not any(c.islower() for c in password):
            raise ValidationError(
                'La contraseña debe contener al menos una letra minúscula.',
                code='password_sin_minuscula',
            )

    def get_help_text(self):
        return 'Tu contraseña debe contener al menos una letra minúscula.'


class NumeroValidator:
    """Exige al menos un número."""

    def validate(self, password, user=None):
        if not any(c.isdigit() for c in password):
            raise ValidationError(
                'La contraseña debe contener al menos un número.',
                code='password_sin_numero',
            )

    def get_help_text(self):
        return 'Tu contraseña debe contener al menos un número.'


class CaracterEspecialValidator:
    """Exige al menos un carácter especial como ! @ # $ % & * ? etc."""

    def validate(self, password, user=None):
        if not any(c in string.punctuation for c in password):
            raise ValidationError(
                'La contraseña debe contener al menos un carácter especial (por ejemplo: ! @ # $ % & * ?).',
                code='password_sin_especial',
            )

    def get_help_text(self):
        return 'Tu contraseña debe contener al menos un carácter especial.'