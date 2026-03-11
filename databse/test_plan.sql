UPDATE stock_sang
SET quantite_disponible = 3
WHERE groupe_sanguin = 'O-';
SELECT * FROM alerte_stock;
 commit;

-- === Test 1 : Enregistrement de donneurs ===
-- Rôle métier : Centraliser et simplifier l’ajout de nouveaux donneurs
BEGIN
    donneur_mgmt_pkg.register_donneur(
        11, 'Ali', 'Ben Salah', TO_DATE('1990-05-12','YYYY-MM-DD'),
        'M', 'O+', 'Casablanca', '0612345678', 'ali.bensalah@email.com'
    );
END;
/

BEGIN
    donneur_mgmt_pkg.register_donneur(
        12, 'Sara', 'El Amrani', TO_DATE('1995-07-20','YYYY-MM-DD'),
        'F', 'A-', 'Rabat', '0623456789', 'sara.elamrani@email.com'
    );
END;
/

-- Vérification
SELECT * FROM donneur WHERE donneur_id IN (1, 2);
SELECT * FROM donneur;
-- Modifier le donneur avec ID = 1
UPDATE donneur
SET nom = 'Hamza',
    prenom = 'Oulaidi'
WHERE donneur_id = 1;

UPDATE donneur SET region = 'Azrou' WHERE donneur_id = 1;
-- Modifier le donneur avec ID = 2
UPDATE donneur
SET nom = 'Farah',
    prenom = 'Jellouli'
WHERE donneur_id = 2;
Commit;
-- Vérification
SELECT donneur_id, nom, prenom FROM donneur WHERE donneur_id IN (1, 2);
--4. Tester calculer_total_dons (dans donneur_mgmt_pkg)
SET SERVEROUTPUT ON;

DECLARE
    v_total NUMBER;
BEGIN
    -- Calculer le nombre total de dons du donneur 5
    v_total := donneur_mgmt_pkg.calculer_total_dons(5);
    DBMS_OUTPUT.PUT_LINE('Le donneur 5 a effectué ' || v_total || ' dons.');
END;
/

-- === Test 2 : Historique des dons ===
-- Rôle métier : Traçabilité des dons pour chaque donneur
SET SERVEROUTPUT ON;
DECLARE
    v_cursor SYS_REFCURSOR;
    v_don don%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Historique du donneur 1 (Ali) ===');
    v_cursor := donneur_mgmt_pkg.get_donneur_history(11);
    LOOP
        FETCH v_cursor INTO v_don;
        EXIT WHEN v_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(
            'Don ID: ' || v_don.don_id ||
            ' | Date: ' || v_don.date_don ||
            ' | Quantité: ' || v_don.quantite_unites
        );
    END LOOP;
    CLOSE v_cursor;

    DBMS_OUTPUT.PUT_LINE('=== Historique du donneur 1 (Sara) ===');
    v_cursor := donneur_mgmt_pkg.get_donneur_history(12);
    LOOP
        FETCH v_cursor INTO v_don;
        EXIT WHEN v_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(
            'Don ID: ' || v_don.don_id ||
            ' | Date: ' || v_don.date_don ||
            ' | Quantité: ' || v_don.quantite_unites
        );
    END LOOP;
    CLOSE v_cursor;
END;
/

-- === Test 3 : Déclenchement d’une alerte de stock ===
-- Rôle métier : Sécurité et anticipation des pénuries

-- On réduit volontairement le stock pour déclencher une alerte
UPDATE stock_sang
SET quantite_disponible = 3
WHERE groupe_sanguin = 'O-' AND region = 'Casablanca';

-- Vérification
SELECT * FROM alerte_stock WHERE groupe_sanguin = 'O-' AND region = 'Casablanca';

-- teste de 2 package PATIENT_MGMT_PKG 
--La ​​procédureregister_patient

SET SERVEROUTPUT ON;
BEGIN
    patient_mgmt_pkg.register_patient(
        11, 'Mohamed', 'El Idrissi', TO_DATE('1985-03-12','YYYY-MM-DD'),
        'M', 'A+', 'Fès', 'Anémie sévère', 3
    );
END;
/

--La ​​fonctionget_patient_needs

SET SERVEROUTPUT ON;

DECLARE
    v_besoin NUMBER;
BEGIN
    v_besoin := patient_mgmt_pkg.get_patient_needs(11);
    DBMS_OUTPUT.PUT_LINE('Le patient 11 a besoin de ' || v_besoin || ' unités.');
END;
/

select * from patient;



-- Remplacer "Homme" par "M"
UPDATE patient
SET sexe = 'M'
WHERE sexe = 'Homme';

