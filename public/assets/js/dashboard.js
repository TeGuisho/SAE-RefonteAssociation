// ========================================
// DONNÉES - UTILISATEURS ET MISSIONS
// ========================================
async function recupInfos() {
    const res = await fetch('/api/users');
    const data = await res.json();
    console.log(data);

    const users = data.users.map(u => ({
        id: Number(u.id),
        civilite: u.gender === 'HOMME' ? 'M.' : 'Mme',
        prenom: u.firstName,
        nom: u.lastname,
        email: u.email,
        tel: u.phone.replace(/(\d{2})(?=\d)/g, '$1 '),
        dateNaissance: u.birthDate,
        role: u.roles[0],
        adresse: u.address.street,
        ville: u.address.city,
        pays: u.address.country,
        profession: u.profession || '',
        regimeAlimentaire: u.diets.join(', ') || ''
    }));

    return users;
}

async function recupInfosMissions() {
    const res = await fetch('/api/missions');
    const data = await res.json();
    console.log(data);

    const missions = data.missions.map(u => ({
        id: Number(u.id),
        category: u.category,
        name: u.title,
        description: u.description,
        max: u.maxVol || '-'
    }));

    return missions;
}

async function init() {
    const users = await recupInfos();
    console.log('Users : ');
    console.log(users);
    renderUsers(users);
    loadProfile(users);
    createMissionCardTemplate(users);
    renderRoleSelects(users);
    renderParticipantsSelects(users);

    const missions = await recupInfosMissions();
    console.log('Missions : ');
    console.log(missions);
    renderMissions(missions, users);
}

init();

// Données des missions
const missionsData = [
    {
        id: 1,
        name: 'Collecte de fonds 2024',
        description: 'Organisation d\'événements pour collecter des fonds pour l\'association.',
        max: 20
    },
    {
        id: 2,
        name: 'Formation des bénévoles',
        description: 'Programme de formation pour intégrer et former les nouveaux bénévoles.',
        max: 5
    },
    {
        id: 3,
        name: 'Audit financier annuel',
        description: 'Révision complète des comptes de l\'association pour l\'exercice en cours.',
        max: 4
    }
];

// Mapping des rôles
const roleLabels = {
    'admin': 'Admin',
    'president': 'Président',
    'secretaire': 'Secrétaire',
    'referent': 'Responsable Référent',
    'evenements': 'Responsable Événements',
    'financements': 'Responsable Financements',
    'statistiques': 'Chargé de Statistiques',
    'benevole': 'Bénévole Référent'
};

// ========================================
// FONCTIONS DE TEMPLATES
// ========================================

/**
 * Génère le HTML d'une carte utilisateur affichant toutes ses informations
 * @param {Object} user - L'objet utilisateur contenant toutes les données
 * @returns {string} Template HTML de la carte utilisateur
 */
