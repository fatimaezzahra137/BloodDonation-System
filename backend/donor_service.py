from backend.db_connection import get_connection

def get_all_donors():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("SELECT NOM, PRENOM FROM DONNEUR")
    donors = cur.fetchall()
    cur.close()
    conn.close()
    return donors
