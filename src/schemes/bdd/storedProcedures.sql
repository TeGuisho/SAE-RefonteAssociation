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

DELIMITER $$

CREATE OR REPLACE PROCEDURE CREATE_MISSION(IN pTitre NVARCHAR(32), IN pNbrBenevoleMax INT, IN pIdCategorie INT, IN pIdsMateriels JSON, IN pIdsMedias JSON, IN pParticipants JSON)

BEGIN

    DECLARE vIdMission INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;

START TRANSACTION;

INSERT INTO mission (TITRE, NBR_BENEVOLE, ID_STATUT, ID_CATEGORIE)
VALUES (pTitre, pNbrBenevoleMax, (SELECT statut.ID_STATUT FROM statut WHERE NOM_STATUT = 'En cours'), pIdCategorie );

SET vIdMission = LAST_INSERT_ID();

INSERT INTO mission_materiel (ID_MISSION, ID_MATERIEL)
SELECT vIdMission, idMat.ID_MATERIEL
FROM
    JSON_TABLE(
            pIdsMateriels,
            '$[*]' COLUMNS(
            ID_MATERIEL INT PATH '$.ID_MATERIEL'
            )
    ) idMat;

UPDATE materiel m
    JOIN JSON_TABLE(pIdsMateriels,
    '$[*]' COLUMNS(
    ID_MATERIEL INT PATH '$.ID_MATERIEL',
    QUANTITE INT PATH '$.QUANTITE'
    )
    ) AS jt
ON m.ID_MATERIEL = jt.ID_MATERIEL
    SET m.STOCK = m.STOCK - jt.QUANTITE
WHERE m.ID_MATERIEL = jt.ID_MATERIEL;  -- Permet d'éviter un warning de PHPStorm, redondant avec la clause ON;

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


