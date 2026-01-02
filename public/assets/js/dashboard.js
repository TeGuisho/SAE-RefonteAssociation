const expand = document.querySelector(".expand-button");

expand.addEventListener("click",() => {

    const navbar = expand.closest(".side-nav-bar");

    if(navbar.classList.contains("active-sidebar")) {
        navbar.classList.remove("active-sidebar");
        navbar.classList.add("inactive-sidebar");
    } else {
        navbar.classList.remove("inactive-sidebar");
        navbar.classList.add("active-sidebar");
    }
})