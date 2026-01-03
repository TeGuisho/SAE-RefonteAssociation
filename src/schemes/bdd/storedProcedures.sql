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


