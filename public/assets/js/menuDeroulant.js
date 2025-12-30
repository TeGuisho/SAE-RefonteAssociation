function derouler(idMenu){
    console.log("Hello");
    document.getElementsByClassName("scoobyDooMenu")[0].style.display = "flex";
    document.getElementsByClassName("scoobyDooMenu")[0].value = idMenu;
    document.getElementById(idMenu).style.display = "flex";
}

function enrouler(idMenu){
    document.getElementsByClassName("scoobyDooMenu")[0].style.display = "none";
    document.getElementById(idMenu).style.display = "none";
}