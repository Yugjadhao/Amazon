
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Home | Amazon</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <!-- Navbar -->
    <header class="navbar">

        <div class="logo">
            amazon<span>.in</span>
        </div>

        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/products">Products</a>
            <a href="${pageContext.request.contextPath}/profile">Profile</a>
            <a href="${pageContext.request.contextPath}/cart">Cart</a>
            <a href="${pageContext.request.contextPath}/login">Login</a>
            <a href="${pageContext.request.contextPath}/register">Register</a>
        </nav>

    </header>

    <!-- Hero Section -->
    <section class="hero">

        <div class="hero-content">

            <h1>
                Welcome to <span>Amazon</span>
            </h1>

            <h2>
                Hello, ${sessionScope.customerName}!
            </h2>

            <p>
                Discover amazing products at the best prices.
                Everything you need, delivered to your doorstep.
            </p>

            <a href="${pageContext.request.contextPath}/products"
               class="shop-btn">
                Shop Now
            </a>

        </div>

    </section>

    <!-- Features Section -->
    <section class="features">

        <h2>Why Shop With Us?</h2>

        <div class="feature-container">

            <div class="feature-card">
                <h3>🚚 Fast Delivery</h3>
                <p>Get your favourite products delivered quickly.</p>
            </div>

            <div class="feature-card">
                <h3>💰 Best Prices</h3>
                <p>Enjoy amazing deals and affordable prices.</p>
            </div>

            <div class="feature-card">
                <h3>🛒 Easy Shopping</h3>
                <p>Shop your favourite products anytime, anywhere.</p>
            </div>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        <h2>amazon.in</h2>
        <p>© 2026 Amazon Clone | All Rights Reserved</p>
    </footer>

</body>
</html>
