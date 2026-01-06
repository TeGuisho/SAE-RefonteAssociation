CREATE TABLE PAYS (
                      ID_PAYS INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                      NOM_PAYS VARCHAR(200) UNIQUE
);

CREATE TABLE VILLE (
                       ID_VILLE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       NOM_VILLE VARCHAR(50),
                       CODE VARCHAR(5) UNIQUE,
    -- //FOREIGN
                       ID_PAYS INT,

                       FOREIGN KEY (ID_PAYS) REFERENCES PAYS(ID_PAYS) ON DELETE SET NULL
);

CREATE TABLE PROFESSION (
                            ID_PROFESSION INT NOT NULL  AUTO_INCREMENT PRIMARY KEY,
                            NOM_PROFESSION VARCHAR(200) UNIQUE
);

CREATE TABLE REGIME_ALIMENTAIRE (
                                    ID_REGIME INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                    NOM_REGIME VARCHAR(25) UNIQUE
);

CREATE TABLE GENRE (
                       ID_GENRE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       LABEL VARCHAR(16) NOT NULL UNIQUE
);

CREATE TABLE BENEVOLE (
                          ID_BENEVOLE INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                          EMAIL VARCHAR(255) NOT NULL UNIQUE,
                          NOM VARCHAR(20),
                          PRENOM VARCHAR(20),
                          DATE_NAISSANCE DATE /*Faire un check sur la date actuel*/,
                          ACTIF BOOL DEFAULT TRUE,
                          PASSWORD VARCHAR(255) NOT NULL,
                          TEL VARCHAR(10) UNIQUE,
                          DATE_CREATION DATETIME DEFAULT CURRENT_TIMESTAMP,
                          DATE_MAJ DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    -- // FOREIGN
                          ID_VILLE INT,
                          ID_PROFESSION INT,
                          ID_GENRE INT NOT NULL,

                          FOREIGN KEY (ID_VILLE) REFERENCES VILLE(ID_VILLE) ON DELETE SET NULL,
                          FOREIGN KEY (ID_PROFESSION) REFERENCES  PROFESSION(ID_PROFESSION) ON DELETE SET NULL,
                          FOREIGN KEY (ID_GENRE) REFERENCES GENRE(ID_GENRE)
);

CREATE TABLE REGIME_BENEVOLE (
                                 ID_BENEVOLE INT NOT NULL,
                                 ID_REGIME INT NOT NULL,

                                 PRIMARY KEY (ID_BENEVOLE, ID_REGIME),
                                 FOREIGN KEY (ID_REGIME) REFERENCES REGIME_ALIMENTAIRE(ID_REGIME) ON DELETE CASCADE,
                                 FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE) ON DELETE CASCADE
);


/*
    Rôle : Trésorier, Président, Animateur...
*/
CREATE TABLE ROLE_METIER (
                             ID_ROLE_METIER INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                             NOM_ROLE VARCHAR(25) UNIQUE,
                             DESCRIPTION VARCHAR(512)
);

-- ASSOCIATION
CREATE TABLE BENEVOLE_ROLE (
                               ID_BENEVOLE INT NOT NULL,
                               ID_ROLE_METIER INT NOT NULL,

                               PRIMARY KEY (ID_BENEVOLE, ID_ROLE_METIER),
                               FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE) ON DELETE CASCADE ,
                               FOREIGN KEY (ID_ROLE_METIER) REFERENCES ROLE_METIER(ID_ROLE_METIER)
);

CREATE TABLE COMPETENCE (
                            ID_COMPETENCE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                            NOM_COMPETENCE VARCHAR(40) UNIQUE
);

-- ASSOCIATION
CREATE TABLE BENEVOLE_COMPETENCE (
                                     ID_BENEVOLE INT NOT NULL,
                                     ID_COMPETENCE INT NOT NULL,

                                     PRIMARY KEY (ID_BENEVOLE, ID_COMPETENCE),
                                     FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE) ON DELETE CASCADE ,
                                     FOREIGN KEY (ID_COMPETENCE) REFERENCES COMPETENCE(ID_COMPETENCE)
);


-- =====================================================================================================================

--      INFORMATION MISSION

-- =====================================================================================================================

CREATE TABLE PROJET (
                        ID_PROJET INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        NOM_PROJET VARCHAR(32),
                        DATE_LIVRAISON DATE ,
                        DATE_CREATION DATE CHECK( DATE_LIVRAISON IS NULL OR DATE_CREATION < DATE_LIVRAISON)
);

CREATE TABLE STATUT (
                        ID_STATUT INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        NOM_STATUT VARCHAR(32) UNIQUE
);

CREATE TABLE CATEGORIE (
                           ID_CATEGORIE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                           NOM_CATEGORIE VARCHAR(32) UNIQUE,
                           DESCRIPTION VARCHAR(256)
);