function createUserCardTemplate(user) {
    var roleLabel = roleLabels[user.role] || user.role;
    if (roleLabel == undefined) {
        roleLabel = 'Bénévole';
    }
    const fullName = `${user.prenom} ${user.nom}`;

    return `
        <div class="user-card" data-user-id="${user.id}">
            <div class="user-card-header">
                <div class="user-main-info">
                    <span class="user-id">#${user.id}</span>
                    <h3 class="user-name">${user.civilite} ${fullName}</h3>
                    <span class="badge badge-${user.role}">${roleLabel}</span>
                </div>
                <div class="user-actions">
                    <button class="btn-action btn-edit" data-action="edit-user" data-user-id="${user.id}" title="Modifier">
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                            <path d="M12.854.146a.5.5 0 0 0-.707 0L10.5 1.793 14.207 5.5l1.647-1.646a.5.5 0 0 0 0-.708l-3-3zm.646 6.061L9.793 2.5 3.293 9H3.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.207l6.5-6.5zm-7.468 7.468A.5.5 0 0 1 6 13.5V13h-.5a.5.5 0 0 1-.5-.5V12h-.5a.5.5 0 0 1-.5-.5V11h-.5a.5.5 0 0 1-.5-.5V10h-.5a.499.499 0 0 1-.175-.032l-.179.178a.5.5 0 0 0-.11.168l-2 5a.5.5 0 0 0 .65.65l5-2a.5.5 0 0 0 .168-.11l.178-.178z"/>
                        </svg>
                    </button>
                    <button class="btn-action btn-delete" data-action="delete-user" data-user-id="${user.id}" data-user-name="${fullName}" title="Supprimer">
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                            <path d="M5.5 5.5A.5.5 0 0 1 6 6v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm2.5 0a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm3 .5a.5.5 0 0 0-1 0v6a.5.5 0 0 0 1 0V6z"/>
                            <path fill-rule="evenodd" d="M14.5 3a1 1 0 0 1-1 1H13v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V4h-.5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1H6a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1h3.5a1 1 0 0 1 1 1v1zM4.118 4 4 4.059V13a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1V4.059L11.882 4H4.118zM2.5 3V2h11v1h-11z"/>
                        </svg>
                    </button>
                </div>
            </div>
            <div class="user-card-body">
                <div class="user-info-row">
                    <div class="info-item">
                        <span class="info-label">Email</span>
                        <span class="info-value">${user.email || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Téléphone</span>
                        <span class="info-value">${user.tel || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Date de naissance</span>
                        <span class="info-value">${formatDate(user.dateNaissance) || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Profession</span>
                        <span class="info-value">${user.profession || '-'}</span>
                    </div>
                </div>
                <div class="user-info-row">
                    <div class="info-item">
                        <span class="info-label">Adresse</span>
                        <span class="info-value">${user.adresse || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Ville</span>
                        <span class="info-value">${user.ville || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Pays</span>
                        <span class="info-value">${user.pays || '-'}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Régime alimentaire</span>
                        <span class="info-value">${user.regimeAlimentaire || '-'}</span>
                    </div>
                </div>
            </div>
        </div>
    `;
}

/**
 * Génère le HTML d'une carte mission avec ses participants
 * @param {Object} mission - L'objet mission contenant les données
 * @param {number[]} mission.participants - Tableau des IDs des utilisateurs participants
 * @returns {string} Template HTML de la carte mission
 */
function createMissionCardTemplate(mission) {

    return `
        <div class="mission-card" data-mission-id="${mission.id}">
            <div class="mission-header">
                <h3>${mission.name}</h3>
                <div class="mission-actions">
                    <button class="btn-action btn-edit" data-action="edit-mission" data-mission-id="${mission.id}" title="Modifier">
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                            <path d="M12.854.146a.5.5 0 0 0-.707 0L10.5 1.793 14.207 5.5l1.647-1.646a.5.5 0 0 0 0-.708l-3-3zm.646 6.061L9.793 2.5 3.293 9H3.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.5h.5a.5.5 0 0 1 .5.5v.207l6.5-6.5zm-7.468 7.468A.5.5 0 0 1 6 13.5V13h-.5a.5.5 0 0 1-.5-.5V12h-.5a.5.5 0 0 1-.5-.5V11h-.5a.5.5 0 0 1-.5-.5V10h-.5a.499.499 0 0 1-.175-.032l-.179.178a.5.5 0 0 0-.11.168l-2 5a.5.5 0 0 0 .65.65l5-2a.5.5 0 0 0 .168-.11l.178-.178z"/>
                        </svg>
                    </button>
                    <button class="btn-action btn-delete" data-action="delete-mission" data-mission-id="${mission.id}" data-mission-name="${mission.name}" title="Supprimer">
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                            <path d="M5.5 5.5A.5.5 0 0 1 6 6v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm2.5 0a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm3 .5a.5.5 0 0 0-1 0v6a.5.5 0 0 0 1 0V6z"/>
                            <path fill-rule="evenodd" d="M14.5 3a1 1 0 0 1-1 1H13v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V4h-.5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1H6a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1h3.5a1 1 0 0 1 1 1v1zM4.118 4 4 4.059V13a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1V4.059L11.882 4H4.118zM2.5 3V2h11v1h-11z"/>
                        </svg>
                    </button>
                </div>
            </div>
            <div class="mission-description">
                <p>${mission.description}</p>
            </div>
            <div class="mission-participants">
                <h4>Max équipes :</h4>
                <div class="participants-list">
                    ${mission.max}
                </div>
            </div>
        </div>
    `;
}

