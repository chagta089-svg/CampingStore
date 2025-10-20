<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>สมัครสมาชิก - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/css/register.css">
</head>
<body>
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-8">
				<div class="card">
					<div class="card-header">
						<h4 class="text-center">สมัครสมาชิก</h4>
					</div>
					<div class="card-body">
						<!-- Error Message -->
						<c:if test="${not empty error}">
							<div class="alert alert-danger" role="alert">
								<c:out value="${error}" />
							</div>
						</c:if>

						<form action="${pageContext.request.contextPath}/register"
							method="post" id="registerForm">
							<div class="row">
								<div class="col-md-6">
									<div class="mb-3">
										<label for="username" class="form-label">ชื่อผู้ใช้</label> <input
											type="text" class="form-control" id="username"
											name="username" minlength="4" maxlength="20" required
											placeholder="ตัวอักษร 4-20 ตัว">
									</div>
									<div class="mb-3">
										<label for="password" class="form-label">รหัสผ่าน</label> <input
											type="password" class="form-control" id="password"
											name="password" minlength="6" required
											placeholder="อย่างน้อย 6 ตัวอักษร">
									</div>
									<div class="mb-3">
										<label for="confirmPassword" class="form-label">ยืนยันรหัสผ่าน</label>
										<input type="password" class="form-control"
											id="confirmPassword" name="confirmPassword" required
											placeholder="กรอกรหัสผ่านอีกครั้ง"> <small
											class="text-danger d-none" id="passwordError">รหัสผ่านไม่ตรงกัน</small>
									</div>
								</div>
								<div class="col-md-6">
									<div class="mb-3">
										<label for="fullname" class="form-label">ชื่อ-นามสกุล</label>
										<input type="text" class="form-control" id="fullname"
											name="fullname" required placeholder="ชื่อจริง นามสกุล">
									</div>
									<div class="mb-3">
										<label for="email" class="form-label">อีเมล</label> <input
											type="email" class="form-control" id="email" name="email"
											pattern="[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"
											title="กรุณากรอกอีเมลให้ถูกต้อง" required
											placeholder="example@email.com">
									</div>
									<div class="mb-3">
										<label for="phone" class="form-label">โทรศัพท์</label> <input
											type="tel" class="form-control" id="phone" name="phone"
											pattern="[0-9]{9,10}"
											title="กรุณากรอกเบอร์โทรศัพท์ 9-10 หลัก" required
											placeholder="0812345678">
									</div>
								</div>
							</div>
							<div class="mb-3">
								<label for="address" class="form-label">ที่อยู่</label>
								<textarea class="form-control" id="address" name="address"
									rows="3" placeholder="ที่อยู่สำหรับจัดส่งสินค้า (ไม่บังคับ)"></textarea>
							</div>
							<button type="submit" class="btn btn-primary w-100">สมัครสมาชิก</button>
						</form>

						<div class="text-center">
							<p>
								มีบัญชีอยู่แล้ว? <a
									href="${pageContext.request.contextPath}/login">เข้าสู่ระบบ</a>
							</p>
							<a href="${pageContext.request.contextPath}/">←
								กลับสู่หน้าหลัก</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script>
		// Password validation
		document.getElementById('registerForm').addEventListener(
				'submit',
				function(e) {
					const password = document.getElementById('password').value;
					const confirmPassword = document
							.getElementById('confirmPassword').value;
					const passwordError = document
							.getElementById('passwordError');

					if (password !== confirmPassword) {
						e.preventDefault();
						passwordError.classList.remove('d-none');
						document.getElementById('confirmPassword').classList
								.add('is-invalid');
						document.getElementById('confirmPassword').focus();
						return false;
					} else {
						passwordError.classList.add('d-none');
						document.getElementById('confirmPassword').classList
								.remove('is-invalid');
					}
				});

		// Real-time password match check
		document.getElementById('confirmPassword').addEventListener(
				'input',
				function() {
					const password = document.getElementById('password').value;
					const confirmPassword = this.value;
					const passwordError = document
							.getElementById('passwordError');

					if (confirmPassword && password !== confirmPassword) {
						passwordError.classList.remove('d-none');
						this.classList.add('is-invalid');
					} else {
						passwordError.classList.add('d-none');
						this.classList.remove('is-invalid');
					}
				});

		// Phone number formatting (auto add dash)
		document.getElementById('phone').addEventListener('input', function(e) {
			let value = e.target.value.replace(/\D/g, '');
			if (value.length > 10) {
				value = value.slice(0, 10);
			}
			e.target.value = value;
		});
	</script>

</body>
</html>