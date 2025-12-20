const bouton = document.getElementById('don-btn');
    const fin = document.getElementById('fin');

    function verifierVisibiliteFin() {
      const rect = fin.getBoundingClientRect();
      const visible = rect.top < window.innerHeight && rect.bottom >= 0;

      if (visible) {
        bouton.classList.add('hidden');
      } else {
        bouton.classList.remove('hidden');
      }
    }

    window.addEventListener('scroll', verifierVisibiliteFin);
    verifierVisibiliteFin(); // au chargement initial