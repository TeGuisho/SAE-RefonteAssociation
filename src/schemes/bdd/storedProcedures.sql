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

CREATE OR REPLACE PROCEDURE CREATE_NEWSLETTER_SUB(IN pNlsEmail VARCHAR(255), IN pNlsFirstName VARCHAR(50), IN pNlsLastName VARCHAR(50) )

BEGIN
    INSERT INTO newsletter_subscriber (nls_email, nls_first_name, nls_last_name)
    VALUES (pNlsEmail, pNlsFirstName, pNlsLastName );
END;

CREATE OR REPLACE PROCEDURE DELETE_NEWSLETTER_SUB(IN pNlsEmail VARCHAR(255))

BEGIN
    DELETE FROM newsletter_subscriber WHERE nls_email = pNlsEmail;
END;

COMMIT;

/*
    ====================================================================================================================

        Basic

    ====================================================================================================================
*/
CREATE OR REPLACE PROCEDURE CREATE_NEW_USER(
    pVolEmail VARCHAR(255),
    pVolLastName VARCHAR(50),
    pVolFirstName VARCHAR(50),
    pVolDateOfBirth DATE,
    pVolPassword VARCHAR(255),
    pVolPhone VARCHAR(20),
    pVolGender INT
)
BEGIN
    INSERT INTO volunteer (vol_email, vol_last_name, vol_first_name, vol_date_of_birth, vol_password, vol_phone, gen_id)
    VALUES (
               pVolEmail,
               pVolLastName,
               pVolFirstName,
               pVolDateOfBirth,
               pVolPassword,
               pVolPhone,
               pVolGender
           );
END;

/*
    ====================================================================================================================

        Mission

    ====================================================================================================================
*/

/*
Permet de créer une mission ainsi que d'y associer du materiel, des médias et des bénévoles.
La mission est créée dans l'état 'En cours' (il faut que cet état soit présent dans la table 'status' pour que la procédure fonctionne, quel que soit son ID).
pMesIds a la forme → [{med_id : INT}]
pEquId a la forme → [{equ_id : INT, mis_equ_quantity : INT}]
pVolunteer a la forme → [{vol_id : INT, rol_id : INT}]
Lien vers la doc de PHP pour la gestion des JSONs : https://www.php.net/manual/fr/book.json.php
*/

CREATE OR REPLACE PROCEDURE CREATE_MISSION(IN pMisName VARCHAR(100), IN pMisMaxVolunteer INT, IN pCatId INT, IN pEqu JSON, IN pMedIds JSON, IN pVolunteer JSON)

BEGIN

    DECLARE vMisId INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    INSERT INTO mission (mis_name, mis_max_volunteer, sta_id, cat_id)
    VALUES (pMisName, pMisMaxVolunteer, (SELECT s.sta_id FROM status s WHERE s.sta_name = 'En cours'), pCatId );

    SET vMisId = LAST_INSERT_ID();

    INSERT INTO mission_equipment (mis_id, equ_id, mis_equ_quantity)
    SELECT vMisId, pe.equ_id, pe.mis_equ_quantity
    FROM
        JSON_TABLE(pEqu,
                   '$[*]' COLUMNS(
                       equ_id INT PATH '$.equ_id',
                       mis_equ_quantity INT PATH '$.equ_quantity'
                       )
        ) AS pe;

    UPDATE equipment e
        JOIN JSON_TABLE(pEqu,
                        '$[*]' COLUMNS(
                            equ_id INT PATH '$.equ_id',
                            mis_equ_quantity INT PATH '$.equ_quantity'
                            )
             ) AS pe
        ON e.equ_id = pe.equ_id
    SET e.equ_stock = e.equ_stock - pe.mis_equ_quantity
    WHERE e.equ_id = pe.mis_equ_quantity;  -- Permet d'éviter un warning de PHPStorm, redondant avec la clause ON

    INSERT INTO mission_media (mis_id, med_id)
    SELECT vMisId, pm.med_id
    FROM
        JSON_TABLE(
                pMedIds,
                '$[*]' COLUMNS(
                    med_id INT PATH '$.med_id'
                    )
        ) pm;

    INSERT INTO mission_volunteer (mis_id, vol_id, rol_id)
    SELECT vMisId, pv.vol_id, pv.rol_id
    FROM
        JSON_TABLE(
                pVolunteer,
                '$[*]' COLUMNS(
                    vol_id INT PATH '$.vol_id',
                    rol_id INT PATH '$.rol_id'
                    )
        ) pv;

    COMMIT;

END;

/*
Permet de définir une mission comme étant terminée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la table 'status'.
*/

