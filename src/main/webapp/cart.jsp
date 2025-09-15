<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Your Shopping Cart</title>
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

        <!-- Content -->
        <div class="content">
            <h2 class="cart-title">YOUR SHOPPING CART</h2>

            <!-- Giỏ hàng -->
            <table class="cart-table">
                <tr>
                    <th>Product ID</th>
                    <th>Product name</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Total</th>
                    <th>Remove</th>
                </tr>
                <c:forEach var="item" items="${cart.items}">
                    <tr>
                        <td>${item.product.id}</td>
                        <td>${item.product.model}</td>
                        <td>${item.product.price}</td>
                        <td>${item.quantity}</td>
                        <td>${item.subtotal}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/cart?action=remove&id=${item.product.id}">
                                Remove
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <tr class="cart-total-row">
                    <td colspan="4" align="right">Total price</td>
                    <td colspan="2">(VND) ${cart.total}</td>
                </tr>
            </table>

            <!-- Nút điều hướng -->
            <div class="cart-buttons">
                <a href="${pageContext.request.contextPath}/thanhtoan" class="btn-checkout">Checkout</a>
                <a href="${pageContext.request.contextPath}/products" class="btn-continue">Continue shopping</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