CREATE TABLE MISSION(
                        ID_MISSION INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        TITRE VARCHAR(32) NOT NULL,
                        DATE_CREA_MISSION DATE DEFAULT CURRENT_TIMESTAMP,
                        NBR_BENEVOLE INT,
    -- // FOREIGN
                        ID_STATUT INT NOT NULL,
                        ID_CATEGORIE INT,

                        FOREIGN KEY (ID_CATEGORIE) REFERENCES CATEGORIE(ID_CATEGORIE),
                        FOREIGN KEY (ID_STATUT) REFERENCES STATUT(ID_STATUT)
);

CREATE TABLE PROJET_MISSION (
                                ID_PROJET INT NOT NULL,
                                ID_MISSION INT NOT NULL,
    -- // FOREIGN
                                FOREIGN KEY (ID_PROJET) REFERENCES PROJET(ID_PROJET),
                                FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION)
);

CREATE TABLE TYPE_MATERIEL (
                               ID_TYPE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                               NOM_TYPE_MATERIEL VARCHAR(32)
);

CREATE TABLE MARQUE_MATERIEL(
                                ID_MARQUE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                NOM_MARQUE VARCHAR(64) UNIQUE,
                                DESCRIPTION_MARQUE VARCHAR(512)
);

CREATE TABLE MATERIEL (
                          ID_MATERIEL INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                          NOM_MATERIEL VARCHAR(32),

    -- // FOREIGN
                          TYPE_MATERIEL INT,
                          MARQUE INT,
                          STOCK INT CHECK ( STOCK >= 0 ),

                          FOREIGN KEY (MARQUE) REFERENCES MARQUE_MATERIEL(ID_MARQUE),
                          FOREIGN KEY (TYPE_MATERIEL) REFERENCES TYPE_MATERIEL(ID_TYPE)
);

CREATE TABLE MISSION_MATERIEL (
                                  ID_MISSION INT NOT NULL,
                                  ID_MATERIEL INT NOT NULL,
                                  QUANTITE INT NOT NULL,

                                  PRIMARY KEY (ID_MISSION, ID_MATERIEL),
                                  FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                                  FOREIGN KEY (ID_MATERIEL) REFERENCES MATERIEL(ID_MATERIEL)
);

CREATE TABLE TYPE_MEDIA (
                            ID_TYPE_MEDIA INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                            NOM_MEDIA VARCHAR(64) UNIQUE
);


CREATE TABLE MEDIA (
                       ID_MEDIA INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       TITRE VARCHAR(128),
                       PATH VARCHAR(512),
    -- // FOREIGN
                       TYPE_MEDIA INT NOT NULL,
                       FOREIGN KEY (TYPE_MEDIA) REFERENCES TYPE_MEDIA(ID_TYPE_MEDIA)
);

CREATE TABLE MISSION_MEDIA(
                              ID_MISSION INT NOT NULL,
                              ID_MEDIA INT NOT NULL,

                              PRIMARY KEY (ID_MISSION, ID_MEDIA),
                              FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                              FOREIGN KEY (ID_MEDIA) REFERENCES MEDIA(ID_MEDIA)
);

CREATE TABLE TYPE_EVENEMENT (
                                ID_TYPE_EVENEMENT INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                NOM_EVENEMENT VARCHAR(64) UNIQUE
);

CREATE TABLE EVENEMENT (
                           ID_EVENEMENT INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                           TITRE VARCHAR(64) NOT NULL,
                           DATE_EVENEMENT DATETIME,

    -- // FOREIGN
                           STATUT INT NOT NULL,
                           TYPE_EVENEMENT INT,

                           FOREIGN KEY (STATUT) REFERENCES STATUT(ID_STATUT),
                           FOREIGN KEY (TYPE_EVENEMENT) REFERENCES TYPE_EVENEMENT(ID_TYPE_EVENEMENT)
);


CREATE TABLE SUBVENTION(
                           ID_SUBVENTION INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                           MONTANT INT CHECK ( MONTANT > 0 ),
                           ANNEE INT NOT NULL,
                           PERIODE VARCHAR(64),
                           DESCRIPTION_USAGE VARCHAR(512)
);

CREATE TABLE SUBVENTION_MISSION(
                                   ID_SUBVENTION INT NOT NULL,
                                   ID_MISSION INT NOT NULL,

                                   PRIMARY KEY (ID_MISSION, ID_SUBVENTION),
                                   FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                                   FOREIGN KEY (ID_SUBVENTION) REFERENCES SUBVENTION(ID_SUBVENTION)
);

CREATE TABLE EVENEMENT_MISSION(
                                  ID_EVENEMENT INT NOT NULL,
                                  ID_MISSION INT NOT NULL,

                                  PRIMARY KEY (ID_MISSION, ID_EVENEMENT),
                                  FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                                  FOREIGN KEY (ID_EVENEMENT) REFERENCES EVENEMENT(ID_EVENEMENT)
);

CREATE TABLE ROLE_OPERATION (
                                ID_ROLE_OPERATION INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                LABEL VARCHAR(64) UNIQUE
);

