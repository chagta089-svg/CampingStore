<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ลืมรหัสผ่าน - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/forgotPass.css">
<style>
.forgot-card {
	border: none;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.forgot-header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	border-radius: 15px 15px 0 0;
}

.step-indicator {
	display: flex;
	justify-content: space-between;
	margin-bottom: 30px;
}

.step {
	text-align: center;
	flex: 1;
}

.step-number {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background-color: #e9ecef;
	color: #6c757d;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 10px;
	font-weight: bold;
}

.step.active .step-number {
	background-color: #007bff;
	color: white;
}

.step.completed .step-number {
	background-color: #28a745;
	color: white;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">🏕️
				Camping Store</a>
			<div class="navbar-nav ms-auto">
				<a class="nav-link" href="${pageContext.request.contextPath}/">หน้าแรก</a>
				<a class="nav-link" href="${pageContext.request.contextPath}/report">📋
					รายงานปัญหา</a> <a class="nav-link"
					href="${pageContext.request.contextPath}/login">เข้าสู่ระบบ</a> <a
					class="nav-link" href="${pageContext.request.contextPath}/register">สมัครสมาชิก</a>
			</div>
		</div>
	</nav>

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-8">
				<div class="card forgot-card">
					<div class="card-header forgot-header text-center">
						<h4 class="mb-0">🔐 ลืมรหัสผ่าน</h4>
					</div>
					<div class="card-body p-4">
						<!-- Step Indicator -->
						<div class="step-indicator">
							<div class="step active">
								<div class="step-number">1</div>
								<div class="step-label">ยืนยันตัวตน</div>
							</div>
							<div class="step">
								<div class="step-number">2</div>
								<div class="step-label">รีเซตรหัสผ่าน</div>
							</div>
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

						<!-- Step 1: Identity Verification -->
						<c:if test="${empty verifiedUser}">
							<h5 class="text-center mb-4">ยืนยันตัวตน</h5>
							<p class="text-muted text-center mb-4">
								กรุณากรอกข้อมูลทั้งหมดด้านล่างให้ถูกต้องเพื่อยืนยันตัวตน</p>

							<form
								action="${pageContext.request.contextPath}/forgot-password/verify"
								method="post">
								<div class="row">
									<div class="col-md-4 mb-3">
										<label for="username" class="form-label fw-bold"> <i
											class="fas fa-user me-2"></i>ชื่อผู้ใช้ *
										</label> <input type="text" class="form-control" id="username"
											name="username" placeholder="กรอกชื่อผู้ใช้" required>
									</div>
									<div class="col-md-4 mb-3">
										<label for="email" class="form-label fw-bold"> <i
											class="fas fa-envelope me-2"></i>อีเมล *
										</label> <input type="email" class="form-control" id="email"
											name="email" placeholder="กรอกอีเมล" required>
									</div>
									<div class="col-md-4 mb-3">
										<label for="phone" class="form-label fw-bold"> <i
											class="fas fa-phone me-2"></i>เบอร์โทรศัพท์ *
										</label> <input type="tel" class="form-control" id="phone"
											name="phone" placeholder="กรอกเบอร์โทรศัพท์" required>
									</div>
								</div>

								<div class="alert alert-info">
									<small> <i class="fas fa-info-circle me-2"></i>
										กรุณากรอกข้อมูลทั้งหมดให้ถูกต้องตามที่สมัครสมาชิกไว้
									</small>
								</div>

								<button type="submit" class="btn btn-primary btn-lg w-100 mb-3">
									<i class="fas fa-search me-2"></i>ยืนยันตัวตน
								</button>
							</form>
						</c:if>

						<!-- Step 2: Reset Password (แสดงเมื่อยืนยันตัวตนสำเร็จ) -->
						<c:if test="${not empty verifiedUser}">
							<h5 class="text-center mb-4">รีเซตรหัสผ่าน</h5>
							<div class="alert alert-success">
								<i class="fas fa-check-circle me-2"></i> พบข้อมูลผู้ใช้: <strong>${verifiedUser.fullname}</strong>
								<br> <small>กรุณาตั้งรหัสผ่านใหม่</small>
							</div>

							<form
								action="${pageContext.request.contextPath}/forgot-password/reset"
								method="post">
								<input type="hidden" name="userId"
									value="${verifiedUser.userid}">

								<div class="mb-3">
									<label for="newPassword" class="form-label fw-bold">รหัสผ่านใหม่</label>
									<input type="password" class="form-control" id="newPassword"
										name="newPassword" placeholder="กรอกรหัสผ่านใหม่" required>
									<div class="form-text">รหัสผ่านต้องมีความยาวอย่างน้อย 1
										ตัวอักษร</div>
								</div>

								<div class="mb-4">
									<label for="confirmPassword" class="form-label fw-bold">ยืนยันรหัสผ่านใหม่</label>
									<input type="password" class="form-control"
										id="confirmPassword" name="confirmPassword"
										placeholder="กรอกรหัสผ่านใหม่อีกครั้ง" required>
								</div>

								<button type="submit" class="btn btn-success btn-lg w-100 mb-3">
									<i class="fas fa-save me-2"></i>รีเซตรหัสผ่าน
								</button>
							</form>
						</c:if>

						<div class="text-center">
							<hr class="my-4">
							<p class="mb-2">
								<a href="${pageContext.request.contextPath}/login"
									class="text-decoration-none"> <i
									class="fas fa-arrow-left me-2"></i>กลับไปหน้าเข้าสู่ระบบ
								</a>
							</p>
							<p class="mb-0">
								ยังไม่มีบัญชี? <a
									href="${pageContext.request.contextPath}/register"
									class="text-decoration-none fw-bold"> สมัครสมาชิกที่นี่ </a>
							</p>
						</div>
					</div>
				</div>

				<!-- Additional Help -->
				<div class="card mt-4">
					<div class="card-body text-center">
						<h6>
							<i class="fas fa-question-circle me-2 text-primary"></i>ต้องการความช่วยเหลือ?
						</h6>
						<p class="mb-2 small text-muted">ติดต่อฝ่ายสนับสนุนลูกค้า</p>
						<p class="mb-0">
							<i class="fas fa-envelope me-2"></i>support@campingstore.com <span
								class="mx-2">|</span> <i class="fas fa-phone me-2"></i>02-123-4567
						</p>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>
	<!-- เพิ่มก่อน </body> -->
	<script>
		<c:if test="${not empty success and empty verifiedUser}">
		alert('รีเซตรหัสผ่านสำเร็จ! กรุณาเข้าสู่ระบบด้วยรหัสผ่านใหม่');
		window.location.href = '${pageContext.request.contextPath}/login';
		</c:if>
	</script>
</body>
</html>