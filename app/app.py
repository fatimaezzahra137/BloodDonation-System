import streamlit as st

# Importation depuis le dossier renommé "views"
from views import (
    donors, patients, stock, transfusion, campaings, 
    alerte_stock, reports, dashboard, hopital, 
    medecins, rendez_vous, compatibilite, test_sang
)

# 1. Configuration de la page (DOIT être en premier)
st.set_page_config(page_title="Blood Donation Project", layout="wide")

# 2. Gestion de l'Authentification (Login)
if 'logged_in' not in st.session_state:
    st.session_state['logged_in'] = False

def login_page():
    st.container()
    with st.columns(3)[1]: # Centre le formulaire
        st.title("🔐 Connexion")
        username = st.text_input("Nom d'utilisateur")
        password = st.text_input("Mot de passe", type="password")
        
        if st.button("Se connecter"):
            # Tu peux changer "admin" et "1234" par ce que tu veux
            if username == "admin" and password == "1234":
                st.session_state['logged_in'] = True
                st.success("Connexion réussie !")
                st.rerun()
            else:
                st.error("Utilisateur ou mot de passe incorrect")

def logout():
    st.session_state['logged_in'] = False
    st.rerun()

# 3. Vérification : Si pas connecté, on affiche seulement le login
if not st.session_state['logged_in']:
    login_page()
    st.stop() # Arrête le code ici tant qu'on n'est pas connecté

# --- SI CONNECTÉ, LE RESTE DU CODE S'EXÉCUTE ---

# 4. CSS pour l'interface
st.markdown("""
    <style>
        [data-testid="stSidebarNav"] { display: none; }
        section[data-testid="stSidebar"] .block-container { padding-top: 1rem; }
    </style>
""", unsafe_allow_html=True)

# 5. Barre latérale (Navigation + Filtres)
with st.sidebar:
    st.write(f"👤 Connecté en tant qu'**Admin**")
    if st.button("🚪 Déconnexion"):
        logout()
    
    st.divider()
    
    st.title("📌 Menu de navigation")
    menu = st.selectbox(
        "Choisissez une section :",
        [
            "📊 Dashboard Global", "🧑‍🤝‍🧑 Donneurs", "🧑‍⚕️ Patients", 
            "🩸 Stock", "💉 Transfusions", "🎯 Campaings", 
            "🚨 Alerte_stock", "📊 Rapports", "🏥 Hôpitaux", 
            "🧑‍⚕️ Médecins", "📅 Rendez-vous", "🧩 Compatibilité", "🧬 Tests sanguins"
        ]
    )
    
    st.divider()
    
    st.title("🌍 Filtres")
    region_selectionnee = st.selectbox(
        "Filtrer par Région (Global) :",
        ["Toutes", "Agadir", "Casablanca", "Fès", "Marrakech", "Tanger", "Rabat"]
    )
    st.session_state['region_filter'] = region_selectionnee

# 6. Affichage des pages
if menu == "📊 Dashboard Global":
    dashboard.main()
elif menu == "🧑‍🤝‍🧑 Donneurs":
    donors.main()
elif menu == "🧑‍⚕️ Patients":
    patients.main()
elif menu == "🩸 Stock":
    stock.main()
elif menu == "💉 Transfusions":
    transfusion.main()
elif menu == "🎯 Campaings":
    campaings.main()
elif menu == "🚨 Alerte_stock":
    alerte_stock.main()
elif menu == "📊 Rapports":
    reports.main()
elif menu == "🏥 Hôpitaux":
    hopital.main()
elif menu == "🧑‍⚕️ Médecins":
    medecins.main()
elif menu == "📅 Rendez-vous":
    rendez_vous.main()
elif menu == "🧩 Compatibilité":
    compatibilite.main()
elif menu == "🧬 Tests sanguins":
    test_sang.main()
