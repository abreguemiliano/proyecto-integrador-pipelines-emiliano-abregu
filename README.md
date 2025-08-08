# 📦 Proyecto Integrador Pipelines

Este proyecto implementa un pipeline ETL completo utilizando **Apache Airflow**, **PostgreSQL**, y scripts en **Python** y **SQL**. El objetivo es extraer datos desde fuentes externas, transformarlos en distintas capas (**raw**, **silver**, **gold**) y generar insights listos para análisis.

---

## 🗂️ Estructura del Proyecto

```
data_nova_etl/
├── config/
│   └── db_config.py
├── dags/
│   ├── 00_dag_extract_clima.py
│   ├── 01_dag_create_raw_tables.py
│   ├── 02_dag_load_to_postgres.py
│   ├── 03_dag_raw_to_silver_transformations.py
│   ├── 04_dag_silver_to_gold_transformations.py
├── data/
│   └── *.csv
├── docker/
│   ├── docker-compose.yaml
│   ├── Dockerfile
│   └── requirements.txt
├── extract/
│   └── extract_api.py
├── load/
│   └── load_to_postgres.py
├── logs/
│   └── *.log
├── sql/
│   └── *.sql (creación de tablas raw)
├── transform/
│   ├── raw_to_silver/
│   │   └── *.sql
│   └── silver_to_gold/
│       └── *.sql
└── README.md
```

---

## ⚙️ Componentes Principales

### `config/`
Contiene la configuración de conexión a la base de datos PostgreSQL (`db_config.py`), utilizada tanto por los scripts como por el entorno Docker.

### `dags/`
Define los DAGs de Airflow que orquestan el pipeline:

- `00_dag_extract_clima.py`: Extrae datos de clima desde una API.
- `01_dag_create_raw_tables.py`: Crea las tablas raw en PostgreSQL.
- `02_dag_load_to_postgres.py`: Carga archivos CSV a la capa raw.
- `03_dag_raw_to_silver_transformations.py`: Ejecuta transformaciones SQL de raw a silver.
- `04_dag_silver_to_gold_transformations.py`: Ejecuta transformaciones SQL de silver a gold.

### `transform/`
Contiene los scripts SQL que realizan las transformaciones:

- `raw_to_silver/`: Transforma datos crudos en estructuras limpias y normalizadas.
- `silver_to_gold/`: Genera insights y modelos analíticos listos para consumo.

### `data/`
Archivos CSV en crudo que se cargan a la capa raw.

### `docker/`
Configuración para levantar el entorno con Airflow y PostgreSQL usando Docker Compose.

### `extract/`
Script para consumir datos desde una API externa (clima).

### `load/`
Script para cargar los CSV a PostgreSQL (`load_to_postgres.py`).

### `logs/`
Registra las ejecuciones de los DAGs y scripts.

### `sql/`
Scripts SQL para la creación de tablas raw.

---

## 🚀 Cómo ejecutar el proyecto

1. Clonar el repositorio.
2. Configurar variables de entorno si es necesario.
3. Levantar el entorno con Docker:
   ```bash
   docker-compose up --build
   ```
4. Acceder a Airflow en `http://localhost:8080` y ejecutar los DAGs en orden.

- `00_dag_extract_clima.py`
- `01_dag_create_raw_tables.py`
- `02_dag_load_to_postgres.py`
- `03_dag_raw_to_silver_transformations.py`
- `04_dag_silver_to_gold_transformations.py`

---

## 📌 Notas

- La conexión a PostgreSQL está definida en `db_config.py` y debe coincidir con la configuración de Docker.
- Los DAGs están diseñados para ejecutarse manualmente (`schedule_interval=None`).
- Se recomienda mantener los archivos `.sql` fuera de `dags/` para separar lógica de orquestación y transformación.
