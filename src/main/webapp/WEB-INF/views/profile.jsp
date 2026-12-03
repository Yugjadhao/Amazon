
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | Amazon</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <!-- Navbar -->
    <header class="navbar">

        <div class="logo">amazon<span>.in</span></div>

        <nav class="nav-links">
            <a href="/">Home</a>
            <a href="/products">Products</a>
            <a href="/profile">Profile</a>
            <a href="/cart">Cart</a>
            <a href="/logout">Logout</a>
        </nav>

    </header>

    <!-- Profile Section -->
    <section class="profile-section">

        <div class="profile-card">

            <div class="profile-icon">👤</div>

            <h1>My Profile</h1>
			
			
            <p class="profile-subtitle">Your Account Information</p>

            <div class="profile-details">


                <div class="profile-row">
                    <label>Full Name</label>
                    <p>${customer.name}</p>
                </div>

                <div class="profile-row">
                    <label>Email Address</label>
                    <p>${customer.email}</p>
                </div>

                <div class="profile-row">
                    <label>Password</label>
                    <p>********</p>
                </div>

            </div>

			<p><a href="/edit-profile">Edit Profile</a></p>
			
            <p><a href="/" class="back-btn">Back to Home</a></p>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        <h2>amazon.in</h2>
        <p>© 2026 Amazon Clone | All Rights Reserved</p>
    </footer>

</body>
</html>
