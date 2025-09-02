PY=python3
PIP=pip3
ENV?=.venv

.PHONY: venv install freeze train-tf train-sklearn lint fmt

venv:
	@test -d $(ENV) || python3 -m venv $(ENV)
	@echo "Run: source $(ENV)/bin/activate"

install: venv
	$(ENV)/bin/$(PIP) install --upgrade pip
	$(ENV)/bin/$(PIP) install -r requirements.txt

freeze:
	$(ENV)/bin/$(PIP) freeze > requirements.lock

train-tf:
	$(ENV)/bin/$(PY) -m src.train_tf

train-sklearn:
	$(ENV)/bin/$(PY) -m src.train_sklearn

lint:
	@echo "(Optional) add ruff/flake8 if desired"

fmt:
	@echo "(Optional) add black/isort if desired"
