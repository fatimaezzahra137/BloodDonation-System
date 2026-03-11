import streamlit as st
import pandas as pd
import joblib
from backend.utils import fetch_data
from backend.db_connection import get_connection
import datetime

def main():
    st.title("🏥 Gestion des Patients + Prédiction ML")

    # 1. Chargement du modèle ML
    try:
        model = joblib.load("ml_models/save_models/patient_priority.joblib")
    except:
        st.error("Modèle ML 'patient_priority.joblib' introuvable.")
        return

    # Filtre région (stocké en session)
    region_filtre = st.session_state.get('region_filter', 'Toutes')

    # ---------------------------------------------------------
    # PARTIE 1 : FORMULAIRE D'ENREGISTREMENT (ID AUTO)
    # ---------------------------------------------------------
    st.subheader("📝 Enregistrer un nouveau patient")
    
    with st.expander("Ouvrir le formulaire d'enregistrement", expanded=False):
        col1, col2 = st.columns(2)
        with col1:
            nom = st.text_input("Nom")
            prenom = st.text_input("Prénom")
            date_n = st.date_input("Date de naissance", value=datetime.date(2000, 1, 1))
        
        with col2:
            sexe = st.selectbox("Sexe", ["M", "F"])
            groupe = st.selectbox("Groupe sanguin", ["O-", "O+", "A-", "A+", "B-", "B+", "AB-", "AB+"])
            region_val = region_filtre if region_filtre != "Toutes" else ""
            region_input = st.text_input("Région", value=region_val)

        diag = st.text_input("Diagnostic (ex: Anémie, Chirurgie)")
        besoin = st.number_input("Besoin en unités", min_value=0, step=1)

        if st.button("Enregistrer le Patient"):
            if not nom or not prenom or not region_input:
                st.warning("⚠️ Veuillez remplir le nom, le prénom et la région.")
            else:
                try:
                    conn = get_connection()
                    cur = conn.cursor()
                    cur.callproc("patient_mgmt_pkg.register_patient", 
                                [None, nom, prenom, date_n, sexe, groupe, region_input, diag, int(besoin)])
                    conn.commit()
                    st.success(f"✅ Patient {nom} enregistré avec succès ! (ID généré automatiquement)")
                    cur.close()
                    conn.close()
                    st.rerun()
                except Exception as e:
                    st.error(f"❌ Erreur Oracle lors de l'enregistrement : {e}")

    st.divider()

    # ---------------------------------------------------------
    # PARTIE 2 : ANALYSE ET PRÉDICTION
    # ---------------------------------------------------------
    st.subheader(f"🔍 Analyse de Criticité ({region_filtre})")
    
    query = "SELECT patient_id, nom, besoin_unites, diagnostic FROM patient"
    if region_filtre != "Toutes":
        query += f" WHERE region = '{region_filtre}'"
    
    df_patients = fetch_data(
        query, 
        ["ID", "Nom", "Besoin_Unites", "Diagnostic"], 
        table_name="Patients"
    )

    if not df_patients.empty:
        st.dataframe(df_patients, width='stretch')
        
        selected_id = st.selectbox("Choisir un ID pour une analyse approfondie", df_patients["ID"].tolist())
        patient_info = df_patients[df_patients["ID"] == selected_id].iloc[0]
        
        col_a, col_b = st.columns(2)
        
        # --- LOGIQUE ORACLE (PL/SQL) ---
        with col_a:
            st.info("🧠 Décision Oracle (PL/SQL)")
            try:
                conn = get_connection()
                cur = conn.cursor()
                id_patient_propre = int(selected_id)
                sql_query = "SELECT patient_mgmt_pkg.patient_prioritaire(:id_p) FROM dual"
                cur.execute(sql_query, {"id_p": id_patient_propre})
                prioritaire = cur.fetchone()[0]
                if prioritaire == 1:
                    st.error("⚠️ Priorité Haute (Urgent)")
                else:
                    st.success("✅ Priorité Normale")
                cur.close()
                conn.close()
            except Exception as e:
                st.error(f"Erreur de calcul Oracle : {e}")

        # --- LOGIQUE MACHINE LEARNING ---
        with col_b:
            st.info("🤖 Prédiction ML (Random Forest)")
            X_input = [[float(patient_info["Besoin_Unites"])]]  
            prediction = model.predict(X_input)[0]
            if prediction == 1:
                st.error("⚠️ Risque de complication élevé")
            else:
                st.success("✅ État jugé stable")

        # --- BOUTON DE SUPPRESSION ---
        st.divider()
        if st.button("🗑️ Supprimer ce patient"):
            try:
                conn = get_connection()
                cur = conn.cursor()
                cur.execute("DELETE FROM patient WHERE patient_id = :id", {"id": int(selected_id)})
                conn.commit()
                st.success(f"✅ Patient {selected_id} supprimé avec succès !")
                cur.close()
                conn.close()
                st.rerun()
            except Exception as e:
                st.error(f"❌ Erreur Oracle lors de la suppression : {e}")

    else:
        st.warning(f"Aucun patient trouvé pour la sélection : {region_filtre}")

if __name__ == "__main__":
    main()
