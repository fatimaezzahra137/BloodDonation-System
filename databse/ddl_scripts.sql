-- Table DONNEUR
CREATE TABLE donneur (
    donneur_id        NUMBER PRIMARY KEY,
    nom               VARCHAR2(50),
    prenom            VARCHAR2(50),
    date_naissance    DATE,
    sexe              VARCHAR2(10),
    groupe_sanguin    VARCHAR2(3),
    region            VARCHAR2(50),
    telephone         VARCHAR2(20),
    email             VARCHAR2(100),
    date_derniere_don DATE
);

-- Table PATIENT
CREATE TABLE patient (
    patient_id      NUMBER PRIMARY KEY,
    nom             VARCHAR2(50),
    prenom          VARCHAR2(50),
    date_naissance  DATE,
    sexe            VARCHAR2(10),
    groupe_sanguin  VARCHAR2(3),
    region          VARCHAR2(50),
    diagnostic      VARCHAR2(100),
    besoin_unites   NUMBER
);

-- Table CAMPAGNE
CREATE TABLE campagne (
    campagne_id     NUMBER PRIMARY KEY,
    nom_campagne    VARCHAR2(100),
    date_debut      DATE,
    date_fin        DATE,
    region          VARCHAR2(50),
    objectif_unites NUMBER
);

-- Table DON
CREATE TABLE don (
    don_id         NUMBER PRIMARY KEY,
    donneur_id     NUMBER,
    campagne_id    NUMBER,
    date_don       DATE,
    quantite_unites NUMBER,
    FOREIGN KEY (donneur_id) REFERENCES donneur(donneur_id),
    FOREIGN KEY (campagne_id) REFERENCES campagne(campagne_id)
);

-- Table STOCK_SANG
CREATE TABLE stock_sang (
    stock_id            NUMBER PRIMARY KEY,
    groupe_sanguin      VARCHAR2(3),
    region              VARCHAR2(50),
    quantite_disponible NUMBER
);

-- Table COMPATIBILITE
CREATE TABLE compatibilite (
    id              NUMBER PRIMARY KEY,
    donneur_groupe  VARCHAR2(3),
    patient_groupe  VARCHAR2(3),
    compatible      CHAR(1) -- 'Y' ou 'N'
);

CREATE TABLE hopital ( 
hopital_id NUMBER PRIMARY KEY,
nom VARCHAR2(100),
region VARCHAR2(50),
adresse VARCHAR2(150), 
telephone VARCHAR2(20)
);

CREATE TABLE medecin (
medecin_id NUMBER PRIMARY KEY, 
nom VARCHAR2(50),
prenom VARCHAR2(50),
specialite VARCHAR2(50),
hopital_id NUMBER, 
FOREIGN KEY (hopital_id) REFERENCES hopital(hopital_id)
);
CREATE TABLE transfusion ( 
transfusion_id NUMBER PRIMARY KEY,
patient_id NUMBER,
medecin_id NUMBER, 
date_transfusion DATE,
quantite_unites NUMBER, 
groupe_sanguin VARCHAR2(3),
FOREIGN KEY (patient_id) REFERENCES patient(patient_id), 
FOREIGN KEY (medecin_id) REFERENCES medecin(medecin_id)
);

CREATE TABLE rendez_vous (
rdv_id NUMBER PRIMARY KEY,
donneur_id NUMBER,
hopital_id NUMBER, 
date_rdv DATE, 
statut VARCHAR2(20), 
FOREIGN KEY (donneur_id) REFERENCES donneur(donneur_id), 
FOREIGN KEY (hopital_id) REFERENCES hopital(hopital_id) 
);

CREATE TABLE test_sang (
test_id NUMBER PRIMARY KEY, 
donneur_id NUMBER, 
date_test DATE, 
resultat VARCHAR2(20), 
remarques VARCHAR2(100), 
FOREIGN KEY (donneur_id) REFERENCES donneur(donneur_id) 
);

CREATE TABLE alerte_stock ( 
alerte_id NUMBER PRIMARY KEY,
groupe_sanguin VARCHAR2(3),
region VARCHAR2(50), 
date_alerte DATE, 
niveau_stock NUMBER,
message VARCHAR2(200)
);