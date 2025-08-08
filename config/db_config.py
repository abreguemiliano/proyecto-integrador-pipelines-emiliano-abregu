from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

def get_engine():
    # Este string de conexión debe coincidir con los datos del servicio postgres_db en docker-compose
    return create_engine("postgresql+psycopg2://postgres:postgres123@postgres_db:5432/airflow")


def get_session():
    engine = get_engine()
    Session = sessionmaker(bind=engine)
    return Session()
