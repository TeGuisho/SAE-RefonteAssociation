
-- Permet d'utiliser n'importe quel characters dans un varchar, emojis compris.
ALTER DATABASE nom_de_la_base -- À remplacer par le nom que vous avez donné à votre base
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE TABLE COUNTRY (
                         ctr_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                         ctr_name VARCHAR(100) UNIQUE
);

CREATE TABLE CITY (
                      cty_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                      cty_name VARCHAR(100),
                      cty_postal_code CHAR(5) UNIQUE,

    -- //FOREIGN

                      ctr_id INT,

                      FOREIGN KEY (ctr_id) REFERENCES country(ctr_id) ON DELETE SET NULL
);

CREATE TABLE ADDRESS (
                    adr_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                    adr_name VARCHAR(512),
    -- // FOREIGN
                    cty_id INT NOT NULL,
                    FOREIGN KEY (cty_id) REFERENCES CITY(cty_id)
);

CREATE TABLE PROFESSION (
                            prf_id INT NOT NULL  AUTO_INCREMENT PRIMARY KEY,
                            prf_name VARCHAR(100) UNIQUE
);

CREATE TABLE DIET (
                      die_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                      die_name VARCHAR(75) UNIQUE
);

CREATE TABLE GENDER (
                        gen_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        gen_name VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE VOLUNTEER (
                           vol_id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                           vol_email VARCHAR(255) NOT NULL UNIQUE,
                           vol_last_name VARCHAR(50),
                           vol_first_name VARCHAR(50),
                           vol_date_of_birth DATE,
                           vol_active BOOL DEFAULT TRUE,
                           vol_password VARCHAR(255) NOT NULL,
                           vol_phone VARCHAR(20) UNIQUE,
                           vol_created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                           vol_updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    -- // FOREIGN

                           adr_id INT,
                           prf_id INT,
                           gen_id INT NOT NULL,

                           FOREIGN KEY (adr_id) REFERENCES ADDRESS(adr_id) ON DELETE SET NULL,
                           FOREIGN KEY (prf_id) REFERENCES profession(prf_id) ON DELETE SET NULL,
                           FOREIGN KEY (gen_id) REFERENCES gender(gen_id)
);

CREATE TRIGGER trg_volunteer_check_date_of_birth_insert
    BEFORE INSERT ON VOLUNTEER
    FOR EACH ROW
BEGIN
    IF NEW.vol_date_of_birth >= CURRENT_TIMESTAMP THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Date of birth must be in the past';
    END IF;
END;

CREATE TRIGGER trg_volunteer_check_date_of_birth_update
    BEFORE UPDATE ON VOLUNTEER
    FOR EACH ROW
BEGIN
    IF NEW.vol_date_of_birth >= CURRENT_TIMESTAMP THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Date of birth must be in the past';
    END IF;
END;

CREATE TABLE VOLUNTEER_DIET (
                                vol_id INT NOT NULL,
                                die_id INT NOT NULL,

                                PRIMARY KEY (vol_id, die_id),
                                FOREIGN KEY (die_id) REFERENCES diet(die_id) ON DELETE CASCADE,
                                FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id) ON DELETE CASCADE
);



-- position : Trésorier, Président, Animateur...
CREATE TABLE FAGE_POSITION (
                               pos_id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                               pos_name VARCHAR(50) UNIQUE,
                               pos_description TEXT
);

-- ASSOCIATION
CREATE TABLE VOLUNTEER_POSITION (
                                    vol_id INT NOT NULL,
                                    pos_id INT NOT NULL,

                                    PRIMARY KEY (vol_id, pos_id),
                                    FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id) ON DELETE CASCADE ,
                                    FOREIGN KEY (pos_id) REFERENCES fage_position(pos_id)
);

CREATE TABLE SKILL (
                       skl_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       skl_name VARCHAR(75) UNIQUE
);

-- ASSOCIATION
CREATE TABLE VOLUNTEER_SKILL (
                                 vol_id INT NOT NULL,
                                 skl_id INT NOT NULL,

                                 PRIMARY KEY (vol_id, skl_id),
                                 FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id) ON DELETE CASCADE,
                                 FOREIGN KEY (skl_id) REFERENCES skill(skl_id) ON DELETE CASCADE
);

/*
 =====================================================================================================================

      INFORMATION MISSION

 =====================================================================================================================
*/

