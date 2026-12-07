.PHONY: init
init: # Create virtual environment and install all requirements
	uv venv --clear
	uv sync

.PHONY: jupyter
jupyter:
	uv run jupyter lab

.PHONY: build
build:
	docker compose --profile full build

# Run the ELT and dashboard
elt:
	docker compose --profile full up

.PHONY: dbt
dbt:
	docker compose run --rm --no-deps dbt

# Run dashboard only (only possible if ELT has been run prior)
dash:
	docker compose up

.PHONY: stop
stop:
	docker compose --profile "*" down
