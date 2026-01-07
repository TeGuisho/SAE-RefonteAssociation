<?php
// Démarre la session si nécessaire et récupère le flash success (une seule fois)
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
$__flash_success = null;
if (!empty($_SESSION['success'])) {
    $__flash_success = $_SESSION['success'];
    unset($_SESSION['success']);
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FAGE | Fédération des Associations Générales Etudiantes</title>

    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet"
      integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
      crossorigin="anonymous"
    />
    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
      integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
      crossorigin="anonymous"
    ></script>
    <link href="/assets/css/style.css" rel="stylesheet" />


    <meta
      property="og:title"
      content="FAGE | Fédération des Associations Générales Etudiantes"
    />
    <meta property="og:description" content="" />
    <meta property="og:image" content="ttps://fage.org/logo.png" />
    <meta property="og:url" content="https://fage.org/" />

    <link rel="icon" type="image/x-icon" href="/assets/img/fage.png" />

    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;800;900&family=Poppins:wght@400;500&family=Plus+Jakarta+Sans:wght@400;600&display=swap"
      rel="stylesheet"
    />

    
  <script src="/assets/js/app.js" type="module"></script>
  <script src="/assets/js/menuDeroulant.js" type="module"></script>

  <script>
    // Expose flash message to JS in a safe way (already escaped on server side when used)
    window.__flashSuccess = <?php echo json_encode($__flash_success, JSON_UNESCAPED_UNICODE); ?>;
    // When the DOM is ready, if there is a flash message, create a Bootstrap toast centered at top
    document.addEventListener('DOMContentLoaded', function(){
        var msg = window.__flashSuccess;
        if (!msg) return;

        // create toast markup
        var toastEl = document.createElement('div');
        toastEl.className = 'toast toast-flash align-items-center text-white bg-success border-0';
        toastEl.setAttribute('role','alert');
        toastEl.setAttribute('aria-live','assertive');
        toastEl.setAttribute('aria-atomic','true');
        toastEl.innerHTML = '\n            <div class="d-flex">\n              <div class="toast-body">' + String(msg) + '</div>\n              <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Fermer"></button>\n            </div>';

        // position and append to body
        document.body.appendChild(toastEl);

        // initialize and show using Bootstrap Toast
        try {
            var bsToast = new bootstrap.Toast(toastEl, { delay: 3000 });
            bsToast.show();
            // remove from DOM after hidden to keep it clean
            toastEl.addEventListener('hidden.bs.toast', function(){
                if (toastEl && toastEl.parentNode) toastEl.parentNode.removeChild(toastEl);
            });
        } catch (e) {
            // Fallback: show and remove after 3s
            setTimeout(function(){ if (toastEl && toastEl.parentNode) toastEl.parentNode.removeChild(toastEl); }, 3000);
        }
    });
  </script>
</head>
