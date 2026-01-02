CREATE TABLE PAYS (
                      ID_PAYS INT NOT NULL PRIMARY KEY,
                      NOM_PAYS VARCHAR(200)
);

CREATE TABLE VILLE (
                       ID_VILLE INT PRIMARY KEY NOT NULL,
                       NOM_VILLE VARCHAR(50),
                       CODE VARCHAR(5),
    -- //FOREIGN
                       ID_PAYS INT,

                       FOREIGN KEY (ID_PAYS) REFERENCES PAYS(ID_PAYS)
);

CREATE TABLE PROFESSION (
                            ID_PROFESSION INT NOT NULL PRIMARY KEY,
                            NOM_PROFESSION VARCHAR(200)
);

CREATE TABLE REGIME_ALIMENTAIRE (
                                    ID_REGIME INT NOT NULL PRIMARY KEY,
                                    NOM_REGIME VARCHAR(25)
);

CREATE TABLE GENRE (
                       ID_GENRE INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       LABEL VARCHAR(16) NOT NULL
);

CREATE TABLE BENEVOLE (
                          ID_BENEVOLE INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                          EMAIL VARCHAR(255) NOT NULL,
                          NOM VARCHAR(20),
                          PRENOM VARCHAR(20),
                          DATE_NAISSANCE DATE,
                          ACTIF BOOL DEFAULT TRUE,
                          PASSWORD VARCHAR(255),
                          TEL VARCHAR(10),
    -- // FOREIGN
                          ID_VILLE INT,
                          ID_PROFESSION INT,
                          ID_REGIME INT,
                          GENRE INT NOT NULL,

                          FOREIGN KEY (ID_VILLE) REFERENCES VILLE(ID_VILLE),
                          FOREIGN KEY (ID_PROFESSION) REFERENCES  PROFESSION(ID_PROFESSION),
                          FOREIGN KEY (ID_REGIME) REFERENCES  REGIME_ALIMENTAIRE(ID_REGIME),
                          FOREIGN KEY (GENRE) REFERENCES GENRE(ID_GENRE)
);



CREATE TABLE ROLE (
                      ID_ROLE INT NOT NULL PRIMARY KEY,
                      NOM_ROLE VARCHAR(25),
                      DESCRIPTION VARCHAR(256)
);

-- ASSOCIATION
CREATE TABLE BENEVOLE_ROLE (
                               ID_BENEVOLE INT NOT NULL,
                               ID_ROLE INT NOT NULL,

                               PRIMARY KEY (ID_BENEVOLE, ID_ROLE),
                               FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE),
                               FOREIGN KEY (ID_ROLE) REFERENCES ROLE(ID_ROLE)
);

CREATE TABLE COMPETENCE (
                            ID_COMPETENCE INT NOT NULL PRIMARY KEY,
                            NOM_COMPETENCE VARCHAR(40)
);

-- ASSOCIATION
CREATE TABLE BENEVOLE_COMPETENCE (
                                     ID_BENEVOLE INT NOT NULL,
                                     ID_COMPETENCE INT NOT NULL,

                                     PRIMARY KEY (ID_BENEVOLE, ID_COMPETENCE),
                                     FOREIGN KEY (ID_BENEVOLE) REFERENCES BENEVOLE(ID_BENEVOLE),
                                     FOREIGN KEY (ID_COMPETENCE) REFERENCES COMPETENCE(ID_COMPETENCE)
);


-- =====================================================================================================================

--      INFORMATION MISSION

-- =====================================================================================================================

CREATE TABLE PROJET (
                        ID_PROJET INT NOT NULL PRIMARY KEY,
                        NOM_PROJET VARCHAR(32),
                        DATE_CREATION DATE
);

CREATE TABLE STATUT (
                        ID_STATUT INT NOT NULL UNIQUE PRIMARY KEY,
                        NOM_STATUT VARCHAR(32)
);

CREATE TABLE CATEGORIE (
                           ID_CATEGORIE INT NOT NULL PRIMARY KEY,
                           NOM_CATEGORIE VARCHAR(32),
                           DESCRIPTION VARCHAR(256)
);

