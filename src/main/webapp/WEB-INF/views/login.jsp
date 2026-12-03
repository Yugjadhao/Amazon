
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Amazon Clone</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>

<body>

		<p style="color:red;">${msg}</p>
	
    <div class="login-container">

        <div class="login-logo">
            amazon<span>.in</span>
        </div>

        <div class="login-box">

            <h2>Login</h2>

            <form action="/verify-login" method="post">

                <label>Email Address</label>
                <input type="email" name="email"
                    placeholder="Enter your email" required>

                <label>Password</label>
                <input type="password" name="password"
                    placeholder="Enter your password" required>

                <button type="submit">Login</button>

            </form>

            <p class="register-text">
                New to Amazon?
                <a href="/register">Create your account</a>
            </p>

            <p class="home-link">
                <a href="/">Back to Home</a>
            </p>

        </div>

    </div>

</body>
</html>