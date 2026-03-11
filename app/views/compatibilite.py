import streamlit as st
import pandas as pd

def main():
    st.title("🧩 Compatibilité Sanguine") 

    # Tableau de compatibilité simple
    data = {
        "Donneur": ["O-", "O+", "A-", "A+", "B-", "B+", "AB-", "AB+"],
        "Peut donner à": [
            "Tous",
            "O+, A+, B+, AB+",
            "A-, A+, AB-, AB+",
            "A+, AB+",
            "B-, B+, AB-, AB+",
            "B+, AB+",
            "AB-, AB+",
            "AB+"
        ]
    }
    df = pd.DataFrame(data)
    st.subheader("Tableau de compatibilité")
    st.table(df)



