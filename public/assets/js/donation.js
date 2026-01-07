document.addEventListener('DOMContentLoaded', function(){
  // Sécurité: ne rien faire si on n'est pas sur la page de donation
  const form = document.querySelector('.donation-form');
  if (!form) return;

  const chk = document.getElementById('is_organisation');
  const rowActeur = document.getElementById('row-nom-acteur');
  const rowOrga = document.getElementById('row-nom-organisme');
  const inputActeur = document.getElementById('nom_acteur');
  const inputOrga = document.getElementById('nom_organisme');
  const btn = form.querySelector('button[type="submit"]');
  const email = document.getElementById('email');
  const montant = document.getElementById('montant');
  const errorDiv = document.getElementById('donation-errors');
  const dateInput = document.getElementById('dateDonation');

  function showErrors(messages){
      const first = messages && messages.length ? messages[0] : '';
      errorDiv.textContent = first;
      errorDiv.style.display = 'block';
  }
  function clearErrors(){
      errorDiv.innerHTML = '';
      errorDiv.style.display = 'none';
  }

  function isValidEmail(v){
      return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v);
  }

  function markValid(el){ if(el) el.classList.remove('input-error'); }
  function markInvalid(el){ if(el) el.classList.add('input-error'); }

  function update(){
      const checked = !!chk.checked;
      if (checked){
          if(rowActeur) rowActeur.style.display = 'none';
          if(rowOrga) rowOrga.style.display = 'block';
          if(inputActeur) inputActeur.removeAttribute('required');
          if(inputOrga) inputOrga.setAttribute('required','required');
          if(inputActeur) inputActeur.value = '';
      } else {
          if(rowActeur) rowActeur.style.display = 'block';
          if(rowOrga) rowOrga.style.display = 'none';
          if(inputOrga) inputOrga.removeAttribute('required');
          if(inputActeur) inputActeur.setAttribute('required','required');
          if(inputOrga) inputOrga.value = '';
      }
      clearErrors();
      [inputActeur, inputOrga, email, montant].forEach(markValid);
  }

  function initDateFromBrowser(){
      try{
          const now = new Date();
          const y = now.getFullYear();
          const m = String(now.getMonth() + 1).padStart(2,'0');
          const d = String(now.getDate()).padStart(2,'0');
          if(dateInput) dateInput.value = `${y}-${m}-${d}`;
      } catch(e){
          if(dateInput) dateInput.value = '';
      }
  }

  // initialise
  update();
  initDateFromBrowser();
  if (chk) chk.addEventListener('change', update);

  form.addEventListener('submit', function(e){
      e.preventDefault();
      clearErrors();
      const messages = [];

      const nomAct = inputActeur && inputActeur.value ? inputActeur.value.trim() : '';
      const nomOr = inputOrga && inputOrga.value ? inputOrga.value.trim() : '';
      const isOrga = !!(chk && chk.checked);

      [inputActeur, inputOrga, email, montant].forEach(markValid);

      if (!nomAct && !nomOr){
          messages.push("Veuillez renseigner le nom du particulier ou le nom de l'organisme.");
          if(inputActeur) markInvalid(inputActeur);
          if(inputOrga) markInvalid(inputOrga);
      } else {
          if (isOrga && !nomOr){ messages.push("Veuillez renseigner le nom de l'organisme."); if(inputOrga) markInvalid(inputOrga); }
          if (!isOrga && !nomAct){ messages.push("Veuillez renseigner le nom du particulier."); if(inputActeur) markInvalid(inputActeur); }
      }

      const emailVal = email && email.value ? email.value.trim() : '';
      if (!emailVal){ messages.push('Veuillez renseigner une adresse email.'); if(email) markInvalid(email); }
      else if (!isValidEmail(emailVal)){ messages.push('Adresse email invalide.'); if(email) markInvalid(email); }
      else { if(email) markValid(email); }

      const montantValRaw = montant ? montant.value : '';
      const montantVal = montantValRaw === '' ? NaN : parseFloat(montantValRaw);
      if (isNaN(montantVal) || montantVal < 1){ messages.push('Le montant doit être un nombre supérieur ou égal à 1.'); if(montant) markInvalid(montant); }
      else { if(montant) markValid(montant); }

      if (!dateInput || !dateInput.value){ messages.push('Impossible de récupérer la date locale du navigateur.'); }

      if (messages.length){
          showErrors(messages);
          if (document.querySelector('.input-error')){
              document.querySelector('.input-error').focus();
          }
          return false;
      }

      // ok: prevent double submission visually and submit
      if (btn){ btn.disabled = true; btn.textContent = 'Envoi...'; }
      form.submit();
  });

});

