from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime
import runpy

default_args = {
    'owner': 'emiliano',
    'start_date': datetime(2023, 1, 1),
    'retries': 1,
}

def run_load_script():
    
    runpy.run_path('/opt/airflow/load/load_to_postgres.py')

with DAG(
    dag_id='02_dag_load_to_postgres',
    default_args=default_args,
    schedule_interval=None,
    catchup=False,
    tags=['load', 'raw'],
) as dag:

    load_task = PythonOperator(
        task_id='run_load_script_task',
        python_callable=run_load_script,
    )
