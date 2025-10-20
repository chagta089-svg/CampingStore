<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>โปรไฟล์ของฉัน - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/profile.css">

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
		<!-- Header Section -->
		<div class="profile-header text-center">
			<div class="row align-items-center">
				<div class="col-md-2">
					<img
						src="https://ui-avatars.com/api/?name=${user.fullname}&background=random&size=120"
						class="profile-pic" alt="Profile Picture">
				</div>
				<div class="col-md-8">
					<h1 class="display-5 fw-bold">${user.fullname}</h1>
					<p class="lead mb-0">
						<i class="fas fa-user-circle me-2"></i>${user.username} <span
							class="badge bg-light text-dark ms-2">${user.role}</span>
					</p>
				</div>
				<div class="col-md-2">
					<span class="badge bg-warning text-dark fs-6 p-2"> <i
						class="fas fa-star me-1"></i>สมาชิก
					</span>
				</div>
			</div>
		</div>

		<!-- Statistics Cards -->
		<div class="row mb-4">
			<div class="col-md-3 mb-3">
				<div class="card stat-card text-white bg-primary">
					<div class="card-body text-center">
						<i class="fas fa-shopping-cart fa-3x mb-3"></i>
						<h3>${totalOrders}</h3>
						<p class="card-text">จำนวนครั้งที่สั่งซื้อ</p>
					</div>
				</div>
			</div>
			<div class="col-md-3 mb-3">
				<div class="card stat-card text-white bg-success">
					<div class="card-body text-center">
						<i class="fas fa-box fa-3x mb-3"></i>
						<h3>${totalItems}</h3>
						<p class="card-text">สินค้าที่ซื้อทั้งหมด</p>
					</div>
				</div>
			</div>
			<div class="col-md-3 mb-3">
				<div class="card stat-card text-white bg-warning">
					<div class="card-body text-center">
						<i class="fas fa-coins fa-3x mb-3"></i>
						<h3>
							฿
							<fmt:formatNumber value="${totalSpent}" pattern="#,##0.00" />
						</h3>
						<p class="card-text">ยอดใช้จ่ายทั้งหมด</p>
					</div>
				</div>
			</div>
			<div class="col-md-3 mb-3">
				<div class="card stat-card text-white bg-info">
					<div class="card-body text-center">
						<i class="fas fa-credit-card fa-3x mb-3"></i>
						<h3>
							฿
							<fmt:formatNumber value="${averageOrder}" pattern="#,##0.00" />
						</h3>
						<p class="card-text">ค่าใช้จ่ายเฉลี่ย/ครั้ง</p>
					</div>
				</div>
			</div>
		</div>

		<!-- Content Tabs -->
		<div class="row">
			<div class="col-md-3">
				<div class="card">
					<div class="card-header">
						<h5 class="card-title mb-0">เมนู</h5>
					</div>
					<div class="list-group list-group-flush">
						<a class="list-group-item list-group-item-action active"
							data-bs-toggle="pill" href="#personal"> <i
							class="fas fa-user me-2"></i>ข้อมูลส่วนตัว
						</a> <a class="list-group-item list-group-item-action"
							data-bs-toggle="pill" href="#recent-orders"> <i
							class="fas fa-history me-2"></i>ออร์เดอร์ล่าสุด
						</a> <a class="list-group-item list-group-item-action"
							data-bs-toggle="pill" href="#favorites"> <i
							class="fas fa-heart me-2"></i>สินค้าที่ชอบ
						</a>
					</div>
				</div>
			</div>

			<div class="col-md-9">
				<div class="tab-content">
					<!-- Personal Information Tab -->
					<div class="tab-pane fade show active" id="personal">
						<div class="card">
							<div class="card-header bg-primary text-white">
								<h5 class="card-title mb-0">
									<i class="fas fa-user-circle me-2"></i>ข้อมูลส่วนตัว
								</h5>
							</div>
							<div class="card-body">
								<div class="row">
									<div class="col-md-6">
										<table class="table table-borderless">
											<tr>
												<th width="40%">ชื่อผู้ใช้:</th>
												<td>${user.username}</td>
											</tr>
											<tr>
												<th>ชื่อ-นามสกุล:</th>
												<td>${user.fullname}</td>
											</tr>
											<tr>
												<th>บทบาท:</th>
												<td><span
													class="badge ${user.role == 'ADMIN' ? 'bg-danger' : 'bg-primary'}">
														${user.role} </span></td>
											</tr>
										</table>
									</div>
									<div class="col-md-6">
										<table class="table table-borderless">
											<tr>
												<th width="40%">อีเมล:</th>
												<td>${user.email}</td>
											</tr>
											<tr>
												<th>โทรศัพท์:</th>
												<td>${user.phone}</td>
											</tr>
											<tr>
												<th>ที่อยู่:</th>
												<td>${user.address}</td>
											</tr>
										</table>
									</div>
								</div>
								<div class="text-center mt-3">
									<button class="btn btn-primary" data-bs-toggle="modal"
										data-bs-target="#editProfileModal">
										<i class="fas fa-edit me-2"></i>แก้ไขข้อมูลส่วนตัว
									</button>
								</div>
							</div>
						</div>
					</div>

					<!-- Recent Orders Tab -->
					<div class="tab-pane fade" id="recent-orders">
						<div class="card">
							<div class="card-header bg-success text-white">
								<h5 class="card-title mb-0">
									<i class="fas fa-history me-2"></i>ออร์เดอร์ล่าสุด
								</h5>
							</div>
							<div class="card-body">
								<c:choose>
									<c:when
										test="${not empty recentOrders && recentOrders.size() > 0}">
										<div class="table-responsive">
											<table class="table table-striped">
												<thead>
													<tr>
														<th>หมายเลขออร์เดอร์</th>
														<th>วันที่สั่งซื้อ</th>
														<th>จำนวนสินค้า</th>
														<th>ยอดรวม</th>
														<th>การจัดการ</th>
													</tr>
												</thead>
												<tbody>
													<c:forEach var="order" items="${recentOrders}"
														varStatus="status">
														<c:if test="${status.index < 5}">
															<tr>
																<td>#${order.orderid}</td>
																<td>${order.orderdate}</td>
																<td><span class="badge bg-primary order-badge">
																		${order.orderDetails.size()} ชิ้น </span></td>
																<td>฿<fmt:formatNumber value="${order.totalAmount}"
																		pattern="#,##0.00" /></td>
																<td><a
																	href="${pageContext.request.contextPath}/order/${order.orderid}"
																	class="btn btn-sm btn-outline-primary"> <i
																		class="fas fa-eye me-1"></i>ดูรายละเอียด
																</a></td>
															</tr>
														</c:if>
													</c:forEach>
												</tbody>
											</table>
										</div>
										<div class="text-center mt-3">
											<a href="${pageContext.request.contextPath}/orders"
												class="btn btn-success"> <i class="fas fa-list me-2"></i>ดูประวัติการสั่งซื้อทั้งหมด
											</a>
										</div>
									</c:when>
									<c:otherwise>
										<div class="text-center py-4">
											<i class="fas fa-shopping-cart fa-3x text-muted mb-3"></i>
											<h5 class="text-muted">ยังไม่มีประวัติการสั่งซื้อ</h5>
											<a href="${pageContext.request.contextPath}/"
												class="btn btn-primary mt-2"> <i
												class="fas fa-shopping-bag me-2"></i>เริ่มช้อปปิ้งเลย
											</a>
										</div>
									</c:otherwise>
								</c:choose>
							</div>
						</div>
					</div>

					<!-- Favorites Tab -->
					<!-- Favorites Tab -->
