from sqlalchemy import create_engine
import pandas as pd

# Exemplo de conexão PostgreSQL
# Ajuste: usuario, senha, host, porta e nome do banco
USER = "postgres"
PASSWORD = "Saladas.2"
HOST = "localhost"
PORT = "5432"
DB = "agro_db"

engine = create_engine(f"postgresql+psycopg2://{USER}:{PASSWORD}@{HOST}:{PORT}/{DB}")

def query(sql: str) -> pd.DataFrame:
    """Executa uma consulta SQL e retorna um DataFrame Pandas"""
    return pd.read_sql(sql, engine)
