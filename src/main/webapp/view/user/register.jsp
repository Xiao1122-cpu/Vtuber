<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng Ký</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
</head>
<style>
.main-content {
	margin-left: 90px;
	min-height: calc(100vh - 70px);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 20px;
}

.register-card {
	background-color: #dbdbdb;
	width: 100%;
	max-width: 600px;
	border-radius: 20px;
	padding: 40px 40px;
	text-align: center;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
}

.logo-wrapper {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 15px;
	margin-bottom: 20px;
}

.page-title {
	font-size: 2rem;
	font-weight: 400;
	color: #000;
	margin-bottom: 30px;
}

/* Input Fields */
.form-control-lg {
	border-radius: 10px;
	border: none;
	padding: 15px 20px;
	font-size: 1.1rem;
	/* Giảm margin bottom của input để chừa chỗ cho text lỗi */
	margin-bottom: 5px;
	background-color: #ffffff;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
}

/* Wrapper cho mỗi input để căn chỉnh lỗi */
.form-group {
	margin-bottom: 20px;
	text-align: left; /* Căn trái để lỗi hiển thị thẳng hàng */
}

.form-control-lg:focus {
	box-shadow: 0 0 0 4px rgba(106, 125, 243, 0.25);
}

.link-login {
	color: #222;
	text-decoration: underline;
	font-weight: 500;
	font-size: 1rem;
	display: block;
	text-align: center;
	margin-top: 20px;
}

.link-login:hover {
	color: #6a7df3;
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<jsp:include page="/component/user/headers.jsp"></jsp:include>

	<div class="main-content bg-primary bg-opacity-10">
		<div class="register-card bg-light">
			<div class="logo-wrapper">
				<img alt=""
					src="${pageContext.request.contextPath}/images/logo2.png"
					style="width: 300px;">
			</div>
			<h2 class="page-title">Đăng Ký</h2>

			<c:if test="${not empty message}">
				<div class="alert alert-info mb-4">${message}</div>
			</c:if>

			<form action="${pageContext.request.contextPath}/register"
				method="POST">
				
				<div class="form-group">
					<label class="form-label">Họ và tên:</label>
					<input type="text" class="form-control form-control-lg"
						name="fullname" value="${bean.fullname}"
						placeholder="Họ và tên"> <small
						class="text-danger ps-2">${bean.error.errName}</small>
						
				</div>
				
				<div class="form-group">
					<label class="form-label">Tên tài khoản</label>
					<input type="text" class="form-control form-control-lg"
						name="username" value="${bean.username}"
						placeholder="Tên tài khoản"> <small
						class="text-danger ps-2">${bean.error.errUsername}</small>
						<small class="text-danger ps-2">${errDB.errName}</small>
				</div>
				
				<div class="form-group">
					<label class="form-label">Số điện thoại</label>
					<input type="text" class="form-control form-control-lg"
						name="phone" value="${bean.phone}"
						placeholder="Số điện thoại"> <small
						class="text-danger ps-2">${bean.error.errPhone}</small>
						<small class="text-danger ps-2">${errDB.errPhone}</small>
					</div>
				
				<div class="form-group">
					<label class="form-label">Email:</label>
					<input type="email" class="form-control form-control-lg"
						name="email" value="${bean.email}" placeholder="Email"> <small
						class="text-danger ps-2">${bean.error.errEmail}</small>
						<small class="text-danger ps-2">${errDB.errEmail}</small>
				</div>

				<div class="form-group">
					<label class="form-label">Mật khẩu:</label>
					<input type="password" class="form-control form-control-lg"
						name="password" value="${bean.password}" placeholder="Mật khẩu">
					<small class="text-danger ps-2">${bean.error.errPassword}</small>
				</div>
				
				<button type="submit" class="btn btn-primary w-100">Đăng Ký</button>
				<a href="login" class="link-login">Đã có tài khoản</a>
			</form>

		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>
</body>
</html>