<?php
// view: donation form
// expected (optional) variables from controller: $message (string) to show status messages
?>
<body>
<div class="donation-container">
    <img class="decor side-left" src="/assets/img/don1.jpg" alt="" aria-hidden="true" loading="lazy" />

    <div class="donation-page">
        <h1>Faire un don</h1>

        <div id="donation-errors" class="donation-message error" style="display:none"></div>

        <?php if (!empty($message)): ?>
            <div class="donation-message"><?= htmlspecialchars($message) ?></div>
        <?php endif; ?>

        <form class="donation-form" method="post" action="/donation/submit" novalidate>
            <input type="hidden" name="_csrf" value="<?= htmlspecialchars($_csrf ?? '') ?>" />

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


<script src="/assets/js/donation.js"></script>
