<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>IUH BOOKSTORE</title>
    <link rel="stylesheet" href="css/list.css"/>
</head>
<body>
<div class="container">

    <!-- HEADER -->
    <div class="header">
        <h1>IUH BOOKSTORE</h1>
        <ul class="nav">
            <li><a href="#">HOME</a></li>
            <li><a href="#">EXAMPLES</a></li>
            <li><a href="#">SERVICES</a></li>
            <li><a href="${pageContext.request.contextPath}/products">PRODUCTS</a></li>
            <li><a href="#">CONTACT</a></li>
        </ul>
    </div>

    <div class="main">

        <!-- SIDEBAR -->
        <div class="sidebar">
            <h3>ABOUT US</h3>
            <p>About us information will be here... <a href="#">Read More</a></p>

            <h3>SEARCH SITE</h3>
            <input type="text" placeholder="Search..."/>
        </div>

        <!-- PRODUCT LIST -->
        <div class="content">
            <c:forEach items="${products}" var="p">
                <div class="product-card">
                    <img src="images/${p.imgUrl}" alt="${p.model}">
                    <h4>${p.model}</h4>
                    <p>Price: ${p.price}</p>
                    <p>Quantity: ${p.quantity}</p>

                    <form action="${pageContext.request.contextPath}/cart" method="post">
                        <input type="text" size="2" value="1" name="quantity"> <br/>
                        <input type="hidden" name="id" value="${p.id}">
                        <input type="hidden" name="price" value="${p.price}">
                        <input type="hidden" name="model" value="${p.model}">
                        <input type="hidden" name="action" value="add"><br/>
                        <input type="submit" name="addToCart" value="Add to cart">
                    </form>
                    <a href="${pageContext.request.contextPath}/product?id=${p.id}">Product details</a>
                </div>
            </c:forEach>
        </div>

    </div>
</div>
</body>
</html>
