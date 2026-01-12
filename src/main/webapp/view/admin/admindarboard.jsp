<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Panel - YouTube Clone (Bootstrap Only)</title>

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
body {
	background-color: #f8f9fa;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	overflow-x: hidden;
}

/* Sidebar Styles */
.sidebar {
	width: 250px;
	height: 100vh;
	background-color: white;
	position: fixed;
	left: 0;
	top: 0;
	border-right: 1px solid #dee2e6;
	z-index: 1000;
}

.sidebar-brand {
	height: 60px;
	display: flex;
	align-items: center;
	padding-left: 20px;
	color: #dc3545;
	font-weight: bold;
	font-size: 1.2rem;
	border-bottom: 1px solid #f0f0f0;
}

/* Tùy chỉnh Nav Pills của Bootstrap để giống Sidebar */
.nav-pills .nav-link {
	color: #495057;
	padding: 12px 20px;
	display: flex;
	align-items: center;
	gap: 10px;
	font-weight: 500;
	border-radius: 0;
	margin-bottom: 0;
}

.nav-pills .nav-link:hover {
	background-color: #f8f9fa;
	color: #dc3545;
}

.nav-pills .nav-link.active {
	background-color: #fef2f2;
	color: #dc3545;
	border-right: 3px solid #dc3545;
	border-radius: 0;
}

.main-content {
	margin-left: 250px;
	padding: 20px;
}

.header {
	background: white;
	padding: 15px 30px;
	margin: -20px -20px 30px -20px;
	border-bottom: 1px solid #dee2e6;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.stat-card {
	border: none;
	border-radius: 10px;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
	transition: transform 0.2s;
}

.stat-card:hover {
	transform: translateY(-5px);
}

.icon-box {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.5rem;
}

.avatar {
	width: 35px;
	height: 35px;
	border-radius: 50%;
	object-fit: cover;
}
</style>
</head>
<body>

	<!-- SIDEBAR NAVIGATION -->
	<jsp:include page="/component/admin/sidebar.jsp"></jsp:include>

	<!-- MAIN CONTENT AREA -->
	<div class="main-content">
		<!-- Header -->
		<jsp:include page="/component/admin/headers.jsp"></jsp:include>
		<!-- Tab Content Container -->
		<div class="tab-content" id="v-pills-tabContent">
			<!-- ===================== 1. DASHBOARD TAB ===================== -->
			<div class="tab-pane fade show active" id="v-pills-dashboard"
				role="tabpanel">
				<div class="row g-4 mb-4">
					<div class="col-md-4">
						<div class="card stat-card h-100 p-3">
							<div class="d-flex align-items-center">
								<div class="icon-box bg-primary bg-opacity-10 text-primary me-3">
									<i class="bi bi-people"></i>
								</div>
								<div>
									<p class="text-muted mb-0 small">Tổng tài khoản</p>
									<h3 class="fw-bold mb-0">${countUser}</h3>
								</div>
							</div>
						</div>
					</div>
					<div class="col-md-4">
						<div class="card stat-card h-100 p-3">
							<div class="d-flex align-items-center">
								<div class="icon-box bg-danger bg-opacity-10 text-danger me-3">
									<i class="bi bi-camera-video"></i>
								</div>
								<div>
									<p class="text-muted mb-0 small">Tổng video</p>
									<h3 class="fw-bold mb-0">${countVideo}</h3>
								</div>
							</div>
						</div>
					</div>
					
					<div class="col-md-4 cursor-pointer">
						<div class="card stat-card h-100 p-3">
							<div class="d-flex align-items-center">
								<div class="icon-box bg-success bg-opacity-10 text-success me-3">
									<i class="bi bi-tags"></i>
								</div>
								<div>
									<p class="text-muted mb-0 small">Danh mục</p>
									<h3 class="fw-bold mb-0">${countCategory}</h3>
								</div>
							</div>
						</div>
					</div>
				</div>

				<h5 class="mb-3 text-secondary">Truy cập nhanh</h5>
				<div class="row g-3">
					
					
					
					<div class="col-md-6">
						<a href="${pageContext.request.contextPath}/admin/user" class="text-decoration-none">
							<div class="btn btn-primary w-100 p-4 d-flex justify-content-between align-items-center shadow-sm border-0 bg-gradient" style="background: linear-gradient(45deg, #0d6efd, #0a58ca);">
								<span class="fs-5 fw-bold text-dark">
									<i class="bi bi-people me-2"></i> Quản lý Tài khoản
								</span> 
								<i class="bi bi-arrow-right-circle fs-4"></i>
							</div>
						</a>
					</div>
					<div class="col-md-6">
						<a href="${pageContext.request.contextPath}/admin/video" class="text-decoration-none">
							<div
								class="btn btn-danger w-100 p-4 d-flex justify-content-between align-items-center shadow-sm border-0 bg-gradient"
								style="background: linear-gradient(45deg, #dc3545, #b02a37);">
								<span class="fs-5 fw-bold text-dark"><i
									class="bi bi-collection-play me-2"></i> Quản lý Video</span> <i
									class="bi bi-arrow-right-circle fs-4"></i>
							</div>
						</a>
					</div>
				</div>
			</div>

			<!-- ===================== 2. USERS TAB ===================== -->

			<!-- ===================== 3. VIDEOS TAB ===================== -->
			
			<!-- ===================== 4. CATEGORIES TAB (MỚI) ===================== -->
		</div>
	</div>>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>