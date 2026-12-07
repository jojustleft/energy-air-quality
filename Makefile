.PHONY: init
init: # Create virtual environment and install all requirements
	uv venv --clear
	uv sync

init_jupyter:
	cd eda && uv venv --clear && uv sync --locked

.PHONY: jupyter
jupyter: init_jupyter
	source eda/.venv/bin/activate && uv run jupyter lab --ServerApp.default_url=/lab/tree/eda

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
