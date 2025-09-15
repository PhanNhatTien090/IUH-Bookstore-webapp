<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Product Detail</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/list.css">
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>IUH BOOKSTORE</h1>
        <ul class="nav">
            <li><a href="${pageContext.request.contextPath}/home">HOME</a></li>
            <li><a href="#">EXAMPLES</a></li>
            <li><a href="#">SERVICES</a></li>
            <li><a href="${pageContext.request.contextPath}/products">PRODUCTS</a></li>
            <li><a href="#">CONTACT</a></li>
        </ul>
    </div>

    <!-- Main -->
    <div class="main">
        <!-- Sidebar -->
        <div class="sidebar">
            <h3>ABOUT US</h3>
            <p>About us information will be here ... <a href="#">Read More »</a></p>

            <h3>SEARCH SITE</h3>
            <input type="text" placeholder="Search...">
        </div>

        <!-- Content -->
        <div class="content">
            <c:if test="${not empty product}">
                <div class="product-detail">
                    <h2>${product.model}</h2>
                    <p class="desc">${product.description}</p>
                    <img src="${pageContext.request.contextPath}/images/${product.imgUrl}"
                         alt="${product.model}" class="detail-img"/>

                    <p><b>Price (VND):</b> ${product.price}</p>
                    <p><b>Quantity:</b> ${product.quantity}</p>

                    <a class="btn-back" href="${pageContext.request.contextPath}/products">Back to Product List</a>
                </div>
            </c:if>
        </div>
    </div>
</div>
</body>
</html>
