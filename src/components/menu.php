 <!-- ===== Header / Topbar ===== -->
  <header class="topbar">
    <div class="container topbar__inner">
      <div>
        <a class="brand" href="/" aria-label="Accueil La Fage">
          <img src="/assets/img/fage.png" alt="La Fage — logo" class="brand__logo" />
        </a>
      </div>
      <div class="topbar__form">
        <form class="search" role="search" aria-label="Recherche">
          <input type="search" class="search__input" placeholder="Rechercher" />
          <button class="search__btn" type="submit" aria-label="Lancer la recherche">
            <img src="/assets/img/recherche.png" alt="Icône de recherche" width="20" height="20" />
          </button>
        </form>

        <button class="nav-toggle" aria-expanded="false" aria-controls="main-nav">
          Menu
        </button>

        <div class="seg-partie"></div>

        <nav id="main-nav" class="nav">
          <div>
            <ul class="nav__list">
              <a onmouseover="derouler('laFage')" onmouseleave="enrouler('laFage')" class="nav__link">La Fage</a>
              <a onmouseover="derouler('evenements')" onmouseleave="enrouler('evenements')"
                class="nav__link">Evenements</a>
              <a onmouseover="derouler('formations')" onmouseleave="enrouler('formations')"
                class="nav__link">Formations</a>
              <a onmouseover="derouler('actualites')" onmouseleave="enrouler('actualites')" class="nav__link">Actualités
                et Presses</a>
              <a class="nav__link_click" href="don.html">Soutenez-nous</a>
              <a class="nav__link_click" href="newsletter.php">Newsletter</a>
            </ul>
          </div>
        </nav>
      </div>
    </div>
  </header>

  <div class="scoobyDooMenu" value="" onmouseover="derouler(this.value)" onmouseleave="enrouler(this.value)">
    <div class="sousMenu" id="laFage">
      <div>
        <h4>La FAGE</h4>
        <a href="/index.html">Qui sommes-nous ?</a>
        <a href="/don.html">Nous faire un don</a>
        <a href="/forum.html">Notre forum</a>
        <a href="/besoin-de-discuter.html">Besoin de discuter</a>
        <a href="/faq.html">La FAQ</a>
      </div>
      <div>
        <h4>Nos Idées</h4>
        <a href="#">Élections CNESER</a>
        <a href="#">Enseignement supérieur</a>
        <a href="#">Présidentielle 2022</a>
        <a href="#">Social</a>
        <a href="#">Jeunesse</a>
        <a href="#">Transition écologique</a>
      </div>
      <div>
        <h4>Innovation sociale</h4>
        <a href="#">Prévention par les pairs</a>
        <a href="#">Évènement responsable</a>
        <a href="#">Lutte contre les précarités</a>
        <a href="#">Action citoyenne</a>
        <a href="#">Vivre en bonne santé</a>
        <a href="#">Évoluer dans un environnement durable</a>
      </div>
    </div>
    <div class="sousMenu" id="evenements">
      <div>
        <h4>Évenements</h4>
        <a href="/index.html">Qui sommes-nous ?</a>
        <a href="#">La gouernance</a>
        <a href="#">L'équipe nationale</a>
        <a href="#">Nos membres</a>
        <a href="#">L'AAAF</a>
      </div>
      <div>
        <h4>Nos Idées</h4>
        <a href="#">Élections CNESER</a>
        <a href="#">Enseignement supérieur</a>
        <a href="#">Présidentielle 2022</a>
        <a href="#">Social</a>
        <a href="#">Jeunesse</a>
        <a href="#">Transition écologique</a>
      </div>
      <div>
        <h4>Innovation sociale</h4>
        <a href="#">Prévention par les pairs</a>
        <a href="#">Évènement responsable</a>
        <a href="#">Lutte contre les précarités</a>
        <a href="#">Action citoyenne</a>
        <a href="#">Vivre en bonne santé</a>
        <a href="#">Évoluer dans un environnement durable</a>
      </div>
    </div>
    <div class="sousMenu" id="formations">
      <div>
        <h4>Formations</h4>
        <a href="/index.html">Qui sommes-nous ?</a>
        <a href="#">La gouernance</a>
        <a href="#">L'équipe nationale</a>
        <a href="#">Nos membres</a>
        <a href="#">L'AAAF</a>
      </div>
      <div>
        <h4>Nos Idées</h4>
        <a href="#">Élections CNESER</a>
        <a href="#">Enseignement supérieur</a>
        <a href="#">Présidentielle 2022</a>
        <a href="#">Social</a>
        <a href="#">Jeunesse</a>
        <a href="#">Transition écologique</a>
      </div>
      <div>
        <h4>Innovation sociale</h4>
        <a href="#">Prévention par les pairs</a>
        <a href="#">Évènement responsable</a>
        <a href="#">Lutte contre les précarités</a>
        <a href="#">Action citoyenne</a>
        <a href="#">Vivre en bonne santé</a>
        <a href="#">Évoluer dans un environnement durable</a>
      </div>
    </div>
    <div class="sousMenu" id="actualites">
      <div>
        <h4>Actualités</h4>
        <a href="/articles.html">Les articles</a>
      </div>
      <div>
        <h4>Nos Idées</h4>
        <a href="#">Élections CNESER</a>
        <a href="#">Enseignement supérieur</a>
        <a href="#">Présidentielle 2022</a>
        <a href="#">Social</a>
        <a href="#">Jeunesse</a>
        <a href="#">Transition écologique</a>
      </div>
      <div>
        <h4>Innovation sociale</h4>
        <a href="#">Prévention par les pairs</a>
        <a href="#">Évènement responsable</a>
        <a href="#">Lutte contre les précarités</a>
        <a href="#">Action citoyenne</a>
        <a href="#">Vivre en bonne santé</a>
        <a href="#">Évoluer dans un environnement durable</a>
      </div>
    </div>
  </div>
