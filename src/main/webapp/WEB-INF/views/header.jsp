<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
:root{
    --primary:#1f7a63;
}

/* NAVBAR BASE */
.navbar{
    backdrop-filter:blur(12px);
    background:rgba(255,255,255,0.9)!important;
    transition:0.3s;
}

.navbar.scrolled{
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

/* DESKTOP MENU */
.navbar-nav .nav-link{
    font-weight:500;
    color:#0f172a !important;
    margin:0 8px;
    position:relative;
}

/* Hover underline animation */
.navbar-nav .nav-link::after{
    content:'';
    position:absolute;
    left:0;
    bottom:0;
    width:0%;
    height:2px;
    background:var(--primary);
    transition:0.3s;
}

.navbar-nav .nav-link:hover{
    color:var(--primary)!important;
}

.navbar-nav .nav-link:hover::after{
    width:100%;
}

/* CLEAN BUTTON RESET */
.profile-btn,
.logout-btn{
    all:unset;
}

/* HAMBURGER */
.navbar-toggler{
    border:none;
}
.navbar-toggler:focus{
    box-shadow:none;
}

/* MOBILE MENU */
@media (max-width: 991px){

    .navbar-collapse{
        background:#ffffff;
        margin-top:12px;
        border-radius:16px;
        box-shadow:0 20px 50px rgba(0,0,0,0.1);
        overflow:hidden;
        padding:0;
    }

    .navbar-nav{
        width:100%;
        text-align:center;
    }

    .menu-link{
        display:block;
        padding:16px;
        font-size:16px;
        color:#0f172a !important;
        border-bottom:1px solid #f1f5f9;
        transition:0.25s;
    }

    .menu-link:hover{
        background:#f8fafc;
        color:var(--primary)!important;
    }

    .navbar-nav .nav-item:last-child .menu-link{
        border-bottom:none;
    }
}
</style>

<nav class="navbar navbar-expand-lg fixed-top">
<div class="container">

<!-- LOGO -->
<a class="navbar-brand fw-bold text-success"
   href="<c:url value='/home' />">
   ZingVita
</a>

<!-- TOGGLER -->
<button class="navbar-toggler" type="button"
        data-bs-toggle="collapse"
        data-bs-target="#navbarNav"
        aria-controls="navbarNav"
        aria-expanded="false"
        aria-label="Toggle navigation">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="navbarNav">

<ul class="navbar-nav ms-auto align-items-center">

<!-- NAV LINKS -->
<li class="nav-item">
<a class="nav-link menu-link" href="<c:url value='/home' />">Home</a>
</li>

<li class="nav-item">
<a class="nav-link menu-link" href="<c:url value='/product' />">Products</a>
</li>

<li class="nav-item">
<a class="nav-link menu-link" href="<c:url value='/reviews' />">Reviews</a>
</li>

<li class="nav-item">
<a class="nav-link menu-link" href="<c:url value='/contact' />">Contact</a>
</li>

<li class="nav-item">
<a class="nav-link menu-link fw-bold" href="<c:url value='/cart' />">🛒 Cart</a>
</li>

<!-- SESSION BASED -->
<c:choose>

<c:when test="${not empty sessionScope.username}">

<li class="nav-item">
<a class="nav-link menu-link" href="<c:url value='/profile' />">👤 Profile</a>
</li>

<li class="nav-item">
<form action="<c:url value='/logout' />" method="post" style="display:inline;">
    
    <!-- ✅ CSRF TOKEN (matches your controller) -->
    <input type="hidden" name="csrfToken" value="${csrfToken}" />

    <button type="submit" class="nav-link menu-link text-danger logout-btn">
        Logout
    </button>
</form>
</li>

</c:when>

<c:otherwise>

<li class="nav-item">
<a class="nav-link menu-link text-success fw-bold" href="<c:url value='/SignIn' />">
Sign In
</a>
</li>

</c:otherwise>

</c:choose>

</ul>
</div>
</div>
</nav>

<script>
document.addEventListener("DOMContentLoaded", function(){

    // Navbar shadow on scroll
    window.addEventListener("scroll", function(){
        const navbar = document.querySelector(".navbar");
        if(navbar){
            navbar.classList.toggle("scrolled", window.scrollY > 10);
        }
    });

    // AUTO CLOSE MOBILE MENU
    const navLinks = document.querySelectorAll(".navbar-collapse .nav-link");
    const navbarCollapse = document.querySelector(".navbar-collapse");

    navLinks.forEach(function(link){
        link.addEventListener("click", function(){
            if(navbarCollapse && navbarCollapse.classList.contains("show")){
                new bootstrap.Collapse(navbarCollapse).hide();
            }
        });
    });

});
</script>