import os, sys
import pandas as pd
import joblib
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier, IsolationForest
from sklearn.linear_model import LogisticRegression
from sklearn.cluster import KMeans
from prophet import Prophet

# --- Correction sys.path ---
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), "..")))

# Importer la connexion Oracle depuis backend
from backend.db_connection import get_connection

# Créer le dossier de sauvegarde
os.makedirs("ml_models/save_models", exist_ok=True)

# Connexion Oracle
conn = get_connection()

# ------------------ 1. Donneurs ------------------
donors = pd.read_sql("""
    SELECT DONNEUR_ID, NOM, PRENOM, DATE_NAISSANCE, SEXE, GROUPE_SANGUIN, REGION, DATE_DERNIERE_DON
    FROM DONNEUR
""", conn)

# ✅ Convertir toutes les colonnes en minuscules
donors.columns = [c.lower() for c in donors.columns]

# Calcul de l’âge
donors["age"] = pd.to_datetime("today").year - pd.to_datetime(donors["date_naissance"]).dt.year
X = pd.get_dummies(donors[["age", "sexe", "groupe_sanguin", "region"]], drop_first=True)
y = (donors["date_derniere_don"].notnull()).astype(int)

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
clf = RandomForestClassifier(random_state=42)
clf.fit(X_train, y_train)
joblib.dump(clf, "ml_models/save_models/donor_classifier.joblib")
print("✅ donor_classifier.joblib sauvegardé")

# ------------------ 2. Patients ------------------
patients = pd.read_sql("""
    SELECT PATIENT_ID, NOM, PRENOM, DATE_NAISSANCE, SEXE, GROUPE_SANGUIN, REGION, DIAGNOSTIC, BESOIN_UNITES
    FROM PATIENT
""", conn)
patients.columns = [c.lower() for c in patients.columns]

# Calcul de l’âge
patients["age"] = pd.to_datetime("today").year - pd.to_datetime(patients["date_naissance"]).dt.year

# ✅ Nouvelle logique de classification : faible besoin vs fort besoin
# Seuil fixé à 5 unités
X = patients[["age", "besoin_unites"]]
y = (patients["besoin_unites"] >= 5).astype(int)  # 0 = besoin faible (<5), 1 = besoin élevé (>=5)

# Vérifier qu’il y a bien deux classes
if len(y.unique()) > 1:
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    logreg = LogisticRegression()
    logreg.fit(X_train, y_train)
    joblib.dump(logreg, "ml_models/save_models/patient_risk.joblib")
    print("✅ patient_risk.joblib sauvegardé")
else:
    print("⚠️ Attention : les données patients ne contiennent qu’une seule classe. Ajoutez plus de diversité dans 'besoin_unites'.")


# ------------------ 3. Stock ------------------
stock = pd.read_sql("""
    SELECT STOCK_ID, GROUPE_SANGUIN, REGION, QUANTITE_DISPONIBLE
    FROM STOCK_SANG
""", conn)
stock.columns = [c.lower() for c in stock.columns]

stock["ds"] = pd.date_range(start="2024-01-01", periods=len(stock), freq="D")
stock["y"] = stock["quantite_disponible"]

prophet_model = Prophet()
prophet_model.fit(stock[["ds", "y"]])
joblib.dump(prophet_model, "ml_models/save_models/stock_forecast.joblib")
print("✅ stock_forecast.joblib sauvegardé")

# ------------------ 4. Campagnes ------------------
campaigns = pd.read_sql("""
    SELECT CAMPAGNE_ID, NOM_CAMPAGNE, DATE_DEBUT, DATE_FIN, REGION, OBJECTIF_UNITES
    FROM CAMPAGNE
""", conn)
campaigns.columns = [c.lower() for c in campaigns.columns]

X = campaigns[["objectif_unites"]]
kmeans = KMeans(n_clusters=3, random_state=42)
kmeans.fit(X)
joblib.dump(kmeans, "ml_models/save_models/campaing_clustering.joblib")
print("✅ campaing_clustering.joblib sauvegardé")

# ------------------ 5. Tests ------------------
tests = pd.read_sql("""
    SELECT TEST_ID, DONNEUR_ID, DATE_TEST, RESULTAT, REMARQUES
    FROM TEST_SANG
""", conn)
tests.columns = [c.lower() for c in tests.columns]

X = pd.get_dummies(tests[["resultat"]], drop_first=True)
iso = IsolationForest(contamination=0.05, random_state=42)
iso.fit(X)
joblib.dump(iso, "ml_models/save_models/anomaly_detection.joblib")
print("✅ anomaly_detection.joblib sauvegardé")

# Fermer connexion
conn.close()





