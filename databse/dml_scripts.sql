 -- Table DONNEUR (données existantes)
INSERT INTO donneur VALUES (1, 'Hamza', 'Oulaidi', TO_DATE('1990-05-12','YYYY-MM-DD'), 'Homme', 'O+', 'Azrou', '0600000001', 'ali@example.com', TO_DATE('2026-01-01','YYYY-MM-DD'));
INSERT INTO donneur VALUES (2, 'Farah', 'Jellouli', TO_DATE('1985-03-22','YYYY-MM-DD'), 'Femme', 'A+', 'Rabat', '0600000002', 'sara@example.com', TO_DATE('2026-01-05','YYYY-MM-DD'));
INSERT INTO donneur VALUES (3, 'Youssef', 'Hassan', TO_DATE('1992-07-10','YYYY-MM-DD'), 'Homme', 'B+', 'Marrakech', '0600000003', 'youssef@example.com', TO_DATE('2026-01-10','YYYY-MM-DD'));
INSERT INTO donneur VALUES (4, 'Fatima', 'Zahra', TO_DATE('1995-09-15','YYYY-MM-DD'), 'Femme', 'AB+', 'Fès', '0600000004', 'fatima@example.com', TO_DATE('2026-01-12','YYYY-MM-DD'));
INSERT INTO donneur VALUES (5, 'Omar', 'Khalid', TO_DATE('1988-11-20','YYYY-MM-DD'), 'Homme', 'O-', 'Agadir', '0600000005', 'omar@example.com', TO_DATE('2026-01-15','YYYY-MM-DD'));
INSERT INTO donneur VALUES (6, 'Nadia', 'Ali', TO_DATE('1993-04-05','YYYY-MM-DD'), 'Femme', 'A-', 'Tangier', '0600000006', 'nadia@example.com', TO_DATE('2026-01-18','YYYY-MM-DD'));
INSERT INTO donneur VALUES (7, 'Karim', 'Saidi', TO_DATE('1987-06-25','YYYY-MM-DD'), 'Homme', 'B-', 'Oujda', '0600000007', 'karim@example.com', TO_DATE('2026-01-20','YYYY-MM-DD'));
INSERT INTO donneur VALUES (8, 'Leila', 'Mansour', TO_DATE('1991-02-14','YYYY-MM-DD'), 'Femme', 'AB-', 'Casablanca', '0600000008', 'leila@example.com', TO_DATE('2026-01-22','YYYY-MM-DD'));
INSERT INTO donneur VALUES (9, 'Hicham', 'Tazi', TO_DATE('1989-08-30','YYYY-MM-DD'), 'Homme', 'O+', 'Rabat', '0600000009', 'hicham@example.com', TO_DATE('2026-01-25','YYYY-MM-DD'));
INSERT INTO donneur VALUES (10, 'Samira', 'Boukhris', TO_DATE('1994-12-01','YYYY-MM-DD'), 'Femme', 'A+', 'Marrakech', '0600000010', 'samira@example.com', TO_DATE('2026-01-27','YYYY-MM-DD'));
INSERT INTO donneur VALUES (11, 'Ali', 'Ben Salah', TO_DATE('1990-05-12','YYYY-MM-DD'), 'M', 'O+', 'Casablanca', '0612345678', 'ali.bensalah@email.com', TO_DATE('2026-02-01','YYYY-MM-DD'));
INSERT INTO donneur VALUES (12, 'Sara', 'El Amrani', TO_DATE('1995-07-20','YYYY-MM-DD'), 'F', 'A-', 'Rabat', '0623456789', 'sara.elamrani@email.com', TO_DATE('2026-02-02','YYYY-MM-DD'));

-- Donneurs ajoutés pour équilibrer les classes
-- Actifs
INSERT INTO donneur VALUES (13, 'Samir', 'Active', TO_DATE('1980-02-15','YYYY-MM-DD'), 'Homme', 'O+', 'Casablanca', '0600000013', 'samir.active@example.com', TO_DATE('2026-01-20','YYYY-MM-DD'));
INSERT INTO donneur VALUES (14, 'Laila', 'Active', TO_DATE('1993-06-10','YYYY-MM-DD'), 'Femme', 'A-', 'Rabat', '0600000014', 'laila.active@example.com', TO_DATE('2026-01-25','YYYY-MM-DD'));

