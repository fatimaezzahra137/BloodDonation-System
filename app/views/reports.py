import streamlit as st
import joblib
import plotly.express as px
from backend.utils import fetch_data

def main():
    st.title("📊 Rapports Globaux & Performance")

    # 1. Chargement du modèle de détection d'anomalies (IA)
    try:
        model = joblib.load("ml_models/save_models/transfusion_anomaly.joblib")
    except:
        model = None

    region_filtre = st.session_state.get('region_filter', 'Toutes')

    # ---------------------------------------------------------
    # SECTION 1 : VUE D'ENSEMBLE DES DONS
    # ---------------------------------------------------------
    st.subheader(f"📈 Vue d'ensemble des dons : {region_filtre}")
    
    # On utilise la vue car elle contient déjà toutes les jointures nécessaires
    query_dons = "SELECT don_id, date_don, donneur, nom_campagne, quantite_unites, region FROM vw_daily_dons"
    if region_filtre != "Toutes":
        query_dons += f" WHERE region = '{region_filtre}'"

    df_dons = fetch_data(
        query_dons,
        ["ID Don", "Date", "Donneur", "Campagne", "Quantité", "Région"],
        table_name="Dons Quotidiens"
    )

    if not df_dons.empty:
        total_qte = df_dons["Quantité"].sum() 
        c1, c2 = st.columns(2)
        with c1:
            st.metric("Nombre total de dons", len(df_dons))
        with c2:
            st.metric("Volume total collecté", f"{total_qte} unités")
        
        st.dataframe(df_dons, width='stretch')
    else:
        st.info(f"Aucune donnée enregistrée pour : {region_filtre}")

    st.divider()

    # ---------------------------------------------------------
    # SECTION 2 : PERFORMANCE & RECORDS (CORRECTION ORA-00904)
    # ---------------------------------------------------------
    st.subheader("🏆 Performance & Records des Collectes")

    # CORRECTION : On joint la table DON avec CAMPAGNE pour récupérer la REGION
    query_perf = """
        SELECT c.region, SUM(d.quantite_unites) as total_collecte 
        FROM don d
        JOIN campagne c ON d.campagne_id = c.campagne_id
        GROUP BY c.region 
        ORDER BY total_collecte DESC
    """
    
    df_perf = fetch_data(
        query_perf, 
        ["Région", "Total Unités"], 
        table_name="Performance"
    )

    if not df_perf.empty:
        # Logique de notification
        SEUIL_RECORD = 10
        top_region = df_perf.iloc[0]["Région"]
        top_valeur = df_perf.iloc[0]["Total Unités"]

        if top_valeur >= SEUIL_RECORD:
            st.balloons()
            st.success(f"🎊 FÉLICITATIONS ! La région **{top_region}** a atteint **{top_valeur} unités** !")
        
        col_chart, col_stats = st.columns([2, 1])

        with col_chart:
            fig_perf = px.bar(
                df_perf, x="Total Unités", y="Région", orientation='h',
                color="Total Unités", color_continuous_scale="Reds",
                title="Classement des régions par volume"
            )
            st.plotly_chart(fig_perf, width='stretch')

        with col_stats:
            st.write("**Podium des Collectes**")
            for i, row in df_perf.head(3).iterrows():
                st.metric(label=f"#{i+1} {row['Région']}", value=f"{row['Total Unités']} U")
    else:
        st.info("Données de performance non disponibles.")

    st.divider()

    # ---------------------------------------------------------
    # SECTION 3 : AUDIT DE SÉCURITÉ IA
    # ---------------------------------------------------------
    st.subheader("🛡️ Audit de Sécurité par IA")
    if not df_dons.empty:
        if st.button("🔍 Lancer l'audit de conformité"):
            if model:
                X = df_dons[["Quantité"]].values
                prediction = model.predict(X)
                df_dons["Diagnostic IA"] = ["🚨 Suspect" if p == -1 else "✅ Conforme" for p in prediction]
                st.table(df_dons[["ID Don", "Donneur", "Quantité", "Diagnostic IA"]])
            else:
                st.error("Modèle introuvable.")

        csv = df_dons.to_csv(index=False).encode('utf-8')
        st.download_button("📥 Télécharger le rapport CSV", csv, "rapport.csv", "text/csv")

if __name__ == "__main__":
    main()








