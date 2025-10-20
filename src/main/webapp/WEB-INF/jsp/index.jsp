<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Camping Store 🏕️</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/index.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">🏕️ Camping Store</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/">หน้าแรก</a>
                <c:choose>
                    <c:when test="${empty sessionScope.user}">
                        <a class="nav-link" href="${pageContext.request.contextPath}/login">เข้าสู่ระบบ</a>
                        <a class="nav-link" href="${pageContext.request.contextPath}/register">สมัครสมาชิก</a>
                    </c:when>
                    <c:otherwise>
                        <c:if test="${sessionScope.user.role.equalsIgnoreCase('ADMIN')}">
                            <a class="nav-link text-warning fw-bold" href="${pageContext.request.contextPath}/admin/dashboard">⚙️ แผงควบคุม</a>
                        </c:if>
                        <a class="nav-link" href="${pageContext.request.contextPath}/cart">🛒 ตะกร้าสินค้า</a>
                        <a class="nav-link" href="${pageContext.request.contextPath}/orders">📦 ประวัติการสั่งซื้อ</a>
                        <a class="nav-link" href="${pageContext.request.contextPath}/favorites">❤️ สินค้าที่ชื่นชอบ</a>
                        <a class="nav-link" href="${pageContext.request.contextPath}/profile">👤 โปรไฟล์ของฉัน</a>
                        <a class="nav-link" href="${pageContext.request.contextPath}/report">📋 รายงานปัญหา</a>
                        <span class="navbar-text text-light ms-2">สวัสดี, <c:out value="${sessionScope.user.fullname}"/></span>
                        <a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">ออกจากระบบ</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

<section class="hero-section">
    <div class="container">
        <h1>ยินดีต้อนรับสู่ร้านขายอุปกรณ์แคมป์ปิ้ง</h1>
        <p class="lead">เตรียมตัวสำหรับการผจญภัยครั้งใหม่ของคุณได้ที่นี่!</p>
    </div>
</section>

<c:if test="${not empty sessionScope.user}">
    <div class="container mt-4">
        <div class="welcome-message">
            <h3>🎉 ยินดีต้อนรับ, <c:out value="${sessionScope.user.fullname}"/>!</h3>
            <p class="mb-0">คุณได้เข้าสู่ระบบเรียบร้อยแล้ว — เริ่มช้อปปิ้งกันเลย!</p>
        </div>
    </div>
</c:if>

<div class="container mt-5">
    <h2 class="text-center mb-4 text-success fw-bold">🛠️ ประเภทสินค้า</h2>
    <div class="row g-4">
        <c:forEach var="productType" items="${productTypes}">
            <div class="col-md-4">
                <div class="card product-type-card">
                    <img src="${pageContext.request.contextPath}/images/${productType.typeName}.png" 
                         class="card-img-top" alt="${productType.typeName}">
                    <div class="card-body">
                        <h5 class="card-title"><c:out value="${productType.typeName}"/></h5>
                        <p class="card-text text-muted">
                            จำนวนสินค้า: 
                            <c:choose>
                                <c:when test="${not empty productType.products}">
                                    <c:out value="${productType.products.size()}"/>
                                </c:when>
                                <c:otherwise>0</c:otherwise>
                            </c:choose>
                            รายการ
                        </p>
                        <a href="${pageContext.request.contextPath}/products/${productType.productTypeid}" 
                           class="btn btn-primary w-100">ดูสินค้า</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<c:if test="${not empty loginSuccess}">
    <div class="container mt-3">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <strong>สำเร็จ!</strong> ยินดีต้อนรับ <c:out value="${sessionScope.user.fullname}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<c:if test="${not empty logoutSuccess}">
    <div class="container mt-3">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            ออกจากระบบสำเร็จ
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<footer>
    <div class="container">
        <p class="mb-0">© 2025 Camping Store | Designed with ❤️ for adventure lovers</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
