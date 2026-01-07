import "./dashboard.js";
import "./menuDeroulant.js";
import "./pageCreator.js";

// Ouverture/fermeture du menu en mobile
const navToggle = document.querySelector('.nav-toggle');
const nav = document.getElementById('main-nav');

if (navToggle && nav) {
  navToggle.addEventListener('click', () => {
    const open = nav.getAttribute('data-open') === 'true';
    nav.setAttribute('data-open', String(!open));
    navToggle.setAttribute('aria-expanded', String(!open));
  });
}

// Soumission de la recherche (demo)
const searchForm = document.querySelector('.search');
if (searchForm) {
  searchForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const q = searchForm.querySelector('input[type="search"]')?.value?.trim() || '';
    if (!q) return;
    // branchez ici votre logique (redirection, appel API, etc.)
    window.location.href = `/recherche?q=${encodeURIComponent(q)}`;
  });
}