// ========================================
// FONCTIONS DE RENDU
// ========================================

/**
 * Affiche les cartes utilisateurs dans le DOM
 * @param {Array<Object>} [users=usersData] - Tableau des utilisateurs à afficher (par défaut tous)
 * @returns {void}
 */
function renderUsers(users) {
    const container = document.getElementById('usersCardsContainer');
    if (!container) return;

    container.innerHTML = users.map(user => createUserCardTemplate(user)).join('');
}

/**
 * Affiche les cartes missions dans le DOM
 * @param {Array<Object>} [missions=missionsData] - Tableau des missions à afficher (par défaut toutes)
 * @returns {void}
 */
function renderMissions(missions = missionsData, users) {
    const container = document.getElementById('missionsGrid');
    if (!container) return;

    container.innerHTML = missions.map(mission => createMissionCardTemplate(mission, users)).join('');
}

/**
 * Remplit dynamiquement les éléments select de rôles dans les formulaires
 * Récupère les options depuis l'objet roleLabels
 * @returns {void}
 */
function renderRoleSelects() {
    const profileSelect = document.getElementById('profile-role');
    const addSelect = document.getElementById('add-role');
    const editSelect = document.getElementById('edit-role');

    // Générer les options depuis roleLabels
    const roleOptionsHTML = Object.entries(roleLabels).map(([value, label]) =>
        `<option value="${value}">${label}</option>`
    ).join('');

    // Option "Sélectionner" uniquement pour add-role
    const addOptionsHTML = '<option value="">Sélectionner un rôle</option>' + roleOptionsHTML;

    if (profileSelect) profileSelect.innerHTML = roleOptionsHTML;
    if (addSelect) addSelect.innerHTML = addOptionsHTML;
    if (editSelect) editSelect.innerHTML = roleOptionsHTML;
}

/**
 * Remplit dynamiquement les éléments select de participants dans les formulaires de missions
 * Affiche la liste de tous les utilisateurs disponibles
 * @returns {void}
 */
function renderParticipantsSelects(users) {
    const addSelect = document.getElementById('add-mission-participants');
    const editSelect = document.getElementById('edit-mission-participants');

    const optionsHTML = users.map(user =>
        `<option value="${user.id}">${user.prenom} ${user.nom}</option>`
    ).join('');

    if (addSelect) addSelect.innerHTML = optionsHTML;
    if (editSelect) editSelect.innerHTML = optionsHTML;
}

/**
 * Charge les informations de l'utilisateur connecté dans le formulaire de profil
 * Note: Dans cette version de démonstration, charge le premier utilisateur avec le rôle admin
 * @returns {void}
 */
function loadProfile(users) {
    // Dans une vraie application, vous chargeriez l'utilisateur connecté
    // Pour la démo, on prend le premier utilisateur avec le rôle admin
    console.log(users);
    const userId = parseInt(document.getElementById("currentUserDiv").value, 10); // convertir en nombre
    const currentUser = users.find(user => user.id === userId) || users[0];
    console.log(currentUser);

    if (!currentUser) return;

    document.getElementById('profile-civilite').value = currentUser.civilite;
    document.getElementById('profile-prenom').value = currentUser.prenom;
    document.getElementById('profile-name').value = currentUser.nom;
    document.getElementById('profile-email').value = currentUser.email;
    document.getElementById('profile-tel').value = currentUser.tel;
    document.getElementById('profile-date-naissance').value = currentUser.dateNaissance;
    document.getElementById('profile-role').value = currentUser.role;
    document.getElementById('profile-adresse').value = currentUser.adresse || '';
    document.getElementById('profile-ville').value = currentUser.ville || '';
    document.getElementById('profile-pays').value = currentUser.pays || '';
    document.getElementById('profile-profession').value = currentUser.profession || '';
    document.getElementById('profile-regime-alimentaire').value = currentUser.regimeAlimentaire || '';
}

