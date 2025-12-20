<?php
  require_once __DIR__."/../head.php";
?>

 <section class="hero" aria-label="Mise en avant">
    <div class="hero__bg" style="--hero-bg: url('/assets/img/amphi.png')"></div>
    <div class="container hero__content">
      <div class="hero__panel">
        <h1 class="hero__title">Lorem ipsum dolor</h1>
        <p class="hero__text">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus
          et est sagittis, commodo neque in, commodo felis. Vivamus vestibulum
          sapien vel orci venenatis egestas. Orci varius natoque penatibus et
          magnis dis parturient montes, nascetur ridiculus mus. Donec
          consequat erat tincidunt aliquam blandit. Etiam purus purus, dictum
          et urna maximus, sodales vehicula nibh. Morbi volutpat est non enim
          consequat, non commodo neque maximus. Morbi in accumsan leo. Morbi
          semper, risus interdum egestas sollicitudin
        </p>
      </div>
    </div>
  </section>

  <!-- ===== Cartes ===== -->
  <section class="cards" aria-label="Mises en avant">
    <div class="cards__grid">
      <article class="card" onclick="location.href='/FAQ.html'" style="--card-bg: url('/assets/img/travailEnGrpHaut.png')">
        <h3 class="card__title">Une question ?</h3>
        <p class="card__text">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus
          et est sagittis, commodo neque in, commodo felis. Vivamus vestibulum
          sapien vel orci venenatis egestas
        </p>
      </article>

      <article class="card" onclick="window.open('https://sos-parcoursup.fr/')" style="--card-bg: url('/assets/img/travailEnGrp.png')">
        <h3 class="card__title">SOS-Parcoursup</h3>
        <p class="card__text">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus
          et est sagittis, commodo neque in, commodo felis. Vivamus vestibulum
          sapien vel orci venenatis egestas
        </p>
      </article>

      <article class="card" onclick="window.open('https://sos-parcoursup.fr/')" style="--card-bg: url('/assets/img/manifFage.png')">
        <h3 class="card__title">SOS-MonMaster</h3>
        <p class="card__text">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus
          et est sagittis, commodo neque in, commodo felis. Vivamus vestibulum
          sapien vel orci venenatis egestas
        </p>
      </article>
    </div>
  </section>

  <!-- ===== Partenaires ===== -->
  <section class="partners" aria-label="Nos partenaires">
    <div class="slider">
      <div class="slide-track">
        <div class="slide">
          <img src="/assets/img/partner/erasmus.png" height="200" width="300" alt="Logo du partenaire — Erasmus" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/france.png" height="200" width="300" alt="Logo du partenaire — France" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/franceinfo.png" height="200" width="300" alt="Logo du partenaire — France Info" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/libe.png" height="200" width="300" alt="Logo du partenaire — Libération" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/repu.png" height="200" width="300" alt="Logo du partenaire — Repu" />
        </div>

        <div class="slide">
          <img src="/assets/img/partner/erasmus.png" height="200" width="300" alt="Logo du partenaire — Erasmus" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/france.png" height="200" width="300" alt="Logo du partenaire — France" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/franceinfo.png" height="200" width="300" alt="Logo du partenaire — France Info" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/libe.png" height="200" width="300" alt="Logo du partenaire — Libération" />
        </div>
        <div class="slide">
          <img src="/assets/img/partner/repu.png" height="200" width="300" alt="Logo du partenaire — Repu" />
        </div>
      </div>
    </div>
  </section>

  <!-- ===== Liens utiles ===== -->
    <section class="useful-link">
        <div onclick="window.open('/forum.html')" id="select-box" class="link-cards" style="background-image: url(/assets/img/manifFage.png);" tabindex="0">
            <h1>TITRE ARTICLE 1</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/travailEnGrp.png);" tabindex="0">
            <h1>TITRE ARTICLE 2</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/partenaires.jpeg);" tabindex="0">
            <h1>TITRE ARTICLE 3</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/Newsletter.png);" tabindex="0">
            <h1>TITRE ARTICLE 4</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/travailEnGrpHaut.png);" tabindex="0">
            <h1>TITRE ARTICLE 5</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/etudiant.png);" tabindex="0">
            <h1>TITRE ARTICLE 6</h1>
        </div>
        <div onclick="window.open('/forum.html')" class="link-cards" style="background-image: url(/assets/img/precarite_etudiante.png);" tabindex="0">
            <h1>TITRE ARTICLE 7</h1>
        </div>
    </section>

  <footer>
    <div id="footer-sitemap">
      <ul class="clearfix">
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">La FAGE</span></h5>
          <ul>
            <li><a href="/index.html">Qui sommes-nous ?</a></li>
            <li><a href="#gouvernance">La gouvernance</a></li>
            <li><a href="#equipe-nationale">L'équipe nationale</a></li>
            <li><a href="#membres">Nos&nbsp;membres</a></li>
            <li><a href="#AAAF">L'AAAF - Asso des ancien·ne·s et ami·e·s</a></li>
          </ul>
        </li>
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">Nos idées</span></h5>
          <ul>
            <li><a href="#CNESER">Élections CNESER</a></li>
            <li><a href="#EnsSupe">Enseignement supérieur</a></li>
            <li><a href="#Presidentielle2022">Présidentielle 2022 : 50 propositions</a></li>
            <li><a href="#Social">Social</a></li>
            <li><a href="#Jeunesse">Jeunesse</a></li>
            <li><a href="#Ecologie">Transition Écologique</a></li>
          </ul>
        </li>
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">Innovation sociale</span></h5>
          <ul>
            <li><a href="#PreventionPair">Prévention par les pairs</a></li>
            <li><a href="#event-responsables/">Evènements Responsables</a></li>
            <li><a href="#precarite">S'engager dans la lutte contre les précarités</a>
            </li>
          </ul>
        </li>
      </ul>
      <ul class="clearfix">
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">Évènements</span></h5>
          <ul>
            <li><a href="#congres-national-FAGE">Congrès national</a></li>
            <li><a href="#assoliades">Université d'été "Les Assoliades"</a></li>
            <li><a href="#evenements">Séminaire national des élu·e·s étudiant·e·s</a></li>
          </ul>
        </li>
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">Actualités</span></h5>
          <ul>
            <li><a href="#federations">Actualités de la FAGE et de ses Fédérations</a></li>
            <li><a href="#Blog">Le Blog de la présidence</a></li>
            <li><a href="#Espace">Espace Multimédia</a></li>
          </ul>
        </li>
        <li class="level-1">
          <h5 class="FootTitle"><span class="like-link">Espace Presse</span></h5>
          <ul>
            <li><a href="#contact">Contact</a></li>
            <li><a href="#presse">CDP et DP</a></li>
            <li><a href="#revue-de-presse">Revue de presse</a></li>
          </ul>
        </li>
      </ul>
    </div>
    <div id="footer-coords">
      <div class="coords">
        <h5><img src="https://static.fage.oonops.eu/64ecd1ec/img/lg_fage-footer.png" alt="FAGE, les assos étudiantes">
        </h5>
        <p><b>La FAGE</b></p>
        <address>
          <p>79 rue Périer<br>92120 Montrouge</p>
        </address>
        <p>Tél : 01.40.33.70.70</p>
      </div>
      <div class="member">
        <p>
          Membre de :<br>
        </p>
        <div class="member-logos">
      <a href="http://www.esu-online.org/" rel="external" target="_blank"><img
        src="https://fage.org//ressources/images/162/5247-63x-European_Students_black.png" width="63" height="60"
        alt="Logo European Students (ESU)" class="default"></a>
      <a href="http://www.esu-online.org/" rel="external" target="_blank"><img
        src="https://www.fage.org/ressources/images/162/5249-63x-Logo_MEDNET-black.png" width="63" height="60"
        alt="Logo MEDNET" class="default"></a>
      <a href="http://www.esu-online.org/" rel="external" target="_blank"><img
        src="https://www.fage.org/ressources/images/173/5537-63x-cnajep-fond-transparent-noir2.png" width="63"
        height="60" alt="Logo CNAJEP" class="default"></a>
        </div>
      </div>
      <ul class="memberT">
        <li>
          <a href="#plan-du-site>Plan du site"></a>
        </li>
        <li>
          <a href="#archives">Toutes les&nbsp;newsletters de la FAGE</a>
        </li>
        <li>
          <a href="#credits">Crédits</a>
        </li>
        <li>
          <a href="#mentions-legales">Mentions légales</a>
        </li>
        <li>
          <a href="#cookies">Cookies et données personnelles</a>
        </li>
        <li>© Fage</li>
      </ul>
    </div>
  </footer>


  <script src="/assets/js/app.js"></script>
  <script src="/assets/js/menuDeroulant.js"></script>
</body>

</html>