-- 1. Spécification du package corrigée
CREATE OR REPLACE PACKAGE donneur_mgmt_pkg AS
    -- Procédure alignée sur les 6 champs du formulaire Streamlit
    PROCEDURE register_donneur(
        p_id NUMBER, 
        p_groupe VARCHAR2, 
        p_nom VARCHAR2, 
        p_region VARCHAR2, 
        p_prenom VARCHAR2, 
        p_tel VARCHAR2
    );

    FUNCTION get_donneur_history(p_id NUMBER) RETURN SYS_REFCURSOR;
    FUNCTION calculer_total_dons(p_donneur_id NUMBER) RETURN NUMBER;
END donneur_mgmt_pkg;
/

-- 2. Corps du package corrigé
CREATE OR REPLACE PACKAGE BODY donneur_mgmt_pkg AS
    PROCEDURE register_donneur(
        p_id NUMBER, p_groupe VARCHAR2, p_nom VARCHAR2, 
        p_region VARCHAR2, p_prenom VARCHAR2, p_tel VARCHAR2
    ) IS
    BEGIN
        INSERT INTO donneur(donneur_id, groupe_sanguin, nom, region, prenom, telephone)
        VALUES (p_id, p_groupe, p_nom, p_region, p_prenom, p_tel);
        COMMIT; -- N'oubliez pas le commit pour valider l'insertion
    END;

    FUNCTION get_donneur_history(p_id NUMBER) RETURN SYS_REFCURSOR IS
        v_cursor SYS_REFCURSOR;
    BEGIN
        OPEN v_cursor FOR SELECT * FROM don WHERE donneur_id = p_id;
        RETURN v_cursor;
    END;

    FUNCTION calculer_total_dons(p_donneur_id NUMBER) RETURN NUMBER IS
        v_total NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_total FROM don WHERE donneur_id = p_donneur_id;
        RETURN v_total;
    END;
END donneur_mgmt_pkg;
/
-- =============================================
-- 1. SPECIFICATION DU PACKAGE
-- =============================================
CREATE OR REPLACE PACKAGE patient_mgmt_pkg AS
    -- Procédure pour enregistrer un patient
    PROCEDURE register_patient(
        p_id NUMBER, p_nom VARCHAR2, p_prenom VARCHAR2, p_date_naissance DATE,
        p_sexe VARCHAR2, p_groupe VARCHAR2, p_region VARCHAR2,
        p_diag VARCHAR2, p_besoin NUMBER
    );

    -- Fonction pour obtenir le besoin en unités
    FUNCTION get_patient_needs(p_id NUMBER) RETURN NUMBER;

    -- Nouvelle fonction : retourne 1 (Urgent) ou 0 (Normal)
    FUNCTION patient_prioritaire(p_patient_id NUMBER) RETURN NUMBER;
END patient_mgmt_pkg;
/

-- =============================================
-- 2. CORPS DU PACKAGE (BODY)
-- =============================================
CREATE OR REPLACE PACKAGE BODY patient_mgmt_pkg AS

    PROCEDURE register_patient(
        p_id NUMBER, p_nom VARCHAR2, p_prenom VARCHAR2, p_date_naissance DATE,
        p_sexe VARCHAR2, p_groupe VARCHAR2, p_region VARCHAR2,
        p_diag VARCHAR2, p_besoin NUMBER
    ) IS
    BEGIN
        INSERT INTO patient(patient_id, nom, prenom, date_naissance, sexe, groupe_sanguin, region, diagnostic, besoin_unites)
        VALUES (p_id, p_nom, p_prenom, p_date_naissance, p_sexe, p_groupe, p_region, p_diag, p_besoin);
    END;

    FUNCTION get_patient_needs(p_id NUMBER) RETURN NUMBER IS
        v_besoin NUMBER;
    BEGIN
        SELECT besoin_unites INTO v_besoin FROM patient WHERE patient_id = p_id;
        RETURN v_besoin;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN 0;
    END;

    FUNCTION patient_prioritaire(p_patient_id NUMBER) RETURN NUMBER IS
        v_besoin NUMBER;
    BEGIN
        -- On récupère le besoin réel du patient
        SELECT besoin_unites INTO v_besoin FROM patient WHERE patient_id = p_patient_id;
        
        -- Si le besoin est de 3 unités ou plus, c'est urgent (1)
        IF v_besoin >= 3 THEN
            RETURN 1;
        ELSE
            RETURN 0;
        END IF;
    EXCEPTION
        -- Si l'ID n'existe pas ou erreur, on renvoie 0 pour ne pas faire planter l'app
        WHEN OTHERS THEN
            RETURN 0;
    END;

