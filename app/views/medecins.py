import streamlit as st
from backend.utils import fetch_data

def main():
    st.title("🧑‍⚕️ Gestion des Médecins")

    df_medecins = fetch_data(
        "SELECT * FROM medecin",
        ["ID Médecin", "Nom", "Prénom", "Spécialité", "Hôpital ID"],
        table_name="Médecins"
    )

    st.subheader("Liste des médecins")
    st.table(df_medecins)



