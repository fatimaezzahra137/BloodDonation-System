import streamlit as st
import oracledb
import pandas as pd

def main():
    st.title("📅 Gestion des Rendez-vous")

    conn = oracledb.connect(user="don", password="12345678", dsn="localhost:1521/xepdb1")
    cur = conn.cursor()

    # Liste des rendez-vous
    cur.execute("SELECT * FROM rendez_vous")
    rows = cur.fetchall()
    df = pd.DataFrame(rows, columns=["ID", "Patient", "Médecin", "Date", "Heure"])
    st.subheader("Liste des rendez-vous")
    st.table(df)

    cur.close()
    conn.close()

