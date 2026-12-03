
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | Amazon Clone</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <div class="login-container">

        <div class="login-logo">
            amazon<span>.in</span>
        </div>

        <div class="login-box">

            <h2>Create Account</h2>

            <form action="/save-customer" method="post">

                <label>Full Name</label>
                <input type="text" name="name"
                    placeholder="Enter your full name" required>

                <label>Email Address</label>
				<input type="email" name="email"
				placeholder="Enter your email" required>

                <label>Password</label>
				<input type="password" name="password"
				placeholder="Create password"
				required minlength="6">

                <button type="submit">Create Account</button>

            </form>

            <p class="register-text">
                Already have an account?
                <a href="/login">Login</a>
            </p>

            <p class="home-link">
                <a href="/">Back to Home</a>
            </p>

        </div>

    </div>

</body>
</html>