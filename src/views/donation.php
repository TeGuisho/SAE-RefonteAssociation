<?php
// view: donation form
// expected (optional) variables from controller: $message (string) to show status messages
?>
<body>
<!-- wrapper général dans le <body> (ne pas ajouter <body> ici, il est géré par les composants) -->
<div class="donation-container">
    <!-- images décoratives en dehors du div du form (mais à l'intérieur du container) -->
    <img class="decor side-left" src="/assets/img/don1.jpg" alt="" aria-hidden="true" loading="lazy" />

    <div class="donation-page">
        <h1>Faire un don</h1>

        <!-- zone d'erreur client -->
        <div id="donation-errors" class="donation-message error" style="display:none"></div>

        <?php if (!empty($message)): ?>
            <div class="donation-message"><?= htmlspecialchars($message) ?></div>
        <?php endif; ?>

        <form class="donation-form" method="post" action="/donation/submit" novalidate>
            <!-- CSRF token -->
            <input type="hidden" name="_csrf" value="<?= htmlspecialchars($_csrf ?? '') ?>" />

            <!-- date fournie par le navigateur -->
            <input type="hidden" id="dateDonation" name="dateDonation" value="" />

            <div class="form-row form-switch-row">
                <label class="switch-label">
                    <input type="checkbox" id="is_organisation" name="is_organisation" />
                    <span>Don effectué par un organisme ?</span>
                </label>
            </div>

            <div class="form-row" id="row-nom-acteur">
                <label for="nom_acteur">Nom du particulier</label>
                <input type="text" id="nom_acteur" name="nomActeur" placeholder="Ex: Jean Dupont" />
            </div>

            <div class="form-row" id="row-nom-organisme" style="display:none;">
                <label for="nom_organisme">Nom de l'organisme</label>
                <input type="text" id="nom_organisme" name="organisationName" placeholder="Ex: Fondation Exemple" />
            </div>

            <div class="form-row">
                <label for="email">Adresse email</label>
                <input type="email" id="email" name="email" placeholder="exemple@domaine.tld" required />
            </div>

            <div class="form-row">
                <label for="montant">Montant (€)</label>
                <input type="number" step="0.01" min="1" id="montant" name="amount" placeholder="50.00" required />
            </div>

            <div class="form-row">
                <label for="message">Message (optionnel)</label>
                <textarea id="message" name="description" rows="4" placeholder="Un mot, une dédicace..."></textarea>
            </div>

            <div class="form-row actions">
                <button type="submit" class="btn-submit">Donner</button>
            </div>

            <div class="form-note">Remarque: si vous cochez organisme, ce don sera stocké commme provenant d'un organisme et le nom renseigné sera considéré comme tel.</div>
        </form>
    </div>

    <img class="decor side-right" src="/assets/img/don2.jpg" alt="" aria-hidden="true" loading="lazy" />
</div>
</body>


<script>
(function(){
    const chk = document.getElementById('is_organisation');
    const rowActeur = document.getElementById('row-nom-acteur');
    const rowOrga = document.getElementById('row-nom-organisme');
    const inputActeur = document.getElementById('nom_acteur');
    const inputOrga = document.getElementById('nom_organisme');
    const form = document.querySelector('.donation-form');
    const btn = form.querySelector('button[type="submit"]');
    const email = document.getElementById('email');
    const montant = document.getElementById('montant');
    const errorDiv = document.getElementById('donation-errors');
    const dateInput = document.getElementById('dateDonation');

    function showErrors(messages){
        // n'afficher que le premier message pour l'utilisateur
        const first = messages && messages.length ? messages[0] : '';
        errorDiv.textContent = first;
        errorDiv.style.display = 'block';
    }
    function clearErrors(){
        errorDiv.innerHTML = '';
        errorDiv.style.display = 'none';
    }

    function isValidEmail(v){
        // simple but practical check
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v);
    }

    function markValid(el){ el.classList.remove('input-error'); }
    function markInvalid(el){ el.classList.add('input-error'); }

    function update(){
        const checked = !!chk.checked;
        if (checked){
            rowActeur.style.display = 'none';
            rowOrga.style.display = 'block';
            inputActeur.removeAttribute('required');
            inputOrga.setAttribute('required','required');
            inputActeur.value = '';
        } else {
            rowActeur.style.display = 'block';
            rowOrga.style.display = 'none';
            inputOrga.removeAttribute('required');
            inputActeur.setAttribute('required','required');
            inputOrga.value = '';
        }
        clearErrors();
        // remove input error markers when toggling
        [inputActeur, inputOrga, email, montant].forEach(markValid);
    }

    // initialise la date fournie par le navigateur au format YYYY-MM-DD
    function initDateFromBrowser(){
        try{
            const now = new Date();
            const y = now.getFullYear();
            const m = String(now.getMonth() + 1).padStart(2,'0');
            const d = String(now.getDate()).padStart(2,'0');
            dateInput.value = `${y}-${m}-${d}`;
        } catch(e){
            // ne pas bloquer le formulaire si erreur JS, laisser le champ vide (côté serveur c'est requis)
            dateInput.value = '';
        }
    }

    // initialize
    update();
    initDateFromBrowser();
    chk.addEventListener('change', update);

    form.addEventListener('submit', function(e){
        e.preventDefault();
        clearErrors();
        const messages = [];

        const nomAct = inputActeur.value ? inputActeur.value.trim() : '';
        const nomOr = inputOrga.value ? inputOrga.value.trim() : '';
        const isOrga = !!chk.checked;

        // reset markers
        [inputActeur, inputOrga, email, montant].forEach(markValid);

        if (!nomAct && !nomOr){
            messages.push('Veuillez renseigner le nom du particulier ou le nom de l\'organisme.');
            // mark both as invalid visually
            markInvalid(inputActeur);
            markInvalid(inputOrga);
        } else {
            if (isOrga && !nomOr){ messages.push('Veuillez renseigner le nom de l\'organisme.'); markInvalid(inputOrga); }
            if (!isOrga && !nomAct){ messages.push('Veuillez renseigner le nom du particulier.'); markInvalid(inputActeur); }
        }

        const emailVal = email.value ? email.value.trim() : '';
        if (!emailVal){ messages.push('Veuillez renseigner une adresse email.'); markInvalid(email); }
        else if (!isValidEmail(emailVal)){ messages.push('Adresse email invalide.'); markInvalid(email); }
        else { markValid(email); }

        const montantValRaw = montant.value;
        const montantVal = montantValRaw === '' ? NaN : parseFloat(montantValRaw);
        if (isNaN(montantVal) || montantVal < 1){ messages.push('Le montant doit être un nombre supérieur ou égal à 1.'); markInvalid(montant); }
        else { markValid(montant); }

        // check date present
        if (!dateInput.value){ messages.push('Impossible de récupérer la date locale du navigateur.'); }

        if (messages.length){
            showErrors(messages);
            // focus first invalid field
            if (document.querySelector('.input-error')){
                document.querySelector('.input-error').focus();
            }
            return false;
        }

        // ok: prevent double submission visually and submit
        btn.disabled = true;
        btn.textContent = 'Envoi...';
        form.submit();
    });

})();
</script>
