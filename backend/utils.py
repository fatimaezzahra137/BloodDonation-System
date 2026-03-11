import pandas as pd
import streamlit as st
from backend.db_connection import get_connection

def safe_dataframe(rows, columns, table_name="Table"):
    """
    Crée un DataFrame sécurisé.
    """
    if not rows:
        # Retourne un DataFrame vide avec les bonnes colonnes pour éviter les erreurs de calcul plus loin
        return pd.DataFrame(columns=columns)

    # Nombre de colonnes réellement retournées par la base
    n_cols_data = len(rows[0])
    # Nombre de colonnes que vous avez défini dans votre fichier .py
    n_cols_names = len(columns)

    if n_cols_data != n_cols_names:
        st.error(
            f"❌ **Incohérence Structurelle ({table_name})** :\n\n"
            f"Le code attend {n_cols_names} colonnes, mais la base Oracle en renvoie {n_cols_data}."
        )
        # On crée quand même le DataFrame pour éviter le crash complet
        auto_columns = [f"Col{i+1}" for i in range(n_cols_data)]
        return pd.DataFrame(rows, columns=auto_columns)

    # Si tout est correct, on retourne le DataFrame avec vos noms de colonnes
    return pd.DataFrame(rows, columns=columns)


def fetch_data(query, columns, table_name="Table"):
    """
    Exécute une requête SQL et retourne un DataFrame via safe_dataframe.
    """
    try:
        conn = get_connection()
        cur = conn.cursor()
        cur.execute(query)
        rows = cur.fetchall()
        cur.close()
        conn.close()
        return safe_dataframe(rows, columns, table_name)
    except Exception as e:
        st.error(f"💥 Erreur SQL lors de la récupération de {table_name} : {e}")
        return pd.DataFrame(columns=columns)


