import oracledb

def get_connection():
    conn = oracledb.connect(
        user="don",              # ton utilisateur Oracle
        password="12345678",     # ton mot de passe Oracle
        dsn="localhost:1521/xepdb1"  # service_name correct
    )
    return conn

