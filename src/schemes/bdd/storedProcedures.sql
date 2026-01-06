/*
    NOTE DU DEV
    Ce n'est pas la même syntaxe qu'en PL/SQL Oracle
    Pas de Package donc bien s'organiser
*/

/*
    ====================================================================================================================

        Newsletter

    ====================================================================================================================
*/

CREATE OR REPLACE PROCEDURE CREATE_NEWSLETTER_SUB(IN pEmail VARCHAR(255), IN pFirstname VARCHAR(100), IN pLastName VARCHAR(100) )

BEGIN
INSERT INTO NEWSLETTER_SUB (SUB_EMAIL, SUB_FIRSTNAME, SUB_LASTNAME)
VALUES (pEmail, pFirstname, pLastName );
END;

CREATE OR REPLACE PROCEDURE DELETE_NEWSLETTER_SUB(IN pEmail VARCHAR(255))

BEGIN
DELETE FROM NEWSLETTER_SUB WHERE SUB_EMAIL = pEmail;
END;

COMMIT;

/*
    ====================================================================================================================

        Basic

    ====================================================================================================================
*/
CREATE OR REPLACE PROCEDURE CREATE_NEW_USER(
    pEmail VARCHAR(255),
    pNom VARCHAR(20),
    pPrenom VARCHAR(20),
    pDateNaiss DATE,
    pMdp VARCHAR(255),
    pTel VARCHAR(10),
    pGenre INT
)
BEGIN
INSERT INTO benevole (EMAIL, NOM, PRENOM, DATE_NAISSANCE, PASSWORD, TEL, ID_GENRE)
VALUES (
           pEmail,
           pNom,
           pPrenom,
           pDateNaiss,
           pMdp,
           pTel,
           pGenre
       );
END;

CREATE OR REPLACE FUNCTION GET_ROLES(INT pUerId) RETURN

       BEGIN
       END;

/*
    ====================================================================================================================

        Mission

    ====================================================================================================================
*/

