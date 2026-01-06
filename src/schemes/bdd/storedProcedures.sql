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

/*
 CREATE OR REPLACE FUNCTION GET_ROLES(INT pUerId) RETURN

        BEGIN
        END;

 Je sais pas qui a fait ça mais ça serait cool de finir ses fonctions avant de les push -_-
 Sauf si c'est Théo, toi tu as le droit
*/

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

CREATE OR REPLACE PROCEDURE CREATE_MISSION(IN pTitre VARCHAR(32), IN pNbrBenevoleMax INT, IN pIdCategorie INT, IN pIdsMateriels JSON, IN pIdsMedias JSON, IN pParticipants JSON)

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

/*
Permet de définir une mission comme étant terminée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la BDD.
*/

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

/*
Permet de définir une mission comme étant annulée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la BDD.
*/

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

/*
Permet de mettre à jour une mission. Tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
Ne permets pas de changer le materiel, les medias ou les bénévoles associés.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION(IN pIdMission INT, IN pTitre VARCHAR(32), IN pDateCreaMission DATE, IN pNbrBenevole INT, IN pIdStatut INT, IN pIdCategorie INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    UPDATE mission
    SET
        TITRE = COALESCE(pTitre, TITRE),
        DATE_CREA_MISSION = COALESCE(pDateCreaMission, DATE_CREA_MISSION),
        NBR_BENEVOLE = COALESCE(pNbrBenevole, NBR_BENEVOLE),
        ID_STATUT = COALESCE(pIdStatut, ID_STATUT),
        ID_CATEGORIE = COALESCE(pIdCategorie, ID_CATEGORIE)
    WHERE ID_MISSION = pIdMission;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un materiel et une mission.
La quantité ne peut pas être négative.
Une quantité null ou de 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION_MATERIEL(IN pIdMission INT, IN pIdMateriel INT, IN pQuantite INT)

BEGIN

    DECLARE vStock INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pQuantite < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La quantité ne peut pas être négative';
    end if;

    IF pQuantite = 0 OR pQuantite IS NULL THEN
        UPDATE materiel
        SET STOCK = STOCK + COALESCE((SELECT QUANTITE FROM mission_materiel mt WHERE mt.ID_MATERIEL = pIdMateriel AND mt.ID_MISSION = pIdMission), 0)
        WHERE ID_MATERIEL = pIdMateriel;
        DELETE FROM mission_materiel WHERE ID_MISSION = pIdMission AND ID_MATERIEL = pIdMateriel;
    end if;

    IF pQuantite <> 0 THEN

        SET vStock = ((SELECT STOCK FROM materiel WHERE ID_MATERIEL = pIdMateriel) + COALESCE((SELECT QUANTITE FROM mission_materiel mt WHERE mt.ID_MATERIEL = pIdMateriel AND mt.ID_MISSION = pIdMission), 0));

        IF pQuantite > vStock THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuffisant';
        end if;

        INSERT INTO mission_materiel (ID_MISSION, ID_MATERIEL, QUANTITE)
        VALUES (pIdMission, pIdMateriel, pQuantite)
        ON DUPLICATE KEY UPDATE QUANTITE = pQuantite;

        UPDATE materiel SET STOCK = vStock - pQuantite WHERE ID_MATERIEL = pIdMateriel;
    end if;

    COMMIT;

END;

/*
Permet d'associer un média à une mission.
*/

