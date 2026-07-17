<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>Checkout - ZingVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
:root { --primary:#198754; --bg:#f4f8f6; }
body { font-family:'Inter',sans-serif; background:var(--bg); }
main { padding-top:100px; padding-bottom:60px; }

.checkout-box {
    max-width:750px;
    margin:auto;
    background:#fff;
    padding:35px;
    border-radius:20px;
    box-shadow:0 20px 50px rgba(0,0,0,0.1);
}

.btn-pay {
    background:var(--primary);
    color:#fff;
    padding:14px 30px;
    border-radius:50px;
    font-weight:600;
    border:none;
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<main>
<div class="container">
<div class="checkout-box">

<h2 class="text-center mb-4">Secure Checkout</h2>

<form id="checkoutForm" method="post" action="<c:url value='/place-order' />">

<!-- ✅ CSRF TOKEN (MANDATORY) -->
<input type="hidden" name="csrfToken" value="${csrfToken}">

<!-- NAME + PHONE -->
<div class="row g-3 mb-3">

<div class="col-md-6">
<input type="text" id="name" name="name" class="form-control" placeholder="Full Name">
<small class="text-danger" id="nameError"></small>
</div>

<div class="col-md-6">
<input type="tel" id="contact" name="contact" class="form-control"
       placeholder="Mobile Number"
       maxlength="10"
       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)">
<small class="text-danger" id="contactError"></small>
</div>

</div>

<!-- ALT + EMAIL -->
<div class="row g-3 mb-3">

<div class="col-md-6">
<input type="tel" id="altContact" name="altContact" class="form-control"
       placeholder="Alternate Number"
       maxlength="10"
       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)">
</div>

<div class="col-md-6">
<input type="email" id="email" name="email" class="form-control" placeholder="Email">
</div>

</div>

<!-- ADDRESS -->
<textarea id="address" name="address" class="form-control mb-3" rows="3" placeholder="Full Address"></textarea>

<input type="text" name="landmark" class="form-control mb-3" placeholder="Landmark">

<input type="text" id="city" name="city" class="form-control mb-3" placeholder="City">

<input type="text" id="pincode" name="pincode" class="form-control mb-4"
       placeholder="Pincode"
       maxlength="6"
       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,6)">

<!-- PAYMENT ID -->
<input type="hidden" name="razorpay_payment_id" id="razorpay_payment_id">

<div class="text-center">
<button type="button" id="payBtn" class="btn btn-pay btn-lg">
Pay & Place Order
</button>
</div>

</form>

</div>
</div>
</main>

<jsp:include page="/WEB-INF/views/footer.jsp" />

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<script>
const razorpayUrl = "<c:url value='/razorpay-order' />";
const csrfToken = "${csrfToken}"; // ✅ IMPORTANT

const payBtn = document.getElementById('payBtn');

payBtn.onclick = function(){

    payBtn.innerText="Processing...";
    payBtn.disabled=true;

    // ✅ SEND CSRF TOKEN IN FETCH
    fetch(razorpayUrl,{
        method:'POST',
        headers:{
            "Content-Type":"application/x-www-form-urlencoded"
        },
        body:"csrfToken=" + csrfToken
    })
    .then(res=>res.json())
    .then(data=>{

        if(data.error){
            alert(data.error);
            resetBtn();
            return;
        }

        var options={
            key:"rzp_test_SCAjXbL2NY6NCP",
            amount:data.amount,
            currency:data.currency,
            order_id:data.orderId,

            name:"ZingVita",
            description:"Order Payment",

            handler:function(response){
                document.getElementById("razorpay_payment_id").value =
                    response.razorpay_payment_id;

                // ✅ CSRF already inside form
                document.getElementById("checkoutForm").submit();
            },

            modal:{
                ondismiss:function(){
                    alert("Payment cancelled");
                    resetBtn();
                }
            }
        };

        new Razorpay(options).open();
    })
    .catch(()=>{
        alert("Server error");
        resetBtn();
    });
};

function resetBtn(){
    payBtn.disabled=false;
    payBtn.innerText="Pay & Place Order";
}
</script>

</body>
</html>