CREATE OR REPLACE PROCEDURE VALIDATE_MISSION(IN pMisId INT)

BEGIN

    DECLARE vMisStatus VARCHAR(30);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    SET vMisStatus = (SELECT s.sta_name FROM mission m INNER JOIN status s ON m.sta_id = s.sta_id WHERE m.mis_id = pMisId);

    IF vMisStatus IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''existe pas';
    END IF;

    IF vMisStatus != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''est pas en cours';
    END IF;

    UPDATE mission
    SET sta_id = (SELECT s.sta_id FROM status s WHERE s.sta_name = 'Terminé')
    WHERE mis_id = pMisId;

    UPDATE equipment e
        JOIN mission_equipment me ON e.equ_id = me.equ_id
    SET e.equ_stock = e.equ_stock + me.mis_equ_quantity
    WHERE me.mis_id = pMisId;

    COMMIT;

END;

/*
Permet de définir une mission comme étant annulée. Le materiel utilisé par la mission est restitué.
La mission doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la table 'status'.
*/

CREATE OR REPLACE PROCEDURE CANCEL_MISSION(IN pMisId INT)

BEGIN

    DECLARE vMisStatus VARCHAR(30);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    SET vMisStatus = (SELECT s.sta_name FROM mission m INNER JOIN status s ON m.sta_id = s.sta_id WHERE m.mis_id = pMisId);

    IF vMisStatus IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''existe pas';
    END IF;

    IF vMisStatus != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La mission n''est pas en cours';
    END IF;

    UPDATE mission
    SET sta_id = (SELECT s.sta_id FROM status s WHERE s.sta_name = 'Annulé')
    WHERE mis_id = pMisId;

    UPDATE equipment e
        JOIN mission_equipment me ON e.equ_id = me.equ_id
    SET e.equ_stock = e.equ_stock + me.mis_equ_quantity
    WHERE me.mis_id = pMisId;

    COMMIT;

END;

/*
Permet de mettre à jour une mission. Tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
Ne permets pas de changer le materiel, les medias ou les bénévoles associés.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION(IN pMisId INT, IN pMisName VARCHAR(100), IN pMisCreatedAt DATETIME, IN pMisMaxVolunteer INT, IN pStaId INT, IN pCatId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    UPDATE mission
    SET
        mis_name = COALESCE(pMisName, mis_name),
        mis_created_at = COALESCE(pMisCreatedAt, mis_created_at),
        mis_max_volunteer = COALESCE(pMisMaxVolunteer, mis_max_volunteer),
        sta_id = COALESCE(pStaId, sta_id),
        cat_id = COALESCE(pCatId, cat_id)
    WHERE mis_id = pMisId;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un materiel et une mission.
La quantité ne peut pas être négative.
Une quantité null ou de 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION_MATERIEL(IN pMisId INT, IN pEquId INT, IN pMisEquQuantity INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pMisEquQuantity < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La quantité ne peut pas être négative';
    end if;

    IF pMisEquQuantity = 0 OR pMisEquQuantity IS NULL THEN
        UPDATE equipment
        SET equ_stock = equ_stock + COALESCE((SELECT mis_equ_quantity FROM mission_equipment WHERE equ_id = pEquId AND mis_id = pMisId), 0)
        WHERE equ_id = pEquId;
        DELETE FROM mission_equipment WHERE mis_id = pMisId AND equ_id = pEquId;
    end if;

    IF pEquId <> 0 THEN

        UPDATE equipment SET equ_stock = equ_stock + (SELECT mis_equ_quantity FROM mission_equipment WHERE equ_id = pEquId AND mis_id = pMisId) - pMisEquQuantity WHERE equ_id = pEquId;

        INSERT INTO mission_equipment (mis_id, equ_id, mis_equ_quantity)
        VALUES (pMisId, pEquId, pMisEquQuantity)
        ON DUPLICATE KEY UPDATE mis_equ_quantity = COALESCE(pMisEquQuantity, mis_equ_quantity);


    end if;

    COMMIT;

END;

/*
Permet d'associer un média à une mission.
*/

