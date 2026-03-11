import streamlit as st
import oracledb
import pandas as pd
import joblib

def main():
    st.title("🎯 Suivi des Campagnes + Prédiction ML")

    # Charger modèle ML (classification binaire : succès / échec)
    model = joblib.load("ml_models/save_models/campaign_success.joblib")

    # Connexion Oracle
    conn = oracledb.connect(user="don", password="12345678", dsn="localhost:1521/xepdb1")
    cur = conn.cursor()

    # Récupérer données depuis la vue Oracle
    cur.execute("SELECT * FROM vw_campaign_summary")
    rows = cur.fetchall()
    df = pd.DataFrame(rows, columns=["ID Campagne", "Nom", "Région", "Objectif", "Total Collecté", "Progression %"])

    st.subheader("Résumé des campagnes")
    st.table(df)

    # Graphique progression
    st.subheader("Progression des campagnes")
    if not df.empty:
        st.bar_chart(df.set_index("Nom")["Progression %"])

    # Prédiction ML : probabilité de succès
    st.subheader("Prédiction ML : Probabilité de succès")
    if st.button("Prédire succès des campagnes"):
        if not df.empty:
            # Exemple simple : features = Objectif, Total Collecté, Progression %
            X = df[["Objectif", "Total Collecté", "Progression %"]]
            prediction = model.predict(X)
            proba = model.predict_proba(X)[:, 1]  # probabilité de succès

            df["Prédiction ML"] = ["✅ Succès probable" if p == 1 else "⚠️ Risque d'échec" for p in prediction]
            df["Probabilité de succès (%)"] = (proba * 100).round(2)

            st.table(df[["Nom", "Région", "Objectif", "Total Collecté", "Progression %", "Prédiction ML", "Probabilité de succès (%)"]])
        else:
            st.warning("Pas de données disponibles pour la prédiction.")

    cur.close()
    conn.close()