-- Inactifs
INSERT INTO donneur VALUES (15, 'Hassan', 'Inactive', TO_DATE('1987-09-25','YYYY-MM-DD'), 'Homme', 'B+', 'Marrakech', '0600000015', 'hassan.inactive@example.com', NULL);
INSERT INTO donneur VALUES (16, 'Nadia', 'Inactive', TO_DATE('1995-11-02','YYYY-MM-DD'), 'Femme', 'AB+', 'Fès', '0600000016', 'nadia.inactive@example.com', NULL);


 
 
 --table patient 
INSERT INTO patient VALUES (1, 'Mohamed', 'Ali', TO_DATE('1975-03-10','YYYY-MM-DD'), 'M', 'A+', 'Casablanca', 'Anémie', 2);
INSERT INTO patient VALUES (2, 'Khadija', 'Saad', TO_DATE('1980-07-22','YYYY-MM-DD'), 'F', 'O+', 'Rabat', 'Accident', 3);
INSERT INTO patient VALUES (3, 'Yassine', 'Badr', TO_DATE('1995-01-15','YYYY-MM-DD'), 'M', 'B+', 'Marrakech', 'Chirurgie', 1);
INSERT INTO patient VALUES (4, 'Salma', 'Hafid', TO_DATE('2000-09-05','YYYY-MM-DD'), 'F', 'AB+', 'Fès', 'Leucémie', 4);
INSERT INTO patient VALUES (5, 'Hamza', 'Nouri', TO_DATE('1988-11-11','YYYY-MM-DD'), 'M', 'O-', 'Agadir', 'Accident', 2);
INSERT INTO patient VALUES (6, 'Imane', 'Cherkaoui', TO_DATE('1992-04-18','YYYY-MM-DD'), 'F', 'A-', 'Tangier', 'Opération', 1);
INSERT INTO patient VALUES (7, 'Rachid', 'El Idrissi', TO_DATE('1983-06-25','YYYY-MM-DD'), 'M', 'B-', 'Oujda', 'Dialyse', 2);
INSERT INTO patient VALUES (8, 'Houda', 'Mekki', TO_DATE('1997-02-14','YYYY-MM-DD'), 'F', 'AB-', 'Casablanca', 'Cancer', 3);
INSERT INTO patient VALUES (9, 'Mustapha', 'Tazi', TO_DATE('1979-08-30','YYYY-MM-DD'), 'M', 'O+', 'Rabat', 'Accident', 2);
INSERT INTO patient VALUES (10, 'Zineb', 'Boukhris', TO_DATE('1994-12-01','YYYY-MM-DD'), 'F', 'A+', 'Marrakech', 'Opération', 1);
INSERT INTO patient VALUES (11, 'Mohamed', 'El Idrissi', TO_DATE('1985-03-12','YYYY-MM-DD'), 'M', 'A+', 'Fès', 'Anémie sévère', 3);

-- Donneur actif (a déjà donné récemment)
INSERT INTO donneur (donneur_id, nom, prenom, date_naissance, sexe, groupe_sanguin, region, date_derniere_don)
VALUES (101, 'Ahmed', 'Benali', TO_DATE('1985-06-12','YYYY-MM-DD'), 'M', 'A+', 'Casablanca', TO_DATE('2025-12-01','YYYY-MM-DD'));

-- Donneur actif
INSERT INTO donneur (donneur_id, nom, prenom, date_naissance, sexe, groupe_sanguin, region, date_derniere_don)
VALUES (102, 'Fatima', 'Zahra', TO_DATE('1990-03-20','YYYY-MM-DD'), 'F', 'O-', 'Rabat', TO_DATE('2026-01-15','YYYY-MM-DD'));

-- Donneur inactif (jamais donné ou pas de date enregistrée)
INSERT INTO donneur (donneur_id, nom, prenom, date_naissance, sexe, groupe_sanguin, region, date_derniere_don)
VALUES (103, 'Youssef', 'Karim', TO_DATE('1978-11-05','YYYY-MM-DD'), 'M', 'B+', 'Marrakech', NULL);

-- Donneur inactif
INSERT INTO donneur (donneur_id, nom, prenom, date_naissance, sexe, groupe_sanguin, region, date_derniere_don)
VALUES (104, 'Nadia', 'Hassan', TO_DATE('1995-09-18','YYYY-MM-DD'), 'F', 'AB+', 'Fès', NULL);

--table campagne 

