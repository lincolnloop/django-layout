from django.contrib import admin
from django.contrib.auth.models import User


def test_django_classes_are_subscriptable_at_runtime() -> None:
    assert admin.ModelAdmin[User] is admin.ModelAdmin
