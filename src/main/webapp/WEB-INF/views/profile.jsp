<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile - ZingVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
body{
    font-family:'Inter',sans-serif;
    background:#f8fafc;
    padding-top:90px;
}
.container{ max-width:1100px; }

.profile-header{
    background:#fff;
    border-radius:20px;
    padding:30px;
    box-shadow:0 10px 30px rgba(0,0,0,0.06);
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
}
.profile-left h2{ font-weight:600; color:#111; }
.profile-left p{ color:#6b7280; margin-top:5px; }

.btn-contact{
    background:#111;
    color:#fff;
    border-radius:10px;
    padding:10px 18px;
    text-decoration:none;
}
.btn-contact:hover{ background:#000; }

.order-card{
    background:#fff;
    border-radius:18px;
    box-shadow:0 10px 25px rgba(0,0,0,0.05);
    border:1px solid #f1f5f9;
}
.order-header{
    padding:15px;
    border-bottom:1px solid #f1f5f9;
    display:flex;
    justify-content:space-between;
}
.order-body{ padding:15px; font-size:14px; }

.empty-state{
    text-align:center;
    padding:60px;
}

.btn-back{
    background:#111;
    color:#fff;
    padding:12px 25px;
    border-radius:10px;
    text-decoration:none;
}

.username span{
    display:block;
    word-break: break-all;
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="container">

<!-- HEADER -->
<div class="profile-header mb-4">

<div class="profile-left">
<h2 class="username">
Hello,<br>
<span><c:out value="${sessionScope.username}" /></span>
</h2>
<p>Manage your orders, track deliveries, or get help anytime...</p>
</div>

<a href="<c:url value='/contact' />" class="btn-contact">
<i class="bi bi-chat-dots"></i> Need Help?
</a>

</div>

<c:choose>

<c:when test="${not empty orders}">
<div class="row g-4">

<c:forEach var="order" items="${orders}">
<div class="col-12 col-md-6">

<div class="order-card">

<div class="order-header">
<span>Order #<c:out value="${order.id}"/></span>
<span class="text-success">Completed</span>
</div>

<div class="order-body">

<p>
<strong>📞 Contact:</strong>
<c:out value="${order.contact}"/>
</p>

<p>
<strong>📍 Address:</strong>
<c:out value="${order.address}"/>

<c:if test="${not empty order.landmark}">
, <c:out value="${order.landmark}"/>
</c:if>

, <c:out value="${order.city}"/> -
<c:out value="${order.pincode}"/>
</p>

<p>
<strong>💳 Payment ID:</strong>
<c:out value="${order.razorpayPaymentId}"/>
</p>

<p class="mt-2"><strong>🛍 Items:</strong></p>

<ul>
<c:forEach var="item" items="${order.cartMap.values()}">
<li>
<c:out value="${item.name}"/> × 
<c:out value="${item.qty}"/> - ₹
<c:out value="${item.price}"/>
</li>
</c:forEach>
</ul>

</div>

</div>

</div>
</c:forEach>

</div>
</c:when>

<c:otherwise>
<div class="empty-state">
<i class="bi bi-cart-x" style="font-size:40px;"></i>
<h5>No Orders Yet</h5>
<p>You haven’t placed any orders yet.</p>

<a href="<c:url value='/contact' />" class="btn-contact mt-3 d-inline-block">
Need Help?
</a>

</div>
</c:otherwise>

</c:choose>

<div class="text-center mt-4">
<a href="<c:url value='/home' />" class="btn-back">
<i class="bi bi-house-door"></i> Back to Home
</a>
</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>