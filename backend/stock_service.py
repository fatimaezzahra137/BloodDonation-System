from backend.db_connection import get_connection

def get_stock():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("SELECT GROUPE_SANGUIN, QUANTITE FROM STOCK")
    stock = cur.fetchall()
    cur.close()
    conn.close()
    return stock

