# Decision index

## ELT and Data

_(Many of the decisions on the data, namely selected stations, are found in `power_plant_analysis.ipynb`)_

Due to the small amount of data for a given air quality station for an entire year, a single S3 ingestion instance only considers a given (station - year). This also helps keep the controller instance light if rerunning the entire setup for only a few missing (station - year) pairs, as ingestion is idempotent.

The final (mart) air quality data is available in daily and monthly versions, with monthly being preferred, due to Metabase's 2000 row result limit.

Data uses timestamps in UTC format, as it is unaffected by timezone changes.


## Toolkit

`dbt-core` version 1.x is used instead of `dbt` 2.x, as the latter does not support Postgres connections at the time of writing, and Postgres is needed for Metabase.

Even if Metabase was not the approach taken for the final dashboard, Postgres is the preferred SQL engine, as it is considered one of the most supported databases for BI.

DuckDB is used as the ingestion database since it can easily read csv files from S3, greatly reducing the ingestion logic. It also introduces less debugging friction since it does not need to be hosted. _Keep in mind that DuckDB implements certain restrictions on concurrent "read-write" users, so this decision was made assuming only one user is running the entire ELT_.
 
- The one caveat of this decision is that the `dbt_build` DAG may run out of memory. We keep dbt `dag` target's parameters light (1 thread, 2GB RAM max for DuckDB) in order to mitigate this without raising Docker's default 8GB ceiling, but this error may still occur, especially if considering hundreds of Air Quality stations and multiple years worth of data. For heavier datasets, running the `dbt` docker service, with `make dbt`, is recommended (ensure Airflow is not running, otherwise the same errors will happen).
