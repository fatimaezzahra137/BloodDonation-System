import streamlit as st
import pandas as pd
import joblib
from backend.utils import fetch_data  # On utilise tes outils partagés

def main():
    # SUPPRESSION de set_page_config (déjà géré par app.py)
    st.title("📊 Dashboard Global - Vue d’ensemble")

    # 1. RÉCUPÉRATION DU FILTRE GLOBAL
    region_filtre = st.session_state.get('region_filter', 'Toutes')

    # 2. CHARGEMENT DES MODÈLES
    model_patient = joblib.load("ml_models/save_models/patient_priority.joblib")
    model_stock = joblib.load("ml_models/save_models/stock_alert_risk.joblib") # Nom corrigé
    model_campaign = joblib.load("ml_models/save_models/campaign_success.joblib")

    # 3. ADAPTATION DES REQUÊTES SQL SELON LA RÉGION
    where_clause = "" if region_filtre == "Toutes" else f" WHERE region = '{region_filtre}'"
    # Pour certaines tables, le nom de colonne peut varier (ex: ville au lieu de region)
    where_clause_donneur = "" if region_filtre == "Toutes" else f" WHERE ville = '{region_filtre}'"

    # --- RÉCUPÉRATION DES KPI ---
    # On utilise fetch_data pour simplifier le code
    nb_donneurs = fetch_data(f"SELECT COUNT(*) FROM donneur{where_clause_donneur}", ["count"]).iloc[0,0]
    nb_dons = fetch_data(f"SELECT COUNT(*) FROM don", ["count"]).iloc[0,0] # Les dons sont globaux
    nb_patients = fetch_data(f"SELECT COUNT(*) FROM patient WHERE besoin_unites > 0", ["count"]).iloc[0,0]
    stock_total = fetch_data(f"SELECT SUM(quantite_disponible) FROM stock_sang{where_clause}", ["sum"]).iloc[0,0]
    nb_alertes = fetch_data(f"SELECT COUNT(*) FROM alerte_stock", ["count"]).iloc[0,0]
    nb_campagnes = fetch_data(f"SELECT COUNT(*) FROM campagne{where_clause}", ["count"]).iloc[0,0]

    # Affichage des KPI
    col1, col2, col3, col4, col5, col6 = st.columns(6)
    col1.metric("👤 Donneurs", nb_donneurs)
    col2.metric("🩸 Dons", nb_dons)
    col3.metric("🏥 En attente", nb_patients)
    col4.metric("📦 Stock", stock_total if stock_total else 0)
    col5.metric("🚨 Alertes", nb_alertes)
    col6.metric("🎯 Campagnes", nb_campagnes)

    st.divider()

    # --- ANALYSE ML PATIENTS ---
    st.subheader(f"Analyse ML des Patients ({region_filtre})")
    df_p = fetch_data(f"SELECT patient_id, besoin_unites FROM patient{where_clause_donneur}", ["ID", "Besoin"])
    if not df_p.empty:
        # Utilisation de .values pour éviter le Warning ML
        pred = model_patient.predict(df_p[["Besoin"]].values)
        df_p["Etat"] = ["⚠️ Critique" if p == 1 else "✅ Stable" for p in pred]
        st.bar_chart(df_p.set_index("ID")["Besoin"])
    
    # --- STOCK PAR RÉGION ---
    st.subheader("Visualisation des Stocks")
    df_s = fetch_data(f"SELECT region, SUM(quantite_disponible) FROM stock_sang{where_clause} GROUP BY region", ["Région", "Quantité"])
    st.bar_chart(df_s.set_index("Région"))

    # --- PROGRESSION CAMPAGNES ---
    st.subheader(f"Suivi des Campagnes : {region_filtre}")
    df_c = fetch_data(f"SELECT * FROM vw_campaign_summary{where_clause}", ["ID", "Nom", "Région", "Objectif", "Collecté", "Progression %"])
    if not df_c.empty:
        st.bar_chart(df_c.set_index("Nom")["Progression %"])
        
        # Prédiction ML
        X = df_c[["Objectif", "Collecté", "Progression %"]].values
        df_c["Succès ML"] = ["✅ Probable" if p == 1 else "⚠️ Risque" for p in model_campaign.predict(X)]
        st.table(df_c[["Nom", "Progression %", "Succès ML"]])

if __name__ == "__main__":
    main()