INSERT INTO campagne VALUES (1, 'Campagne Casablanca Janvier', TO_DATE('2026-01-01','YYYY-MM-DD'), TO_DATE('2026-01-31','YYYY-MM-DD'), 'Casablanca', 100);
INSERT INTO campagne VALUES (2, 'Campagne Rabat Février', TO_DATE('2026-02-01','YYYY-MM-DD'), TO_DATE('2026-02-28','YYYY-MM-DD'), 'Rabat', 80);
INSERT INTO campagne VALUES (3, 'Campagne Marrakech Mars', TO_DATE('2026-03-01','YYYY-MM-DD'), TO_DATE('2026-03-31','YYYY-MM-DD'), 'Marrakech', 120);
INSERT INTO campagne VALUES (4, 'Campagne Fès Avril', TO_DATE('2026-04-01','YYYY-MM-DD'), TO_DATE('2026-04-30','YYYY-MM-DD'), 'Fès', 90);
INSERT INTO campagne VALUES (5, 'Campagne Agadir Mai', TO_DATE('2026-05-01','YYYY-MM-DD'), TO_DATE('2026-05-31','YYYY-MM-DD'), 'Agadir', 70);
INSERT INTO campagne VALUES (6, 'Campagne Tangier Juin', TO_DATE('2026-06-01','YYYY-MM-DD'), TO_DATE('2026-06-30','YYYY-MM-DD'), 'Tangier', 85);
INSERT INTO campagne VALUES (6, 'Campagne Tangier Juin', TO_DATE('2026-06-01','YYYY-MM-DD'), TO_DATE('2026-06-30','YYYY-MM-DD'), 'Tangier', 85);
INSERT INTO campagne VALUES (7, 'Campagne Oujda Juillet', TO_DATE('2026-07-01','YYYY-MM-DD'), TO_DATE('2026-07-31','YYYY-MM-DD'), 'Oujda', 60);
INSERT INTO campagne VALUES (8, 'Campagne Casablanca Août', TO_DATE('2026-08-01','YYYY-MM-DD'), TO_DATE('2026-08-31','YYYY-MM-DD'), 'Casablanca', 110);
INSERT INTO campagne VALUES (9, 'Campagne Rabat Septembre', TO_DATE('2026-09-01','YYYY-MM-DD'), TO_DATE('2026-09-30','YYYY-MM-DD'), 'Rabat', 95);
INSERT INTO campagne VALUES (10, 'Campagne Marrakech Octobre', TO_DATE('2026-10-01','YYYY-MM-DD'), TO_DATE('2026-10-31','YYYY-MM-DD'), 'Marrakech', 130);

