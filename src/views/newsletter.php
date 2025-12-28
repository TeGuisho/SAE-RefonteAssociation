<?php
  require_once __DIR__."/../components/head.php";
  require_once __DIR__."/../components/menu.php";
?>

 <section class="newsletter-section">
        
        <div class="newsletter-container">

            <div class="newsletter-picture">
              <img src="/assets/img/Newsletter.png" alt="Image illustrant la newsletter">
            </div>

            <div class="newsletter-forms">

              <div class="news-info">

                <h1>Inscrivez-vous à notre Newsletter</h1>
                <p>      
                  Ensemble, rendons la vie des jeunes plus belle ! 
                  Découvre nos projets, nos réussites et nos prochaines actions dans notre newsletter mensuelle.
                </p>
                
               
              </div>

              <form class="forms-container" action="#newsletter" method="post">
                
                <div class="name-surname">
                  <input class="form-input user-info" type="text" name="Nom" placeholder="Nom">
                  <input class="form-input user-info" type="text" name="prenom" placeholder="Prénom">
                </div>
                  
                <div class="email-submit">
                  <input class="form-input email-info" type="email" name="email" placeholder="Email" required>
                  
                  <button class="submit-news" type="submit">
                    <img src="/assets/img/icons/envelope.svg" alt="envelope">
                  </button>
                </div>
              

              </form>
              
            </div>
        </div>
    </section>

<?php
  require_once __DIR__."/../components/footer.php";