END patient_mgmt_pkg;
/
-- =============================================
-- 1. SPECIFICATION DU PACKAGE
CREATE OR REPLACE PACKAGE STOCK_MGMT_PKG AS
    -- Déclaration de la procédure pour ajouter du stock
    PROCEDURE ADD_STOCK(p_groupe VARCHAR2, p_region VARCHAR2, p_quantite NUMBER);

    -- Déclaration de la procédure pour déduire du stock
    PROCEDURE DEDUCT_STOCK(p_groupe VARCHAR2, p_region VARCHAR2, p_quantite NUMBER);

    -- Déclaration de la procédure pour vérifier et générer les alertes
    PROCEDURE CHECK_ALERTE(p_groupe VARCHAR2, p_region VARCHAR2);
END STOCK_MGMT_PKG;
/
CREATE OR REPLACE PACKAGE BODY STOCK_MGMT_PKG AS

    -- Implémentation : Ajouter du stock
    PROCEDURE ADD_STOCK(p_groupe VARCHAR2, p_region VARCHAR2, p_quantite NUMBER) IS
    BEGIN
        UPDATE stock_sang 
        SET quantite_disponible = quantite_disponible + p_quantite
        WHERE groupe_sanguin = p_groupe AND region = p_region;
        
        -- Si la ligne n'existe pas (nouvelle ville ou nouveau groupe), on l'insère
        IF SQL%NOTFOUND THEN
            INSERT INTO stock_sang (stock_id, groupe_sanguin, region, quantite_disponible)
            VALUES (seq_stock_id.NEXTVAL, p_groupe, p_region, p_quantite);
        END IF;
        COMMIT;
    END ADD_STOCK;

    -- Implémentation : Déduire du stock
    PROCEDURE DEDUCT_STOCK(p_groupe VARCHAR2, p_region VARCHAR2, p_quantite NUMBER) IS
    BEGIN
        UPDATE stock_sang 
        SET quantite_disponible = quantite_disponible - p_quantite
        WHERE groupe_sanguin = p_groupe AND region = p_region;
        COMMIT;
    END DEDUCT_STOCK;

    -- Implémentation : Vérification des seuils critiques
    PROCEDURE CHECK_ALERTE(p_groupe VARCHAR2, p_region VARCHAR2) IS
        v_stock NUMBER;
    BEGIN
        SELECT quantite_disponible INTO v_stock 
        FROM stock_sang 
        WHERE groupe_sanguin = p_groupe AND region = p_region;

        -- Seuil d'alerte défini à 5 unités
        IF v_stock < 5 THEN 
            INSERT INTO alerte_stock (alerte_id, groupe_sanguin, region, message, date_alerte)
            VALUES (seq_alerte_id.NEXTVAL, p_groupe, p_region, '⚠️ Stock Critique : Moins de 5 unités disponibles !', SYSDATE);
            COMMIT;
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            -- Optionnel : Gérer le cas où le stock n'existe pas du tout
            NULL;
    END CHECK_ALERTE;

END STOCK_MGMT_PKG;
/

-- 4 EME nEW package de  trasnfusion 
CREATE OR REPLACE PACKAGE TRANSFUSION_MGMT_PKG AS
    -- Procédure pour enregistrer une transfusion et mettre à jour les stocks
    PROCEDURE REGISTER_TRANSFUSION(
        p_id IN NUMBER,
        p_patient_id IN NUMBER,
        p_medecin_id IN NUMBER,
        p_groupe IN VARCHAR2,
        p_quantite IN NUMBER,
        p_date IN DATE
    );
END TRANSFUSION_MGMT_PKG;
/
CREATE OR REPLACE PACKAGE BODY TRANSFUSION_MGMT_PKG AS

    PROCEDURE REGISTER_TRANSFUSION(
        p_id IN NUMBER,
        p_patient_id IN NUMBER,
        p_medecin_id IN NUMBER,
        p_groupe IN VARCHAR2,
        p_quantite IN NUMBER,
        p_date IN DATE
    ) IS
        v_region VARCHAR2(100);
    BEGIN
        -- 1. Récupération de la région du patient (nécessaire pour le stock)
        SELECT region INTO v_region 
        FROM patient 
        WHERE patient_id = p_patient_id;

        -- 2. Insertion avec le nom de colonne exact : quantite_unites
        INSERT INTO transfusion (
            transfusion_id, 
            patient_id, 
            medecin_id, 
            date_transfusion, 
            quantite_unites, -- Nom corrigé selon votre CREATE TABLE
            groupe_sanguin
        )
        VALUES (
            p_id, 
            p_patient_id, 
            p_medecin_id, 
            p_date, 
            p_quantite, 
            p_groupe
        );

        -- 3. Mise à jour automatique du stock via le package dédié
        -- Déduit la quantité du stock de la région du patient
        STOCK_MGMT_PKG.DEDUCT_STOCK(p_groupe, v_region, p_quantite);
        
        -- 4. Vérification et génération d'alerte si le stock est bas
        STOCK_MGMT_PKG.CHECK_ALERTE(p_groupe, v_region);

        COMMIT;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            raise_application_error(-20001, 'Erreur : Patient ' || p_patient_id || ' introuvable.');
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END REGISTER_TRANSFUSION;

END TRANSFUSION_MGMT_PKG;
/