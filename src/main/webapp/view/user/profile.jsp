<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thông tin cá nhân</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<style>
/* Giữ nguyên CSS của bạn */
.main-content {
	margin-left: 90px;
	padding: 40px 20px;
	display: flex;
	justify-content: center;
}

.profile-card {
	background-color: #dbdbdb;
	border-radius: 20px;
	padding: 40px 50px;
	width: 100%;
	max-width: 900px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.page-heading {
	text-align: center;
	font-size: 1.8rem;
	font-weight: 500;
	margin-bottom: 40px;
	color: #222;
}

.avatar-section {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: flex-start;
	padding-top: 10px;
}

.profile-pic {
	width: 180px;
	height: 180px;
	border-radius: 50%;
	object-fit: cover;
	border: 4px solid #fff;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	margin-bottom: 20px;
}

.form-group {
	margin-bottom: 20px;
}

.form-label {
	font-weight: 500;
	font-size: 1.1rem;
	color: #222;
	margin-bottom: 8px;
}

.custom-input {
	border-radius: 15px;
	border: none;
	padding: 12px 20px;
	font-size: 1.1rem;
	background-color: #ffffff;
	box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.05);
}

.custom-input:focus {
	box-shadow: 0 0 0 3px rgba(111, 66, 193, 0.2);
	outline: none;
}
</style>
</head>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<jsp:include page="/component/user/headers.jsp"></jsp:include>

	<div class="main-content">
		<div class="profile-card bg-primary">	
			<form action="${pageContext.request.contextPath}/profile" 
				  method="POST" 
				  enctype="multipart/form-data">
				
				<input type="hidden" name="id" value="${user.id}">

				<div class="row">
					<div class="col-md-4 avatar-section bg-dark rounded-top">
						<img src="${pageContext.request.contextPath}/images/${user.avatar}"
							class="profile-pic mt-5" id="avatarPreview">
						
						<input type="file" id="image" name="avatar" accept="image/*" class="d-none" value="${user.avatar}">
						
						<button type="button" class="btn btn-primary w-50"
							onclick="document.getElementById('image').click()">
							Đổi ảnh
						</button>

						<c:if test="${sessionScope.user.role == 2}">
							<a href="editor" class="btn btn-outline-primary mt-3">Chuyển đến kênh của bạn</a>
						</c:if>
						<a href="repassword" class="btn btn-outline-warning mt-3">Đổi mật khẩu</a>
					</div>

					<div class="col-md-8 ps-md-5 mt-4 mt-md-0 bg-light p-3 rounded-top">
						<h2 class="page-heading text-center"><i class="fa-solid fa-address-card"></i> Thông tin cá nhân</h2>
						
						<c:if test="${not empty message}">
							<div class="alert alert-info text-center">${message}</div>
						</c:if>
						<c:if test="${not empty error}">
							<div class="alert alert-danger text-center">${error}</div>
						</c:if>

						<div class="form-group">
							<label class="form-label">Tên tài khoản:</label> 
							<input type="text" class="form-control custom-input" name="username"
								value="${user.username}" readonly> 
							<small class="text-danger">${bean.error.errUsername}</small>
						</div>

						<div class="form-group">
							<label class="form-label">Họ và tên:</label> 
							<input type="text" class="form-control custom-input" name="fullname"
								value="${user.name}"> 
							<small class="text-danger">${bean.error.errFullName}</small>
						</div>

						<div class="form-group">
							<label class="form-label">Email:</label> 
							<input type="email" class="form-control custom-input" name="email"
								value="${user.email}"> 
							<small class="text-danger">${bean.error.errEmail}</small>
						</div>

						<div class="form-group">
							<label class="form-label">SDT:</label> 
							<input type="text" class="form-control custom-input" name="phone"
								value="${user.phone}"> 
							<small class="text-danger">${bean.error.errPhone}</small>
						</div>

						<button type="submit" class="btn btn-primary w-100 mt-3">
							Cập nhật thông tin
						</button>
					</div>
				</div>
			</form>
			<c:if test="${user.role == 1}">
				<form action="${pageContext.request.contextPath}/profile" method="post">
					<div class="row bg-dark rounded-bottom">
						<div class="col-md-4 mb-3 ">
							<div class="text-center">
								<input type="hidden" name="id" value="${user.id}">
								<input type="hidden" name="status" value="${user.status == 1 ? 2 : 1}">
								<button type="submit" class="btn btn-outline-${user.status == 1 ? 'light' : 'danger'} btn-sm">${user.status == 1 ? 'Đăng ký trở thành editor' : 'Hủy đăng ký trở thành editor'}</button>									
							</div>		
						</div>
						<div class="col-md-8 ps-md-5 mt-4 mt-md-0">
							
						</div>
					</div>
				</form>
			</c:if>		
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>
	<script>
		image.onchange = () => avatarPreview.src = URL.createObjectURL(image.files[0]);
	</script>
</body>
</html>
