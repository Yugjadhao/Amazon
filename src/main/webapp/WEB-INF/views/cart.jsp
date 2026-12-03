<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Cart | Amazon</title>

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
            <a href="/cart">Cart</a>
        </div>

    </header>


    <!-- Cart Section -->
    <section class="cart-section">

        <h1>Shopping Cart</h1>

        <c:choose>

            <c:when test="${empty cartItems}">

                <div class="empty-cart">
                    <h2>Your cart is empty!</h2>

                    <p>Looks like you haven't added anything yet.</p>

                    <a href="${pageContext.request.contextPath}/products">
                        Continue Shopping
                    </a>
                </div>

            </c:when>

            <c:otherwise>

                <div class="cart-container">

                    <c:set var="total" value="0"/>

                    <c:forEach var="item" items="${cartItems}">

                        <div class="cart-card">

                            <div class="cart-image">

                                <img src="${pageContext.request.contextPath}/${item.imagepath}"
                                     alt="${item.productname}">

                            </div>

                            <div class="cart-details">

                                <h3>${item.productname}</h3>

                                <p class="category">
                                    ${item.category}
                                </p>

                                <p class="price">
                                    ₹ ${item.price}
                                </p>

                            </div>

                        </div>

                        <c:set var="total"
                               value="${total + item.price}"/>

                    </c:forEach>

                  
					
					<div class="cart-total">

					    <h2>Total Amount: ₹ ${total}</h2>

						<form action="${pageContext.request.contextPath}/place-order"
						      method="post">

						    <button type="submit" class="buy-btn">
						        Proceed to Buy
						    </button>

						</form>

					    <br><br>

					    <a href="${pageContext.request.contextPath}/products"
					       class="continue-shopping">
					        Add More Items
					    </a>

					</div>

                </div>

            </c:otherwise>

        </c:choose>

    </section>


    <!-- Footer -->
    <footer>

        <h2>amazon.in</h2>

        <p>© 2026 Amazon Clone | All Rights Reserved</p>

    </footer>

</body>
</html>