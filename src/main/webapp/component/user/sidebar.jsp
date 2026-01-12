<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VENLDORA</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
	rel="stylesheet">
</head>
<style>
body {
	background-color: #f9f9f9; /* Nền xám rất nhạt sang trọng */
	font-family: 'Inter', sans-serif;
	padding-top: 70px; /* Trừa chỗ cho Header cố định */
}

.navbar {
	height: 65px;
	background-color: #ffffff;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.brand-logo {
	font-weight: 800;
	font-size: 1.5rem;
	background: linear-gradient(45deg, #6f42c1, #0d6efd);
	/* Gradient Tím - Xanh */
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	display: flex;
	align-items: center;
	gap: 10px;
}

.search-bar-container {
	max-width: 600px;
	width: 100%;
}

.search-input {
	border-radius: 20px 0 0 20px;
	border: 1px solid #ced4da;
	border-right: none;
	background-color: #f8f9fa;
}

.search-btn {
	border-radius: 0 20px 20px 0;
	border: 1px solid #ced4da;
	border-left: none;
	background-color: #f1f3f4;
	color: #555;
}

.search-btn:hover {
	background-color: #e2e6ea;
}

.btn-login {
	border-radius: 20px;
	padding: 6px 20px;
	font-weight: 600;
}
</style>
<body>
	<nav class="navbar navbar-expand fixed-top px-3">
		<div class="container-fluid">
			<a class="navbar-brand brand-logo" href="home"> <img alt=""
				src="${pageContext.request.contextPath}/images/logo2.png" style="width: 200px;">
			</a>

			<div class="d-none d-md-flex justify-content-center flex-grow-1 mx-4">
			    <form class="input-group search-bar-container" action="${pageContext.request.contextPath}/search" method="post">
			        <input type="text" name="keyword" class="form-control search-input"
			            placeholder="Tìm Kiếm" value="${searchKeyword != null ? searchKeyword : ''}">
			        <button class="btn search-btn" type="submit">
			            <i class="fa-solid fa-magnifying-glass"></i>
			        </button>
			    </form>
			</div>
			
			<c:if test="${sessionScope.user == null}">
				<a href="login" style="text-decoration: none;">
					<div class="d-flex align-items-center">
						<button class="btn btn-outline-primary btn-login">
							<i class="fa-regular fa-circle-user me-2"></i>${sessionScope.user!= null? sessionScope.user.name :"Đăng Nhập"}
					</button>
				</div>
			</a>	
			</c:if>
			
			<c:if test="${sessionScope.user != null}">
			    <div class="dropdown dropstart">
			        <button 
			            class="btn btn-outline-primary btn-login d-flex align-items-center" 
			            type="button"
			            data-bs-toggle="dropdown"
			            aria-expanded="false">
			
			            <i class="fa-regular fa-circle-user me-2"></i>
			            ${sessionScope.user.name}
			        </button>
					<c:if test="${sessionScope.user.role == 1}">
			        	<ul class="dropdown-menu btn-login">
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/">Thông tin cá nhân</a></li>
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/repassword">Đổi mật khẩu</a></li>
				            <li><hr class="dropdown-divider"></li>
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Đăng xuất</a></li>
				        </ul>
			        </c:if>
			        <c:if test="${sessionScope.user.role == 2}">
			        	<ul class="dropdown-menu btn-login">
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">Thông tin cá nhân</a></li>
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/editor">Kênh của bạn</a></li>
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/repassword">Đổi mật khẩu</a></li>
				            <li><hr class="dropdown-divider"></li>
				            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Đăng xuất</a></li>
				        </ul>
			        </c:if>
			    </div>
			</c:if>
	
		</div>
	</nav>	
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>