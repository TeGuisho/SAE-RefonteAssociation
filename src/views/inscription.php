<section class="sign-up-section">
    <div class="log-welcome">
        <a class="log-back-home" href="/">
            <img class="log-icon" src="/assets/img/icons/fleche_gauche.png" alt="icône d'une flèche gauche">
            <span>Revenir</span>
        </a>

        <h1 class="log-quote">Pour l'égalité des chances et la réussite scolaire.</h1>
    </div>

    <div class="sign-in">
        <div class="sign-in-content">
            <div class="sign-in-desc">
                <h1>Espace FAGE</h1>
                <p>
                    <!-- Connectez-vous à votre espace personnel.-->
                </p>
            </div>

            <form class="log-form" action="/inscription/callback" method="post">

                <div class="divide-form">
                    <div class="label-input">
                        <label for="nom">Nom</label>
                        <input class="form-input" id="nom" type="text" placeholder="Nom" required>
                    </div>

                    <div class="label-input">
                        <label for="prenom">Prénom</label>
                        <input class="form-input" id="prenom" type="text" placeholder="Prénom" required>
                    </div>
                </div>

                <div class="divide-form">
                    <div class="label-input">
                        <label for="birth-date">Date de naissance</label>
                        <input class="form-input" id="birth-date" type="date" required>
                    </div>

                    <div class="label-input">
                        <label for="gender">Civilité</label>
                        <select class="form-input" id="gender" required>
                            <?php
                                if (!empty($gender)) {
                                    var_dump($gender);
                                }
                            ?>
                                <?php if (!empty($gender)) : foreach ($gender as $value) : ?>
                                    <option value="<?= strtolower($value)?>"><?= $value?></option>
                                <?php endforeach; endif; ?>
                        </select>
                    </div>

                </div>

                <label for="email">Email</label>
                <input class="form-input" id="email" type="email" placeholder="Insérer votre email" required>

                <label for="pwd">Mot de passe</label>
                <input class="form-input" id="pwd" type="password" placeholder="Insérer votre mot de passe" required>

                <label for="confirm-pwd"></label>
                <input class="form-input" id="confirm-pwd" type="password" placeholder="Veuillez confirmer votre mot de passe" required>

                <!--TODO Ajout d'un message d'erreur en cas d'échec de connexion-->
                <button class="form-input form-submit" type="submit">
                    Se connecter
                </button>
            </form>

            <p>Vous avez un compte ? <a class="useful-a" href="/login">Se connecter</a></p>
        </div>
    </div>
</section>