// ========================================
// UTILITAIRES
// ========================================

/**
 * Formate une date du format ISO (YYYY-MM-DD) vers le format français (DD/MM/YYYY)
 * @param {string} dateString - Date au format ISO (YYYY-MM-DD)
 * @returns {string} Date formatée en DD/MM/YYYY ou chaîne vide si invalide
 */
function formatDate(dateString) {
    if (!dateString) return '';
    const date = new Date(dateString);
    const day = String(date.getDate()).padStart(2, '0');
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const year = date.getFullYear();
    return `${day}/${month}/${year}`;
}

/**
 * Recherche un utilisateur par son identifiant unique
 * @param {number} userId - L'identifiant de l'utilisateur recherché
 * @returns {Object|undefined} L'objet utilisateur trouvé ou undefined
 */
function getUserById(userId, users) {
    return users.find(user => user.id === userId);
}

/**
 * Recherche une mission par son identifiant unique
 * @param {number} missionId - L'identifiant de la mission recherchée
 * @returns {Object|undefined} L'objet mission trouvé ou undefined
 */
function getMissionById(missionId) {
    return missionsData.find(mission => mission.id === missionId);
}

// ========================================
// GESTION DES MODALES
// ========================================

/**
 * Ouvre la modale d'ajout d'un nouvel utilisateur
 * @returns {void}
 */
function openAddModal() {
    document.getElementById('addModal').classList.add('active');
}

/**
 * Ferme la modale d'ajout et réinitialise le formulaire
 * @returns {void}
 */
function closeAddModal() {
    document.getElementById('addModal').classList.remove('active');
    document.querySelector('#addModal form').reset();
}

/**
 * Ouvre la modale de modification d'un utilisateur et pré-remplit les champs
 * @param {number} userId - L'identifiant de l'utilisateur à modifier
 * @returns {void}
 */
function openEditModal(userId) {
    const user = getUserById(userId);
    if (!user) return;

    document.getElementById('edit-user-id').value = user.id;
    document.getElementById('edit-civilite').value = user.civilite;
    document.getElementById('edit-prenom').value = user.prenom;
    document.getElementById('edit-name').value = user.nom;
    document.getElementById('edit-email').value = user.email;
    document.getElementById('edit-tel').value = user.tel;
    document.getElementById('edit-date-naissance').value = user.dateNaissance;
    document.getElementById('edit-role').value = user.role;

    // Champs optionnels
    document.getElementById('edit-adresse').value = user.adresse || '';
    document.getElementById('edit-ville').value = user.ville || '';
    document.getElementById('edit-pays').value = user.pays || '';
    document.getElementById('edit-profession').value = user.profession || '';
    document.getElementById('edit-regime-alimentaire').value = user.regimeAlimentaire || '';

    document.getElementById('editModal').classList.add('active');
}

/**
 * Ferme la modale de modification et réinitialise le formulaire
 * @returns {void}
 */
function closeEditModal() {
    document.getElementById('editModal').classList.remove('active');
    document.querySelector('#editModal form').reset();
}

/**
 * Ouvre la modale de confirmation de suppression d'un utilisateur
 * @param {number} userId - L'identifiant de l'utilisateur à supprimer
 * @param {string} userName - Le nom complet de l'utilisateur (pour affichage)
 * @returns {void}
 */
function confirmDelete(userId, userName) {
    document.getElementById('delete-user-id').value = userId;
    document.getElementById('delete-user-name').textContent = userName;
    document.getElementById('deleteModal').classList.add('active');
}

/**
 * Ferme la modale de confirmation de suppression
 * @returns {void}
 */
