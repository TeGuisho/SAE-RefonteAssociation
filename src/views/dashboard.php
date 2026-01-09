<section class="body-dashboard">
    <!-- ========================================
         CONTENEUR PRINCIPAL DU PANEL ADMIN
         Contient: Header, Navigation, Sections (Utilisateurs, Profil, Missions)
         ======================================== -->
        <div class="admin-container">
            <!-- ========================================
                 HEADER - Titre et actions principales
                 ======================================== -->
            <header class="admin-header">
                <h1>Dashboard</h1>
                <div class="header-actions">
                    <span class="admin-name">Admin</span>
                    <a href="logout.php" class="btn-logout">Déconnexion</a>
                </div>
            </header>

            <!-- ========================================
                 NAVIGATION PAR ONGLETS
                 Permet de basculer entre: Utilisateurs, Profil, Missions
                 ======================================== -->
            <nav class="admin-tabs">
                <?php if (!empty($user) && $user->hasRole('Root')): ?>
                    <button class="tab-btn active" data-section="users">Gestion des Utilisateurs</button>
                <?php endif; ?>

                <button class="tab-btn" data-section="profile">Mon Profil</button>

                <?php if (!empty($user) && $user->hasRole('Root')): ?>
                    <button class="tab-btn" data-section="missions">Gestion des Missions</button>
                <?php endif; ?>

            </nav>

            <!-- ========================================
                 CONTENU PRINCIPAL
                 Contient toutes les sections: Utilisateurs, Profil, Missions
                 Une seule section active à la fois (class="active")
                 ======================================== -->
            <main class="admin-main">
                <!-- ========================================
                     SECTION: GESTION DES UTILISATEURS
                     Affichage en cartes avec recherche et actions CRUD
                     ======================================== -->
                <?php if (!empty($user) && $user->hasRole('Root')): ?> :?>

                <section id="users-section" class="admin-section active">
                    <div class="content-header">
                        <h2>Gestion des membres</h2>
                        <button class="btn btn-primary" id="btn-add-user">
                            <span class="icon">+</span> Ajouter un membre
                        </button>
                    </div>

                    <!-- Barre de recherche multi-critères (nom, email, tel, rôle, etc.) -->
                    <div class="search-container">
                        <input type="text" id="searchInput" placeholder="Rechercher un membre...">
                    </div>

                    <!-- Conteneur des cartes utilisateurs (générées dynamiquement) -->
                    <div class="table-container">
                        <div class="users-cards-container" id="usersCardsContainer">
                            <!-- Les utilisateurs seront générés dynamiquement par JavaScript via renderUsers() -->
                        </div>
                    </div>
                </section>
            <?php endif; ?>

            <!-- ========================================
                 SECTION: MON PROFIL
                 Formulaire de modification des informations personnelles
                 Organisé en 3 parties: Infos perso, Contact, Infos complémentaires
                 ======================================== -->
            <section id="profile-section" class="admin-section">
                <div class="content-header">
                    <h2>Mon Profil</h2>
                </div>

                <div class="profile-container">
                    <div class="profile-card">
                        <form action="actions/update_profile.php" method="POST" class="user-form">
                            <h3 style="margin-bottom: 20px; color: #667eea;">Informations personnelles</h3>

                            <div class="form-group">
                                <label for="profile-civilite">Civilité *</label>
                                <select id="profile-civilite" name="civilite" required>
                                    <option value="M.">M.</option>
                                    <option value="Mme">Mme</option>
                                    <option value="Autre">Autre</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="profile-prenom">Prénom *</label>
                                <input type="text" id="profile-prenom" name="prenom" required>
                            </div>

                            <div class="form-group">
                                <label for="profile-name">Nom *</label>
                                <input type="text" id="profile-name" name="name" required>
                            </div>

                            <div class="form-group">
                                <label for="profile-email">Email *</label>
                                <input type="email" id="profile-email" name="email" required>
                            </div>

                            <div class="form-group">
                                <label for="profile-tel">Téléphone *</label>
                                <input type="tel" id="profile-tel" name="tel" required>
                            </div>

                            <div class="form-group">
                                <label for="profile-date-naissance">Date de naissance *</label>
                                <input type="date" id="profile-date-naissance" name="date_naissance" required>
                            </div>

                            <div class="form-group">
                                <label for="profile-role">Rôle *</label>
                                <select id="profile-role" name="role" required>
                                    <!-- Options générées dynamiquement par JavaScript -->
                                </select>
                            </div>

                            <h3 style="margin: 30px 0 20px; color: #667eea;">Adresse</h3>

                            <div class="form-group">
                                <label for="profile-adresse">Adresse</label>
                                <input type="text" id="profile-adresse" name="adresse">
                            </div>

                            <div class="form-group">
                                <label for="profile-ville">Ville</label>
                                <input type="text" id="profile-ville" name="ville">
                            </div>

                            <div class="form-group">
                                <label for="profile-pays">Pays</label>
                                <input type="text" id="profile-pays" name="pays">
                            </div>

                            <h3 style="margin: 30px 0 20px; color: #667eea;">Autres informations</h3>

                            <div class="form-group">
                                <label for="profile-profession">Profession</label>
                                <input type="text" id="profile-profession" name="profession">
                            </div>

                            <div class="form-group">
                                <label for="profile-regime-alimentaire">Régime alimentaire</label>
                                <input type="text" id="profile-regime-alimentaire" name="regime_alimentaire" placeholder="Ex: Végétarien, Vegan, Sans gluten...">
                            </div>

                            <!-- Section sécurité: changement de mot de passe -->
                            <h3 style="margin: 30px 0 20px; color: #667eea;">Sécurité</h3>

                            <div class="form-group">
                                <label for="profile-current-password">Mot de passe actuel</label>
                                <input type="password" id="profile-current-password" name="current_password" placeholder="Requis pour changer le mot de passe">
                            </div>

                            <div class="form-group">
                                <label for="profile-new-password">Nouveau mot de passe</label>
                                <input type="password" id="profile-new-password" name="new_password" placeholder="Laisser vide pour ne pas modifier">
                            </div>

                            <div class="form-group">
                                <label for="profile-confirm-password">Confirmer le nouveau mot de passe</label>
                                <input type="password" id="profile-confirm-password" name="confirm_password" placeholder="Confirmer le nouveau mot de passe">
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary">Enregistrer les modifications</button>
                            </div>
                        </form>
                    </div>
                </div>
            </section>

            <!-- ========================================
                 SECTION: GESTION DES MISSIONS
                 Affichage en cartes avec participants et actions CRUD
                 ======================================== -->
            <section id="missions-section" class="admin-section">
                <div class="content-header">
                    <h2>Gestion des missions</h2>
                    <button class="btn btn-primary" id="btn-add-mission">
                        <span class="icon">+</span> Ajouter une mission
                    </button>
                </div>

                <!-- Grille des cartes missions (générées dynamiquement) -->
                <div class="missions-grid" id="missionsGrid">
                    <!-- Les missions seront générées dynamiquement par JavaScript via renderMissions() -->
                </div>
            </section>
        </main>
    </div>

    <!-- ========================================
         MODALE: AJOUTER UNE MISSION
         Formulaire: nom, description, participants (multi-select)
         ======================================== -->
    <div id="addMissionModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Ajouter une mission</h3>
                <span class="close" data-close="addMissionModal">&times;</span>
            </div>
            <form action="actions/add_mission.php" method="POST" class="user-form">
                <div class="form-group">
                    <label for="add-mission-name">Nom de la mission *</label>
                    <input type="text" id="add-mission-name" name="name" required>
                </div>

                <div class="form-group">
                    <label for="add-mission-description">Description *</label>
                    <textarea id="add-mission-description" name="description" rows="4" required></textarea>
                </div>

                <div class="form-group">
                    <label for="add-mission-participants">Participants</label>
                    <select id="add-mission-participants" name="participants[]" multiple>
                        <!-- Options générées dynamiquement par JavaScript -->
                    </select>
                    <small>Maintenez Ctrl (Cmd sur Mac) pour sélectionner plusieurs participants</small>
                </div>

                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="addMissionModal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Ajouter</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================
         MODALE: MODIFIER UNE MISSION
         Formulaire pré-rempli avec les données de la mission à modifier
         ======================================== -->
    <div id="editMissionModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Modifier la mission</h3>
                <span class="close" data-close="editMissionModal">&times;</span>
            </div>
            <form action="actions/edit_mission.php" method="POST" class="user-form">
                <input type="hidden" id="edit-mission-id" name="mission_id">

                <div class="form-group">
                    <label for="edit-mission-name">Nom de la mission *</label>
                    <input type="text" id="edit-mission-name" name="name" required>
                </div>

                <div class="form-group">
                    <label for="edit-mission-description">Description *</label>
                    <textarea id="edit-mission-description" name="description" rows="4" required></textarea>
                </div>

                <div class="form-group">
                    <label for="edit-mission-participants">Participants</label>
                    <select id="edit-mission-participants" name="participants[]" multiple>
                        <!-- Options générées dynamiquement par JavaScript -->
                    </select>
                    <small>Maintenez Ctrl (Cmd sur Mac) pour sélectionner plusieurs participants</small>
                </div>

                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="editMissionModal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Enregistrer</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================
         MODALE: CONFIRMER SUPPRESSION MISSION
         Demande confirmation avant suppression définitive
         ======================================== -->
    <div id="deleteMissionModal" class="modal">
        <div class="modal-content modal-small">
            <div class="modal-header">
                <h3>Confirmer la suppression</h3>
                <span class="close" data-close="deleteMissionModal">&times;</span>
            </div>
            <div class="modal-body">
                <p>Êtes-vous sûr de vouloir supprimer la mission <strong id="delete-mission-name"></strong> ?</p>
                <p class="warning">Cette action est irréversible.</p>
            </div>
            <form action="actions/delete_mission.php" method="POST">
                <input type="hidden" id="delete-mission-id" name="mission_id">
                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="deleteMissionModal">Annuler</button>
                    <button type="submit" class="btn btn-danger">Supprimer</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================
         MODALE: AJOUTER UN UTILISATEUR
         Formulaire complet: infos requises + optionnelles
         Champs requis (*): civilité, prénom, nom, email, tel, date naissance, mot de passe, rôle
         Champs optionnels: adresse, ville, pays, profession, régime alimentaire
         ======================================== -->
    <div id="addModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Ajouter un membre</h3>
                <span class="close" data-close="addModal">&times;</span>
            </div>
            <form action="actions/add_user.php" method="POST" class="user-form">
                <div class="form-group">
                    <label for="add-civilite">Civilité *</label>
                    <select id="add-civilite" name="civilite" required>
                        <option value="">Sélectionner</option>
                        <option value="M.">M.</option>
                        <option value="Mme">Mme</option>
                        <option value="Autre">Autre</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="add-prenom">Prénom *</label>
                    <input type="text" id="add-prenom" name="prenom" required>
                </div>

                <div class="form-group">
                    <label for="add-name">Nom *</label>
                    <input type="text" id="add-name" name="name" required>
                </div>

                <div class="form-group">
                    <label for="add-email">Email *</label>
                    <input type="email" id="add-email" name="email" required>
                </div>

                <div class="form-group">
                    <label for="add-tel">Téléphone *</label>
                    <input type="tel" id="add-tel" name="tel" required>
                </div>

                <div class="form-group">
                    <label for="add-date-naissance">Date de naissance *</label>
                    <input type="date" id="add-date-naissance" name="date_naissance" required>
                </div>

                <div class="form-group">
                    <label for="add-password">Mot de passe *</label>
                    <input type="password" id="add-password" name="password" required>
                </div>

                <div class="form-group">
                    <label for="add-role">Rôle *</label>
                    <select id="add-role" name="role" required>
                        <!-- Options générées dynamiquement par JavaScript -->
                    </select>
                </div>

                <h4 style="margin-top: 20px; color: #6b7280;">Informations optionnelles</h4>

                <div class="form-group">
                    <label for="add-adresse">Adresse</label>
                    <input type="text" id="add-adresse" name="adresse">
                </div>

                <div class="form-group">
                    <label for="add-ville">Ville</label>
                    <input type="text" id="add-ville" name="ville">
                </div>

                <div class="form-group">
                    <label for="add-pays">Pays</label>
                    <input type="text" id="add-pays" name="pays">
                </div>

                <div class="form-group">
                    <label for="add-profession">Profession</label>
                    <input type="text" id="add-profession" name="profession">
                </div>

                <div class="form-group">
                    <label for="add-regime-alimentaire">Régime alimentaire</label>
                    <input type="text" id="add-regime-alimentaire" name="regime_alimentaire" placeholder="Ex: Végétarien, Vegan, Sans gluten...">
                </div>

                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="addModal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Ajouter</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================
         MODALE: MODIFIER UN UTILISATEUR
         Formulaire pré-rempli avec les données de l'utilisateur à modifier
         Le mot de passe peut être laissé vide (pas de modification)
         ======================================== -->
    <div id="editModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Modifier l'membre</h3>
                <span class="close" data-close="editModal">&times;</span>
            </div>
            <form action="actions/edit_user.php" method="POST" class="user-form">
                <input type="hidden" id="edit-user-id" name="user_id">

                <div class="form-group">
                    <label for="edit-civilite">Civilité *</label>
                    <select id="edit-civilite" name="civilite" required>
                        <option value="M.">M.</option>
                        <option value="Mme">Mme</option>
                        <option value="Autre">Autre</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="edit-prenom">Prénom *</label>
                    <input type="text" id="edit-prenom" name="prenom" required>
                </div>

                <div class="form-group">
                    <label for="edit-name">Nom *</label>
                    <input type="text" id="edit-name" name="name" required>
                </div>

                <div class="form-group">
                    <label for="edit-email">Email *</label>
                    <input type="email" id="edit-email" name="email" required>
                </div>

                <div class="form-group">
                    <label for="edit-tel">Téléphone *</label>
                    <input type="tel" id="edit-tel" name="tel" required>
                </div>

                <div class="form-group">
                    <label for="edit-date-naissance">Date de naissance *</label>
                    <input type="date" id="edit-date-naissance" name="date_naissance" required>
                </div>

                <div class="form-group">
                    <label for="edit-password">Nouveau mot de passe</label>
                    <input type="password" id="edit-password" name="password" placeholder="Laisser vide pour ne pas modifier">
                </div>

                <div class="form-group">
                    <label for="edit-role">Rôle *</label>
                    <select id="edit-role" name="role" required>
                        <!-- Options générées dynamiquement par JavaScript -->
                    </select>
                </div>

                <h4 style="margin-top: 20px; color: #6b7280;">Informations optionnelles</h4>

                <div class="form-group">
                    <label for="edit-adresse">Adresse</label>
                    <input type="text" id="edit-adresse" name="adresse">
                </div>

                <div class="form-group">
                    <label for="edit-ville">Ville</label>
                    <input type="text" id="edit-ville" name="ville">
                </div>

                <div class="form-group">
                    <label for="edit-pays">Pays</label>
                    <input type="text" id="edit-pays" name="pays">
                </div>

                <div class="form-group">
                    <label for="edit-profession">Profession</label>
                    <input type="text" id="edit-profession" name="profession">
                </div>

                <div class="form-group">
                    <label for="edit-regime-alimentaire">Régime alimentaire</label>
                    <input type="text" id="edit-regime-alimentaire" name="regime_alimentaire" placeholder="Ex: Végétarien, Vegan, Sans gluten...">
                </div>

                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="editModal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Enregistrer</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================
         MODALE: CONFIRMER SUPPRESSION UTILISATEUR
         Demande confirmation avant suppression définitive d'un utilisateur
         Action irréversible
         ======================================== -->
    <div id="deleteModal" class="modal">
        <div class="modal-content modal-small">
            <div class="modal-header">
                <h3>Confirmer la suppression</h3>
                <span class="close" data-close="deleteModal">&times;</span>
            </div>
            <div class="modal-body">
                <p>Êtes-vous sûr de vouloir supprimer l'membre <strong id="delete-user-name"></strong> ?</p>
                <p class="warning">Cette action est irréversible.</p>
            </div>
            <form action="actions/delete_user.php" method="POST">
                <input type="hidden" id="delete-user-id" name="user_id">
                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" data-close="deleteModal">Annuler</button>
                    <button type="submit" class="btn btn-danger">Supprimer</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Chargement du script JavaScript principal -->
    <script src="/assets/js/dashboard.js"></script>
</section>