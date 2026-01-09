INSERT INTO country (ctr_name) VALUES
                                   ('France'),
                                   ('Royaume-Uni'),
                                   ('États-Unis'),
                                   ('Allemagne'),
                                   ('Espagne'),
                                   ('Italie'),
                                   ('Japon'),
                                   ('Chine'),
                                   ('Vietnam');

INSERT INTO city (cty_name, cty_postal_code, ctr_id) VALUES
                                                         ('Paris', 75000, 1),
                                                         ('Sartrouville', 78500, 1),
                                                         ('Maison-Lafitte', 78600, 1),
                                                         ('Lyon', 69123, 1),
                                                         ('Bordeaux', 33063, 1),
                                                         ('Rennes', 35238, 1);

INSERT INTO gender (gen_name) VALUES
                                  ('Homme'),
                                  ('Femme'),
                                  ('Non Défini');

INSERT INTO contact_object (con_name) VALUES
                                          ('Question sur l''adhésion : Renseignements sur les tarifs et modalités d''inscription'),
                                          ('Presse : Demande d''interview ou informations pour un article'),
                                          ('Don : "Question concernant un don ou un reçu fiscal"'),
                                          ('Partenariat : Proposition de collaboration ou mécénat'),
                                          ('Autre : Demande d''information générale');

INSERT INTO fage_position (pos_name, pos_description) VALUES
                                                          ('Président', 'Supervision générale, définition des priorités et validation des décisions.'),
                                                          ('Secrétaire', 'Coordination des groupes, suivi des partenaires et gestion des communications.'),
                                                          ('Responsable Référent', 'Organisation et logistique des événements et suivi des médias.'),
                                                          ('Responsable Événements', 'Suivi des partenariats, conventions, subventions et donateurs.'),
                                                          ('Responsable Financements', 'Suivi des partenariats, conventions, subventions et donateurs.'),
                                                          ('Chargé de Statistiques', 'Organisation et logistique des événements et suivi des médias.'),
                                                          ('Bénévole Référent', 'Organisation et logistique des événements et suivi des médias.'),
                                                          ('Administrateur', 'Administration du système'),
                                                          ('Root', 'Le super utilisateur avec tous les droits');

INSERT INTO operation_role (rol_name) VALUES
                                          ('Responsable référent'),
                                          ('Trieur'),
                                          ('Transporteur'),
                                          ('Chargé de stockage'),
                                          ('Logistique repas'),
                                          ('Accueil'),
                                          ('Photographe / Vidéo'),
                                          ('Manutentionnaire'),
                                          ('Animateur'),
                                          ('Benevole');

INSERT INTO page_category(pgc_name) VALUES
                                        ('Association'),
                                        ('Événements'),
                                        ('Missions'),
                                        ('Actualités');

INSERT INTO tag(tag_name) VALUES
                              ('scolaire'),
                              ('soutien'),
                              ('campagne'),
                              ('interview');

INSERT INTO STATUS(sta_name) VALUES ('En cours'), ('Terminé'), ('Annulé');

INSERT INTO page (pag_name, pgc_id) VALUES ('Exemple', 1);
INSERT INTO MISSION (MIS_NAME, mis_max_volunteer, mis_des, sta_id) VALUES
                                                                       ('Distribution alimentaire', 15, 'Distribution de colis alimentaires aux personnes en situation de précarité.', 1),
                                                                       ('Maraude sociale', 10, 'Rencontres et soutien aux personnes sans domicile lors de maraudes nocturnes.', 1),
                                                                       ('Soutien scolaire', 8, 'Aide aux devoirs et accompagnement scolaire pour les enfants.', 1),
                                                                       ('Nettoyage de quartier', 12, 'Action citoyenne de nettoyage et de sensibilisation à la propreté urbaine.', 1),
                                                                       ('Collecte de vêtements', 18, 'Collecte, tri et redistribution de vêtements aux personnes dans le besoin.', 1),
                                                                       ('Accompagnement des personnes âgées', 6, 'Visites régulières et aide aux tâches quotidiennes pour les seniors isolés.', 1),
                                                                       ('Gestion des dons', 4, 'Suivi administratif et gestion des dons matériels et financiers.', 1),
                                                                       ('Organisation d''évènement caritatif', 10, 'Préparation et coordination d''un évènement caritatif annuel.', 1),
                                                                       ('Communication et réseaux sociaux', 3, 'Animation des réseaux sociaux et promotion des actions de l''association.', 1),
                                                                       ('Logistique et transport', 7, 'Gestion du matériel, du stockage et du transport lors des actions terrain.', 1);
INSERT INTO address  (adr_name, cty_id) VALUES ('2Bis rue de la Faisanderie', 2);

INSERT INTO volunteer (
    gen_id,
    vol_email,
    vol_last_name,
    vol_first_name,
    vol_date_of_birth,
    vol_phone,
    vol_password,
    prf_id,
    adr_id
)
VALUES
    (1, 'julie.martin@gmail.com', 'Martin', 'Julie', '1998-03-14', 612345678, 'passwordJulie', NULL, 1),

    (2, 'paul.durand@gmail.com', 'Durand', 'Paul', '1995-11-02', 623456789, 'passwordPaul', NULL, 1),

    (3, 'claire.bernard@gmail.com', 'Bernard', 'Claire', '2001-07-29', 634567890, 'passwordClaire', NULL, 1),

    (1, 'luc.moreau@gmail.com', 'Moreau', 'Luc', '1989-01-17', 645678901, 'passwordLuc', NULL, 1),

    (2, 'emma.petit@gmail.com', 'Petit', 'Emma', '2003-05-08', 656789012, 'passwordEmma', NULL, 1),

    (3, 'nicolas.robert@gmail.com', 'Robert', 'Nicolas', '1992-09-21', 667890123, 'passwordNicolas', NULL, 1),

    (1, 'sarah.richard@gmail.com', 'Richard', 'Sarah', '1999-12-30', 678901234, 'passwordSarah', NULL, 1),

    (2, 'thomas.leroy@gmail.com', 'Leroy', 'Thomas', '1987-04-11', 689012345, 'passwordThomas', NULL, 1),

    (3, 'manon.fournier@gmail.com', 'Fournier', 'Manon', '2000-06-19', 690123456, 'passwordManon', NULL, 1),

    (1, 'alexandre.girard@gmail.com', 'Girard', 'Alexandre', '1994-08-25', 601234567, 'passwordAlexandre', NULL, 1);



UPDATE volunteer SET adr_id = 1 WHERE vol_id = 1;
INSERT INTO volunteer_position VALUES (1, 9); ## Si on veu ajouter un rôle roott