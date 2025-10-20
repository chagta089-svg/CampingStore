<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - Camping Store</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/admin-dashboard.css">
<style>
    .modal-backdrop {
        z-index: 1040;
    }
    .modal {
        z-index: 1050;
    }
    .btn-stock-manage {
        transition: all 0.2s ease;
    }
    .btn-stock-manage:hover {
        transform: translateY(-1px);
    }
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">🏕️
				Camping Store - Admin</a>
			<div class="navbar-nav ms-auto">
				<a class="nav-link" href="${pageContext.request.contextPath}/">หน้าหลัก</a>
				<span class="navbar-text">สวัสดี, <c:out
						value="${sessionScope.user.fullname}" /></span> 
				<a class="nav-link" href="${pageContext.request.contextPath}/logout">ออกจากระบบ</a>
			</div>
		</div>
	</nav>

	<div class="container-fluid mt-4">
		<h2>Admin Dashboard</h2>

		<div class="row">
			<div class="col-md-3">
				<div class="card text-white bg-primary">
					<div class="card-body">
						<h5 class="card-title">ผู้ใช้ทั้งหมด</h5>
						<p class="card-text display-6">
							<c:out value="${users.size()}" />
						</p>
					</div>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card text-white bg-success">
					<div class="card-body">
						<h5 class="card-title">สินค้าทั้งหมด</h5>
						<p class="card-text display-6">
							<c:out value="${products.size()}" />
						</p>
					</div>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card text-white bg-warning">
					<div class="card-body">
						<h5 class="card-title">ออร์เดอร์ทั้งหมด</h5>
						<p class="card-text display-6">
							<c:out value="${orders.size()}" />
						</p>
					</div>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card text-white bg-info">
					<div class="card-body">
						<h5 class="card-title">จัดการระบบ</h5>
						<p>ด้านล่างนี้</p>
					</div>
				</div>
			</div>
		</div>

		<div class="card mt-4">
			<div class="card-header">
				<h5>ผู้ใช้ทั้งหมด</h5>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-striped">
						<thead>
							<tr>
								<th>ID</th>
								<th>ชื่อผู้ใช้</th>
								<th>ชื่อ-นามสกุล</th>
								<th>อีเมล</th>
								<th>บทบาท</th>
								<th>การจัดการ</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="u" items="${users}">
								<tr>
									<td><c:out value="${u.userid}" /></td>
									<td><c:out value="${u.username}" /></td>
									<td><c:out value="${u.fullname}" /></td>
									<td><c:out value="${u.email}" /></td>
									<td><span
										class="badge ${u.role == 'ADMIN' ? 'bg-danger' : 'bg-primary'}"><c:out
												value="${u.role}" /></span></td>
									<td>
										<form
											action="${pageContext.request.contextPath}/admin/user/role"
											method="post" class="d-inline">
											<input type="hidden" name="userId" value="${u.userid}">
											<select name="role"
												class="form-select form-select-sm d-inline"
												style="width: auto;" onchange="this.form.submit()">
												<option value="USER" ${u.role == 'USER' ? 'selected' : ''}>USER</option>
												<option value="ADMIN" ${u.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
											</select>
										</form>
										<form
											action="${pageContext.request.contextPath}/admin/user/delete"
											method="post" class="d-inline">
											<input type="hidden" name="userId" value="${u.userid}">
											<button type="submit" class="btn btn-sm btn-danger"
												onclick="return confirm('ยืนยันการลบผู้ใช้?')">ลบ</button>
										</form>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>

		<div class="card mt-4">
			<div class="card-header">
				<h5>สินค้าทั้งหมด</h5>
				<button class="btn btn-primary btn-sm" data-bs-toggle="modal"
					data-bs-target="#addProductModal">+ เพิ่มสินค้า</button>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-striped">
						<thead>
							<tr>
								<th>ID</th>
								<th>ชื่อสินค้า</th>
								<th>ราคา</th>
								<th>ประเภท</th>
								<th>สต็อก</th>
								<th>การจัดการ</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="p" items="${products}">
								<tr>
									<td><c:out value="${p.productId}" /></td>
									<td><c:out value="${p.productName}" /></td>
									<td>฿<fmt:formatNumber value="${p.price}"
											pattern="#,##0.00" /></td>
									<td><c:out value="${p.productType.typeName}" /></td>
									<td><span
										class="badge ${not empty p.stocks && p.stocks[0].qty > 0 ? 'bg-success' : 'bg-danger'}">
											<c:out value="${not empty p.stocks ? p.stocks[0].qty : '0'}" />
											ชิ้น
									</span></td>
									<td>
										<!-- เปลี่ยนเป็นใช้ JavaScript แทน data-bs-toggle -->
										<button class="btn btn-sm btn-info btn-stock-manage" 
											data-product-id="${p.productId}"
											data-product-name="${p.productName}"
											data-current-stock="${not empty p.stocks ? p.stocks[0].qty : '0'}">
											จัดการสต็อก
										</button>
										<form
											action="${pageContext.request.contextPath}/admin/product/delete"
											method="post" class="d-inline">
											<input type="hidden" name="productId" value="${p.productId}">
											<button type="submit" class="btn btn-sm btn-danger"
												onclick="return confirm('ยืนยันการลบสินค้า?')">ลบ</button>
										</form>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>

	<!-- Modal สำหรับเพิ่มสินค้า -->
	<div class="modal fade" id="addProductModal" tabindex="-1" aria-labelledby="addProductModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="addProductModalLabel">เพิ่มสินค้าใหม่</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<form action="${pageContext.request.contextPath}/admin/product/add" method="post">
					<div class="modal-body">
						<div class="mb-3">
							<label class="form-label">ชื่อสินค้า</label>
							<input type="text" class="form-control" name="productName" required>
						</div>
						<div class="mb-3">
							<label class="form-label">ราคา</label>
							<input type="number" class="form-control" name="price" step="0.01" min="0" required>
						</div>
						<div class="mb-3">
							<label class="form-label">คำอธิบาย</label>
							<textarea class="form-control" name="description" rows="3"></textarea>
						</div>
						<div class="mb-3">
							<label class="form-label">ประเภทสินค้า</label>
							<select class="form-select" name="productTypeId" required>
								<option value="">เลือกประเภทสินค้า</option>
								<c:forEach var="pt" items="${productTypes}">
									<option value="${pt.productTypeid}">${pt.typeName}</option>
								</c:forEach>
							</select>
						</div>
						<div class="mb-3">
							<label class="form-label">จำนวนสต็อกเริ่มต้น</label>
							<input type="number" class="form-control" name="stockQuantity" value="0" min="0" required
								oninput="this.value = this.value.slice(0, 9)">
						</div>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">ปิด</button>
						<button type="submit" class="btn btn-primary">เพิ่มสินค้า</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<!-- Modal เดียวสำหรับจัดการสต็อก -->
	<div class="modal fade" id="stockManagementModal" tabindex="-1" aria-labelledby="stockManagementModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="stockManagementModalLabel">จัดการสต็อกสินค้า</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<form action="${pageContext.request.contextPath}/admin/stock/update" method="post">
					<div class="modal-body">
						<input type="hidden" name="productId" id="modalProductId">
						<div class="mb-3">
							<label class="form-label">ชื่อสินค้า</label>
							<input type="text" class="form-control" id="modalProductName" readonly>
						</div>
						<div class="mb-3">
							<label for="modalStockQuantity" class="form-label">จำนวนสต็อกใหม่</label>
							<input type="number" class="form-control" id="modalStockQuantity" 
								name="quantity" min="0" required>
						</div>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">ปิด</button>
						<button type="submit" class="btn btn-primary">อัพเดทสต็อก</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		document.addEventListener('DOMContentLoaded', function() {
			// สร้าง Modal instance
			const stockModal = new bootstrap.Modal(document.getElementById('stockManagementModal'));
			
			// จัดการปุ่มจัดการสต็อกทั้งหมด
			const stockButtons = document.querySelectorAll('.btn-stock-manage');
			
			stockButtons.forEach(button => {
				button.addEventListener('click', function() {
					const productId = this.getAttribute('data-product-id');
					const productName = this.getAttribute('data-product-name');
					const currentStock = this.getAttribute('data-current-stock');
					
					console.log('Opening stock modal for:', productName, 'ID:', productId, 'Stock:', currentStock);
					
					// เติมข้อมูลลงใน Modal
					document.getElementById('modalProductId').value = productId;
					document.getElementById('modalProductName').value = productName;
					document.getElementById('modalStockQuantity').value = currentStock;
					
					// อัพเดท title
					document.getElementById('stockManagementModalLabel').textContent = 'จัดการสต็อก: ' + productName;
					
					// แสดง Modal
					stockModal.show();
				});
			});
			
			// ป้องกันการ submit form โดยไม่ได้ตั้งใจ
			document.querySelectorAll('form').forEach(form => {
				form.addEventListener('submit', function(e) {
					const submitter = e.submitter;
					if (submitter && submitter.getAttribute('type') === 'submit') {
						return true;
					}
				});
			});
			
			// แสดง Modal เพิ่มสินค้าถ้ามี error
			<c:if test="${not empty error}">
				const addProductModal = new bootstrap.Modal(document.getElementById('addProductModal'));
				addProductModal.show();
			</c:if>
		});
	</script>
</body>
</html>