CREATE TABLE MISSION_PARTICIPANT (
                                     ID_BENEVOLE INT NOT NULL,
                                     ID_MISSION INT NOT NULL,
                                     DATE_AFFECTATION DATETIME DEFAULT CURRENT_TIMESTAMP,

                                     ID_ROLE_OPERATION INT NOT NULL,

                                     PRIMARY KEY (ID_BENEVOLE, ID_MISSION),
                                     FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                                     FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE) ON DELETE CASCADE,
                                     FOREIGN KEY (ID_ROLE_OPERATION) REFERENCES ROLE_OPERATION(ID_ROLE_OPERATION)
);

CREATE TABLE EVENEMENT_PARTICIPANT (
                                       ID_BENEVOLE INT NOT NULL,
                                       ID_EVENEMENT INT NOT NULL,
                                       DATE_AFFECTATION DATETIME DEFAULT CURRENT_TIMESTAMP,

                                       ID_ROLE_OPERATION INT NOT NULL,

                                       PRIMARY KEY (ID_BENEVOLE, ID_EVENEMENT),
                                       FOREIGN KEY (ID_EVENEMENT) REFERENCES EVENEMENT(ID_EVENEMENT),
                                       FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE) ON DELETE CASCADE,
                                       FOREIGN KEY (ID_ROLE_OPERATION) REFERENCES ROLE_OPERATION(ID_ROLE_OPERATION)

);

CREATE TABLE ORGANISME(
                          ID_ORGANISME INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                          NOM_ORGANISME VARCHAR(64)
);

CREATE TABLE ACTEUR_EXTERNE (
                                ID_ACTEUR_EXTERNE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                NOM_ACTEUR VARCHAR(64),

    -- // FOREIGN
                                ORGANISME INT,
                                FOREIGN KEY (ORGANISME) REFERENCES ORGANISME(ID_ORGANISME)
);

CREATE TABLE DONATION(
                         ID_DONATION INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                         MONTANT INT CHECK ( MONTANT > 0 ),
                         DATE_DONATION DATE,
                         DESCRIPTION VARCHAR(512),

    -- // FOREIGN
                         ACTEUR_EXTERNE INT NOT NULL,
                         FOREIGN KEY (ACTEUR_EXTERNE) REFERENCES ACTEUR_EXTERNE(ID_ACTEUR_EXTERNE)
);



-- =====================================================================================================================

--      REDACTEUR

-- =====================================================================================================================

CREATE TABLE PAGE_CATEGORY (
                        ID_PAGE_CATEGORY INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        LABEL VARCHAR(64) NOT NULL
);

CREATE TABLE TAG (
    ID_TAG INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    LABEL VARCHAR(64) UNIQUE NOT NULL
);

CREATE TABLE PAGES (
                       ID_PAGE INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                       TITRE VARCHAR(64),
                       CREATED_AT DATETIME DEFAULT CURRENT_TIMESTAMP,
                       UPDATED_AT DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- //
                       ID_PAGE_CATEGORY INT NOT NULL,
                       FOREIGN KEY (ID_PAGE_CATEGORY) REFERENCES PAGE_CATEGORY(ID_PAGE_CATEGORY)
);

CREATE TABLE TAG_PAGE(
    ID_TAG INT NOT NULL,
    ID_PAGE INT NOT NULL,

    PRIMARY KEY (ID_PAGE, ID_TAG),
    FOREIGN KEY (ID_PAGE) REFERENCES PAGES(ID_PAGE),
    FOREIGN KEY (ID_TAG) REFERENCES TAG(ID_TAG)
);

CREATE TABLE AUTHORS (
    ID_PAGE INT NOT NULL,
    ID_BENEVOLE INT NOT NULL,

    PRIMARY KEY (ID_BENEVOLE, ID_PAGE),
    FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE),
    FOREIGN KEY (ID_PAGE) REFERENCES PAGES(ID_PAGE)
);




-- =====================================================================================================================

--      Formulaire de contact

-- =====================================================================================================================

CREATE TABLE OBJET_CONTACT (
                               ID_OBJET_CONTACT INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                               LABEL VARCHAR (128) UNIQUE
);

CREATE TABLE CONTACT_FORM (
                              ID_CONTACT_FORM INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                              CONTENT VARCHAR(512),
    -- // Foreign
                              ID_OBJET_CONTACT INT NOT NULL,
                              FOREIGN KEY (ID_OBJET_CONTACT) REFERENCES OBJET_CONTACT(ID_OBJET_CONTACT)
);

-- =====================================================================================================================

--      NEWSLETTER

-- =====================================================================================================================

CREATE TABLE NEWSLETTER_SUB (
                                SUB_EMAIL VARCHAR(255) NOT NULL PRIMARY KEY,
                                SUB_LASTNAME VARCHAR(100),
                                SUB_FIRSTNAME VARCHAR(100),
                                CREATED_AT DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE TRACE (
                       ID_TRACE INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                       EVENT_NAME VARCHAR(16),
                       TABLE_NAME VARCHAR(64),
                       DESCRIPTION VARCHAR(255),
                       DATE_TRIGGER DATETIME DEFAULT CURRENT_TIMESTAMP
);

COMMIT;
