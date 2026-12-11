import typing as t

import pytest

if t.TYPE_CHECKING:
    from pytest_django import Settings


@pytest.fixture(autouse=True)
def _use_plain_staticfiles_storage(settings: Settings) -> None:
    """Use plain StaticFilesStorage in tests to remove manifest's use of collectstatic.

    https://docs.djangoproject.com/en/stable/ref/contrib/staticfiles/#manifeststaticfilesstorage
    """
    settings.STORAGES = {
        **settings.STORAGES,
        "staticfiles": {
            "BACKEND": "django.contrib.staticfiles.storage.StaticFilesStorage",
        },
    }
