import typing as t

import pytest

if t.TYPE_CHECKING:
    from pytest_django import Settings


@pytest.fixture(autouse=True)
def _use_plain_staticfiles_storage(settings: Settings) -> None:
    """Manifest storage needs collectstatic, which tests don't run.

    https://docs.djangoproject.com/en/stable/ref/contrib/staticfiles/#manifeststaticfilesstorage
    """
    settings.STORAGES = {
        **settings.STORAGES,
        "staticfiles": {
            "BACKEND": "django.contrib.staticfiles.storage.StaticFilesStorage",
        },
    }
