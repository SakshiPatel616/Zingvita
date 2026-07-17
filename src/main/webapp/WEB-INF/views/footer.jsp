<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
footer{
    background: linear-gradient(135deg,#0f172a,#020617);
    color:#cbd5f5;
}

/* HEADINGS */
footer h5, footer h6{
    color:#22c55e;
}

/* LINKS */
footer a{
    color:#cbd5f5;
    text-decoration:none;
    transition:0.3s;
}

footer a:hover{
    color:#22c55e;
    padding-left:4px;
}

/* SOCIAL ICONS */
.social-icons a{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    width:38px;
    height:38px;
    border-radius:50%;
    background:#1e293b;
    margin-right:8px;
    transition:0.3s;
}

.social-icons a:hover{
    background:#22c55e;
    color:#fff;
    transform:translateY(-3px);
}

/* LIST ICON */
.footer-list i{
    color:#22c55e;
}

/* DIVIDER */
.footer-divider{
    border-color:rgba(255,255,255,0.1);
}
</style>

<footer class="pt-5 pb-4">
<div class="container">

<div class="row">

<!-- BRAND -->
<div class="col-md-4 mb-4">
<h5 class="fw-bold">ZingVita</h5>
<p>
Pure Moringa Powder and wellness products. Sustainably sourced,
organic, and packed with nutrition for your healthy lifestyle.
</p>
<p class="small">
© 2026 ZingVita. All Rights Reserved.
</p>
</div>

<!-- LINKS -->
<div class="col-md-2 mb-4">
<h6 class="fw-bold">Quick Links</h6>
<ul class="list-unstyled">

<li><a href="<c:url value='/home' />">Home</a></li>
<li><a href="<c:url value='/product' />">Products</a></li>
<li><a href="<c:url value='/reviews' />">Reviews</a></li>
<li><a href="<c:url value='/contact' />">Contact</a></li>

</ul>
</div>

<!-- SUPPORT -->
<div class="col-md-3 mb-4">
<h6 class="fw-bold">Support</h6>
<ul class="list-unstyled">
<li>Email: 
    <a href="mailto:info.zingvita@gmail.com" rel="noopener noreferrer">
        info.zingvita@gmail.com
    </a>
</li>
<li>Phone: 
    <a href="tel:+917775061022">
        +91 77750 61022
    </a>
</li>
</ul>
</div>

<!-- FEATURES -->
<div class="col-md-3 mb-4">
<h6 class="fw-bold">Why ZingVita?</h6>
<ul class="list-unstyled footer-list">
<li><i class="bi bi-check-circle-fill me-2"></i>100% Organic</li>
<li><i class="bi bi-check-circle-fill me-2"></i>Made in India 🇮🇳</li>
<li><i class="bi bi-check-circle-fill me-2"></i>Sustainable</li>
<li><i class="bi bi-check-circle-fill me-2"></i>Eco Packaging</li>
<li><i class="bi bi-check-circle-fill me-2"></i>Trusted Brand</li>
</ul>

<div class="social-icons mt-3">

<a href="#" target="_blank" rel="noopener noreferrer" aria-label="Instagram">
    <i class="bi bi-instagram"></i>
</a>

<a href="#" target="_blank" rel="noopener noreferrer" aria-label="Twitter">
    <i class="bi bi-twitter"></i>
</a>

<a href="#" target="_blank" rel="noopener noreferrer" aria-label="Facebook">
    <i class="bi bi-facebook"></i>
</a>

<a href="mailto:info.zingvita@gmail.com" aria-label="Email">
    <i class="bi bi-envelope"></i>
</a>

</div>

</div>

</div>

<hr class="footer-divider">

<div class="text-center small">
Designed with ❤️ for a healthier life
</div>

</div>
</footer>

<!-- OPTIONAL BASIC CSP (can be moved to server config for better security) -->
<meta http-equiv="Content-Security-Policy" content="default-src 'self'; img-src 'self' data:; style-src 'self' 'unsafe-inline'; script-src 'self' 'unsafe-inline';">