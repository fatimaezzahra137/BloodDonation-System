--1. VW_DAILY_DONS
CREATE OR REPLACE VIEW vw_daily_dons AS
SELECT d.don_id,
       d.date_don,
       dn.nom || ' ' || dn.prenom AS donneur,
       c.nom_campagne,
       d.quantite_unites
FROM don d
JOIN donneur dn ON d.donneur_id = dn.donneur_id
JOIN campagne c ON d.campagne_id = c.campagne_id;

--2. VW_PATIENTS_IN_NEED
CREATE OR REPLACE VIEW vw_patients_in_need AS
SELECT p.patient_id,
       p.nom || ' ' || p.prenom AS patient,
       p.groupe_sanguin,
       p.region,
       p.besoin_unites
FROM patient p
WHERE p.besoin_unites > 0;
--3. RÉSUMÉ DE LA CAMPAGNE VW
CREATE OR REPLACE VIEW vw_campaign_summary AS
SELECT c.campagne_id,
       c.nom_campagne,
       c.region,
       c.objectif_unites,
       NVL(SUM(d.quantite_unites),0) AS total_collecte,
       ROUND((NVL(SUM(d.quantite_unites),0)/c.objectif_unites)*100,2) AS progression_pct
FROM campagne c
LEFT JOIN don d ON c.campagne_id = d.campagne_id
GROUP BY c.campagne_id, c.nom_campagne, c.region, c.objectif_unites;
--4. VW_LOW_STOCK
CREATE OR REPLACE VIEW vw_low_stock AS
SELECT s.groupe_sanguin,
       s.region,
       s.quantite_disponible
FROM stock_sang s
WHERE s.quantite_disponible < 5;

--5. ACTIVITÉ DU MÉDECIN VW
CREATE OR REPLACE VIEW vw_doctor_activity AS
SELECT m.medecin_id,
       m.nom || ' ' || m.prenom AS medecin,
       h.nom AS hopital,
       COUNT(t.transfusion_id) AS nb_transfusions
FROM medecin m
JOIN hopital h ON m.hopital_id = h.hopital_id
LEFT JOIN transfusion t ON m.medecin_id = t.medecin_id
GROUP BY m.medecin_id, m.nom, m.prenom, h.nom;


SELECT * FROM vw_daily_dons;          -- Vérifier dons quotidiens
SELECT * FROM vw_patients_in_need;    -- Patients en attente
SELECT * FROM vw_campaign_summary;    -- Progression des campagnes
SELECT * FROM vw_low_stock;           -- Stocks critiques
SELECT * FROM vw_doctor_activity;     -- Activité des médecins
CREATE SEQUENCE seq_alerte
START WITH 1
INCREMENT BY 1
NOCACHE;
DROP TABLE alerte_stock CASCADE CONSTRAINTS; 

DROP SEQUENCE seq_alerte;
DROP TRIGGER trg_stock_alert;
CREATE TABLE alerte_stock (
    alerte_id NUMBER PRIMARY KEY,
    groupe_sanguin VARCHAR2(5),
    region VARCHAR2(50),
    date_alerte DATE,
    message VARCHAR2(200)
);
CREATE SEQUENCE seq_alerte
START WITH 1
INCREMENT BY 1
NOCACHE;

CREATE OR REPLACE TRIGGER trg_stock_alert
AFTER UPDATE ON stock_sang
FOR EACH ROW
BEGIN
    IF :NEW.quantite_disponible < 5 THEN
        INSERT INTO alerte_stock(alerte_id, groupe_sanguin, region, date_alerte, message)
        VALUES (seq_alerte.NEXTVAL, :NEW.groupe_sanguin, :NEW.region, SYSDATE,
        '⚠ Stock critique pour ' || :NEW.groupe_sanguin || ' en ' || :NEW.region);
    END IF;
END;
/
-- Suppression de l'ancienne vue pour éviter les conflits
DROP VIEW vw_daily_dons;

-- Création de la nouvelle vue incluant la REGION
CREATE OR REPLACE VIEW vw_daily_dons AS
SELECT 
    d.don_id,
    d.date_don,
    dn.nom || ' ' || dn.prenom AS donneur,
    c.nom_campagne,
    d.quantite_unites,
    c.region  -- Cette colonne permet d'activer le filtre global
FROM don d
JOIN donneur dn ON d.donneur_id = dn.donneur_id
JOIN campagne c ON d.campagne_id = c.campagne_id;

-- Validation des changements
COMMIT;