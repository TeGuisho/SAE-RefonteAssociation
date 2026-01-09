insert into country (ctr_name) values
                                   ('france'),
                                   ('royaume-uni'),
                                   ('états-unis'),
                                   ('allemagne'),
                                   ('espagne'),
                                   ('italie'),
                                   ('japon'),
                                   ('chine'),
                                   ('vietnam');

insert into city (cty_name, cty_postal_code, ctr_id) values
                                                         ('paris', 75000, 1),
                                                         ('sartrouville', 78500, 1),
                                                         ('maison-lafitte', 78600, 1),
                                                         ('lyon', 69123, 1),
                                                         ('bordeaux', 33063, 1),
                                                         ('rennes', 35238, 1);

insert into gender (gen_name) values
                                  ('homme'),
                                  ('femme'),
                                  ('non défini');

insert into contact_object (con_name) values
                                          ('question sur l''adhésion : renseignements sur les tarifs et modalités d''inscription'),
                                          ('presse : demande d''interview ou informations pour un article'),
                                          ('don : "question concernant un don ou un reçu fiscal"'),
                                          ('partenariat : proposition de collaboration ou mécénat'),
                                          ('autre : demande d''information générale');

insert into fage_position (pos_name, pos_description) values
                                                          ('président', 'supervision générale, définition des priorités et validation des décisions.'),
                                                          ('secrétaire', 'coordination des groupes, suivi des partenaires et gestion des communications.'),
                                                          ('responsable référent', 'organisation et logistique des événements et suivi des médias.'),
                                                          ('responsable événements', 'suivi des partenariats, conventions, subventions et donateurs.'),
                                                          ('responsable financements', 'suivi des partenariats, conventions, subventions et donateurs.'),
                                                          ('chargé de statistiques', 'organisation et logistique des événements et suivi des médias.'),
                                                          ('bénévole référent', 'organisation et logistique des événements et suivi des médias.'),
                                                          ('administrateur', 'administration du système'),
                                                          ('root', 'le super utilisateur avec tous les droits');

insert into operation_role (rol_name) values
                                          ('responsable référent'),
                                          ('trieur'),
                                          ('transporteur'),
                                          ('chargé de stockage'),
                                          ('logistique repas'),
                                          ('accueil'),
                                          ('photographe / vidéo'),
                                          ('manutentionnaire'),
                                          ('animateur');

insert into page_category(pgc_name) values
                                        ('association'),
                                        ('événements'),
                                        ('missions'),
                                        ('actualités');

insert into tag(tag_name) values
                              ('scolaire'),
                              ('soutien'),
                              ('campagne'),
                              ('interview');

insert into page (pag_name, pgc_id) values ('exemple', 1);

insert into address  (adr_name, cty_id) values ('2bis rue de la faisanderie', 2);
update volunteer set adr_id = 1 where vol_id = 1;
# insert into volunteer_position values (1, 9); // si on veut ajouter un rôle root


