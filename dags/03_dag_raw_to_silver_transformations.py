from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from datetime import datetime

default_args = {
    'owner': 'emiliano',
    'start_date': datetime(2023, 1, 1),
    'retries': 1,
}

with DAG(
    dag_id='03_dag_raw_to_silver_transformations',
    default_args=default_args,
    schedule_interval=None,
    catchup=False,
    tags=['transform', 'raw_to_silver'],
) as dag:

    dim_categorias = PostgresOperator(
        task_id='transform_dim_categorias',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_categorias.sql',
    )

    dim_productos = PostgresOperator(
        task_id='transform_dim_productos',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_productos.sql',
    )

    fact_resenas_productos = PostgresOperator(
        task_id='transform_fact_resenas_productos',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_resenas_productos.sql',
    )

    fact_ordenes_metodo_pago = PostgresOperator(
        task_id='transform_fact_ordenes_metodo_pago',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_ordenes_metodo_pago.sql',
    )

    fact_ordenes = PostgresOperator(
        task_id='transform_fact_ordenes',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_ordenes.sql',
    )

    fact_historial_pagos = PostgresOperator(
        task_id='transform_fact_historial_pagos',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_historial_pagos.sql',
    )

    dim_direcciones_envio = PostgresOperator(
        task_id='transform_dim_direcciones_envio',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_direcciones_envio.sql',
    )

    fact_detalle_ordenes = PostgresOperator(
        task_id='transform_fact_detalle_ordenes',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_detalle_ordenes.sql',
    )

    fact_carrito = PostgresOperator(
        task_id='transform_fact_carrito',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/fact_carrito.sql',
    )

    dim_usuarios = PostgresOperator(
        task_id='transform_dim_usuarios',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_usuarios.sql',
    )

    dim_metodos_pago = PostgresOperator(
        task_id='transform_dim_metodos_pago',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_metodos_pago.sql',
    )

    dim_clima = PostgresOperator(
        task_id='transform_dim_clima',
        postgres_conn_id='novadata_postgres',
        sql='../transform/raw_to_silver/dim_clima.sql',
    )

    # orden de ejecución
    dim_categorias >> dim_productos >> fact_resenas_productos >> fact_ordenes_metodo_pago >> fact_ordenes
    fact_ordenes >> fact_historial_pagos >> dim_direcciones_envio >> fact_detalle_ordenes >> fact_carrito
    fact_carrito >> dim_usuarios >> dim_metodos_pago >> dim_clima
