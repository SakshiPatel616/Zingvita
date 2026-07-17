<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // ✅ Security Headers
    response.setHeader("X-Frame-Options", "DENY");
    response.setHeader("X-Content-Type-Options", "nosniff");
    response.setHeader("X-XSS-Protection", "1; mode=block");

    // Landing page can be cached safely (optional)
    response.setHeader("Cache-Control", "public, max-age=3600");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Natural Wellness</title>

<!-- ✅ Content Security Policy -->
<meta http-equiv="Content-Security-Policy"
      content="default-src 'self';
               style-src 'self' https://fonts.googleapis.com https://cdn.jsdelivr.net 'unsafe-inline';
               font-src https://fonts.gstatic.com;
               script-src 'self' https://cdn.jsdelivr.net;
               img-src 'self' data:;">

<!-- Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
:root {
    --primary: #1f7a63;
    --accent: #52c41a;
    --dark: #0f172a;
    --light: #f8fafc;
}

body {
    font-family: 'Inter', sans-serif;
    background: var(--light);
    color: var(--dark);
}

/* NAVBAR */
.navbar {
    background: #ffffff;
    padding: 15px 0;
    border-bottom: 1px solid #eee;
}

.navbar-brand {
    font-weight: 700;
    color: var(--primary) !important;
    font-size: 1.4rem;
}

/* BUTTON */
.btn-primary-custom {
    background: var(--primary);
    color: #fff;
    border-radius: 30px;
    padding: 8px 20px;
    border: none;
}
.btn-primary-custom:hover {
    background: #145c4c;
}

/* HERO */
.hero {
    padding: 100px 0 60px;
}
.hero h1 {
    font-size: 3rem;
    font-weight: 700;
}
.hero span {
    color: var(--primary);
}
.hero img {
    width: 100%;
    border-radius: 20px;
}

/* BADGES */
.badges {
    background: #fff;
    padding: 20px 0;
    border-top: 1px solid #eee;
    border-bottom: 1px solid #eee;
}
.badges i {
    font-size: 1.8rem;
    color: var(--primary);
}

/* FEATURES */
.features {
    padding: 80px 0;
}
.feature-box {
    background: #fff;
    padding: 30px;
    border-radius: 16px;
    border: 1px solid #eee;
    transition: 0.3s;
}
.feature-box:hover {
    transform: translateY(-6px);
}

/* CTA */
.cta {
    background: linear-gradient(135deg, #1f7a63, #52c41a);
    color: #fff;
    padding: 70px 0;
    text-align: center;
    border-radius: 20px;
}

/* FOOTER */
footer {
    padding: 50px 0;
    background: #0f172a;
    color: #bbb;
}
footer a {
    color: #bbb;
    text-decoration: none;
}
footer a:hover {
    color: #fff;
}

/* MOBILE */
@media(max-width:768px){
    .hero h1 {
        font-size: 2.2rem;
    }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="#">ZingVita</a>

        <div class="ms-auto">
            <a href="<c:url value='/home' />" class="btn btn-primary-custom">
                Shop Now
            </a>
        </div>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <div class="container">
        <div class="row align-items-center">

            <div class="col-lg-6">
                <h1>Feel the Power of <span>Natural Moringa</span></h1>
                <p>
                    Boost your energy, immunity and lifestyle with premium quality moringa powder sourced directly from nature.
                </p>

                <a href="<c:url value='/home' />" class="btn btn-primary-custom btn-lg">
                    Explore Products
                </a>
            </div>

            <div class="col-lg-6">
                <img src="<c:url value='/assets/Moringa.png' />"
                     alt="Natural Moringa Product Image">
            </div>

        </div>
    </div>
</section>

<!-- BADGES -->
<section class="badges">
    <div class="container">
        <div class="row text-center">

            <div class="col-md-3">
                <i class="bi bi-shield-check"></i>
                <p>100% Organic</p>
            </div>

            <div class="col-md-3">
                <i class="bi bi-truck"></i>
                <p>Fast Delivery</p>
            </div>

            <div class="col-md-3">
                <i class="bi bi-patch-check"></i>
                <p>Quality Assured</p>
            </div>

            <div class="col-md-3">
                <i class="bi bi-heart"></i>
                <p>Trusted by Users</p>
            </div>

        </div>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <div class="container text-center">

        <h2 class="mb-5">Why Choose ZingVita?</h2>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="feature-box">
                    <i class="bi bi-tree"></i>
                    <h5>Pure & Natural</h5>
                    <p>No chemicals, only pure moringa.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-box">
                    <i class="bi bi-lightning"></i>
                    <h5>Energy Boost</h5>
                    <p>Keeps you active all day.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-box">
                    <i class="bi bi-heart-pulse"></i>
                    <h5>Better Health</h5>
                    <p>Supports immunity & wellness.</p>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- CTA -->
<section class="container mb-5">
    <div class="cta">
        <h2>Start Your Healthy Journey 🌿</h2>
        <a href="<c:url value='/home' />" class="btn btn-light btn-lg">
            Shop Now
        </a>
    </div>
</section>

<!-- FOOTER -->
<footer>
    <div class="container">
        <div class="row">

            <div class="col-md-6">
                <h5>ZingVita</h5>
                <p>Natural supplements for healthy living.</p>
            </div>

            <div class="col-md-6 text-md-end">
                <a href="#" onclick="return false;">Instagram</a> |
                <a href="#" onclick="return false;">Twitter</a> |
                <a href="#" onclick="return false;">Facebook</a>
            </div>

        </div>
    </div>
</footer>

</body>
</html>