CREATE OR REPLACE PROCEDURE ADD_MISSION_MEDIA(IN pIdMission INT, IN pIdMedia INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    INSERT IGNORE INTO mission_media (ID_MISSION, ID_MEDIA) VALUES (pIdMission, pIdMedia);

    COMMIT;

END;

/*
Permet de dissocier un média d'une mission.
*/

CREATE OR REPLACE PROCEDURE REMOVE_MISSION_MEDIA(IN pIdMission INT, IN pIdMedia INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    DELETE FROM mission_media WHERE ID_MISSION = pIdMission AND ID_MEDIA = pIdMedia;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et une mission.
Mettre la date ou le rôle à null permet de ne pas les modifier
Un rôle null ou inférieur ou égal à 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION_PARTICIPANTS(IN pIdMission INT, IN pIdBenevole INT, IN pDateAffectation DATETIME, IN pIdRoleOperation INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pIdRoleOperation <= 0 OR pIdRoleOperation IS NULL THEN
        DELETE FROM mission_participant WHERE ID_MISSION = pIdMission AND ID_BENEVOLE = pIdBenevole;
    end if;

    IF pIdRoleOperation > 0 THEN
        INSERT INTO mission_participant (ID_MISSION, ID_BENEVOLE, DATE_AFFECTATION, ID_ROLE_OPERATION)
        VALUES (pIdMission, pIdBenevole, COALESCE(pDateAffectation, NOW()), pIdRoleOperation)
        ON DUPLICATE KEY UPDATE DATE_AFFECTATION = COALESCE(pDateAffectation, DATE_AFFECTATION), ID_ROLE_OPERATION = pIdRoleOperation;
    end if;

    COMMIT;

END;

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

CREATE OR REPLACE PROCEDURE CREATE_EVENT(IN pTitre VARCHAR(64), IN pDateEvenement DATETIME, IN pIdType INT, IN pIdsMissions JSON, IN pParticipants JSON)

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

/*
Permet de définir un évènement comme étant terminé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la BDD.
*/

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

/*
Permet de définir un évènement comme étant annulé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la BDD.
*/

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



/*
Permet de mettre à jour un évènement. Tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
Ne permets pas de changer les missions ou les bénévoles associés.
*/

CREATE OR REPLACE PROCEDURE UPDATE_EVENT(IN pIdEvenement INT, IN pTitre VARCHAR(32), IN pDateEvenement DATE, IN pStatut INT, IN pTypeEvenement INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    UPDATE evenement
    SET
        TITRE = COALESCE(pTitre, TITRE),
        DATE_EVENEMENT = COALESCE(pDateEvenement, DATE_EVENEMENT),
        STATUT = COALESCE(pStatut, STATUT),
        TYPE_EVENEMENT = COALESCE(pTypeEvenement, TYPE_EVENEMENT)
    WHERE ID_EVENEMENT = pIdEvenement;

    COMMIT;

END;

/*
Permet d'associer une mission à un évènement.
*/

CREATE OR REPLACE PROCEDURE ADD_EVENT_MISSION(IN pIdEvenement INT, IN pIdMission INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    INSERT IGNORE INTO evenement_mission (ID_EVENEMENT, ID_MISSION) VALUES (pIdEvenement, pIdMission);

    COMMIT;

END;

/*
Permet de dissocier une mission d'un évènement.
*/

CREATE OR REPLACE PROCEDURE REMOVE_EVENT_MISSION(IN pIdEvenement INT, IN pIdMission INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    DELETE FROM evenement_mission WHERE ID_EVENEMENT = pIdEvenement AND ID_MISSION = pIdMission;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et un évènement.
Mettre la date ou le rôle à null permet de ne pas les modifier
Un rôle null ou inférieur ou égal à 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_EVENT_PARTICIPANTS(IN pIdEvenement INT, IN pIdBenevole INT, IN pDateAffectation DATETIME, IN pIdRoleOperation INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pIdRoleOperation <= 0 OR pIdRoleOperation IS NULL THEN
        DELETE FROM evenement_participant WHERE ID_EVENEMENT = pIdEvenement AND ID_BENEVOLE = pIdBenevole;
    end if;

    IF pIdRoleOperation > 0 THEN
        INSERT INTO evenement_participant (ID_EVENEMENT, ID_BENEVOLE, DATE_AFFECTATION, ID_ROLE_OPERATION)
        VALUES (pIdEvenement, pIdBenevole, COALESCE(pDateAffectation, NOW()), pIdRoleOperation)
        ON DUPLICATE KEY UPDATE DATE_AFFECTATION = COALESCE(pDateAffectation, DATE_AFFECTATION), ID_ROLE_OPERATION = pIdRoleOperation;
    end if;

    COMMIT;

END;