CREATE TABLE PROJECT (
                         prj_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                         prj_name VARCHAR(50),
                         prj_delivery_date DATE ,
                         prj_created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

                         CONSTRAINT chk_project_creation_date_valid CHECK(prj_delivery_date IS NULL OR prj_created_at <= prj_delivery_date)
);

CREATE TABLE STATUS (
                        sta_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        sta_name VARCHAR(30) UNIQUE
);

CREATE TABLE CATEGORY (
                          cat_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                          cat_name VARCHAR(30) UNIQUE,
                          cat_description TEXT
);

CREATE TABLE MISSION(
                        mis_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                        mis_name VARCHAR(100) NOT NULL,
                        mis_created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                        mis_max_volunteer INT,
                        mis_des TEXT,

    -- // FOREIGN

                        sta_id INT NOT NULL,
                        cat_id INT,

                        FOREIGN KEY (cat_id) REFERENCES category(cat_id),
                        FOREIGN KEY (sta_id) REFERENCES status(sta_id)
);

CREATE TABLE PROJECT_MISSION (
                                 prj_id INT NOT NULL,
                                 mis_id INT NOT NULL,

    -- // FOREIGN

                                 FOREIGN KEY (prj_id) REFERENCES project(prj_id),
                                 FOREIGN KEY (mis_id) REFERENCES mission(mis_id)
);

CREATE TABLE EQUIPMENT_TYPE (
                                eqt_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                eqt_name VARCHAR(75)
);

CREATE TABLE EQUIPMENT_BRAND(
                                eqb_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                eqb_name VARCHAR(75) UNIQUE,
                                eqb_description TEXT
);

CREATE TABLE EQUIPMENT (
                           equ_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                           equ_name VARCHAR(75),
                           equ_stock INT,

    -- // FOREIGN

                           eqt_id INT,
                           eqb_id INT,

                           FOREIGN KEY (eqb_id) REFERENCES equipment_brand(eqb_id),
                           FOREIGN KEY (eqt_id) REFERENCES equipment_type(eqt_id),

                           CONSTRAINT chk_equipment_equ_stock_positive CHECK (equ_stock >= 0)
);

CREATE TABLE MISSION_EQUIPMENT (
                                   mis_id INT NOT NULL,
                                   equ_id INT NOT NULL,
                                   mis_equ_quantity INT NOT NULL,

                                   PRIMARY KEY (mis_id, equ_id),
                                   FOREIGN KEY (mis_id) REFERENCES mission(mis_id),
                                   FOREIGN KEY (equ_id) REFERENCES equipment(equ_id)
);

CREATE TABLE MEDIA_TYPE (
                            met_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                            met_name VARCHAR(75) UNIQUE
);

CREATE TABLE MEDIA (
                       med_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       med_name VARCHAR(255),
                       med_path VARCHAR(2048),

    -- // FOREIGN

                       met_id INT NOT NULL,

                       FOREIGN KEY (met_id) REFERENCES media_type(met_id)
);

CREATE TABLE MISSION_MEDIA(
                              mis_id INT NOT NULL,
                              med_id INT NOT NULL,

                              PRIMARY KEY (mis_id, med_id),
                              FOREIGN KEY (mis_id) REFERENCES mission(mis_id),
                              FOREIGN KEY (med_id) REFERENCES media(med_id)
);

CREATE TABLE EVENT_TYPE (
                            evp_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                            evp_name VARCHAR(75) UNIQUE
);

CREATE TABLE EVENT (
                       evt_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       evt_name VARCHAR(100) NOT NULL,
                       evt_date DATE,

    -- // FOREIGN

                       sta_id INT NOT NULL,
                       evp_id INT,

                       FOREIGN KEY (sta_id) REFERENCES status(sta_id),
                       FOREIGN KEY (evp_id) REFERENCES event_type(evp_id)
);


CREATE TABLE SUBVENTION(
                           sub_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                           sub_amount INT CHECK ( sub_amount > 0 ),
                           sub_start_date DATE NOT NULL,
                           sub_end_date DATE, -- NULL si la subvention est un virement unique
                           sub_description TEXT
);

CREATE TABLE MISSION_SUBVENTION(
                                   sub_id INT NOT NULL,
                                   mis_id INT NOT NULL,

                                   PRIMARY KEY (mis_id, sub_id),
                                   FOREIGN KEY (mis_id) REFERENCES mission(mis_id),
                                   FOREIGN KEY (sub_id) REFERENCES subvention(sub_id)
);