CREATE OR REPLACE PROCEDURE ADD_MISSION_MEDIA(IN pMisId INT, IN pMedId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    INSERT IGNORE INTO mission_media (mis_id, med_id) VALUES (pMisId, pMedId);

    COMMIT;

END;

/*
Permet de dissocier un média d'une mission.
*/

CREATE OR REPLACE PROCEDURE REMOVE_MISSION_MEDIA(IN pMisId INT, IN pMedId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    DELETE FROM mission_media WHERE mis_id = pMisId AND med_id = pMedId;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et une mission.
Mettre la date ou le rôle à null permet de ne pas les modifier
Un rôle inférieur ou égal à 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_MISSION_PARTICIPANTS(IN pMisId INT, IN pVolId INT, IN pMisVolDate DATE, IN pRolId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pRolId <= 0 THEN
        DELETE FROM mission_volunteer WHERE mis_id = pMisId AND vol_id = pVolId;
    end if;

    IF pRolId > 0 THEN
        INSERT INTO mission_volunteer (mis_id, vol_id, mis_vol_date, rol_id)
        VALUES (pMisId, pVolId, COALESCE(pMisVolDate, NOW()), pRolId)
        ON DUPLICATE KEY UPDATE mis_vol_date = COALESCE(pMisVolDate, mis_vol_date), rol_id = COALESCE(pRolId, rol_id);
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
L'évènement est créé dans l'état 'En cours' (il faut que cet état soit présent dans la table 'status' pour que la procédure fonctionne, quel que soit son ID).
pMisIds a la forme → [{mis_id : INT}]
pVolunteer a la forme → [{vol_id : INT, rol_id : INT}]
Lien vers la doc de PHP pour la gestion des JSONs : https://www.php.net/manual/fr/book.json.php
*/

CREATE OR REPLACE PROCEDURE CREATE_EVENT(IN pEvtName VARCHAR(100), IN pEvtDate DATE, IN pEvpId INT, IN pMisIds JSON, IN pVolunteer JSON)

BEGIN

    DECLARE vEvtId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pEvtDate < NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La date d''un évènement ne peut pas être dans le passé';
    END IF;

    INSERT INTO event (evt_name, evt_date, sta_id, evp_id)
    VALUES (pEvtName, pEvtDate, (SELECT s.sta_id FROM status s WHERE s.sta_name = 'En cours'), pEvpId );

    SET vEvtId = LAST_INSERT_ID();

    INSERT INTO event_mission (evt_id, mis_id)
    SELECT vEvtId, pm.mis_id
    FROM
        JSON_TABLE(
                pMisIds,
                '$[*]' COLUMNS(
                    mis_id INT PATH '$.mis_id'
                    )
        ) pm;

    INSERT INTO event_volunteer (evt_id, vol_id, rol_id)
    SELECT vEvtId, pv.vol_id, pv.rol_id
    FROM
        JSON_TABLE(
                pVolunteer,
                '$[*]' COLUMNS(
                    vol_id INT PATH '$.vol_id',
                    rol_id INT PATH '$.rol_id'
                    )
        ) pv;

    COMMIT;

END;

/*
Permet de définir un évènement comme étant terminé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Terminé' doivent être présent dans la table 'status'.
*/

CREATE OR REPLACE PROCEDURE VALIDATE_EVENT(IN pEvtId INT)

BEGIN

    DECLARE vEvtStatus VARCHAR(30);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    SET vEvtStatus = (SELECT s.sta_name FROM event e INNER JOIN status s ON e.sta_id = s.sta_id WHERE e.evt_id = pEvtId);

    IF vEvtStatus IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''existe pas';
    END IF;

    IF vEvtStatus != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''est pas en cours';
    END IF;

    UPDATE event
    SET sta_id = (SELECT s.sta_id FROM status s WHERE s.sta_name = 'Terminé')
    WHERE evt_id = pEvtId;

    COMMIT;

END;

/*
Permet de définir un évènement comme étant annulé.
L'évènement doit exister et être en cours sinon une erreur sera renvoyée.
Les statuts 'En cours' et 'Annulé' doivent être présent dans la table 'status'.
*/

CREATE OR REPLACE PROCEDURE CANCEL_EVENT(IN pEvtId INT)

BEGIN

    DECLARE vEvtStatus VARCHAR(30);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    SET vEvtStatus = (SELECT s.sta_name FROM event e INNER JOIN status s ON e.sta_id = s.sta_id WHERE e.evt_id = pEvtId);

    IF vEvtStatus IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''existe pas';
    END IF;

    IF vEvtStatus != 'En cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''évènement n''est pas en cours';
    END IF;

    UPDATE event
    SET sta_id = (SELECT s.sta_id FROM status s WHERE s.sta_name = 'Annulé')
    WHERE evt_id = pEvtId;

    COMMIT;

END;



/*
Permet de mettre à jour un évènement. Tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
Ne permets pas de changer les missions ou les bénévoles associés.
*/

CREATE OR REPLACE PROCEDURE UPDATE_EVENT(IN pEvtId INT, IN pEvtName VARCHAR(100), IN pEvtDate DATE, IN pStaId INT, IN pEvpId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    UPDATE event
    SET
        evt_name = COALESCE(pEvtName, evt_name),
        evt_date = COALESCE(pEvtDate, evt_date),
        sta_id = COALESCE(pStaId, sta_id),
        evp_id = COALESCE(pEvpId, evp_id)
    WHERE evt_id = pEvtId;

    COMMIT;

END;

/*
Permet d'associer une mission à un évènement.
*/

CREATE OR REPLACE PROCEDURE ADD_EVENT_MISSION(IN pEvtId INT, IN pMisId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    INSERT IGNORE INTO event_mission (evt_id, mis_id) VALUES (pEvtId, pMisId);

    COMMIT;

END;

/*
Permet de dissocier une mission d'un évènement.
*/

CREATE OR REPLACE PROCEDURE REMOVE_EVENT_MISSION(IN pEvtId INT, IN pMisId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    DELETE FROM event_mission WHERE evt_id = pEvtId AND mis_id = pMisId;

    COMMIT;

END;

/*
Permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et un évènement.
Mettre la date ou le rôle à null permet de ne pas les modifier
Un rôle inférieur ou égal à 0 supprime l'association.
*/

CREATE OR REPLACE PROCEDURE UPDATE_EVENT_PARTICIPANTS(IN pEvtId INT, IN pVolId INT, IN pEvtVolDate DATE, IN pRolId INT)

BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    IF pRolId <= 0 THEN
        DELETE FROM event_volunteer WHERE evt_id = pEvtId AND vol_id = pVolId;
    end if;

    IF pRolId > 0 THEN
        INSERT INTO event_volunteer (evt_id, vol_id, evt_vol_date, rol_id)
        VALUES (pEvtId, pVolId, COALESCE(pEvtVolDate, NOW()), pRolId)
        ON DUPLICATE KEY UPDATE evt_vol_date = COALESCE(pEvtVolDate, evt_vol_date), rol_id = COALESCE(pRolId, rol_id);
    end if;

    COMMIT;

END;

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

CREATE OR REPLACE PROCEDURE CREATE_DONATION(
    IN pDonAmount INT,
    IN pDonDate DATE,
    IN pDonDescription TEXT,
    IN pThpName VARCHAR(100),
    IN pOrgName VARCHAR(100)
)

BEGIN
    DECLARE vThpName VARCHAR(100);
    DECLARE vOrgName VARCHAR(100);
    DECLARE vOrgId INT;
    DECLARE vThpId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK;
            RESIGNAL;
        END;

    START TRANSACTION;

    -- Normalisation : TRIM + LOWER ; convertir chaîne vide en NULL
    SET vThpName = NULLIF(LOWER(TRIM(pThpName)), '');
    SET vOrgName = NULLIF(LOWER(TRIM(pOrgName)), '');

    -- Validation métier
    IF vThpName IS NULL OR vOrgName IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un nom d\'acteur ou d\'organisme doit être fourni';
    END IF;

    IF pDonAmount IS NULL OR pDonAmount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le montant doit être supérieur à 0';
    END IF;

    -- Si organisme fourni : rechercher ou créer l'organisme, puis rechercher/créer un ACTEUR_EXTERNE lié
    IF vOrgName IS NOT NULL THEN
        SELECT org_id INTO vOrgId
        FROM organization
        WHERE LOWER(TRIM(org_name)) = vOrgName
        LIMIT 1;

        IF vOrgId IS NULL THEN
            INSERT INTO organization (org_name) VALUES (pOrgName);
            SET vOrgId = LAST_INSERT_ID();
        END IF;

        SELECT thp_id INTO vThpId
        FROM third_party
        WHERE org_id = vOrgId AND (thp_name IS NULL OR thp_name = '')
        LIMIT 1;

        IF vThpId IS NULL THEN
            INSERT INTO third_party (thp_name, org_id) VALUES (NULL, vOrgId);
            SET vThpId = LAST_INSERT_ID();
        END IF;

    ELSE
        -- Particulier : rechercher ou créer un ACTEUR_EXTERNE sans organisme
        SELECT thp_id INTO vThpId
        FROM third_party
        WHERE LOWER(TRIM(thp_name)) = vThpName AND org_id IS NULL
        LIMIT 1;

        IF vThpName IS NULL THEN
            INSERT INTO third_party (thp_name, org_id) VALUES (pThpName, NULL);
            SET vThpId = LAST_INSERT_ID();
        END IF;
    END IF;

    -- Insertion de la donation
    INSERT INTO DONATION (don_amount, don_date, don_description, thp_id)
    VALUES (pDonAmount, pDonDate, pDonDescription, vThpId);

    COMMIT;

END;
