<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    response.setHeader("X-Frame-Options", "DENY"); // Prevent clickjacking
    response.setHeader("X-Content-Type-Options", "nosniff");
    response.setHeader("X-XSS-Protection", "1; mode=block");

    // Prevent caching (VERY IMPORTANT for success/payment pages)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Order Success - ZingVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- CSP (Basic Protection) -->
<meta http-equiv="Content-Security-Policy"
      content="default-src 'self'; 
               style-src 'self' https://fonts.googleapis.com https://cdn.jsdelivr.net 'unsafe-inline'; 
               font-src https://fonts.gstatic.com; 
               script-src 'self' 'unsafe-inline';
               img-src 'self' data:;">

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* SAME CSS (unchanged) */
body{
    font-family:'Inter',sans-serif;
    background:#ffffff;
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:20px;
}

.success-card{
    background:#fff;
    border-radius:20px;
    padding:45px 35px;
    width:100%;
    max-width:420px;
    text-align:center;
    box-shadow:
        0 10px 30px rgba(0,0,0,0.06),
        0 2px 8px rgba(0,0,0,0.04);
}

.icon-wrapper{
    width:80px;
    height:80px;
    margin:auto;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    background:linear-gradient(135deg,#22c55e,#4ade80);
}

.success-icon{
    font-size:40px;
    color:#fff;
}

h2{
    margin-top:20px;
    font-weight:600;
    color:#111827;
}

.subtext{
    margin-top:10px;
    color:#6b7280;
    font-size:14px;
}

.divider{
    height:1px;
    background:#f1f5f9;
    margin:25px 0;
}

.btn-home{
    display:inline-block;
    width:100%;
    padding:12px;
    border-radius:10px;
    background:#111827;
    color:#fff;
    text-decoration:none;
}
</style>
</head>

<body>

<div class="success-card">

    <div class="icon-wrapper">
        <i class="bi bi-check-lg success-icon"></i>
    </div>

    <h2>Order Confirmed</h2>

    <p class="subtext">
        Your order has been placed successfully.<br>
        We’re preparing it for delivery.
    </p>

    <div class="divider"></div>

    <p class="subtext">Redirecting to home...</p>

    <a href="<c:url value='/home' />" class="btn-home">
        Go to Home
    </a>

</div>

<script>
setTimeout(function() {
    window.location.replace("<c:url value='/home' />");
}, 3500);
</script>

</body>
</html>