CREATE TABLE EVENT_MISSION(
                              evt_id INT NOT NULL,
                              mis_id INT NOT NULL,

                              PRIMARY KEY (evt_id, mis_id),
                              FOREIGN KEY (mis_id) REFERENCES mission(mis_id),
                              FOREIGN KEY (evt_id) REFERENCES event(evt_id)
);

CREATE TABLE OPERATION_ROLE (
                                rol_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                                rol_name VARCHAR(75) UNIQUE
);

CREATE TABLE MISSION_VOLUNTEER (
                                   mis_id INT NOT NULL,
                                   vol_id INT NOT NULL,
                                   mis_vol_date DATE DEFAULT CURRENT_TIMESTAMP,

                                   rol_id INT NOT NULL,

                                   PRIMARY KEY (mis_id, vol_id),
                                   FOREIGN KEY (mis_id) REFERENCES mission(mis_id) ON DELETE CASCADE,
                                   FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id) ON DELETE CASCADE,
                                   FOREIGN KEY (rol_id) REFERENCES operation_role(rol_id)
);

CREATE TABLE EVENT_VOLUNTEER (
                                 evt_id INT NOT NULL,
                                 vol_id INT NOT NULL,
                                 evt_vol_date DATE DEFAULT CURRENT_TIMESTAMP,

                                 rol_id INT NOT NULL,

                                 PRIMARY KEY (evt_id, vol_id),
                                 FOREIGN KEY (evt_id) REFERENCES event(evt_id) ON DELETE CASCADE,
                                 FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id) ON DELETE CASCADE,
                                 FOREIGN KEY (rol_id) REFERENCES operation_role(rol_id)

);

CREATE TABLE ORGANIZATION(
                             org_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                             org_name VARCHAR(100)
);

CREATE TABLE THIRD_PARTY (
                             thp_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                             thp_name VARCHAR(100),

    -- // FOREIGN

                             org_id INT,

                             FOREIGN KEY (org_id) REFERENCES organization(org_id)
);

CREATE TABLE DONATION(
                         don_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                         don_amount INT CHECK ( don_amount > 0 ),
                         don_date DATE,
                         don_description TEXT,

    -- // FOREIGN

                         thp_id INT NOT NULL,

                         FOREIGN KEY (thp_id) REFERENCES third_party(thp_id)
);


/*
 =====================================================================================================================

      RÉDACTEUR

 =====================================================================================================================
*/

CREATE TABLE PAGE_CATEGORY (
                               pgc_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                               pgc_name VARCHAR(75) NOT NULL
);

CREATE TABLE TAG (
                     tag_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                     tag_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE PAGE (
                      pag_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                      pag_name VARCHAR(100),
                      pag_created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                      pag_updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

                      pgc_id INT NOT NULL,

                      FOREIGN KEY (pgc_id) REFERENCES page_category(pgc_id)
);

CREATE TABLE PAGE_TAG(
                         pag_id INT NOT NULL,
                         tag_id INT NOT NULL,

                         PRIMARY KEY (pag_id, tag_id),
                         FOREIGN KEY (pag_id) REFERENCES page(pag_id),
                         FOREIGN KEY (tag_id) REFERENCES tag(tag_id)
);

CREATE TABLE AUTHOR (
                        vol_id INT NOT NULL,
                        pag_id INT NOT NULL,

                        PRIMARY KEY (vol_id, pag_id),
                        FOREIGN KEY (vol_id) REFERENCES volunteer(vol_id),
                        FOREIGN KEY (pag_id) REFERENCES page(pag_id)
);



/*
 =====================================================================================================================

      Formulaire de contact

 =====================================================================================================================
*/

CREATE TABLE CONTACT_OBJECT (
                               con_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                               con_name VARCHAR (150) UNIQUE
);

CREATE TABLE CONTACT_FORM (
                              cof_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                              cof_content TEXT,

    -- // Foreign

                              con_id INT NOT NULL,

                              FOREIGN KEY (con_id) REFERENCES contact_object(con_id)
);

/*
 =====================================================================================================================

      NEWSLETTER

 =====================================================================================================================
*/

CREATE TABLE NEWSLETTER_SUBSCRIBER (
                                       nls_email VARCHAR(255) NOT NULL PRIMARY KEY,
                                       nls_last_name VARCHAR(50),
                                       nls_first_name VARCHAR(50),
                                       nls_created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE TRACE (
                       trc_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
                       trc_event_name VARCHAR(100),
                       trc_table_name VARCHAR(64),
                       trc_description TEXT,
                       trc_date_trigger DATETIME DEFAULT CURRENT_TIMESTAMP
);

COMMIT;
