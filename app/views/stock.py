import streamlit as st
import joblib
import plotly.express as px
from backend.utils import fetch_data
from backend.db_connection import get_connection

def main():
    st.title("🩸 Gestion du Stock & Analyse de Couverture")

    # 1. Chargement du modèle ML
    try:
        model = joblib.load("ml_models/save_models/stock_alert_risk.joblib")
    except:
        try:
            model = joblib.load("ml_models/save_models/stock_forecast.joblib")
        except:
            model = None

    region_filtre = st.session_state.get('region_filter', 'Toutes')

    # ---------------------------------------------------------
    # PARTIE 1 : ÉTAT DES RÉSERVES + GRAPHIQUE
    # ---------------------------------------------------------
    st.subheader(f"📊 État des réserves ({region_filtre})")
    
    query_stock = "SELECT stock_id, groupe_sanguin, region, quantite_disponible FROM stock_sang"
    if region_filtre != "Toutes":
        query_stock += f" WHERE region = '{region_filtre}'"
    
    df_stock = fetch_data(
        query_stock, 
        ["ID Stock", "Groupe", "Région", "Quantité"], 
        table_name="Stock"
    )

    if not df_stock.empty:
        st.dataframe(df_stock, width='stretch')
        total_unites = df_stock["Quantité"].sum()
        st.info(f"Volume total disponible : {total_unites} unités.")

        # Graphique Donut
        st.subheader(f"📈 Répartition Visuelle ({region_filtre})")
        fig = px.pie(
            df_stock, 
            values='Quantité', 
            names='Groupe', 
            hole=0.4,
            color_discrete_sequence=px.colors.sequential.Reds_r,
            title=f"Proportions des groupes sanguins - {region_filtre}"
        )
        st.plotly_chart(fig, width='stretch')
    else:
        st.warning(f"Aucune donnée de stock pour la région : {region_filtre}")

    st.divider()

    # ---------------------------------------------------------
    # PARTIE 2 : ALERTES CRITIQUES (Trigger Oracle)
    # ---------------------------------------------------------
    st.subheader("🚨 Rapport des Alertes de Stock (Trigger)")
    
    # ✅ Correction : suppression de 'niveau_stock' qui n’existe pas
    query_alertes = """
        SELECT alerte_id, groupe_sanguin, region, 
               TO_CHAR(date_alerte, 'YYYY-MM-DD HH24:MI') as date_alerte, 
               message 
        FROM alerte_stock 
        ORDER BY date_alerte DESC
    """
    
    df_alertes = fetch_data(
        query_alertes, 
        ["ID Alerte", "Groupe", "Région", "Date", "Message"], 
        table_name="Alertes Système"
    )

    if not df_alertes.empty:
        if region_filtre != "Toutes":
            df_alertes = df_alertes[df_alertes["Région"] == region_filtre]

        if not df_alertes.empty:
            st.error(f"Attention : {len(df_alertes)} alertes critiques détectées !")
            st.table(df_alertes)
            
            if st.button("🗑️ Effacer les alertes traitées"):
                try:
                    conn = get_connection()
                    cur = conn.cursor()
                    cur.execute("DELETE FROM alerte_stock")
                    conn.commit()
                    cur.close()
                    conn.close()
                    st.success("Historique des alertes effacé ✅")
                    st.rerun()
                except Exception as e:
                    st.error(f"Erreur lors du nettoyage : {e}")
        else:
            st.success(f"✅ Aucun stock critique pour la région {region_filtre}.")
    else:
        st.success("✅ Tous les niveaux de stock sont conformes au seuil de sécurité.")

    st.divider()

    # ---------------------------------------------------------
    # PARTIE 3 : PRÉDICTION ML (IA)
    # ---------------------------------------------------------
    st.subheader("🤖 Analyse Prédictive : Risques de rupture")
    if st.button("Lancer l'analyse par IA"):
        if model and not df_stock.empty:
            X = df_stock[["Quantité"]].values
            prediction = model.predict(X)

            # ✅ Ajout du seuil métier : stock < 5 unités = Risque de rupture
            df_stock["Statut ML"] = [
                "⚠️ Risque de rupture" if (p == 1 or q < 5) else "✅ Stock stable"
                for p, q in zip(prediction, df_stock["Quantité"])
            ]
            
            st.table(df_stock[["Groupe", "Quantité", "Statut ML"]])
            
            if "⚠️ Risque de rupture" in df_stock["Statut ML"].values:
                st.error("L'intelligence artificielle recommande un réapprovisionnement urgent.")
            else:
                st.success("L'analyse prédictive confirme la stabilité des stocks.")
        else:
            st.error("Le modèle de prédiction n'est pas chargé.")

if __name__ == "__main__":
    main()

