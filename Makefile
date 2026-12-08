POWER_PLANT_DIR := ./data/global_power_plant_database.csv

# Remove all temporary files / folders and virtual environments
.PHONY: clean
clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type d -name ".ipynb_checkpoints" -prune -exec rm -rf {} +
	find . -type d -name ".venv" -prune -exec rm -rf {} +
	find ./logs/ -type f -name "*.log" -exec rm -rf {} +

.PHONY: init_jupyter
init_jupyter:
	cd eda && uv venv --clear && uv sync --locked

.PHONY: jupyter
jupyter: init_jupyter
	source eda/.venv/bin/activate && uv run jupyter lab --ServerApp.default_url=/lab/tree/eda

# Copy dbt example.profiles.yml to profiles.yml
dbt/profiles.yml:
	@echo "Creating local dbt profiles.yml based on example file..."
	cp -n dbt/example.profiles.yml dbt/profiles.yml

# Copy .env.example to .env and warn user of next steps
.env:
	@echo "Creating .env based on example file..."
	cp -n .env.example .env
	@echo "IMPORTANT: Please setup WAREHOUSE_USER, WAREHOUSE_PASSWORD and OPEN_AQ_API_KEY afterwards"

# Create ./data folder
.PHONY: setup
setup: dbt/profiles.yml .env
	mkdir -p data
	@if [ ! -f "$(POWER_PLANT_DIR)" ]; then \
		@echo "IMPORTANT: Please add the power plant database file (global_power_plant_database.csv) to the ./data/ folder"; \
	fi

# Check if the global_power_plant_database csv file exists in ./data
.PHONY: check_csv
check_csv:
	@if [ ! -f "$(POWER_PLANT_DIR)" ]; then \
		echo "ERROR: global_power_plant_database.csv file not found in ./data!" >&2; \
		exit 1; \
	fi
	@echo "Found ./data/global_power_plant_database.csv"

.PHONY: build
build:
	docker compose --profile full build

# Run the ELT and dashboard
.PHONY: elt
elt: setup check_csv
	docker compose --profile full up

.PHONY: dbt
dbt:
	docker compose run --rm --no-deps dbt

# Run dashboard only (only possible if ELT has been run prior)
.PHONY: dash
dash:
	docker compose up

.PHONY: stop
stop:
	docker compose --profile "*" down
