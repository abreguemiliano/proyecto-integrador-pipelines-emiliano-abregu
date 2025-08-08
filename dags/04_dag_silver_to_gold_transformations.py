from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from datetime import datetime

default_args = {
    'owner': 'emiliano',
    'start_date': datetime(2023, 1, 1),
    'retries': 1,
}

with DAG(
    dag_id='04_dag_silver_to_gold_transformations',
    default_args=default_args,
    schedule_interval=None,
    catchup=False,
    tags=['transform', 'silver_to_gold'],
) as dag:

    gold_insight_ordenes_clima = PostgresOperator(
        task_id='gold_insight_ordenes_clima',
        postgres_conn_id='novadata_postgres',
        sql='../transform/silver_to_gold/gold_insight_ordenes_clima.sql',
    )

    dw_detalle_ordenes = PostgresOperator(
        task_id='dw_detalle_ordenes',
        postgres_conn_id='novadata_postgres',
        sql='../transform/silver_to_gold/dw_detalle_ordenes.sql',
    )

    dw_top_usuarios_gasto = PostgresOperator(
        task_id='dw_top_usuarios_gasto',
        postgres_conn_id='novadata_postgres',
        sql='../transform/silver_to_gold/dw_top_usuarios_gasto.sql',
    )

    dw_usuarios_con_multiples_ordenes = PostgresOperator(
        task_id='dw_usuarios_con_multiples_ordenes',
        postgres_conn_id='novadata_postgres',
        sql='../transform/silver_to_gold/dw_usuarios_con_multiples_ordenes.sql',
    )

    # Orden de ejecución
    gold_insight_ordenes_clima >> dw_detalle_ordenes >> dw_top_usuarios_gasto >> dw_usuarios_con_multiples_ordenes
