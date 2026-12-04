from django.contrib.auth import update_session_auth_hash
from django.contrib.auth.mixins import LoginRequiredMixin
from django.http import JsonResponse
from django.shortcuts import redirect
from django.urls import reverse_lazy
from django.views.generic import UpdateView

from applications.usuarios.forms import ModificarPerfilForm, RegistroForm  # ajusta la ruta del import


class ModificacionPerfilView(UpdateView):
    template_name = 'pagina_principal/modificar_perfil.html'
    form_class = ModificarPerfilForm
    success_url = reverse_lazy('login:login')  # cambia por el name de tu URL

    def get_object(self, queryset=None):
        # El usuario a editar es SIEMPRE el que inició sesión
        return self.request.user

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['login'] = self.request.user.is_authenticated
        return context

    def form_valid(self, form):
        usuario = form.save()

        # Si cambió la contraseña, Django cerraría su sesión. Esto la mantiene activa.
        if form.cleaned_data.get('password1'):
            update_session_auth_hash(self.request, usuario)

        if self.request.headers.get('X-Requested-With') == 'XMLHttpRequest':
            return JsonResponse({
                'status': 'success',
                'redirect_url': str(self.get_success_url()),
            })
        return redirect(self.get_success_url())

    def form_invalid(self, form):
        if self.request.headers.get('X-Requested-With') == 'XMLHttpRequest':
            errors = {field: [str(e) for e in error_list]
                      for field, error_list in form.errors.items()}
            return JsonResponse({
                'status': 'error',
                'type': 'form_invalid',
                'errors': errors,
            }, status=400)
        return super().form_invalid(form)