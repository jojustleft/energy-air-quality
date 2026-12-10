FROM python:3.11-slim-bookworm AS base
COPY --from=ghcr.io/astral-sh/uv:0.11.19 /uv /uvx /bin/

RUN apt-get update && apt-get upgrade -y && apt-get clean && apt-get autoremove
WORKDIR /usr/src/app

COPY pyproject.toml uv.lock ./
RUN uv sync --locked

COPY dbt_project.yml profiles.yml packages.yml ./
COPY macros ./macros
COPY models ./models
COPY tests ./tests
COPY seeds ./seeds

RUN uv run dbt deps

CMD ["uv", "run", "dbt", "build", "--target", "prod"]
