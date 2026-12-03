
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Order Successful | Amazon</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

</head>

<body>

    <header class="navbar">

        <div class="logo">amazon<span>.in</span></div>

    </header>

    <section class="order-success">

        <h1>✓</h1>

        <h2>Order Placed Successfully!</h2>

        <p>
            Thank you for shopping with us.
        </p>

        <p>
            Your order confirmation email has been sent
            to your registered email address.
        </p>

        <a href="${pageContext.request.contextPath}/"
           class="continue-shopping">

            Home

        </a>

    </section>

    <footer>

        <h2>amazon.in</h2>

        <p>© 2026 Amazon Clone | All Rights Reserved</p>

    </footer>

</body>
</html>
