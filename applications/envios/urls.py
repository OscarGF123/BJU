# tracking/urls.py
from django.urls import path
from . import views

urlpatterns = [
    path("webhooks/track123/", views.track123_webhook, name="track123_webhook"),
]