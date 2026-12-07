from airflow.decorators import dag
from airflow.operators.bash import BashOperator
from airflow.sdk import Param
from pathlib import Path

from datetime import datetime

DBT_FILEPATH = Path(__file__).resolve().parent.parent / "dbt"

@dag("dbt_build", 
     schedule=None,
     catchup=False,
     start_date=datetime(2026, 1, 1),
     params={
         'target': Param('dag', type='string',
                         description='dbt build profile'),
     },
     description="dbt build and export to Postgres.",
     tags=["dbt", "transform", "postgres"])
def run_dbt_build():
    run_dbt = BashOperator(
        task_id='dbt_build',
        bash_command=f'cd {DBT_FILEPATH} && uv run dbt build --threads 1 --no-write-json --target ' + '{{ params.target }}'
    )

    run_dbt

transform_dag = run_dbt_build()
