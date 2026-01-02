<section class="login-section">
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
<!--                    Connectez-vous à votre espace personnel.-->
                </p>
            </div>

            <form class="log-form" action="/login/callback" method="post">
                <label for="email">Email</label>
                <input class="form-input" id="email" type="email" placeholder="Insérer votre email" name="email" required>

                <label for="pwd">Mot de passe</label>
                <input class="form-input" id="pwd" type="password" placeholder="Insérer votre mot de passe" name="password" required>

                <!--TODO Ajout d'un message d'erreur en cas d'échec de connexion-->
                <button class="form-input form-submit" type="submit">
                    Se connecter
                </button>
            </form>

            <p>Vous n'avez pas de compte ? <a class="useful-a" href="/inscription">S'inscrire ici</a></p>
        </div>
    </div>


</section>