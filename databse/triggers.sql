--1. TRG_DONNEUR_AUDIT
CREATE OR REPLACE TRIGGER trg_donneur_audit
AFTER UPDATE ON donneur
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Audit: Donneur ' || :OLD.donneur_id || ' modifié le ' || TO_CHAR(SYSDATE,'YYYY-MM-DD HH24:MI'));
END;
/
--2. TRG_STOCK_ALERT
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

-- 3. TRG_TEST_AVANT_DON
CREATE OR REPLACE TRIGGER trg_test_before_don
BEFORE INSERT ON don
FOR EACH ROW
DECLARE
    v_result VARCHAR2(20);
BEGIN
    SELECT resultat INTO v_result
    FROM test_sang
    WHERE donneur_id = :NEW.donneur_id
      AND date_test = (SELECT MAX(date_test) FROM test_sang WHERE donneur_id = :NEW.donneur_id);

    IF v_result <> 'OK' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Don refusé : test sanguin non valide.');
    END IF;
END;
/
--4. TRG_TRANSFUSION_UPDATE
CREATE OR REPLACE TRIGGER trg_transfusion_update
AFTER INSERT ON transfusion
FOR EACH ROW
BEGIN
    UPDATE stock_sang
    SET quantite_disponible = quantite_disponible - :NEW.quantite_unites
    WHERE groupe_sanguin = :NEW.groupe_sanguin
      AND region = (SELECT region FROM patient WHERE patient_id = :NEW.patient_id);
END;
/
--5. PROGRÈS DE LA CAMPAGNE TRG
CREATE OR REPLACE TRIGGER trg_campaign_progress
AFTER INSERT ON don
FOR EACH ROW
DECLARE
    v_total NUMBER;
BEGIN
    SELECT SUM(quantite_unites) INTO v_total
    FROM don WHERE campagne_id = :NEW.campagne_id;

    DBMS_OUTPUT.PUT_LINE('Progression campagne ' || :NEW.campagne_id || ' : ' || v_total || ' unités collectées.');
END;
/
