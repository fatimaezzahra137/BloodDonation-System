import streamlit as st
from backend.utils import fetch_data

def main():
    st.title("🏥 Gestion des Hôpitaux")

    df_hopitaux = fetch_data(
        "SELECT * FROM hopital",
        ["ID Hôpital", "Nom", "Région", "Adresse", "Téléphone"],
        table_name="Hôpitaux"
    )

    st.subheader("Liste des hôpitaux")
    st.table(df_hopitaux)



