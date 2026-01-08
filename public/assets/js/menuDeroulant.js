const scoobyDooMenu = document.getElementById("scoobyDooMenu");
scoobyDooMenu.addEventListener("mouseover", function() {
    derouler(this.value);
})
scoobyDooMenu.addEventListener("mouseleave", function() {
    enrouler(this.value);
})

const btnLogin = document.getElementById("btn-login");
btnLogin.addEventListener("click", function() {
    location.href = "/login";
})


const laFage = document.getElementById("laFageA");
const evenements = document.getElementById("evenementsA");
const formations = document.getElementById("formationsA");
const actualites = document.getElementById("actualitesA");

laFage.addEventListener("mouseover", function() {
    derouler(this.id.slice(0, -1));
})
laFage.addEventListener("mouseleave", function() {
    enrouler(this.id.slice(0, -1));
})

evenements.addEventListener("mouseover", function() {
    derouler(this.id.slice(0, -1));
})
evenements.addEventListener("mouseleave", function() {
    enrouler(this.id.slice(0, -1));
})
formations.addEventListener("mouseover", function() {
    derouler(this.id.slice(0, -1));
})
formations.addEventListener("mouseleave", function() {
    enrouler(this.id.slice(0, -1));
})
actualites.addEventListener("mouseover", function() {
    derouler(this.id.slice(0, -1));
})
actualites.addEventListener("mouseleave", function() {
    enrouler(this.id.slice(0, -1));
})

function derouler(idMenu){
    document.getElementsByClassName("scoobyDooMenu")[0].style.display = "flex";
    document.getElementsByClassName("scoobyDooMenu")[0].value = idMenu;
    document.getElementById(idMenu).style.display = "flex";
}

function enrouler(idMenu){
    document.getElementsByClassName("scoobyDooMenu")[0].style.display = "none";
    document.getElementById(idMenu).style.display = "none";
}