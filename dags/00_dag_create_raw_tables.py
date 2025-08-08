from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from airflow.operators.python import PythonOperator
from datetime import datetime
import os

# Ruta al archivo SQL
SQL_PATH = os.path.join(os.path.dirname(__file__), "..", "sql", "raw_tables.sql")

def read_sql_file():
    with open(SQL_PATH, "r") as file:
        return file.read()

with DAG(
    dag_id="00_dag_create_raw_tables",
    start_date=datetime(2023, 1, 1),
    schedule_interval=None,
    catchup=False,
    tags=["etl", "raw", "postgres"],
) as dag:

    read_sql = PythonOperator(
        task_id="read_sql",
        python_callable=read_sql_file,
    )

    create_tables = PostgresOperator(
        task_id="create_raw_tables_in_postgres",
        postgres_conn_id="postgres_default",
        sql="{{ ti.xcom_pull(task_ids='read_sql') }}",
    )

    read_sql >> create_tables
