<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>รายงานปัญหา - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/report.css">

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
		<div class="report-header">
			<h1 class="display-5 fw-bold">📋 รายงานปัญหา</h1>
			<p class="lead mb-0">แจ้งปัญหาหรือข้อเสนอแนะเกี่ยวกับการใช้งานระบบ</p>
		</div>

		<!-- Success/Error Messages -->
		<c:if test="${not empty success}">
			<div class="alert alert-success alert-dismissible fade show"
				role="alert">
				<i class="fas fa-check-circle me-2"></i>${success}
				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>
		<c:if test="${not empty error}">
			<div class="alert alert-danger alert-dismissible fade show"
				role="alert">
				<i class="fas fa-exclamation-circle me-2"></i>${error}
				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>

		<!-- Tabs Navigation -->
		<div class="row mb-4">
			<div class="col-md-3">
				<div class="card">
					<div class="card-header">
						<h5 class="card-title mb-0">เมนู</h5>
					</div>
					<div class="list-group list-group-flush">
						<a class="list-group-item list-group-item-action active"
							data-bs-toggle="pill" href="#new-report"> <i
							class="fas fa-edit me-2"></i>รายงานปัญหาใหม่
						</a> <a class="list-group-item list-group-item-action"
							data-bs-toggle="pill" href="#report-history"> <i
							class="fas fa-history me-2"></i>ประวัติการรายงาน
						</a>
					</div>
				</div>

				<!-- Help Information -->
				<div class="card report-card mt-4">
					<div class="card-header bg-success text-white">
						<h5 class="card-title mb-0">
							<i class="fas fa-info-circle me-2"></i>ข้อมูลช่วยเหลือ
						</h5>
					</div>
					<div class="card-body">
						<div class="mb-3">
							<h6>
								<i class="fas fa-phone me-2 text-primary"></i>ติดต่อด่วน
							</h6>
							<p class="mb-0 small">02-123-4567</p>
						</div>
						<div class="mb-3">
							<h6>
								<i class="fas fa-envelope me-2 text-primary"></i>อีเมล
							</h6>
							<p class="mb-0 small">support@campingstore.com</p>
						</div>
						<div>
							<h6>
								<i class="fas fa-clock me-2 text-primary"></i>เวลาทำการ
							</h6>
							<p class="mb-0 small">จันทร์-ศุกร์ 09:00-18:00 น.</p>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-9">
				<div class="tab-content">
					<!-- New Report Tab -->
					<div class="tab-pane fade show active" id="new-report">
						<div class="card report-card">
							<div class="card-header bg-primary text-white">
								<h5 class="card-title mb-0">
									<i class="fas fa-edit me-2"></i>แบบฟอร์มรายงานปัญหา
								</h5>
							</div>
							<div class="card-body">
								<form action="${pageContext.request.contextPath}/report/submit"
									method="post" id="reportForm">
									<!-- Description -->
									<div class="mb-4">
										<label for="description" class="form-label fw-bold">รายละเอียดปัญหา
											*</label>
										<textarea class="form-control" id="description"
											name="description" rows="8"
											placeholder="อธิบายปัญหาหรือข้อเสนอแนะอย่างละเอียด...
                                                  
ตัวอย่าง:
- ปัญหาที่พบ: ไม่สามารถเพิ่มสินค้าลงตะกร้าได้
- หน้าจอที่เกิดปัญหา: หน้าสินค้า
- เวลาเกิดปัญหา: 14:30 น.
- ขั้นตอนการเกิดปัญหา: กดปุ่มเพิ่มตะกร้าแต่ระบบไม่ตอบสนอง
- ข้อเสนอแนะ: อยากให้เพิ่มฟังก์ชัน..."
											required maxlength="2000"></textarea>
										<div class="form-text">
											<span id="charCount">0</span> / 2000 ตัวอักษร
										</div>
									</div>

									<!-- Submit Button -->
									<div class="d-grid gap-2 d-md-flex justify-content-md-end">
										<button type="reset" class="btn btn-outline-secondary me-md-2">
											<i class="fas fa-redo me-2"></i>ล้างข้อมูล
										</button>
										<button type="submit" class="btn btn-primary">
											<i class="fas fa-paper-plane me-2"></i>ส่งรายงานปัญหา
										</button>
									</div>
								</form>
							</div>
						</div>
					</div>

					<!-- Report History Tab -->
					<div class="tab-pane fade" id="report-history">
						<div class="card report-card">
							<div class="card-header bg-info text-white">
								<h5 class="card-title mb-0">
									<i class="fas fa-history me-2"></i>ประวัติการรายงานปัญหา
								</h5>
							</div>
							<div class="card-body">
								<c:choose>
									<c:when
										test="${not empty userReports && userReports.size() > 0}">
										<div class="table-responsive">
											<table class="table table-striped">
												<thead>
													<tr>
														<th width="10%">รหัส</th>
														<th width="20%">วันที่รายงาน</th>
														<th>รายละเอียด</th>
													</tr>
												</thead>
												<tbody>
													<!-- ในส่วนของประวัติการรายงาน -->
													<c:forEach var="report" items="${userReports}">
														<tr>
															<td>#${report.reportId}</td>
															<td>
																<!-- แก้ไขตรงนี้: ใช้การแสดงวันที่แบบตรงๆ แทน fmt:formatDate -->
																${report.reportDate}
															</td>
															<td>${report.description}</td>
														</tr>
													</c:forEach>

												</tbody>
											</table>
										</div>
									</c:when>
									<c:otherwise>
										<div class="text-center py-5">
											<i class="fas fa-inbox fa-4x text-muted mb-3"></i>
											<h4 class="text-muted">ยังไม่มีประวัติการรายงาน</h4>
											<p class="text-muted">เมื่อคุณส่งรายงานปัญหา
												จะปรากฏในหน้านี้</p>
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

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		// Character Count
		const description = document.getElementById('description');
		const charCount = document.getElementById('charCount');

		description.addEventListener('input', function() {
			charCount.textContent = this.value.length;
		});

		// Auto-focus on description field
		document.addEventListener('DOMContentLoaded', function() {
			description.focus();

			// Activate first tab by default
			var firstTab = new bootstrap.Tab(document
					.querySelector('.list-group-item.active'));
			firstTab.show();
		});

		// Switch to history tab after successful submission
		<c:if test="${not empty success}">
		document.addEventListener('DOMContentLoaded', function() {
			var historyTab = new bootstrap.Tab(document
					.querySelector('[href="#report-history"]'));
			historyTab.show();
		});
		</c:if>
	</script>
</body>
</html>