<div class="tab-pane fade" id="favorites">
    <div class="card">
        <div class="card-header bg-danger text-white">
            <h5 class="card-title mb-0">
                <i class="fas fa-heart me-2"></i>สินค้าที่ชื่นชอบ
                <span class="badge bg-light text-dark ms-2">${totalFavorites} รายการ</span>
            </h5>
        </div>
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty favoriteProducts && favoriteProducts.size() > 0}">
                    <div class="row">
                        <c:forEach var="product" items="${favoriteProducts}">
                            <div class="col-md-4 mb-3">
                                <div class="card h-100 product-card">
                                    <div class="position-relative">
                                        <img src="${pageContext.request.contextPath}/images/${product.productName}.png"
                                             class="card-img-top" alt="${product.productName}" 
                                             style="height: 150px; object-fit: cover;">
                                        <!-- ปุ่ม Remove Favorite -->
                                        <form action="${pageContext.request.contextPath}/favorite/remove" 
                                              method="post" class="position-absolute top-0 end-0 m-1">
                                            <input type="hidden" name="productId" value="${product.productId}">
                                            <button type="submit" class="btn btn-danger btn-sm rounded-circle" 
                                                    title="ลบออกจากรายการโปรด">
                                                <i class="fas fa-times"></i>
                                            </button>
                                        </form>
                                    </div>
                                    <div class="card-body d-flex flex-column">
                                        <h6 class="card-title">${product.productName}</h6>
                                        <p class="card-text text-success mb-2 fw-bold">
                                            ฿<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/>
                                        </p>
                                        <div class="mt-auto">
                                            <div class="d-grid gap-2">
                                                <!-- ดูสินค้า -->
                                                <a href="${pageContext.request.contextPath}/products/${product.productType.productTypeid}" 
                                                   class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-eye me-1"></i>ดูสินค้า
                                                </a>
                                                <!-- เพิ่มในตะกร้า -->
                                                <form action="${pageContext.request.contextPath}/cart/add" method="post" class="d-grid">
                                                    <input type="hidden" name="productId" value="${product.productId}">
                                                    <input type="hidden" name="quantity" value="1">
                                                    <button type="submit" class="btn btn-success btn-sm">
                                                        <i class="fas fa-cart-plus me-1"></i>ใส่ตะกร้า
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <!-- แสดงข้อความถ้ามีสินค้ามากกว่า 3 รายการ -->
                    <c:if test="${totalFavorites > 3}">
                        <div class="alert alert-info mt-3">
                            <i class="fas fa-info-circle me-2"></i>
                            กำลังแสดง 3 จาก ${totalFavorites} รายการ 
                            <a href="${pageContext.request.contextPath}/favorites" class="alert-link ms-2">
                                ดูทั้งหมด
                            </a>
                        </div>
                    </c:if>
                    
                    <div class="text-center mt-3">
                        <a href="${pageContext.request.contextPath}/favorites" class="btn btn-danger">
                            <i class="fas fa-heart me-2"></i>ดูสินค้าที่ชื่นชอบทั้งหมด
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center py-4">
                        <i class="fas fa-heart fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">ยังไม่มีสินค้าที่ชื่นชอบ</h5>
                        <p class="text-muted">เมื่อคุณกดไลค์สินค้า จะปรากฏในหน้านี้</p>
                        <a href="${pageContext.request.contextPath}/" class="btn btn-danger">
                            <i class="fas fa-shopping-bag me-2"></i>ค้นหาสินค้า
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Edit Profile Modal -->
<!-- Edit Profile Modal -->
<div class="modal fade" id="editProfileModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">แก้ไขข้อมูลส่วนตัว</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${pageContext.request.contextPath}/profile/update" method="post">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">ชื่อ-นามสกุล</label>
                        <input type="text" class="form-control" name="fullname" value="${user.fullname}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">อีเมล</label>
                        <input type="email" class="form-control" name="email" value="${user.email}" readonly
                               style="background-color: #f8f9fa; cursor: not-allowed;">
                        <div class="form-text text-muted">ไม่สามารถเปลี่ยนอีเมลได้</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">โทรศัพท์</label>
                        <input type="tel" class="form-control" name="phone" value="${user.phone}">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">ที่อยู่</label>
                        <textarea class="form-control" name="address" rows="3">${user.address}</textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">ปิด</button>
                    <button type="submit" class="btn btn-primary">บันทึกการเปลี่ยนแปลง</button>
                </div>
            </form>
        </div>
    </div>
</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		// Activate first tab by default
		document.addEventListener('DOMContentLoaded', function() {
			var firstTab = new bootstrap.Tab(document
					.querySelector('.list-group-item.active'));
			firstTab.show();
		});
	</script>
</body>
</html>