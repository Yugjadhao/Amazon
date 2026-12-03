
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Products | Amazon</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

    <!-- Navbar -->
    <header class="navbar">

        <div class="logo">amazon<span>.in</span></div>

        <div class="nav-links">
            <a href="/">Home</a>
            <a href="/products">Products</a>
            <a href="/login">Login</a>
        </div>

    </header>

    <!-- Product Section -->
    <section class="products-section">

        <h1>Our Products</h1>

        <div class="product-container">

            <c:forEach var="product" items="${allProducts}">

                <div class="product-card">

                    <div class="product-image">

                        <img src="${pageContext.request.contextPath}/${product.imagepath}"
                             alt="${product.productname}">

                    </div>

                    <div class="product-details">

                        <h3>${product.productname}</h3>

                        <p class="category">
                            ${product.category}
                        </p>

                        <p class="price">
                            ₹ ${product.price}
                        </p>

						<form action="${pageContext.request.contextPath}/add-to-cart"
						      method="post">

						    <input type="hidden" name="productId"
						           value="${product.id}">

						    <button type="submit">Add to Cart</button>

						</form>

                    </div>

                </div>

            </c:forEach>

        </div>

    </section>

    <!-- Footer -->
    <footer>

        <h2>amazon.in</h2>

        <p>© 2026 Amazon Clone | All Rights Reserved</p>

    </footer>

</body>
</html>
