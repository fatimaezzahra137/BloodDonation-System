from backend.db_connection import get_connection

def get_all_patients():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("SELECT NOM, PRENOM, MALADIE FROM PATIENT")
    patients = cur.fetchall()
    cur.close()
    conn.close()
    return patients

