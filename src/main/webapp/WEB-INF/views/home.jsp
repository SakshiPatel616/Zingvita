<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
response.setHeader("Strict-Transport-Security", "max-age=31536000; includeSubDomains");
response.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
response.setHeader("Permissions-Policy", "geolocation=(), camera=()");
response.setHeader("X-Content-Type-Options", "nosniff");
response.setHeader("X-XSS-Protection", "1; mode=block");
response.setHeader("X-Frame-Options", "DENY");
response.setHeader("Content-Security-Policy",
"default-src 'self' https:; " +
"script-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; " +
"style-src 'self' https://cdn.jsdelivr.net https://fonts.googleapis.com 'unsafe-inline'; " +
"font-src https://fonts.gstatic.com https://cdn.jsdelivr.net; " +
"img-src 'self' data: https:;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Premium Moringa</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper/swiper-bundle.min.css"/>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
      integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
      crossorigin="anonymous">
<style>

/* ================= ROOT ================= */
:root {
    --primary:#1f7a63;
    --gradient:linear-gradient(135deg,#1f7a63,#38c9a7);
}

body {
    font-family:'Inter',sans-serif;
    background:#f7fdfb;
}

/* Fix navbar overlap */
section{
    scroll-margin-top:90px;
}

/* ================= HERO ================= */
.hero {
    padding:120px 0;
    background: radial-gradient(circle at top left,#e6fff6,#ffffff);
}
.hero h1 {
    font-size:3.5rem;
    font-weight:800;
    background:var(--gradient);
    -webkit-background-clip:text;
    color:transparent;
}
.hero img {
    animation: float 4s ease-in-out infinite;
}
@keyframes float {
    0%,100%{transform:translateY(0);}
    50%{transform:translateY(-12px);}
}

/* ================= BUTTON ================= */
.btn-main {
    background:var(--gradient);
    color:#fff;
    border:none;
    border-radius:25px;
    padding:10px;
    font-size:14px;
    font-weight:600;
    transition:0.2s;
}
.btn-main:hover {
    transform:scale(1.03);
    opacity:0.95;
}

/* ================= PRODUCT ================= */
.product-section {
    padding:70px 0;
    background:linear-gradient(to right,#f8fff5,#ffffff);
}

/* TITLE */
.section-title {
    font-size:1.8rem;
    font-weight:700;
    margin-bottom:40px;
}
.section-title::after {
    content:"";
    width:50px;
    height:3px;
    background:var(--primary);
    display:block;
    margin:10px auto 0;
}

/* CARD */
.product-card-main {
    background:#fff;
    border-radius:18px;
    padding:22px;
    transition:0.3s;
}
.product-card-main:hover {
    transform:translateY(-4px);
    box-shadow:0 20px 40px rgba(0,0,0,0.08);
}

/* IMAGE */
.image-wrapper {
    position:relative;
}
.product-img {
    max-height:240px;
    object-fit:contain;
    transition:0.3s;
}
.product-card-main:hover .product-img {
    transform:scale(1.05);
}

/* BADGE */
.badge-top {
    position:absolute;
    top:8px;
    left:8px;
    background:var(--primary);
    color:#fff;
    font-size:11px;
    padding:5px 10px;
    border-radius:20px;
}

/* DETAILS */
.product-title {
    font-size:1.3rem;
    font-weight:600;
    margin-bottom:5px;
}
.product-subtitle {
    font-size:13px;
    color:#666;
    margin-bottom:8px;
}
.product-price {
    font-size:1.5rem;
    font-weight:700;
    color:var(--primary);
    margin-bottom:10px;
}

/* TRUST */
.trust-row {
    display:flex;
    flex-wrap:wrap;
    gap:6px;
    margin-bottom:10px;
}
.trust-row span {
    font-size:11px;
    background:#f2f2f2;
    padding:4px 8px;
    border-radius:15px;
}

/* BENEFITS */
.benefits-grid {
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:8px;
    margin-bottom:10px;
}
.benefit {
    display:flex;
    align-items:center;
    gap:6px;
    font-size:13px;
    background:#f9f9f9;
    padding:8px;
    border-radius:8px;
}
.benefit i {
    color:var(--primary);
}

/* EXTRA */
.extra-info p {
    font-size:12px;
    margin:2px 0;
    color:#555;
}

/* ================= CONTACT ================= */
.contact-info, .contact-form {
    transition:0.3s;
}
.contact-info:hover, .contact-form:hover {
    transform:translateY(-5px);
    box-shadow:0 20px 40px rgba(0,0,0,0.1);
}

/* INPUT */
.form-control {
    border-radius:10px;
    padding:12px;
    border:1px solid #ddd;
}
.form-control:focus {
    box-shadow:none;
    border-color:var(--primary);
}

/* ================= MOBILE ================= */
@media (max-width:768px){

    .product-card-main {
        padding:16px;
    }

    .product-img {
        max-height:180px;
        margin-bottom:10px;
    }

    .section-title {
        font-size:1.4rem;
    }

    /* remove clutter */
    .extra-info {
        display:none;
    }

    /* show only top 2 benefits */
    .benefits-grid .benefit:nth-child(3),
    .benefits-grid .benefit:nth-child(4) {
        display:none;
    }

    .benefits-grid {
        grid-template-columns:1fr;
    }

    .product-title {
        font-size:1.1rem;
    }

    .product-price {
        font-size:1.3rem;
    }
}

/* ================= NAVBAR MOBILE ================= */
@media (max-width:991px){

    .navbar-collapse{
        background:#fff;
        margin-top:10px;
        padding:20px;
        border-radius:16px;
        box-shadow:0 15px 40px rgba(0,0,0,0.12);
        text-align:center;
    }

    .navbar-nav .nav-link{
        padding:12px 0;
        font-size:16px;
    }

    .profile-btn,
    .logout-btn{
        margin-top:10px;
    }
}
/* EXTRA INFO CONTAINER */
.extra-info {
    margin-top: 10px;
    background: #f9fdfb;
    padding: 10px 12px;
    border-radius: 10px;
}

/* EACH ROW */
.info-row {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 13px;
    color: #444;
    padding: 6px 0;
}

/* ICON */
.info-row i {
    color: var(--primary);
    font-size: 15px;
    min-width: 18px;
}

/* TEXT */
.info-row span {
    line-height: 1.4;
}

/* DIVIDER LINE (SUBTLE) */
.info-row:not(:last-child) {
    border-bottom: 1px dashed #e6e6e6;
}

/* MOBILE OPTIMIZATION */
@media (max-width: 768px) {

    .extra-info {
        padding: 8px 10px;
    }

    .info-row {
        font-size: 12px;
        gap: 8px;
    }

    .info-row i {
        font-size: 14px;
    }
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<!-- HERO -->
<section id="home" class="hero">
<div class="container">
<div class="row align-items-center">

<div class="col-lg-6">
<h1>Natural Energy Redefined</h1>
<p>Experience premium Moringa for immunity, strength, and daily wellness.</p>

<a href="<c:url value='/product' />" class="btn btn-main mt-3">
    Shop Now
</a>
</div>

<div class="col-lg-6 text-center">
<img src="<c:url value='/assets/Moringa.png' />"
     class="img-fluid"
     alt="ZingVita Premium Moringa Powder"
     loading="lazy">
</div>

</div>
</div>
</section>

<!-- PRODUCT -->
<section id="product" class="product-section">
<div class="container">

<h2 class="section-title text-center">Premium Wellness Product</h2>

<div class="product-card-main shadow-lg">

<div class="row align-items-center flex-column flex-lg-row">

<!-- IMAGE -->
<div class="col-lg-5 text-center product-image-col">
<div class="image-wrapper">
<span class="badge-top">Best Seller</span>

<img src="<c:url value='/assets/FrontSide.png' />"
     class="img-fluid product-img"
     alt="ZingVita Moringa Powder Package"
     loading="lazy">
</div>
</div>

<!-- DETAILS -->
<div class="col-lg-7 product-details">

<h4 class="product-title">ZingVita Moringa Powder</h4>

<p class="product-subtitle">
100% Organic • Lab Tested • Chemical Free
</p>

<h3 class="product-price">₹499</h3>

<!-- TRUST -->
<div class="trust-row">
<span>✔ No Return</span>
<span>✔ Secure Payment</span>
<span>✔ Fast Delivery</span>
</div>

<!-- BENEFITS -->
<div class="benefits-grid">

<div class="benefit">
<i class="bi bi-shield-check"></i>
<span>Immunity Boost</span>
</div>

<div class="benefit">
<i class="bi bi-lightning-charge"></i>
<span>Natural Energy</span>
</div>

<div class="benefit">
<i class="bi bi-heart-pulse"></i>
<span>Heart Health</span>
</div>

<div class="benefit">
<i class="bi bi-stars"></i>
<span>Skin & Hair</span>
</div>

</div>

<div class="extra-info mt-2">

<div class="info-row">
<i class="bi bi-cup-hot"></i>
<span><strong>Usage:</strong> 1 spoon daily</span>
</div>

<div class="info-row">
<i class="bi bi-shield-check"></i>
<span><strong>Safety Policy:</strong> Non-returnable due to hygiene standards</span>
</div>

</div>

<!-- CTA -->

<form action="<c:url value='/add-to-cart' />" method="post">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <button class="btn btn-main w-100">
        <i class="bi bi-cart"></i> Add to Cart
    </button>
</form>

</div>

</div>
</div>

</div>
</section>

<!-- REVIEWS -->
<section id="reviews" class="py-5 bg-light">
<div class="container text-center">
<h2 class="mb-5 fw-bold">Loved by Customers</h2>

<div class="swiper mySwiper">
<div class="swiper-wrapper">

<!-- Review 1 -->
<div class="swiper-slide">
<div class="review-card shadow p-4 rounded bg-white">
<h6 class="mb-0 fw-bold">Rahul Sharma</h6>
<small class="text-muted">Pune • Verified Buyer</small>
<p class="text-warning mt-2 mb-1">★★★★★</p>
<p>"I feel more energetic throughout the day. ZingVita really works!"</p>
</div>
</div>

<!-- Review 2 -->
<div class="swiper-slide">
<div class="review-card shadow p-4 rounded bg-white">
<h6 class="mb-0 fw-bold">Priya Mehta</h6>
<small class="text-muted">Mumbai • Verified Buyer</small>
<p class="text-warning mt-2 mb-1">★★★★★</p>
<p>"My immunity has improved a lot. Totally worth it."</p>
</div>
</div>

<!-- Review 3 -->
<div class="swiper-slide">
<div class="review-card shadow p-4 rounded bg-white">
<h6 class="mb-0 fw-bold">Amit Verma</h6>
<small class="text-muted">Delhi • Verified Buyer</small>
<p class="text-warning mt-2 mb-1">★★★★☆</p>
<p>"Good product. I use it daily after workout."</p>
</div>
</div>

<!-- Review 4 -->
<div class="swiper-slide">
<div class="review-card shadow p-4 rounded bg-white">
<h6 class="mb-0 fw-bold">Sneha Patil</h6>
<small class="text-muted">Nagpur • Verified Buyer</small>
<p class="text-warning mt-2 mb-1">★★★★★</p>
<p>"Skin glow improved and I feel healthier."</p>
</div>
</div>

<!-- Review 5 -->
<div class="swiper-slide">
<div class="review-card shadow p-4 rounded bg-white">
<h6 class="mb-0 fw-bold">Karan Joshi</h6>
<small class="text-muted">Bangalore • Verified Buyer</small>
<p class="text-warning mt-2 mb-1">★★★★☆</p>
<p>"Natural supplement, no side effects. Recommended."</p>
</div>
</div>

</div>

<div class="swiper-pagination mt-4"></div>

</div>
</div>
</section>
<!-- CONTACT -->
<section id="contact" class="py-5 bg-light">
<div class="container">

<h2 class="mb-5 fw-bold text-center">Get in Touch</h2>

<div class="row g-4 align-items-stretch">
<!-- LEFT: CONTACT INFO -->
<div class="col-lg-5">

<div class="contact-info p-4 shadow-sm rounded bg-white h-100">

<h5 class="fw-bold mb-3">We’re here to help</h5>
<p class="text-muted">Have questions about ZingVita? Reach out anytime.</p>

<!-- PHONE -->
<a href="tel:+917775061022" class="text-decoration-none text-dark">
<div class="d-flex align-items-center mb-3">
<i class="bi bi-telephone-fill text-success fs-4 me-3"></i>
<div>
<strong>Call Us</strong><br>
<small class="text-muted">+91 77750 61022</small>
</div>
</div>
</a>

<!-- EMAIL -->
<a href="mailto:info.zingvita@gmail.com" class="text-decoration-none text-dark">
<div class="d-flex align-items-center mb-3">
<i class="bi bi-envelope-fill text-primary fs-4 me-3"></i>
<div>
<strong>Email</strong><br>
<small class="text-muted">info.zingvita@gmail.com</small>
</div>
</div>
</a>
<a href="https://www.google.com/maps/place/Washim,+Maharashtra"
target="_blank" rel="noopener noreferrer"
   class="text-decoration-none text-dark">

<div class="d-flex align-items-center mb-3">
<i class="bi bi-geo-alt-fill text-danger fs-4 me-3"></i>
<div>
<strong>Location</strong><br>
<small class="text-muted">Washim, India</small>
</div>
</div>

</a>
<hr>

<p class="text-muted small mb-0">
✔ Quick response within 24 hours <br>
✔ 100% customer support guarantee
</p>

</div>

</div>

<!-- RIGHT: FORM -->
<div class="col-lg-7">

<div class="contact-form p-4 shadow-sm rounded bg-white h-100">

<form id="contactForm" action="<c:url value='/contact' />" method="post">
<input type="hidden" name="csrfToken" value="${csrfToken}" />

<div class="row">
<div class="col-md-6">
<input type="text" name="name" class="form-control mb-3"
       placeholder="Full Name" maxlength="50"
       pattern="[A-Za-z ]+" required>
</div>

<div class="col-md-6">
<input type="email" name="email" class="form-control mb-3"
       placeholder="Email Address" maxlength="100" required>
</div>
</div>

<textarea name="message" class="form-control mb-3"
          rows="5" placeholder="Your Message"
          maxlength="500" required></textarea>

<button class="btn btn-main w-100">
📩 Send Message
</button>

</form>

</div>

</div>

</div>

</div>
</section>
<jsp:include page="/WEB-INF/views/footer.jsp" />

<!-- Toast -->
<div class="position-fixed bottom-0 end-0 p-3">
<div id="msgToast" class="toast text-white">
<div class="toast-body" id="toastMsg"></div>
</div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/swiper/swiper-bundle.min.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function () {

	const form = document.getElementById("contactForm");
	if(form){
	    form.onsubmit = function(){

	        const btn = this.querySelector("button");

	        // prevent multiple clicks
	        btn.disabled = true;
	        btn.innerText = "Sending...";

	        // show toast
	        const toast = new bootstrap.Toast(document.getElementById("msgToast"));
	        document.getElementById("toastMsg").innerText = "Message Sent!";
	        document.getElementById("msgToast").className = "toast text-white bg-success";
	        toast.show();
	    };
	}
    // =========================
    // AUTO SCROLL (NEW SYSTEM)
    // =========================
const section = "<c:out value='${section}' />";

    if(section){
        const el = document.getElementById(section);

        if(el){
            setTimeout(() => {
                el.scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });
            }, 200);
        }
    }

    // =========================
    // NAVBAR AUTO CLOSE
    // =========================
    const navLinks = document.querySelectorAll(".navbar-collapse .nav-link");
    const navbarCollapse = document.querySelector(".navbar-collapse");

    navLinks.forEach(function(link){
        link.addEventListener("click", function(){
            if(navbarCollapse.classList.contains("show")){
                new bootstrap.Collapse(navbarCollapse).hide();
            }
        });
    });

    // =========================
    // SWIPER INIT
    // =========================
    var swiper = new Swiper(".mySwiper", {
        slidesPerView: 1,
        spaceBetween: 20,
        loop: true,
        grabCursor: true,

        autoplay: {
            delay: 2500,
            disableOnInteraction: false,
        },

        pagination: {
            el: ".swiper-pagination",
            clickable: true,
        },

        breakpoints: {
            768: { slidesPerView: 2 },
            1024: { slidesPerView: 3 }
        }
    });

});
</script>

</body>
</html>