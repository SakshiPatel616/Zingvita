<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - ZingVita</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
:root{
    --primary:#0d6efd;
    --dark:#0f172a;
    --bg:#f4f6f9;
}
body{
    margin:0;
    font-family:'Inter',sans-serif;
    background:var(--bg);
}
.sidebar{
    width:240px;
    height:100vh;
    position:fixed;
    background:#0f172a;
    color:#fff;
    padding:20px;
}
.sidebar h4{
    font-weight:600;
    margin-bottom:30px;
}
.sidebar a{
    display:block;
    color:#cbd5e1;
    text-decoration:none;
    padding:10px;
    border-radius:8px;
    margin-bottom:10px;
    transition:0.3s;
}
.sidebar a:hover{
    background:#1e293b;
    color:#fff;
}
.main{
    margin-left:240px;
    padding:30px;
}
.topbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:30px;
}
.greeting{
    font-size:1.6rem;
    font-weight:600;
}
.order-card{
    background:#fff;
    border-radius:16px;
    padding:20px;
    margin-bottom:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
    transition:0.3s;
}
.order-card:hover{
    transform:translateY(-4px);
}
.table th{
    background:#f1f5f9;
}
.total{
    text-align:right;
    font-weight:600;
    color:var(--primary);
}
.empty{
    text-align:center;
    margin-top:50px;
    color:#6c757d;
}
@media(max-width:768px){
    .sidebar{ display:none; }
    .main{ margin-left:0; }
}
</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4>ZingVita Admin</h4>

    <a href="#"><i class="bi bi-box"></i> Orders</a>
    <a href="#"><i class="bi bi-graph-up"></i> Analytics</a>
    <a href="#"><i class="bi bi-people"></i> Customers</a>


<form action="<c:url value='/admin-logout' />" method="post" class="mt-4">
    <input type="hidden" name="csrfToken" value="${csrfToken}" />
    <button class="btn btn-danger w-100">Logout</button>
</form>
</div>

<!-- MAIN -->
<div class="main">

    <div class="topbar">
        <div class="greeting">👋 Welcome Admin</div>
    </div>


    <c:choose>

  
        <c:when test="${not empty orders}">
            <c:forEach var="order" items="${orders}">

                <div class="order-card">

                    <div class="d-flex justify-content-between mb-2">
                        <strong>Order ID: <c:out value="${order.id}"/></strong>
                        <span class="text-muted">
                            Payment: <c:out value="${order.razorpayPaymentId}"/>
                        </span>
                    </div>

                    <p class="mb-2">
                        <strong><c:out value="${order.name}"/></strong> |
                        <c:out value="${order.contact}"/> |
                        <c:out value="${order.email}"/>
                    </p>

                    <p class="text-muted mb-3">
                        <c:out value="${order.address}"/>,
                        <c:out value="${order.city}"/> -
                        <c:out value="${order.pincode}"/>
                    </p>

        
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:set var="total" value="0"/>

                            <c:forEach var="item" items="${order.cartMap.values()}">
                                <tr>
                                    <td><c:out value="${item.name}"/></td>
                                    <td>₹<c:out value="${item.price}"/></td>
                                    <td><c:out value="${item.qty}"/></td>
                                    <td>₹<c:out value="${item.price * item.qty}"/></td>
                                </tr>

                                <c:set var="total" value="${total + (item.price * item.qty)}"/>
                            </c:forEach>
                        </tbody>
                    </table>

                    <div class="total">
                        Total: ₹<c:out value="${total}"/>
                    </div>

                </div>

            </c:forEach>
        </c:when>

        <c:otherwise>
            <div class="empty">
                <h4>No orders yet 🛒</h4>
            </div>
        </c:otherwise>

    </c:choose>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>