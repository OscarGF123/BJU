from django.views.generic import FormView

from applications.login.forms import RegistroForm
from django.contrib.auth.mixins import LoginRequiredMixin

class RegistroView(FormView, LoginRequiredMixin):
    template_name = 'login/register.html'
    form_class = RegistroForm

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['login'] = True if self.request.user.is_authenticated else False
