<?php
  require_once __DIR__."/../components/head.php";
  require_once __DIR__."/../components/menu.php";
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
  <?php
    require_once __DIR__."/../components/footer.php";
  ?>
</body>

</html>