-- table don 
INSERT INTO don VALUES (1, 1, 1, TO_DATE('2026-01-02','YYYY-MM-DD'), 1);
INSERT INTO don VALUES (2, 2, 2, TO_DATE('2026-02-05','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (3, 3, 3, TO_DATE('2026-03-10','YYYY-MM-DD'), 1);
INSERT INTO don VALUES (4, 4, 4, TO_DATE('2026-04-12','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (5, 5, 5, TO_DATE('2026-05-15','YYYY-MM-DD'), 1);
INSERT INTO don VALUES (6, 6, 6, TO_DATE('2026-06-18','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (7, 7, 7, TO_DATE('2026-07-20','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (8, 8, 8, TO_DATE('2026-08-22','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (9, 9, 9, TO_DATE('2026-09-25','YYYY-MM-DD'), 2);
INSERT INTO don VALUES (10, 10, 10, TO_DATE('2026-10-28','YYYY-MM-DD'), 2);

-- table stock_sang 
INSERT INTO stock_sang VALUES (1, 'O+', 'Casablanca', 16);
INSERT INTO stock_sang VALUES (2, 'A+', 'Rabat', 12);
INSERT INTO stock_sang VALUES (3, 'B+', 'Marrakech', 8);
INSERT INTO stock_sang VALUES (4, 'AB+', 'Fès', 5);
INSERT INTO stock_sang VALUES (5, 'O-', 'Agadir', 3);
INSERT INTO stock_sang VALUES (6, 'A-', 'Tangier', 7);
INSERT INTO stock_sang VALUES (7, 'B-', 'Oujda', 4);
INSERT INTO stock_sang VALUES (8, 'AB-', 'Casablanca', 3);
INSERT INTO stock_sang VALUES (9, 'O+', 'Rabat', 10);
INSERT INTO stock_sang VALUES (10, 'A+', 'Marrakech', 9);

-- Données ajoutées pour enrichir la diversité
 -- Quantités faibles
INSERT INTO stock_sang VALUES (11, 'B+', 'Fès', 2);
INSERT INTO stock_sang VALUES (12, 'AB+', 'Agadir', 1); 
   -- Quantités moyennes 
INSERT INTO stock_sang VALUES (13, 'O-', 'Tangier', 20); 
INSERT INTO stock_sang VALUES (14, 'A-', 'Casablanca', 15); 
   -- Quantités élevées 
INSERT INTO stock_sang VALUES (15, 'O+', 'Marrakech', 50);
INSERT INTO stock_sang VALUES (16, 'AB-', 'Rabat', 40);
-- table compatibilite
INSERT INTO compatibilite VALUES (1, 'O-', 'O-', 'Y');
INSERT INTO compatibilite VALUES (2, 'O-', 'O+', 'Y');
INSERT INTO compatibilite VALUES (3, 'O-', 'A+', 'Y');
INSERT INTO compatibilite VALUES (4, 'O-', 'B+', 'Y');
INSERT INTO compatibilite VALUES (5, 'O-', 'AB+', 'Y');
INSERT INTO compatibilite VALUES (6, 'A-', 'A-', 'Y');
INSERT INTO compatibilite VALUES (7, 'A-', 'A+', 'Y');
INSERT INTO compatibilite VALUES (8, 'B-', 'B-', 'Y');
INSERT INTO compatibilite VALUES (9, 'B-', 'B+', 'Y');
INSERT INTO compatibilite VALUES (10, 'AB-', 'AB-', 'Y');

-- Table COMPATIBILITE 

-- Données ajoutées pour enrichir la diversité
-- Compatibilités supplémentaires
INSERT INTO compatibilite VALUES (11, 'A+', 'A+', 'Y');
INSERT INTO compatibilite VALUES (12, 'B+', 'B+', 'Y');
INSERT INTO compatibilite VALUES (13, 'AB+', 'AB+', 'Y');
INSERT INTO compatibilite VALUES (14, 'O+', 'O+', 'Y');

-- Incompatibilités (N)
INSERT INTO compatibilite VALUES (15, 'A+', 'B+', 'N');
INSERT INTO compatibilite VALUES (16, 'A+', 'AB-', 'N');
INSERT INTO compatibilite VALUES (17, 'B+', 'A+', 'N');
INSERT INTO compatibilite VALUES (18, 'O+', 'AB-', 'N');
INSERT INTO compatibilite VALUES (19, 'AB-', 'O+', 'N');
INSERT INTO compatibilite VALUES (20, 'AB+', 'O-', 'N');
-- table hopital
INSERT INTO hospital VALUES (1, 'CHU Casablanca', 'Casablanca', 'Bd Hassan II', '0522000001');
INSERT INTO hospital VALUES (2, 'CHU Rabat', 'Rabat', 'Av Mohammed V', '0522000002');
INSERT INTO hospital VALUES (3, 'CHU Marrakech', 'Marrakech', 'Rue Bab Doukkala', '0522000003');
INSERT INTO hospital VALUES (4, 'CHU Fès', 'Fès', 'Quartier Atlas', '0522000004');
INSERT INTO hospital VALUES (5, 'CHU Agadir', 'Agadir', 'Av Hassan II', '0522000005');
INSERT INTO hospital VALUES (6, 'CHU Tangier', 'Tangier', 'Av Mohammed VI', '0522000006');
INSERT INTO hospital VALUES (7, 'CHU Oujda', 'Oujda', 'Centre Ville', '0522000007');
INSERT INTO hospital VALUES (8, 'Clinique Anfa', 'Casablanca', 'Bd Anfa', '0522000008');
INSERT INTO hospital VALUES (9, 'Clinique Souissi', 'Rabat', 'Souissi', '0522000009');
INSERT INTO hospital VALUES (10, 'Clinique Menara', 'Marrakech', 'Menara', '0522000010');
--Table MÉDECIN
INSERT INTO medecin VALUES (1, 'Ahmed', 'Tazi', 'Hématologie', 1);
INSERT INTO medecin VALUES (2, 'Leila', 'Mansour', 'Transfusion', 2);
INSERT INTO medecin VALUES (3, 'Youssef', 'Bennani', 'Urgences', 3);
INSERT INTO medecin VALUES (4, 'Samira', 'El Idrissi', 'Oncologie', 4);
INSERT INTO medecin VALUES (5, 'Omar', 'Cherkaoui', 'Chirurgie', 5);
INSERT INTO medecin VALUES (6, 'Nadia', 'Saidi', 'Pédiatrie', 6);
INSERT INTO medecin VALUES (7, 'Karim', 'Hafid', 'Cardiologie', 7);
INSERT INTO medecin VALUES (8, 'El Kettani', 'Rachid', 'Transfusion', 8);
INSERT INTO medecin VALUES (9, 'Hicham', 'Nouri', 'Urgences', 9);
INSERT INTO medecin VALUES (10, 'Salma', 'Boukhris', 'Hématologie', 10);
--Table TRANSFUSION
INSERT INTO transfusion VALUES (1, 1, 1, TO_DATE('2026-01-10','YYYY-MM-DD'), 2, 'A+');
INSERT INTO transfusion VALUES (2, 2, 2, TO_DATE('2026-02-12','YYYY-MM-DD'), 1, 'O+');
INSERT INTO transfusion VALUES (3, 3, 3, TO_DATE('2026-03-15','YYYY-MM-DD'), 2, 'B+');
INSERT INTO transfusion VALUES (4, 4, 4, TO_DATE('2026-04-18','YYYY-MM-DD'), 3, 'AB+');
INSERT INTO transfusion VALUES (5, 5, 5, TO_DATE('2026-05-20','YYYY-MM-DD'), 1, 'O-');
INSERT INTO transfusion VALUES (6, 6, 6, TO_DATE('2026-06-22','YYYY-MM-DD'), 2, 'A-');
INSERT INTO transfusion VALUES (7, 7, 7, TO_DATE('2026-07-25','YYYY-MM-DD'), 1, 'B-');
INSERT INTO transfusion VALUES (8, 8, 8, TO_DATE('2026-08-28','YYYY-MM-DD'), 2, 'AB-');
INSERT INTO transfusion VALUES (9, 9, 9, TO_DATE('2026-09-30','YYYY-MM-DD'), 3, 'O+');
INSERT INTO transfusion VALUES (10, 10, 10, TO_DATE('2026-10-05','YYYY-MM-DD'), 2, 'A+');
--Table RENDEZ_VOUS
INSERT INTO rendez_vous VALUES (1, 1, 1, TO_DATE('2026-01-15','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (2, 2, 2, TO_DATE('2026-02-20','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (3, 3, 3, TO_DATE('2026-03-25','YYYY-MM-DD'), 'Annulé');
INSERT INTO rendez_vous VALUES (4, 4, 4, TO_DATE('2026-04-28','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (5, 5, 5, TO_DATE('2026-05-30','YYYY-MM-DD'), 'Effectué');
INSERT INTO rendez_vous VALUES (6, 6, 6, TO_DATE('2026-06-10','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (7, 7, 7, TO_DATE('2026-07-15','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (8, 8, 8, TO_DATE('2026-08-20','YYYY-MM-DD'), 'Annulé');
INSERT INTO rendez_vous VALUES (9, 9, 9, TO_DATE('2026-09-25','YYYY-MM-DD'), 'Planifié');
INSERT INTO rendez_vous VALUES (10, 10, 10, TO_DATE('2026-10-30','YYYY-MM-DD'), 'Effectué');
-- table test_sang
INSERT INTO test_sang VALUES (1, 1, TO_DATE('2026-01-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (2, 2, TO_DATE('2026-02-01','YYYY-MM-DD'), 'Non valide', 'Anémie détectée');
INSERT INTO test_sang VALUES (3, 3, TO_DATE('2026-03-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (4, 4, TO_DATE('2026-04-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (5, 5, TO_DATE('2026-05-01','YYYY-MM-DD'), 'Non valide', 'Tension basse');
INSERT INTO test_sang VALUES (6, 6, TO_DATE('2026-06-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (7, 7, TO_DATE('2026-07-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (8, 8, TO_DATE('2026-08-01','YYYY-MM-DD'), 'Non valide', 'Infection détectée');
INSERT INTO test_sang VALUES (9, 9, TO_DATE('2026-09-01','YYYY-MM-DD'), 'OK', 'Test normal');
INSERT INTO test_sang VALUES (10, 10, TO_DATE('2026-10-01','YYYY-MM-DD'), 'OK', 'Test normal');


-- Mise à jour pour l'ID 13 (Samir -> Youssef Aibi)
-- Note: Vous aviez demandé Samir/Youssef et Abdi, j'applique ici
UPDATE donneur 
SET nom = 'Youssef', prenom = 'Aibi' 
WHERE donneur_id = 13;

-- Mise à jour pour l'ID 14 (Laila -> Dounia Hafid)
UPDATE donneur 
SET nom = 'Dounia', prenom = 'Hafid' 
WHERE donneur_id = 14;

-- Mise à jour pour l'ID 15 (Hassan -> Mokhtar Barradi)
UPDATE donneur 
SET nom = 'Mokhtar', prenom = 'Barradi' 
WHERE donneur_id = 15;

-- Validation définitive des modifications
COMMIT;