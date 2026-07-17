<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login - ZingVita</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">

<style>
:root{
    --primary:#0d6efd;
    --dark:#0f172a;
}
body{
    margin:0;
    height:100vh;
    font-family:'Inter',sans-serif;
    display:flex;
    justify-content:center;
    align-items:center;
    background: url('<c:url value="/assets/Admin.jpg"/>') center/cover no-repeat;
    position:relative;
}
body::before{
    content:"";
    position:absolute;
    inset:0;
    background:rgba(0,0,0,0.55);
    backdrop-filter: blur(6px);
}
.login-wrapper{
    position:relative;
    z-index:1;
    width:420px;
    max-width:90%;
    background:rgba(255,255,255,0.95);
    border-radius:20px;
    padding:45px 30px;
    box-shadow:0 25px 60px rgba(0,0,0,0.3);
}
.logo{
    width:100px;
    display:block;
    margin:0 auto 20px;
}
h2{
    text-align:center;
    font-weight:600;
    color:var(--dark);
}
.subtitle{
    text-align:center;
    color:#666;
    margin-bottom:25px;
}
.input-group{
    margin-bottom:18px;
}
.input-group-text{
    background:#f1f5f9;
    border:none;
}
.form-control{
    border:none;
    background:#f1f5f9;
    padding:12px;
}
.btn-login{
    width:100%;
    border-radius:50px;
    padding:12px;
    font-weight:600;
    background:var(--primary);
    border:none;
}
.error-msg{
    text-align:center;
    color:#dc3545;
    margin-bottom:15px;
}
</style>
</head>

<body>

<div class="login-wrapper">

    <img src="<c:url value='/assets/ZingVita.jpg'/>" class="logo">

    <h2>Admin Panel</h2>
    <p class="subtitle">Secure access only</p>

<c:if test="${param.error == 'csrf'}">
    <div class="error-msg">
        Session expired. Please refresh and try again.
    </div>
</c:if>

<c:if test="${not empty msg}">
    <div class="error-msg">
        <c:out value="${msg}" />
    </div>
</c:if>


<form action="<c:url value='/checkAdmin' />" method="post">

  
    <input type="hidden" name="csrfToken" value="${csrfToken}"/>

    <div class="input-group">
        <span class="input-group-text"><i class="fas fa-user-shield"></i></span>
        <input type="text" name="username"
               class="form-control"
               placeholder="Admin Username"
               maxlength="50"
               required>
    </div>

    <div class="input-group">
        <span class="input-group-text"><i class="fas fa-lock"></i></span>
        <input type="password" name="password"
               class="form-control"
               placeholder="Password"
               minlength="8"
               maxlength="100"
               required>
    </div>

    <button type="submit" class="btn btn-login" id="loginBtn">
        Login to Dashboard
    </button>

</form>

</div>

<script>
const form = document.querySelector("form");
const btn = document.getElementById("loginBtn");

form.addEventListener("submit", () => {
    btn.innerText = "Logging in...";
    btn.disabled = true;
});
</script>

</body>
</html>