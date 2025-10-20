<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>สินค้าที่ชื่นชอบ - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/favorites.css">

</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">🏕️
				Camping Store</a>
			<div class="navbar-nav ms-auto">
				<a class="nav-link" href="${pageContext.request.contextPath}/">หน้าแรก</a>
				<a class="nav-link" href="${pageContext.request.contextPath}/cart">ตะกร้าสินค้า</a>
				<a class="nav-link"
					href="${pageContext.request.contextPath}/favorites">❤️
					สินค้าที่ชื่นชอบ</a> <a class="nav-link"
					href="${pageContext.request.contextPath}/orders">ประวัติการสั่งซื้อ</a>
				<a class="nav-link"
					href="${pageContext.request.contextPath}/profile">👤
					โปรไฟล์ของฉัน</a>
					 <a class="nav-link" href="${pageContext.request.contextPath}/report">📋 รายงานปัญหา</a>
					 <span class="navbar-text">สวัสดี, <c:out
						value="${sessionScope.user.fullname}" /></span> <a class="nav-link"
					href="${pageContext.request.contextPath}/logout">ออกจากระบบ</a>
			</div>
		</div>
	</nav>

	<div class="container mt-4">
		<div class="welcome-message">
			<h3>❤️ สินค้าที่คุณชื่นชอบ</h3>
			<p class="mb-0">รายการสินค้าที่คุณได้เพิ่มไว้ในรายการโปรด</p>
		</div>

		<c:choose>
			<c:when
				test="${not empty favoriteProducts && favoriteProducts.size() > 0}">
				<div class="row">
					<c:forEach var="product" items="${favoriteProducts}">
						<div class="col-md-4 col-lg-3">
							<div class="card product-card">
								<div class="position-relative">
									<img src="${pageContext.request.contextPath}/images/${product.productName}.png" 
     class="card-img-top product-image"
     alt="${product.productName}">
									<!-- ปุ่ม Remove Favorite - แก้ไขตรงนี้ -->
									<form
										action="${pageContext.request.contextPath}/favorite/remove"
										method="post" class="favorite-btn">
										<input type="hidden" name="productId"
											value="${product.productId}">
										<button type="submit"
											class="btn btn-danger btn-sm rounded-circle"
											title="ลบออกจากรายการโปรด">
											<i class="fas fa-times"></i>
										</button>
									</form>
								</div>
								<div class="card-body d-flex flex-column">
									<h5 class="card-title">${product.productName}</h5>

									<!-- Rating Section -->
									<div class="rating-info mb-2">
										<c:choose>
											<c:when
												test="${not empty product.reviews && product.reviews.size() > 0}">
												<c:set var="totalRating" value="0" />
												<c:forEach var="review" items="${product.reviews}">
													<c:set var="totalRating"
														value="${totalRating + review.rating}" />
												</c:forEach>
												<c:set var="averageRating"
													value="${totalRating / product.reviews.size()}" />

												<div class="text-warning">
													<c:forEach begin="1" end="5" var="i">
														<c:choose>
															<c:when test="${i <= averageRating}">★</c:when>
															<c:otherwise>☆</c:otherwise>
														</c:choose>
													</c:forEach>
													<small class="text-muted ms-1"> (<fmt:formatNumber
															value="${averageRating}" pattern="0.0" />)
													</small>
												</div>
											</c:when>
											<c:otherwise>
												<div class="text-muted">
													☆☆☆☆☆ <small class="text-muted ms-1">(0.0)</small>
												</div>
											</c:otherwise>
										</c:choose>
									</div>

									<p class="card-text flex-grow-1">
										<small class="text-muted"> ${not empty product.description ? product.description : 'ไม่มีคำอธิบาย'}
										</small>
									</p>
									<div class="mt-auto">
										<div class="price mb-2 text-danger fw-bold">
											฿
											<fmt:formatNumber value="${product.price}" pattern="#,##0.00" />
										</div>
										<div class="stock-info mb-2">
											<c:choose>
												<c:when
													test="${not empty product.stocks && product.stocks[0].qty > 0}">
													<span class="text-success">📦 มีสินค้า
														${product.stocks[0].qty} ชิ้น</span>
												</c:when>
												<c:otherwise>
													<span class="text-danger">❌ สินค้าหมด</span>
												</c:otherwise>
											</c:choose>
										</div>
										<div class="d-grid gap-2">
											<!-- Add to Cart Button -->
											<form action="${pageContext.request.contextPath}/cart/add"
												method="post">
												<input type="hidden" name="productId"
													value="${product.productId}">
												<div class="input-group input-group-sm">
													<input type="number" name="quantity" value="1" min="1"
														<c:if test="${not empty product.stocks && product.stocks[0].qty > 0}">max="${product.stocks[0].qty}"</c:if>
														class="form-control">
													<button type="submit" class="btn btn-success btn-sm"
														<c:if test="${empty product.stocks || product.stocks[0].qty == 0}">disabled</c:if>>
														🛒</button>
												</div>
											</form>
											<!-- View Reviews Button -->
											<a
												href="${pageContext.request.contextPath}/reviews/${product.productId}"
												class="btn btn-outline-info btn-sm"> 📝 ดูรีวิว <c:if
													test="${not empty product.reviews && product.reviews.size() > 0}">
													<span class="badge bg-info ms-1">${product.reviews.size()}</span>
												</c:if>
											</a>
										</div>
									</div>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</c:when>
			<c:otherwise>
				<div class="empty-favorites">
					<i class="fas fa-heart fa-4x text-muted mb-3"></i>
					<h4 class="text-muted">ยังไม่มีสินค้าที่ชื่นชอบ</h4>
					<p class="text-muted">เมื่อคุณกดไอคอนหัวใจในหน้าสินค้า
						สินค้าจะปรากฏในหน้านี้</p>
					<a href="${pageContext.request.contextPath}/"
						class="btn btn-danger"> <i class="fas fa-shopping-bag me-2"></i>ไปช้อปปิ้งเลย
					</a>
				</div>
			</c:otherwise>
		</c:choose>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>