function closeDeleteModal() {
    document.getElementById('deleteModal').classList.remove('active');
}

// ========================================
// GESTION DES MISSIONS - MODALES
// ========================================

/**
 * Ouvre la modale d'ajout d'une nouvelle mission
 * @returns {void}
 */
function openAddMissionModal() {
    document.getElementById('addMissionModal').classList.add('active');
}

/**
 * Ferme la modale d'ajout de mission et réinitialise le formulaire
 * @returns {void}
 */
function closeAddMissionModal() {
    document.getElementById('addMissionModal').classList.remove('active');
    document.querySelector('#addMissionModal form').reset();
}

/**
 * Ouvre la modale de modification d'une mission et pré-remplit les champs
 * @param {number} missionId - L'identifiant de la mission à modifier
 * @returns {void}
 */
function openEditMissionModal(missionId) {
    const mission = getMissionById(missionId);
    if (!mission) return;

    document.getElementById('edit-mission-id').value = mission.id;
    document.getElementById('edit-mission-name').value = mission.name;
    document.getElementById('edit-mission-description').value = mission.description;

    // Sélectionner les participants
    const select = document.getElementById('edit-mission-participants');
    for (let option of select.options) {
        option.selected = mission.participants.includes(parseInt(option.value));
    }

    document.getElementById('editMissionModal').classList.add('active');
}

/**
 * Ferme la modale de modification de mission et réinitialise le formulaire
 * @returns {void}
 */
function closeEditMissionModal() {
    document.getElementById('editMissionModal').classList.remove('active');
    document.querySelector('#editMissionModal form').reset();
}

/**
 * Ouvre la modale de confirmation de suppression d'une mission
 * @param {number} missionId - L'identifiant de la mission à supprimer
 * @param {string} missionName - Le nom de la mission (pour affichage)
 * @returns {void}
 */
function confirmDeleteMission(missionId, missionName) {
    document.getElementById('delete-mission-id').value = missionId;
    document.getElementById('delete-mission-name').textContent = missionName;
    document.getElementById('deleteMissionModal').classList.add('active');
}

/**
 * Ferme la modale de confirmation de suppression de mission
 * @returns {void}
 */
function closeDeleteMissionModal() {
    document.getElementById('deleteMissionModal').classList.remove('active');
}

// ========================================
// NAVIGATION ENTRE SECTIONS
// ========================================

/**
 * Affiche une section spécifique et active l'onglet correspondant
 * @param {string} sectionName - Le nom de la section à afficher ('users', 'profile', 'missions')
 * @returns {void}
 */
function showSection(sectionName) {
    document.querySelectorAll('.admin-section').forEach(section => {
        section.classList.remove('active');
    });

    document.querySelectorAll('.tab-btn').forEach(tab => {
        tab.classList.remove('active');
    });

    const section = document.getElementById(`${sectionName}-section`);
    if (section) {
        section.classList.add('active');
    }

    const tabs = document.querySelectorAll('.tab-btn');
    const tabIndex = sectionName === 'users' ? 0 : sectionName === 'profile' ? 1 : 2;
    if (tabs[tabIndex]) {
        tabs[tabIndex].classList.add('active');
    }
}

window.onclick = function(event) {
    if (event.target.classList.contains('modal')) {
        event.target.classList.remove('active');
    }
}

document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        document.querySelectorAll('.modal').forEach(modal => {
            modal.classList.remove('active');
        });
    }
});

// ========================================
// RECHERCHE D'UTILISATEURS
// ========================================

/**
 * Filtre les cartes utilisateurs en fonction de la recherche
 * Recherche dans: civilité, prénom, nom, email, téléphone, rôle, profession, ville
 * @returns {void}
 */
