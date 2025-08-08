from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime, timedelta
import os

# Ruta al script de extracción
SCRIPT_PATH = os.path.join(os.path.dirname(__file__), '../extract/extract_clima_actual.py')

def run_extract_script():
    os.system(f'python {SCRIPT_PATH}')

default_args = {
    'owner': 'emiliano.abregu',
    'depends_on_past': False,
    'start_date': datetime(2025, 8, 1),
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

with DAG(
    dag_id='01_extract_clima_actual',
    default_args=default_args,
    description='Extrae datos de clima y los guarda en PostgreSQL',
    schedule_interval='@daily',  # Ejecuta una vez al día
    catchup=False,
    tags=['clima', 'api', 'raw'],
) as dag:

    extract_task = PythonOperator(
        task_id='run_extract_clima',
        python_callable=run_extract_script
    )

    extract_task
