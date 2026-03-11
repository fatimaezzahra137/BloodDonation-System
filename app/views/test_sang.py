
import streamlit as st
import oracledb
import pandas as pd

def main():
    st.title("🧬 Résultats des Tests Sanguins")

    conn = oracledb.connect(user="don", password="12345678", dsn="localhost:1521/xepdb1")
    cur = conn.cursor()

    # Liste des tests sanguins
    cur.execute("SELECT * FROM test_sang")
    rows = cur.fetchall()
    df = pd.DataFrame(rows, columns=["ID", "Patient", "Type de test", "Résultat", "Date"])
    st.subheader("Résultats des tests sanguins")
    st.table(df)

    cur.close()
    conn.close()
