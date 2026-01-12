	<%@ page language="java" contentType="text/html; charset=UTF-8"
		pageEncoding="UTF-8"%>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
	<!DOCTYPE html>
	<html>
	<head>
	<meta charset="UTF-8">
	<title>Đổi Mật khẩu</title>
	<link
		href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
		rel="stylesheet"
		integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
		crossorigin="anonymous">
	</head>
	<style>
	.main-content {
		margin-left: 90px;
		/* Căn giữa theo chiều dọc và ngang */
		min-height: calc(100vh - 70px);
		display: flex;
		align-items: center;
		justify-content: center;
		padding: 20px;
	}
	
	.login-card {
		background-color: #dbdbdb; /* Màu xám nền form */
		width: 100%;
		max-width: 600px;
		border-radius: 20px;
		padding: 50px 40px;
		text-align: center;
		box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
	}
	
	/* Logo trong form Login */
	.login-logo-wrapper {
		display: flex;
		align-items: center;
		justify-content: center;
		gap: 15px;
		margin-bottom: 20px;
	}
	
	.login-brand-name {
		font-size: 2.2rem;
		font-weight: 700;
		color: #222;
		letter-spacing: 1px;
	}
	
	.login-title {
		font-size: 2rem;
		font-weight: 400;
		color: #000;
		margin-bottom: 40px;
	}
	
	/* Inputs */
	.form-control-lg {
		border-radius: 10px;
		border: none;
		padding: 15px 20px;
		font-size: 1.1rem;
		margin-bottom: 5px; /* Giảm margin để chừa chỗ cho lỗi */
		background-color: #ffffff;
		box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
	}
	
	.form-group {
		margin-bottom: 20px;
		text-align: left; /* Căn trái để text lỗi thẳng hàng */
	}
	
	.form-control-lg:focus {
		box-shadow: 0 0 0 4px rgba(106, 125, 243, 0.25);
	}
	
	/* Footer Links */
	.form-footer {
		display: flex;
		justify-content: space-between;
		font-size: 1rem;
		font-weight: 500;
		padding: 0 10px;
		margin-top: 20px;
	}
	
	.form-footer a {
		color: #222;
		text-decoration: underline;
	}
	
	.form-footer a:hover {
		color: #6a7df3;
	}
	</style>
	<body>
		<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
		<jsp:include page="/component/user/headers.jsp"></jsp:include>
		<div class="main-content">
			<div class="login-card">
				<div class="login-logo-wrapper">
					<img alt=""
						src="${pageContext.request.contextPath}/images/logo2.png"
						style="width: 300px;">
				</div>
				<h2 class="login-title">Đổi Mật Khẩu</h2>
	
				<c:if test="${not empty message}">
					<div class="alert alert-info mb-4">${message}</div>
				</c:if>
				<c:if test="${not empty error}">
					<div class="alert alert-danger mb-4">${error}</div>
				</c:if>
	
				<form action="${pageContext.request.contextPath}/repassword" method="POST">
					<div class="form-group">
						<label class="form-label">Mật khẩu cũ:</label>
						<input type="password" class="form-control form-control-lg"
							name="password" value="${bean.password}" placeholder="Mật khẩu cũ">
						<small class="text-danger ps-2">${bean.error.errorPassWord} ${falsePass}</small>
					</div>
					<div class="form-group">
						<label class="form-label">Mật khẩu mới:</label>
						<input type="password" class="form-control form-control-lg"
							name="newPassWord" value="${bean.newPassWord}" placeholder="Mật khẩu mới">
						<small class="text-danger ps-2">${bean.error.errorNewPassWord}</small>
					</div>
					<div class="form-group">
						<label class="form-label">Xác nhận mật khẩu mới:</label>
						<input type="password" class="form-control form-control-lg"
							name="reNewPass" value="${bean.reNewPass}" placeholder="Xác nhận mật khẩu mới">
						<small class="text-danger ps-2">${bean.error.errorReNewPass}</small>
					</div>
	
					<button type="submit" class="btn btn-primary w-100">Đổi Mật Khẩu</button>
				</form>
	
			</div>
		</div>
		<c:if test="${not empty nextUrl}">
			<script>
				setTimeout( function() {
					window.location.href = "${nextUrl}";	
				}, 1000);
			</script>
		</c:if>
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
			integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
			crossorigin="anonymous">
		</script>
	</body>
	</html>