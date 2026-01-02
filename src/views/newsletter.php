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

              <form class="forms-container" action="/newsletter/subscribe" method="post">
                
                <div class="name-surname">
                  <input class="form-input user-info" type="text" name="lastname" placeholder="Nom" value="<?php if (!empty($lastname)): echo $lastname; endif; ?>">
                  <input class="form-input user-info" type="text" name="firstname" placeholder="Prénom" value="<?php if (!empty($firstname)): echo $firstname; endif; ?>">
                </div>

                  
                <div class="email-submit">

                  <input class="form-input email-info" type="email" name="email" placeholder="Email" required>

                  <button class="form-input form-submit submit-news" type="submit">
                    <img src="/assets/img/icons/envelope.svg" alt="envelope">
                  </button>
                </div>
                  <?php if (!empty($errors["email_error"])): ?>
                      <p class="error"><?= $errors["email_error"] ?></p>
                  <?php elseif (!empty($success)): ?>
                      <p class="success"><?= $success?></p>
                  <?php endif; ?>

              </form>
              
            </div>
        </div>
    </section>
