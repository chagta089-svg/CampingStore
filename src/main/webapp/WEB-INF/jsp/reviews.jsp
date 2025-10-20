<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>รีวิวสินค้า - <c:out value="${product.productName}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/review.css">
    
 
    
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

    <div class="container mt-4">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">หน้าแรก</a></li>
                <c:if test="${not empty product and not empty product.productType}">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/products/${product.productType.productTypeid}"><c:out value="${product.productType.typeName}"/></a></li>
                </c:if>
                <li class="breadcrumb-item active">รีวิว <c:out value="${product.productName}"/></li>
            </ol>
        </nav>

        <!-- Product Header -->
        <c:if test="${not empty product}">
            <div class="product-header">
                <div class="row align-items-center">
                    <div class="col-md-2">
                        <img src="${pageContext.request.contextPath}/images/${product.productName}.png" 
                             class="img-thumbnail" alt="<c:out value='${product.productName}'/>">
                    </div>
                    <div class="col-md-8">
                        <h2><c:out value="${product.productName}"/></h2>
                        <p class="mb-1"><c:out value="${not empty product.description ? product.description : 'ไม่มีคำอธิบาย'}"/></p>
                        <p class="mb-0">ราคา: ฿<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/></p>
                    </div>
                    <div class="col-md-2 text-center">
                        <div class="average-rating">
                            <fmt:formatNumber value="${averageRating}" pattern="0.0"/>
                        </div>
                        <div class="rating-stars">
                            <c:forEach begin="1" end="5" var="i">
                                <c:choose>
                                    <c:when test="${i <= averageRating}">★</c:when>
                                    <c:otherwise>☆</c:otherwise>
                                </c:choose>
                            </c:forEach>
                        </div>
                        <small>จาก ${totalReviews} รีวิว</small>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Messages -->
        <c:if test="${not empty success}">
            <div class="alert alert-success"><c:out value="${success}"/></div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger"><c:out value="${error}"/></div>
        </c:if>

        <div class="row">
            <!-- Left Column - Reviews List -->
            <div class="col-md-8">
                <h4>รีวิวจากผู้ใช้งาน</h4>
                
                <c:choose>
                    <c:when test="${not empty reviews and reviews.size() > 0}">
                        <c:forEach var="review" items="${reviews}">
                            <c:if test="${not empty review}">
                                <div class="card review-card ${not empty sessionScope.user and review.user.userid == sessionScope.user.userid ? 'user-review' : ''}">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div>
                                                <h6 class="card-title mb-1">
                                                    <c:out value="${review.user.fullname}"/>
                                                    <c:if test="${not empty sessionScope.user and review.user.userid == sessionScope.user.userid}">
                                                        <span class="badge bg-success">รีวิวของคุณ</span>
                                                    </c:if>
                                                </h6>
                                                <div class="rating-stars mb-2">
                                                    <c:forEach begin="1" end="5" var="i">
                                                        <c:choose>
                                                            <c:when test="${i <= review.rating}">★</c:when>
                                                            <c:otherwise>☆</c:otherwise>
                                                        </c:choose>
                                                    </c:forEach>
                                                    <span class="ms-2">(${review.rating}/5)</span>
                                                </div>
                                            </div>
                                            <small class="text-muted">
                                                ${review.reviewDate}
                                            </small>
                                        </div>
                                        <p class="card-text"><c:out value="${review.reviewText}"/></p>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info text-center">
                            <h5>ยังไม่มีรีวิวสำหรับสินค้านี้</h5>
                            <p>เป็นคนแรกที่รีวิวสินค้านี้!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Right Column - Add Review & Statistics -->
            <div class="col-md-4">
                <!-- Add Review Form -->
                <c:if test="${not empty sessionScope.user and canReview}">
                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">📝 เขียนรีวิว</h5>
                        </div>
                        <div class="card-body">
                            <!-- แสดงรูปสินค้าในฟอร์มรีวิว -->
                            <div class="text-center mb-3">
                                <img src="${pageContext.request.contextPath}/images/${product.productName}.png" 
                             class="img-thumbnail" alt="<c:out value='${product.productName}'/>">
                                <h6 class="mt-2"><c:out value="${product.productName}"/></h6>
                            </div>
                            
                            <form action="${pageContext.request.contextPath}/review/add" method="post" id="reviewForm">
                                <input type="hidden" name="productId" value="${product.productId}">
                                
                                <div class="mb-3">
                                    <label class="form-label fw-bold">ให้คะแนนสินค้า</label>
                                    <div class="rating-dropdown">
                                        <input type="hidden" name="rating" id="selectedRating" required>
                                        <button class="btn btn-outline-secondary w-100 text-start" type="button" 
                                                id="ratingDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                                            <span id="ratingText">เลือกคะแนน...</span>
                                        </button>
                                        <ul class="dropdown-menu w-100" aria-labelledby="ratingDropdown">
                                            <li><a class="dropdown-item rating-option" data-rating="5">
                                                <span class="rating-stars-small">★★★★★</span> 5 ดาว - ดีเยี่ยม
                                            </a></li>
                                            <li><a class="dropdown-item rating-option" data-rating="4">
                                                <span class="rating-stars-small">★★★★☆</span> 4 ดาว - ดีมาก
                                            </a></li>
                                            <li><a class="dropdown-item rating-option" data-rating="3">
                                                <span class="rating-stars-small">★★★☆☆</span> 3 ดาว - ปานกลาง
                                            </a></li>
                                            <li><a class="dropdown-item rating-option" data-rating="2">
                                                <span class="rating-stars-small">★★☆☆☆</span> 2 ดาว - พอใช้
                                            </a></li>
                                            <li><a class="dropdown-item rating-option" data-rating="1">
                                                <span class="rating-stars-small">★☆☆☆☆</span> 1 ดาว - แย่
                                            </a></li>
                                        </ul>
                                    </div>
                                    <div class="form-text">เลือกระดับความพึงพอใจจาก dropdown</div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="reviewText" class="form-label fw-bold">ความคิดเห็น</label>
                                    <textarea class="form-control" id="reviewText" name="reviewText" 
                                              rows="4" placeholder="แบ่งปันประสบการณ์การใช้สินค้านี้..." 
                                              maxlength="500" required></textarea>
                                    <div class="form-text">ไม่เกิน 500 ตัวอักษร</div>
                                </div>
                                
                                <button type="submit" class="btn btn-success w-100 fw-bold">
                                    📤 ส่งรีวิว
                                </button>
                            </form>
                        </div>
                    </div>
                </c:if>

                <c:if test="${not empty sessionScope.user and !canReview}">
                    <div class="alert alert-warning">
                        <h6>⚠️ ยังไม่สามารถรีวิวได้</h6>
                        <p class="mb-0">คุณต้องซื้อสินค้านี้ก่อนถึงจะสามารถเขียนรีวิวได้</p>
                    </div>
                </c:if>

                <!-- Rating Statistics -->
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">📊 สถิติการให้คะแนน</h5>
                    </div>
                    <div class="card-body rating-breakdown">
                        <c:forEach begin="1" end="5" var="i">
                            <div class="row align-items-center mb-2">
                                <div class="col-3">
                                    <small>${6-i} ดาว</small>
                                </div>
                                <div class="col-7">
                                    <div class="progress" style="height: 8px;">
                                        <c:set var="percentage" value="${(ratingDistribution[6-i] / totalReviews) * 100}"/>
                                        <div class="progress-bar bg-warning" 
                                             style="width: ${not empty ratingDistribution[6-i] and totalReviews > 0 ? percentage : 0}%"></div>
                                    </div>
                                </div>
                                <div class="col-2 text-end">
                                    <small>${not empty ratingDistribution[6-i] ? ratingDistribution[6-i] : 0}</small>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>

        <!-- Back Button -->
        <div class="text-center mt-4">
            <c:choose>
                <c:when test="${not empty product and not empty product.productType}">
                    <a href="${pageContext.request.contextPath}/products/${product.productType.productTypeid}" 
                       class="btn btn-outline-secondary">← กลับไปหน้ารายการสินค้า</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/" 
                       class="btn btn-outline-secondary">← กลับสู่หน้าหลัก</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <footer class="bg-dark text-white mt-5 py-4">
        <div class="container text-center">
            <p>&copy; 2024 Camping Store. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const ratingOptions = document.querySelectorAll('.rating-option');
            const selectedRatingInput = document.getElementById('selectedRating');
            const ratingText = document.getElementById('ratingText');
            const ratingDropdown = document.getElementById('ratingDropdown');
            
            ratingOptions.forEach(option => {
                option.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    const rating = this.getAttribute('data-rating');
                    const ratingTextContent = this.textContent.trim();
                    
                    selectedRatingInput.value = rating;
                    ratingText.textContent = ratingTextContent;
                    
                    ratingDropdown.classList.remove('btn-outline-secondary');
                    ratingDropdown.classList.add('btn-success');
                    
                    const dropdown = bootstrap.Dropdown.getInstance(ratingDropdown);
                    dropdown.hide();
                    
                    ratingOptions.forEach(opt => opt.classList.remove('selected-rating'));
                    this.classList.add('selected-rating');
                });
            });
            
            document.getElementById('reviewForm').addEventListener('submit', function(e) {
                if (!selectedRatingInput.value) {
                    e.preventDefault();
                    alert('กรุณาเลือกคะแนนก่อนส่งรีวิว');
                    ratingDropdown.focus();
                }
            });
        });
        
      
       
    </script>

</body>
</html>