/*
Permet de créer une mission ainsi que d'y associer du materiel, des médias et des bénévoles.
La mission est créée dans l'état 'En cours' (il faut que cet état soit présent dans la bdd pour que la procédure fonctionne, quel que soit son ID).
pIdsMedias a la forme → [{ID_MEDIA : INT}]
pIdsMateriels a la forme → [{ID_MATERIEL : INT, QUANTITE : INT}]
pIdsParticipants a la forme → [{ID_BENEVOLE : INT, ID_ROLE_OPERATION : INT}]
Lien vers la doc de PHP pour la gestion des JSONs : https://www.php.net/manual/fr/book.json.php
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE CREATE_MISSION(IN pTitre NVARCHAR(32), IN pNbrBenevoleMax INT, IN pIdCategorie INT, IN pIdsMateriels JSON, IN pIdsMedias JSON, IN pParticipants JSON)

BEGIN

    DECLARE vIdMission INT;
    DECLARE vStockInsuffisant TEXT;
    DECLARE vMessageErreur VARCHAR(1000);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

SELECT GROUP_CONCAT(
               CONCAT('Matériel ID ', idMat.ID_MATERIEL,
                      ' : stock=', IFNULL(m.STOCK, 'INEXISTANT'),
                      ', demandé=', idMat.QUANTITE)
                   SEPARATOR ' | '
       ) INTO vStockInsuffisant
FROM JSON_TABLE(pIdsMateriels, '$[*]' COLUMNS(
        ID_MATERIEL INT PATH '$.ID_MATERIEL',
        QUANTITE INT PATH '$.QUANTITE'
        )) idMat
         LEFT JOIN materiel m ON idMat.ID_MATERIEL = m.ID_MATERIEL
WHERE m.ID_MATERIEL IS NULL
   OR m.STOCK < idMat.QUANTITE;

IF vStockInsuffisant IS NOT NULL THEN
        SET vMessageErreur = CONCAT('Stock insuffisant ou matériel invalide : ', vStockInsuffisant);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = vMessageErreur;
END IF;

INSERT INTO mission (TITRE, NBR_BENEVOLE, ID_STATUT, ID_CATEGORIE)
VALUES (pTitre, pNbrBenevoleMax, (SELECT statut.ID_STATUT FROM statut WHERE NOM_STATUT = 'En cours'), pIdCategorie );

SET vIdMission = LAST_INSERT_ID();

INSERT INTO mission_materiel (ID_MISSION, ID_MATERIEL, QUANTITE)
SELECT vIdMission, idMat.ID_MATERIEL, idMat.QUANTITE
FROM
    JSON_TABLE(pIdsMateriels,
               '$[*]' COLUMNS(
                       ID_MATERIEL INT PATH '$.ID_MATERIEL',
                       QUANTITE INT PATH '$.QUANTITE'
                       )
    ) AS idMat;

UPDATE materiel m
    JOIN JSON_TABLE(pIdsMateriels,
    '$[*]' COLUMNS(
    ID_MATERIEL INT PATH '$.ID_MATERIEL',
    QUANTITE INT PATH '$.QUANTITE'
    )
    ) AS idMat
ON m.ID_MATERIEL = idMat.ID_MATERIEL
    SET m.STOCK = m.STOCK - idMat.QUANTITE
WHERE m.ID_MATERIEL = idMat.ID_MATERIEL;  -- Permet d'éviter un warning de PHPStorm, redondant avec la clause ON

INSERT INTO mission_media (ID_MISSION, ID_MEDIA)
SELECT vIdMission, idMed.ID_MEDIA
FROM
    JSON_TABLE(
            pIdsMedias,
            '$[*]' COLUMNS(
                    ID_MEDIA INT PATH '$.ID_MEDIA'
                    )
    ) idMed;

INSERT INTO mission_participant (ID_MISSION, ID_BENEVOLE, ID_ROLE_OPERATION)
SELECT vIdMission, idPart.ID_BENEVOLE, idPart.ID_ROLE_OPERATION
FROM
    JSON_TABLE(
            pParticipants,
            '$[*]' COLUMNS(
                    ID_BENEVOLE INT PATH '$.ID_BENEVOLE',
                    ID_ROLE_OPERATION INT PATH '$.ID_ROLE_OPERATION'
                    )
    ) idPart;

COMMIT;

END;

DELIMITER ;

/*
Permet de définir une mission comme étant terminée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la BDD.
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE VALIDATE_MISSION(IN pIdMission INT)

BEGIN

    DECLARE vStatutMission VARCHAR(32);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

SET vStatutMission = (SELECT s.NOM_STATUT FROM mission m INNER JOIN statut s ON m.ID_STATUT = s.ID_STATUT WHERE m.ID_MISSION = pIdMission);

    IF vStatutMission IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''existe pas';
END IF;

    IF vStatutMission != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''est pas en cours';
    END IF;

    UPDATE mission
    SET ID_STATUT = (SELECT s.ID_STATUT FROM statut s WHERE s.NOM_STATUT = 'Terminé')
    WHERE ID_MISSION = pIdMission;

    UPDATE materiel m
        JOIN mission_materiel mm ON m.ID_MATERIEL = mm.ID_MATERIEL
    SET m.STOCK = m.STOCK + mm.QUANTITE
    WHERE mm.ID_MISSION = pIdMission;

    COMMIT;

END;

DELIMITER ;

/*
Permet de définir une mission comme étant annulée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la BDD.
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE CANCEL_MISSION(IN pIdMission INT)

BEGIN

    DECLARE vStatutMission VARCHAR(32);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

SET vStatutMission = (SELECT s.NOM_STATUT FROM mission m INNER JOIN statut s ON m.ID_STATUT = s.ID_STATUT WHERE m.ID_MISSION = pIdMission);

    IF vStatutMission IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''existe pas';
END IF;

    IF vStatutMission != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''est pas en cours';
END IF;

UPDATE mission
SET ID_STATUT = (SELECT s.ID_STATUT FROM statut s WHERE s.NOM_STATUT = 'Annulé')
WHERE ID_MISSION = pIdMission;

UPDATE materiel m
    JOIN mission_materiel mm ON m.ID_MATERIEL = mm.ID_MATERIEL
    SET m.STOCK = m.STOCK + mm.QUANTITE
WHERE mm.ID_MISSION = pIdMission;

COMMIT;

END;

DELIMITER ;

/*
    ====================================================================================================================

        Événement

    ====================================================================================================================
*/