-- Remplacer "Femme" par "F"
UPDATE patient
SET sexe = 'F'
WHERE sexe = 'Femme';

SELECT patient_id, nom, prenom, sexe FROM patient;
SELECT * 
FROM patient 
WHERE patient_id = 11;
SELECT patient_id, nom, prenom, diagnostic, besoin_unites
FROM patient
WHERE patient_id IN (11, 12);
--Tester patient_prioritaire (dans patient_mgmt_pkg)
SET SERVEROUTPUT ON;

DECLARE
    v_prioritaire BOOLEAN;
BEGIN
    -- Vérifier si le patient 11 est prioritaire
    v_prioritaire := patient_mgmt_pkg.patient_prioritaire(11);

    IF v_prioritaire THEN
        DBMS_OUTPUT.PUT_LINE('Le patient 11 est prioritaire.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Le patient 11 n''est pas prioritaire.');
    END IF;
END;
/
--Script PL/SQL de test comparatif
SET SERVEROUTPUT ON;

DECLARE
    v_besoin NUMBER;
    v_prioritaire BOOLEAN;
BEGIN
    -- Patient 11 : besoin exact + priorité
    v_besoin := patient_mgmt_pkg.get_patient_needs(11);
    DBMS_OUTPUT.PUT_LINE('Le patient 11 a un besoin de ' || v_besoin || ' unités.');
    v_prioritaire := patient_mgmt_pkg.patient_prioritaire(11);
    IF v_prioritaire THEN
        DBMS_OUTPUT.PUT_LINE('=> Le patient 11 est prioritaire.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('=> Le patient 11 n''est pas prioritaire.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('------------------------------------');

    -- Patient 4 : besoin exact + priorité
    v_besoin := patient_mgmt_pkg.get_patient_needs(4);
    DBMS_OUTPUT.PUT_LINE('Le patient 4 a un besoin de ' || v_besoin || ' unités.');
    v_prioritaire := patient_mgmt_pkg.patient_prioritaire(4);
    IF v_prioritaire THEN
        DBMS_OUTPUT.PUT_LINE('=> Le patient 4 est prioritaire.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('=> Le patient 4 n''est pas prioritaire.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('------------------------------------');

    -- Patient 3 : besoin exact + priorité
    v_besoin := patient_mgmt_pkg.get_patient_needs(3);
    DBMS_OUTPUT.PUT_LINE('Le patient 3 a un besoin de ' || v_besoin || ' unités.');
    v_prioritaire := patient_mgmt_pkg.patient_prioritaire(3);
    IF v_prioritaire THEN
        DBMS_OUTPUT.PUT_LINE('=> Le patient 3 est prioritaire.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('=> Le patient 3 n''est pas prioritaire.');
    END IF;
END;
/


select *from patient ;
commit;


--teste de 3 Le package STOCK_MGMT_PKG
--Procédure add_stock
BEGIN stock_mgmt_pkg.add_stock('O+', 'Casablanca', 2);
END; 
/
--Procédure deduct_stock
select * from stock_sang;
BEGIN
    stock_mgmt_pkg.deduct_stock('O+', 'Casablanca', 1);
END;
/
--Fonctioncheck_availability
SET SERVEROUTPUT ON;
DECLARE
    v_stock NUMBER;
BEGIN
    v_stock := stock_mgmt_pkg.check_availability('O+', 'Casablanca');
    DBMS_OUTPUT.PUT_LINE('Stock disponible O+ Casablanca : ' || v_stock);
END;
/
--Fonctionverifier_compatibilite
SET SERVEROUTPUT ON;
DECLARE
    v_ok BOOLEAN;
BEGIN
    v_ok := stock_mgmt_pkg.verifier_compatibilite('O-', 'A+');
    IF v_ok THEN
        DBMS_OUTPUT.PUT_LINE('Compatibilité confirmée.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Incompatible.');
    END IF;
END;
/
--Tester effectuer_transfusion (dans stock_mgmt_pkg)

SET SERVEROUTPUT ON;

BEGIN
    -- Simulation d’une transfusion de 2 unités pour le patient 11 avec du sang A+ à Fès
    stock_mgmt_pkg.effectuer_transfusion(11, 'A+', 'Fès', 2);
END;
/
-- Tester alerte_stock (dans stock_mgmt_pkg)
SET SERVEROUTPUT ON;

BEGIN
    -- Vérifier le stock pour O+ à Casablanca
    stock_mgmt_pkg.alerte_stock('O+', 'Casablanca');
END;
/
--stock critique 
SET SERVEROUTPUT ON;

BEGIN
    -- Vérifier le stock pour O− à Agadir
    stock_mgmt_pkg.alerte_stock('O-', 'Agadir');
END;
/

commit;