CREATE TABLE MISSION(
                        ID_MISSION INT NOT NULL PRIMARY KEY,
                        TITRE VARCHAR(32) NOT NULL,
                        DATE_MISSION DATE,
                        NBR_BENEVOLE INT,

    -- // FOREIGN
                        ID_STATUT INT NOT NULL,
                        CATEGORIE INT,

                        FOREIGN KEY (CATEGORIE) REFERENCES CATEGORIE(ID_CATEGORIE),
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
                               ID_TYPE INT NOT NULL PRIMARY KEY,
                               NOM_TYPE_MATERIEL VARCHAR(32)
);

CREATE TABLE MARQUE_MATERIEL(
                                ID_MARQUE INT NOT NULL PRIMARY KEY,
                                NOM_MARQUE VARCHAR(64) UNIQUE,
                                DESCRIPTION_MARQUE VARCHAR(512)
);

CREATE TABLE MATERIEL (
                          ID_MATERIEL INT NOT NULL PRIMARY KEY,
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

                                  PRIMARY KEY (ID_MISSION, ID_MATERIEL),
                                  FOREIGN KEY (ID_MISSION) REFERENCES MISSION(ID_MISSION),
                                  FOREIGN KEY (ID_MATERIEL) REFERENCES MATERIEL(ID_MATERIEL)
);

CREATE TABLE TYPE_MEDIA (
                            ID_TYPE_MEDIA INT NOT NULL PRIMARY KEY,
                            NOM_MEDIA VARCHAR(64) UNIQUE
);


CREATE TABLE MEDIA (
                       ID_MEDIA INT NOT NULL PRIMARY KEY,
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
                                ID_TYPE_EVENEMENT INT NOT NULL PRIMARY KEY,
                                NOM_EVENEMENT VARCHAR(64) UNIQUE
);

CREATE TABLE EVENEMENT (
                           ID_EVENEMENT INT NOT NULL PRIMARY KEY,
                           TITRE VARCHAR(64) NOT NULL,
                           DATE_EVENEMENT DATETIME,

    -- // FOREIGN
                           STATUT INT NOT NULL,
                           TYPE_EVENEMENT INT,

                           FOREIGN KEY (STATUT) REFERENCES STATUT(ID_STATUT),
                           FOREIGN KEY (TYPE_EVENEMENT) REFERENCES TYPE_EVENEMENT(ID_TYPE_EVENEMENT)
);


CREATE TABLE SUBVENTION(
                           ID_SUBVENTION INT NOT NULL PRIMARY KEY,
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

CREATE TABLE ORGANISME(
                          ID_ORGANISME INT NOT NULL PRIMARY KEY,
                          NOM_ORGANISME VARCHAR(64)
);

CREATE TABLE ACTEUR_EXTERNE (
                                ID_ACTEUR_EXTERNE INT NOT NULL PRIMARY KEY,
                                NOM_ACTEUR VARCHAR(64),

    -- // FOREIGN
                                ORGANISME INT,
                                FOREIGN KEY (ORGANISME) REFERENCES ORGANISME(ID_ORGANISME)
);

CREATE TABLE DONATION(
                         ID_DONATION INT NOT NULL PRIMARY KEY,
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

CREATE TABLE ONGLET (
                        ID_ONGLET INT NOT NULL PRIMARY KEY,
                        TITRE_ONGLET VARCHAR(64) NOT NULL
);

CREATE TABLE PAGES (
                       ID_PAGE VARCHAR(24) NOT NULL PRIMARY KEY,
                       TITRE VARCHAR(32),

    -- //
                       ONGLET INT NOT NULL,
                       FOREIGN KEY (ONGLET) REFERENCES ONGLET(ID_ONGLET)
);

-- =====================================================================================================================

--      NEWSLETTER

-- =====================================================================================================================

CREATE TABLE NEWSLETTER_SUB (
                                SUB_EMAIL VARCHAR(255) NOT NULL  PRIMARY KEY,
                                SUB_LASTNAME VARCHAR(100),
                                SUB_FIRSTNAME VARCHAR(100),
                                CREATED_AT DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

