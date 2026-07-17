<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingVita | Sign In</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
:root {
    --primary:#1f7a63;
    --accent:#52c41a;
    --light:#f8fafc;
}
body{
    margin:0;
    font-family:'Inter',sans-serif;
    background:var(--light);
}
.topbar{
    position:absolute;
    top:0;
    width:100%;
    padding:15px 30px;
}
.topbar .brand{
    font-weight:700;
    font-size:1.3rem;
    color:#fff;
    text-decoration:none;
}
.auth-container{
    min-height:100vh;
    display:flex;
}
.auth-left{
    flex:1;
    background:linear-gradient(135deg,#1f7a63,#52c41a);
    color:#fff;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    padding:40px;
    text-align:center;
}
.auth-left h1{
    font-weight:700;
    font-size:2.5rem;
}
.auth-right{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}
.signin-card{
    width:100%;
    max-width:420px;
    background:#fff;
    padding:35px;
    border-radius:20px;
    box-shadow:0 25px 60px rgba(0,0,0,0.1);
}
.form-control{
    border-radius:50px;
    padding:12px 18px;
}
.password-wrapper{
    position:relative;
}
.toggle-password{
    position:absolute;
    right:15px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
}
.btn-main{
    background:linear-gradient(135deg,#1f7a63,#28a97a);
    color:#fff;
    border:none;
    border-radius:50px;
    padding:12px;
    width:100%;
}
.btn-google{
    border:1px solid #ddd;
    border-radius:50px;
    padding:10px;
    margin-top:10px;
}
@media(max-width:768px){
    .auth-container{
        flex-direction:column;
    }
}
</style>
</head>

<body>

<div class="topbar">
    <a href="<c:url value='/' />" class="brand">ZingVita</a>
</div>

<div class="auth-container">

    <!-- LEFT -->
    <div class="auth-left">
        <h1>Welcome Back 👋</h1>
        <p>Login to continue your healthy journey with ZingVita</p>
    </div>

    <!-- RIGHT -->
    <div class="auth-right">

        <div class="signin-card text-center">

            <img src="<c:url value='/assets/ZingVita.jpg'/>" width="70">

            <h2 class="mt-2">Sign In</h2>
            <p class="text-muted mb-4">Access your account</p>

            <!-- SUCCESS -->
            <c:if test="${param.success == 'created'}">
                <div class="alert alert-success">
                    Account created successfully 🎉
                </div>
            </c:if>

            <!-- ERROR -->
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger">
                    <c:choose>
                        <c:when test="${param.error == 'invalid'}">Incorrect email or password</c:when>
                        <c:when test="${param.error == 'email'}">Enter valid Gmail</c:when>
                        <c:when test="${param.error == 'password'}">Password must be 8+ chars</c:when>
                        <c:when test="${param.error == 'admin'}">Use admin login</c:when>
                        <c:when test="${param.error == 'csrf'}">Invalid request detected</c:when>
                    </c:choose>
                </div>
            </c:if>

            <!-- FORM -->
            <form action="<c:url value='/checkUser' />" method="post">

                <!-- CSRF TOKEN -->
                <input type="hidden" name="csrfToken" value="${csrfToken}"/>

                <div class="mb-3">
                    <input type="email" name="username"
                           value="<c:out value='${param.username}'/>"
                           class="form-control"
                           placeholder="Enter Gmail"
                           required>
                </div>

                <div class="mb-3 password-wrapper">
                    <input type="password" id="password" name="password"
                           class="form-control"
                           placeholder="Password"
                           required>
                    <i class="bi bi-eye toggle-password"
                       onclick="togglePassword('password', this)"></i>
                </div>

                <button type="submit" class="btn btn-main">
                    Sign In
                </button>

            </form>

            <!-- ✅ GOOGLE LOGIN ADDED -->
            <div class="my-3 text-muted">or</div>

            <a href="<c:url value='/googleLogin' />" class="btn btn-google w-100">
                <i class="bi bi-google"></i> Continue with Google
            </a>

            <p class="mt-3">
                Don’t have an account?
                <a href="<c:url value='/SignUp' />">Sign Up</a>
            </p>

        </div>

    </div>

</div>

<script>
function togglePassword(id, icon) {
    const input = document.getElementById(id);
    if (input.type === "password") {
        input.type = "text";
        icon.classList.replace("bi-eye","bi-eye-slash");
    } else {
        input.type = "password";
        icon.classList.replace("bi-eye-slash","bi-eye");
    }
}
</script>

</body>
</html>