import streamlit as st
import joblib
import pandas as pd
import plotly.express as px
from backend.utils import fetch_data

def main():
    st.title("🚨 Alertes de Stock Sanguin + Prédiction ML")

    # Charger le modèle ML
    try:
        model = joblib.load("ml_models/save_models/stock_alert_risk.joblib")
    except:
        st.error("Modèle ML introuvable.")
        return

    # Récupération des données de stock
    df_stock = fetch_data(
        "SELECT groupe_sanguin, region, quantite_disponible FROM stock_sang",
        ["Groupe sanguin", "Région", "Quantité disponible"],
        table_name="Stock"
    )

    if not df_stock.empty:
        st.subheader("Stock actuel")
        st.dataframe(df_stock, width='stretch')

        if st.button("Prédire risques"):
            # Préparation des données pour le modèle
            X = df_stock[["Quantité disponible"]].values
            prediction = model.predict(X)
            proba = model.predict_proba(X)[:, 1]

            # ✅ Combinaison ML + règle métier
            df_stock["Risque ML"] = [
                "⚠️ Risque de rupture" if p == 1 else "✅ Stock stable"
                for p in prediction
            ]
            df_stock["Règle métier (<5 unités)"] = [
                "⚠️ Risque de rupture" if q < 5 else "✅ Stock suffisant"
                for q in df_stock["Quantité disponible"]
            ]
            df_stock["Probabilité d’alerte (%)"] = (proba * 100).round(2)

            # ✅ Mise en couleur pour lecture intuitive
            def color_cells(val):
                if "⚠️" in str(val):
                    return "background-color: #ffcccc; color: red; font-weight: bold;"
                elif "✅" in str(val):
                    return "background-color: #ccffcc; color: green; font-weight: bold;"
                else:
                    return ""

            styled_df = df_stock[[
                "Groupe sanguin", "Région", "Quantité disponible",
                "Risque ML", "Règle métier (<5 unités)", "Probabilité d’alerte (%)"
            ]].style.applymap(color_cells, subset=["Risque ML", "Règle métier (<5 unités)"])

            st.subheader("Analyse combinée (ML + Règle métier)")
            st.dataframe(styled_df, width='stretch')

            # ✅ Graphique visuel : proportion de stocks critiques vs stables
            st.subheader("📊 Répartition des stocks critiques vs stables")
            df_graph = pd.DataFrame({
                "Statut": [
                    "Critique (Risque de rupture)" if ("⚠️" in r or "⚠️" in m) else "Stable"
                    for r, m in zip(df_stock["Risque ML"], df_stock["Règle métier (<5 unités)"])
                ]
            })
            fig = px.pie(
                df_graph,
                names="Statut",
                hole=0.4,
                color_discrete_map={
                    "Critique (Risque de rupture)": "red",
                    "Stable": "green"
                },
                title="Proportion des stocks critiques vs stables"
            )
            st.plotly_chart(fig, width='stretch')

    else:
        st.warning("Pas de données disponibles.")

if __name__ == "__main__":
    main()