/*
Permet de créer un évènement ainsi que d'y associer des missions, et des bénévoles.
L'évènement est créé dans l'état 'En cours' (il faut que cet état soit présent dans la bdd pour que la procédure fonctionne, quel que soit son ID).
pIdsMissions a la forme → [{ID_MISSION : INT}]
pIdsParticipants a la forme → [{ID_BENEVOLE : INT, ID_ROLE_OPERATION : INT}]
Lien vers la doc de PHP pour la gestion des JSONs : https://www.php.net/manual/fr/book.json.php
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE CREATE_EVENT(IN pTitre NVARCHAR(64), IN pDateEvenement DATETIME, IN pIdType INT, IN pIdsMissions JSON, IN pParticipants JSON)

BEGIN

    DECLARE vIdEvenement INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

IF pDateEvenement < NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La date d''un évènement ne peut pas être dans le passé';
END IF;

INSERT INTO evenement (TITRE, DATE_EVENEMENT, STATUT, TYPE_EVENEMENT)
VALUES (pTitre, pDateEvenement, (SELECT statut.ID_STATUT FROM statut WHERE NOM_STATUT = 'En cours'), pIdType );

SET vIdEvenement = LAST_INSERT_ID();

INSERT INTO evenement_mission (ID_EVENEMENT, ID_MISSION)
SELECT vIdEvenement, idMiss.ID_MISSION
FROM
    JSON_TABLE(
            pIdsMissions,
            '$[*]' COLUMNS(
                    ID_MISSION INT PATH '$.ID_MISSION'
                    )
    ) idMiss;

INSERT INTO evenement_participant (ID_EVENEMENT, ID_BENEVOLE, ID_ROLE_OPERATION)
SELECT vIdEvenement, idPart.ID_BENEVOLE, idPart.ID_ROLE_OPERATION
FROM
    JSON_TABLE(
            pParticipants,
            '$[*]' COLUMNS(
                    ID_BENEVOLE INT PATH '$.ID_BENEVOLE',
                    ID_ROLE_OPERATION INT PATH '$.ID_ROLE_OPERATION'
                    )
    ) idPart;

COMMIT;

END;

DELIMITER ;

/*
Permet de définir un évènement comme étant terminé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la BDD.
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE VALIDATE_EVENT(IN pIdEvenement INT)

BEGIN

    DECLARE vStatutEvenement VARCHAR(32);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

SET vStatutEvenement = (SELECT s.NOM_STATUT FROM evenement e INNER JOIN statut s ON e.STATUT = s.ID_STATUT WHERE e.ID_EVENEMENT = pIdEvenement);

    IF vStatutEvenement IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''existe pas';
END IF;

    IF vStatutEvenement != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''est pas en cours';
END IF;

UPDATE evenement
SET STATUT = (SELECT s.ID_STATUT FROM statut s WHERE s.NOM_STATUT = 'Terminé')
WHERE ID_EVENEMENT = pIdEvenement;

COMMIT;

END;

DELIMITER ;

/*
Permet de définir un évènement comme étant annulé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la BDD.
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE CANCEL_EVENT(IN pIdEvenement INT)

BEGIN

    DECLARE vStatutEvenement VARCHAR(32);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

SET vStatutEvenement = (SELECT s.NOM_STATUT FROM evenement e INNER JOIN statut s ON e.STATUT = s.ID_STATUT WHERE e.ID_EVENEMENT = pIdEvenement);

    IF vStatutEvenement IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''existe pas';
END IF;

    IF vStatutEvenement != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''est pas en cours';
END IF;

UPDATE evenement
SET STATUT = (SELECT s.ID_STATUT FROM statut s WHERE s.NOM_STATUT = 'Annulé')
WHERE ID_EVENEMENT = pIdEvenement;

COMMIT;

END;

DELIMITER ;

/*
    ====================================================================================================================

        Donation

    ====================================================================================================================
*/

