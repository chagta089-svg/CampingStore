<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ตะกร้าสินค้า - Camping Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/cart.css">
    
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

    <c:if test="${not empty sessionScope.user}">
        <div class="container mt-4">
            <div class="welcome-message">
                <h3>🛒 ตะกร้าสินค้าของคุณ</h3>
                <p class="mb-0">จัดการสินค้าในตะกร้าของคุณก่อนทำการสั่งซื้อ</p>
            </div>
        </div>
    </c:if>

    <div class="container mt-4">
        <h2>ตะกร้าสินค้า</h2>

        <c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>
        <c:if test="${not empty success}"><div class="alert alert-success">${success}</div></c:if>

        <c:choose>
            <c:when test="${not empty cartItems && cartItems.size() > 0}">
                <div class="table-responsive">
                    <table class="table table-striped table-bordered">
                        <thead>
                            <tr>
                                <th width="5%">#</th>
                                <th width="35%">สินค้า</th>
                                <th width="15%">ราคา</th>
                                <th width="15%">จำนวน</th>
                                <th width="15%">รวม</th>
                                <th width="15%">การจัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${cartItems}" varStatus="status">
                                <tr>
                                    <td class="text-center">${status.index + 1}</td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <img src="${pageContext.request.contextPath}/images/${item.product.productName}.png" 
     class="rounded me-3" 
     alt="${item.product.productName}" 
     style="width: 80px; height: 80px; object-fit: cover;">
                                            <div>
                                                <strong>${item.product.productName}</strong><br>
                                                <small class="text-muted">${not empty item.product.description ? item.product.description : 'ไม่มีคำอธิบาย'}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="text-end">฿<fmt:formatNumber value="${item.price}" pattern="#,##0.00"/></td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/cart/update" method="post" class="d-inline">
                                            <input type="hidden" name="productId" value="${item.product.productId}">
                                            <div class="input-group input-group-sm" style="width: 120px;">
                                                <input type="number" name="quantity" value="${item.quantity}" min="1" class="form-control">
                                                <button type="submit" class="btn btn-outline-primary">อัพเดท</button>
                                            </div>
                                        </form>
                                    </td>
                                    <td class="text-end">฿<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/cart/remove" method="post" class="d-inline">
                                            <input type="hidden" name="productId" value="${item.product.productId}">
                                            <button type="submit" class="btn btn-danger btn-sm">ลบ</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                        
                        <%-- #################### โค้ดส่วนที่แก้ไข #################### --%>
                        <tfoot>
                            <tr>
                                <%-- สร้างตัวแปร URL โดยมีเงื่อนไข --%>
                                <%-- ถ้ามี session 'lastProductPage' ให้ใช้ค่านั้น, ถ้าไม่มีให้ใช้ '/' (หน้าแรก) --%>
                                <c:url var="continueShoppingUrl" value="${not empty sessionScope.lastProductPage ? sessionScope.lastProductPage : '/'}"/>
                        
                                <%-- เพิ่มคอลัมน์ใหม่สำหรับปุ่ม "ช้อปปิ้งต่อ" --%>
                                <td colspan="3" class="text-start align-middle">
                                    <a href="${continueShoppingUrl}" class="btn btn-outline-primary btn-lg">⬅️ ช้อปปิ้งต่อ</a>
                                </td>
                        
                                <%-- ส่วนที่เหลือ --%>
                                <td class="text-end align-middle"><strong>ยอดรวมทั้งหมด:</strong></td>
                                <td class="text-end align-middle"><strong>฿<fmt:formatNumber value="${totalAmount}" pattern="#,##0.00"/></strong></td>
                                <td class="text-center align-middle">
                                    <form action="${pageContext.request.contextPath}/order/create" method="post">
                                        <button type="submit" class="btn btn-success btn-lg">สั่งซื้อ ➡️</button>
                                    </form>
                                </td>
                            </tr>
                        </tfoot>
                        <%-- ####################################################### --%>

                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-info text-center">
                    <h4>ตะกร้าสินค้าว่างเปล่า</h4>
                    <p>กรุณาเพิ่มสินค้าในตะกร้าก่อน</p>
                    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">ช้อปปิ้งต่อ</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>