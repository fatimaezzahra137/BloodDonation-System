import joblib
import numpy as np
from sklearn.ensemble import RandomForestClassifier, IsolationForest

# -----------------------------
# 1. Patient Priority (critique ou stable)
# -----------------------------
# Ajout de plus de points de données pour une courbe de décision plus fluide
X_patient = np.array([[1], [1.5], [2], [2.5], [3], [3.5], [4], [5], [6]])
y_patient = np.array([0, 0, 0, 0, 1, 1, 1, 1, 1]) 

model_patient = RandomForestClassifier(n_estimators=100, random_state=42)
model_patient.fit(X_patient, y_patient)
joblib.dump(model_patient, "ml_models/save_models/patient_priority.joblib")

# -----------------------------
# 2. Stock Alert Risk (stock OK ou risque alerte)
# -----------------------------
# On définit mieux la zone de bascule (autour de 5 unités)
X_stock = np.array([[15], [12], [10], [8], [6], [5], [4], [3], [2], [1]])
y_stock = np.array([0, 0, 0, 0, 0, 1, 1, 1, 1, 1])

model_stock = RandomForestClassifier(n_estimators=100, random_state=42)
model_stock.fit(X_stock, y_stock)
joblib.dump(model_stock, "ml_models/save_models/stock_alert_risk.joblib")

# -----------------------------
# 3. Campaign Success
# -----------------------------
X_campaign = np.array([
    [100, 90, 90], [100, 20, 20], [50, 45, 90], 
    [50, 10, 20], [80, 70, 87], [60, 10, 16]
])
y_campaign = np.array([1, 0, 1, 0, 1, 0])

model_campaign = RandomForestClassifier(n_estimators=100, random_state=42)
model_campaign.fit(X_campaign, y_campaign)
joblib.dump(model_campaign, "ml_models/save_models/campaign_success.joblib")

# -----------------------------
# 4. Transfusion Anomaly
# -----------------------------
# On simule des données normales (1 à 4 unités) et des anomalies (15+)
X_transfusion = np.array([[1], [1.2], [2], [2.5], [3], [4], [15], [20]])
model_transfusion = IsolationForest(contamination=0.1, random_state=42)
model_transfusion.fit(X_transfusion)

joblib.dump(model_transfusion, "ml_models/save_models/transfusion_anomaly.joblib")

print("✅ Modèles optimisés et sauvegardés avec succès !")