/*
Permet de créer une donation en normalisant les noms (TRIM+LOWER+NULLIF), vérifiant/créant l'organisme si nécessaire,
vérifiant/créant l'acteur_externe (particulier ou organisme), en signalant une erreur si les deux noms sont vides,
et en insérant la donation dans une transaction atomique.
*/

DELIMITER $$

CREATE OR REPLACE PROCEDURE CREATE_DONATION(
    IN pMontant INT,
    IN pDateDonation DATE,
    IN pDescription VARCHAR(512),
    IN pNomActeur VARCHAR(64),
    IN pNomOrganisme VARCHAR(64)
)

BEGIN
    DECLARE vNomActeur VARCHAR(64);
    DECLARE vNomOrg VARCHAR(64);
    DECLARE vIdOrganisme INT;
    DECLARE vIdActeur INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Normalisation : TRIM + LOWER ; convertir chaîne vide en NULL
    SET vNomActeur = NULLIF(LOWER(TRIM(pNomActeur)), '');
    SET vNomOrg = NULLIF(LOWER(TRIM(pNomOrganisme)), '');

    -- Validation métier
    IF vNomActeur IS NULL AND vNomOrg IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un nom d\'acteur ou d\'organisme doit être fourni';
    END IF;

    IF pMontant IS NULL OR pMontant <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le montant doit être supérieur à 0';
    END IF;

    -- Si organisme fourni : rechercher ou créer l'organisme, puis rechercher/créer un ACTEUR_EXTERNE lié
    IF vNomOrg IS NOT NULL THEN
        SELECT ID_ORGANISME INTO vIdOrganisme
        FROM ORGANISME
        WHERE LOWER(TRIM(NOM_ORGANISME)) = vNomOrg
        LIMIT 1;

        IF vIdOrganisme IS NULL THEN
            INSERT INTO ORGANISME (NOM_ORGANISME) VALUES (pNomOrganisme);
            SET vIdOrganisme = LAST_INSERT_ID();
        END IF;

        SELECT ID_ACTEUR_EXTERNE INTO vIdActeur
        FROM ACTEUR_EXTERNE
        WHERE ORGANISME = vIdOrganisme AND (NOM_ACTEUR IS NULL OR NOM_ACTEUR = '')
        LIMIT 1;

        IF vIdActeur IS NULL THEN
            INSERT INTO ACTEUR_EXTERNE (NOM_ACTEUR, ORGANISME) VALUES (NULL, vIdOrganisme);
            SET vIdActeur = LAST_INSERT_ID();
        END IF;

    ELSE
        -- Particulier : rechercher ou créer un ACTEUR_EXTERNE sans organisme
        SELECT ID_ACTEUR_EXTERNE INTO vIdActeur
        FROM ACTEUR_EXTERNE
        WHERE LOWER(TRIM(NOM_ACTEUR)) = vNomActeur AND ORGANISME IS NULL
        LIMIT 1;

        IF vIdActeur IS NULL THEN
            INSERT INTO ACTEUR_EXTERNE (NOM_ACTEUR, ORGANISME) VALUES (pNomActeur, NULL);
            SET vIdActeur = LAST_INSERT_ID();
        END IF;
    END IF;

    -- Insertion de la donation
    INSERT INTO DONATION (MONTANT, DATE_DONATION, DESCRIPTION, ACTEUR_EXTERNE)
    VALUES (pMontant, pDateDonation, pDescription, vIdActeur);

    COMMIT;

END;

DELIMITER ;
