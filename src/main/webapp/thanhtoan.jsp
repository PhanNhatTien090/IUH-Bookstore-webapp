<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/list.css">
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>IUH BOOKSTORE</h1>
        <ul class="nav">
            <li><a href="${pageContext.request.contextPath}/home.jsp">HOME</a></li>
            <li><a href="#">EXAMPLES</a></li>
            <li><a href="#">SERVICES</a></li>
            <li><a href="${pageContext.request.contextPath}/products">PRODUCTS</a></li>
            <li><a href="#">CONTACT</a></li>
        </ul>
    </div>

    <div class="main">
        <!-- Sidebar -->
        <div class="sidebar">
            <h3>ABOUT US</h3>
            <p>About us information will be here..... <a href="#">Read More »</a></p>

            <h3>SEARCH SITE</h3>
            <form>
                <input type="text" name="search"/>
            </form>

            <p><a href="${pageContext.request.contextPath}/cart">Shopping cart (${cart.items.size()})</a></p>
        </div>

        <!-- Checkout form -->
        <div class="content">
            <h2 class="checkout-title">Checkout</h2>
            <form action="${pageContext.request.contextPath}/checkout" method="post" class="checkout-form">
                <div class="form-group">
                    <label for="fullname">Fullname:</label>
                    <input type="text" id="fullname" name="fullname" required>
                </div>

                <div class="form-group">
                    <label for="address">Shipping address:</label>
                    <input type="text" id="address" name="address" required>
                </div>

                <div class="form-group">
                    <label>Total price:</label>
                    <input type="text" value="${cart.total}" readonly>
                </div>

                <div class="form-group">
                    <label>Payment method:</label>
                    <div class="payment-options">
                        <label><input type="radio" name="payment" value="Paypal" required> Paypal</label>
                        <label><input type="radio" name="payment" value="ATM"> ATM Debit</label>
                        <label><input type="radio" name="payment" value="Visa/Master"> Visa/Master card</label>
                    </div>
                </div>

                <div class="form-buttons">
                    <button type="submit" class="btn-save">Save</button>
                    <a href="${pageContext.request.contextPath}/cart" class="btn-cancel">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
