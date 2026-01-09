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
INSERT INTO MISSION (MIS_NAME, mis_max_volunteer,mis_des, sta_id) VALUES ('Collecte des fonds 2024', 20, 'Organisation d''évènements pour collecter des fonds pour l''association.', 1),
                                                                         ('Formation des bénévoles', 5, 'Programme de formation pour intégrer et former les nouveaux bénévoles.', 1 ),
                                                                         ('Audit financier annuel', 4, 'Révision complète des comptes de l''association pour l''exerice en cours.', 1);

INSERT INTO address  (adr_name, cty_id) VALUES ('2Bis rue de la Faisanderie', 2);
UPDATE volunteer SET adr_id = 1 WHERE vol_id = 1;
# INSERT INTO volunteer_position VALUES (1, 9); // Si on veut ajouter un rôle root

INSERT INTO volunteer (gen_id, vol_email, vol_last_name, vol_first_name, vol_date_of_birth, vol_phone, prf_id, adr_id)
                                                VALUES (2,'romain.gros@gmail.com', 'Gros', 'Romain', 2000-06-23, 0673459217, null, 1);

