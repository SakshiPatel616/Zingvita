<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Your Cart - ZingVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
body{
    font-family:'Segoe UI',sans-serif;
    background:#f8fafc;
    display:flex;
    flex-direction:column;
    min-height:100vh;
}
main{
    flex:1;
    padding-top:90px;
    padding-bottom:70px;
}
footer{
    margin-top:auto;
}
.section-heading{
    text-align:center;
    color:#1f7a63;
    font-weight:700;
    margin-bottom:30px;
}
.cart-card{
    border-radius:18px;
    background:#fff;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    padding:20px;
}
.qty-btn{
    width:35px;
    height:35px;
    border-radius:50%;
}
.btn-buy{
    background:#1f7a63;
    color:#fff;
    border-radius:50px;
    padding:12px 30px;
    font-weight:600;
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp"/>

<main>
<div class="container">
<h2 class="section-heading">Your Cart</h2>

<c:choose>

<c:when test="${empty cart}">
<p class="text-center">
Your cart is empty.
<a href="<c:url value='/home' />">Shop Now</a>
</p>
</c:when>

<c:otherwise>

<div class="table-responsive cart-card">
<table class="table text-center align-middle">

<thead class="table-light">
<tr>
<th>Product</th>
<th>Price</th>
<th>Qty</th>
<th>Subtotal</th>
<th>Action</th>
</tr>
</thead>

<tbody>
<c:forEach var="entry" items="${cart}">
<tr>

<td>${entry.key}</td>
<td>₹${entry.value.price}</td>

<td>

<!-- DECREASE -->
<form action="<c:url value='/update-cart'/>" method="post" style="display:inline;">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="decrease">
    <button class="btn btn-outline-secondary qty-btn">-</button>
</form>

<span class="mx-2">${entry.value.qty}</span>

<!-- INCREASE -->
<form action="<c:url value='/update-cart'/>" method="post" style="display:inline;">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="increase">
    <button class="btn btn-outline-secondary qty-btn">+</button>
</form>

</td>

<td>₹${entry.value.qty * entry.value.price}</td>

<td>

<!-- REMOVE -->
<form action="<c:url value='/update-cart'/>" method="post">
    <input type="hidden" name="csrfToken" value="${csrfToken}">
    <input type="hidden" name="name" value="${entry.key}">
    <input type="hidden" name="action" value="remove">
    <button class="btn btn-danger btn-sm">Remove</button>
</form>

</td>

</tr>
</c:forEach>
</tbody>

<tfoot>
<tr>
<th colspan="3" class="text-end">Total:</th>
<th colspan="2">₹${total}</th>
</tr>
</tfoot>

</table>
</div>

<div class="text-end mt-3">
<button onclick="checkLogin()" class="btn btn-buy btn-lg">
<i class="bi bi-cart-check"></i> Proceed to Checkout
</button>
</div>

</c:otherwise>
</c:choose>

</div>
</main>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
function checkLogin(){
    var isLoggedIn = "${sessionScope.username != null}";

    if(isLoggedIn === "true"){
        window.location.href = "<c:url value='/checkout' />";
    }else{
        alert("Please login first!");
        window.location.href = "<c:url value='/SignIn' />";
    }
}
</script>

</body>
</html>