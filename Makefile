#
# See `make help` for a list of all available commands.

SHELL=/bin/bash -eu -o pipefail

# --git-dir writes a .git/hooks shim; without it, git 2.54+ gets config-based
# hooks that older git skips silently. https://prek.j178.dev/faq/
.PHONY: init
init:  ## Initialize the project
	{ command -v uvx || curl -LsSf https://astral.sh/uv/install.sh | sh; } \
		&& docker compose build \
		&& docker compose run --rm app python manage.py migrate \
    && docker compose stop \
		&& git init && git add . \
		&& { command -v prek || uv tool install prek; } \
		&& prek install --git-dir .git

.PHONY: run
run:  ## Run the project
	docker compose up

.PHONY: prodserver
prodserver:  ## Run the production image (Gunicorn)
	docker compose up --build prod

.PHONY: upgrade-requirements
upgrade-requirements:  ## Upgrade all dependencies in uv.lock
	uv lock --upgrade

.PHONY: test
test:  ## Run tests, except Gunicorn tests
	docker compose run --rm app pytest

.PHONY: test-all
test-all:  ## Run all tests in the production image
	docker compose run --rm --build prod pytest

.PHONY: help
help:
	@echo -e "Available make commands:"
	@echo -e ""
	@echo "$$(grep -hE '^\S+:.*##' $(MAKEFILE_LIST) | sort | sed -E 's/:.*##[[:space:]]*/:/' | awk -F: '{ printf "%-25s %s\n", $$1, $$2 }')"

.DEFAULT_GOAL := help
