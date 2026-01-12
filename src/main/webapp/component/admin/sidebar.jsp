<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
</head>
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
<body>
	<div class="sidebar d-flex flex-column">
		<div class="sidebar-brand">
			<a class="navbar-brand brand-logo" href=""> <img alt=""
				src="${pageContext.request.contextPath}/images/logo2.png"
				style="width: 200px;">
			</a>
		</div>

		<!-- MENU CHÍNH -->
		<div class="nav flex-column nav-pills mt-3" id="v-pills-tab"
			role="tablist" aria-orientation="vertical">
			<!-- 1. Dashboard -->
			<a href="${pageContext.request.contextPath}/admin"
				class="nav-link text-start" id="v-pills-categories-tab"
				type="button" role="tab"><i class="bi bi-grid-1x2-fill"></i>
				Dashboard</a>
			<!-- 2. Users -->
			<a href="${pageContext.request.contextPath}/admin/user"
				class="nav-link text-start" id="v-pills-categories-tab"
				type="button" role="tab"><i class="bi bi-people-fill"></i> Quản
				lý Tài khoản</a>
			<!-- 3. Videos -->
			<a href="${pageContext.request.contextPath}/admin/video"
				class="nav-link text-start" id="v-pills-categories-tab"
				type="button" role="tab"><i class="bi bi-collection-play-fill"></i>
				Quản lý Video</a>
			<!-- 4. Categories (MỚI THÊM) -->
			<a href="${pageContext.request.contextPath}/admin/category"
				class="nav-link text-start" id="v-pills-categories-tab"
				type="button" role="tab"><i class="bi bi-tags-fill"></i> Quản lý
				Danh mục</a>
		</div>

		<div class="mt-auto">
			<a href="${pageContext.request.contextPath}/logout" class="nav-link text-secondary text-start"> <i
				class="bi bi-box-arrow-left"></i> Đăng xuất
			</a>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>
</body>
</html>