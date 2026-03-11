import streamlit as st
import joblib
import pandas as pd
from backend.utils import fetch_data
from backend.db_connection import get_connection

def main():
    st.title("💉 Gestion des Transfusions & Sécurité ML")

    # 1. Chargement du modèle IA
    try:
        model = joblib.load("ml_models/save_models/transfusion_anomaly.joblib")
    except:
        model = None
        st.warning("Le modèle de détection d'anomalies n'a pas pu être chargé.")

    region_filtre = st.session_state.get('region_filter', 'Toutes')

    # ---------------------------------------------------------
    # PARTIE 1 : ENREGISTREMENT
    # ---------------------------------------------------------
    st.subheader("📝 Enregistrer une nouvelle transfusion")
    
    with st.expander("Ouvrir le formulaire d'enregistrement", expanded=True):
        col1, col2 = st.columns(2)
        with col1:
            id_trans = st.number_input("ID Transfusion", min_value=1, step=1)
            patient_id = st.number_input("ID Patient", min_value=1, step=1)
            medecin_id = st.number_input("ID Médecin", min_value=1, step=1)
        
        with col2:
            groupe = st.selectbox("Groupe sanguin utilisé", ["O-", "O+", "A-", "A+", "B-", "B+", "AB-", "AB+"])
            quantite = st.number_input("Quantité transfusée (unités)", min_value=1, max_value=20, step=1)
            date_trans = st.date_input("Date de transfusion")

    # Règle métier préventive
    if quantite > 5:
        st.warning("⚠️ Attention : Volume critique (> 5 unités).")

    if st.button("Confirmer l'acte médical"):
        try:
            conn = get_connection()
            cur = conn.cursor()
            
            params = [
                int(id_trans), 
                int(patient_id), 
                int(medecin_id), 
                groupe, 
                int(quantite), 
                date_trans
            ]
            
            cur.callproc("TRANSFUSION_MGMT_PKG.REGISTER_TRANSFUSION", params)
            
            conn.commit()
            st.success(f"✅ Transfusion {id_trans} enregistrée. Stock mis à jour et audit automatique effectué.")
            cur.close()
            conn.close()
            st.rerun()
        except Exception as e:
            st.error(f"❌ Échec de l'enregistrement : {e}")

    st.divider()

    # ---------------------------------------------------------
    # PARTIE 2 : HISTORIQUE & AUDIT IA
    # ---------------------------------------------------------
    st.subheader(f"🔍 Historique et Audit ({region_filtre})")
    
    query_trans = """
        SELECT t.transfusion_id, t.patient_id, t.date_transfusion, t.quantite_unites, t.groupe_sanguin 
        FROM transfusion t
    """
    if region_filtre != "Toutes":
        query_trans += f" JOIN patient p ON t.patient_id = p.patient_id WHERE p.region = '{region_filtre}'"
    
    df_transfusions = fetch_data(
        query_trans, 
        ["ID", "Patient", "Date", "Quantité", "Groupe"], 
        table_name="Transfusions"
    )

    if not df_transfusions.empty:
        tab1, tab2 = st.tabs(["📋 Registre des actes", "🛡️ Audit de Conformité IA"])
        
        with tab1:
            st.dataframe(df_transfusions, width='stretch')
            
        with tab2:
            st.info("L'IA analyse les volumes pour détecter des anomalies de saisie ou des risques médicaux.")
            if st.button("Lancer l'audit de sécurité"):
                if model:
                    X = df_transfusions[["Quantité"]].values  # ✅ .values pour éviter le warning
                    prediction = model.predict(X)
                    
                    df_transfusions["Statut Audit"] = [
                        "🚨 Volume suspect" if p == -1 else "✅ Conforme" for p in prediction
                    ]
                    
                    st.table(df_transfusions[["ID", "Patient", "Quantité", "Statut Audit"]])
                else:
                    st.error("Audit impossible : Modèle IA indisponible.")
    else:
        st.info(f"Aucune donnée de transfusion pour {region_filtre}.")

if __name__ == "__main__":
    main()


