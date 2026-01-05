INSERT INTO PAYS (NOM_PAYS) VALUES
                                ('France'),
                                ('Royaume-Uni'),
                                ('États-Unis'),
                                ('Allemagne'),
                                ('Espagne'),
                                ('Italie'),
                                ('Japon'),
                                ('Chine'),
                                ('Vietnam');

INSERT INTO VILLE (NOM_VILLE, CODE, ID_PAYS) VALUES
                                                 ('Paris', 75000, 1),
                                                 ('Sartrouville', 78500, 1),
                                                 ('Maison-Lafitte', 78600, 1),
                                                 ('Lyon', 69123, 1),
                                                 ('Bordeaux', 33063, 1),
                                                 ('Rennes', 35238, 1);

INSERT INTO GENRE (LABEL) VALUES
                              ('Homme'),
                              ('Femme'),
                              ('Non Défini');

INSERT INTO OBJET_CONTACT (LABEL) VALUES
                              ('Question sur l''adhésion : Renseignements sur les tarifs et modalités d''inscription'),
                              ('Presse : Demande d''interview ou informations pour un article'),
                              ('Don : "Question concernant un don ou un reçu fiscal"'),
                              ('Partenariat : Proposition de collaboration ou mécénat'),
                              ('Autre : Demande d''information générale');

INSERT INTO ROLE_METIER (NOM_ROLE, DESCRIPTION) VALUES
                            ('Président', 'Supervision générale, définition des priorités et validation des décisions.'),
                            ('Secrétaire', 'Coordination des groupes, suivi des partenaires et gestion des communications.'),
                            ('Responsable Référent', 'Organisation et logistique des événements et suivi des médias.'),
                            ('Responsable Événements', 'Suivi des partenariats, conventions, subventions et donateurs.'),
                            ('Responsable Financements', 'Suivi des partenariats, conventions, subventions et donateurs.'),
                            ('Chargé de Statistiques', 'Organisation et logistique des événements et suivi des médias.'),
                            ('Bénévole Référent', 'Organisation et logistique des événements et suivi des médias.'),
                            ('Administrateur', 'Administration du système'),
                            ('Root', 'Le super utilisateur avec tous les droits');

INSERT INTO ROLE_OPERATION (LABEL) VALUES
                            ('Responsable référent'),
                            ('Trieur'),
                            ('Transporteur'),
                            ('Chargé de stockage'),
                            ('Logistique repas'),
                            ('Accueil'),
                            ('Photographe / Vidéo'),
                            ('Manutentionnaire'),
                            ('Animateur');


INSERT INTO BENEVOLE_ROLE VALUES (1, 9);
INSERT INTO BENEVOLE_ROLE VALUES (1, 8);

INSERT INTO PAGE_CATEGORY(LABEL) VALUES
                                     ('Association'),
                                     ('Événements'),
                                     ('Missions'),
                                     ('Actualités');

INSERT INTO TAG(LABEL) VALUES
                           ('scolaire'),
                           ('soutien'),
                           ('campagne'),
                           ('interview');

INSERT INTO PAGES (TITRE, ID_PAGE_CATEGORY) VALUES ('Exemple', 1);