function searchUsers(users) {
    const input = document.getElementById('searchInput');
    const filter = input.value.toLowerCase();
    const container = document.getElementById('usersCardsContainer');
    const cards = container.getElementsByClassName('user-card');

    if (filter === '') {
        for (let card of cards) {
            card.style.display = '';
        }
        return;
    }

    const filteredUsers = users.filter(user => {
        const searchText = `${user.civilite} ${user.prenom} ${user.nom} ${user.email} ${user.tel} ${roleLabels[user.role]} ${user.profession} ${user.ville}`.toLowerCase();
        return searchText.includes(filter);
    });

    for (let card of cards) {
        card.style.display = 'none';
    }

    // Afficher seulement les utilisateurs filtrés
    filteredUsers.forEach(user => {
        const card = document.querySelector(`.user-card[data-user-id="${user.id}"]`);
        if (card) {
            card.style.display = '';
        }
    });
}

// ========================================
// EVENT LISTENERS
// ========================================

/**
 * Initialise tous les event listeners au chargement de la page
 * @returns {void}
 */
function initEventListeners() {
    document.querySelectorAll('.tab-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const section = this.getAttribute('data-section');
            showSection(section);
        });
    });

    const btnAddUser = document.getElementById('btn-add-user');
    if (btnAddUser) {
        btnAddUser.addEventListener('click', openAddModal);
    }

    const btnAddMission = document.getElementById('btn-add-mission');
    if (btnAddMission) {
        btnAddMission.addEventListener('click', openAddMissionModal);
    }

    const searchInput = document.getElementById('searchInput');
    if (searchInput) {
        searchInput.addEventListener('input', searchUsers);
    }

    document.querySelectorAll('[data-close]').forEach(btn => {
        btn.addEventListener('click', function() {
            const modalId = this.getAttribute('data-close');
            const closeFunction = {
                'addModal': closeAddModal,
                'editModal': closeEditModal,
                'deleteModal': closeDeleteModal,
                'addMissionModal': closeAddMissionModal,
                'editMissionModal': closeEditMissionModal,
                'deleteMissionModal': closeDeleteMissionModal
            }[modalId];

            if (closeFunction) {
                closeFunction();
            }
        });
    });

    const usersContainer = document.getElementById('usersCardsContainer');
    if (usersContainer) {
        usersContainer.addEventListener('click', function(event) {
            const target = event.target.closest('[data-action]');
            if (!target) return;

            const action = target.getAttribute('data-action');
            const userId = parseInt(target.getAttribute('data-user-id'));
            const userName = target.getAttribute('data-user-name');

            if (action === 'edit-user') {
                openEditModal(userId);
            } else if (action === 'delete-user') {
                confirmDelete(userId, userName);
            }
        });
    }

    const missionsContainer = document.getElementById('missionsGrid');
    if (missionsContainer) {
        missionsContainer.addEventListener('click', function(event) {
            const target = event.target.closest('[data-action]');
            if (!target) return;

            const action = target.getAttribute('data-action');
            const missionId = parseInt(target.getAttribute('data-mission-id'));
            const missionName = target.getAttribute('data-mission-name');

            if (action === 'edit-mission') {
                openEditMissionModal(missionId);
            } else if (action === 'delete-mission') {
                confirmDeleteMission(missionId, missionName);
            }
        });
    }
}

// ========================================
// GESTION DES FORMULAIRES
// ========================================

/**
 * Initialise les gestionnaires de formulaires
 * @returns {void}
 */
function initFormHandlers() {
    const addForm = document.querySelector('#addModal form');
    if (addForm) {
        addForm.addEventListener('submit', function(e) {
        });
    }

    const editForm = document.querySelector('#editModal form');
    if (editForm) {
        editForm.addEventListener('submit', function(e) {
        });
    }

    const deleteForm = document.querySelector('#deleteModal form');
    if (deleteForm) {
        deleteForm.addEventListener('submit', function(e) {
        });
    }
}

// ========================================
// INITIALISATION AU CHARGEMENT
// ========================================

/**
 * Point d'entrée principal - Initialisation au chargement de la page
 * @returns {void}
 */
document.addEventListener('DOMContentLoaded', function() {
    initEventListeners();
    initFormHandlers();
});