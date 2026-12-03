
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Profile | Amazon Clone</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <div class="login-container">

        <div class="login-logo">
            amazon<span>.in</span>
        </div>

        <div class="login-box">

            <h2>Edit Profile</h2>

            <form action="${pageContext.request.contextPath}/update-customer"
                  method="post">

                <input type="hidden" name="id" value="${customer.id}">

                <label>Full Name</label>
                <input type="text"
                       name="name"
                       value="${customer.name}"
                       placeholder="Enter your full name"
                       readonly>

                <label>Email Address</label>
                <input type="email"
                       name="email"
                       placeholder="Enter new email"
                       required>

                <label>New Password</label>
                <input type="password"
                       name="password"
                       placeholder="Enter new password"
                       minlength="6">

                <button type="submit">Update Profile</button>

            </form>

            <p class="register-text">
                Want to go back?
                <a href="${pageContext.request.contextPath}/profile">
                    My Profile
                </a>
            </p>

            <p class="home-link">
                <a href="${pageContext.request.contextPath}/">
                    Back to Home
                </a>
            </p>

        </div>

    </div>

</body>
</html>
