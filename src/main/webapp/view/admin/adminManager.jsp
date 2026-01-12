<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
	<jsp:include page="/component/admin/sidebar.jsp"></jsp:include>
	<div class="main-content">
		<!-- Header -->
		<jsp:include page="/component/admin/headers.jsp"></jsp:include>
		<!-- Tab Content Container -->
		<div class="container-fluid p-0">
			<div class="d-flex justify-content-between align-items-center mb-4">
				<h5 class="mb-0 fw-bold">Danh sách người dùng</h5>
			</div>
			<c:if test="${not empty sessionScope.message}">
				<div class="alert alert-primary">${message}</div>
				<c:remove var="message" scope="session"/>
			</c:if>
			<div class="table-responsive">
				<table class="table table-hover align-middle mb-0">
					<thead class="bg-light">
						<tr>
							<th class="ps-4">Thông tin User</th>
							<th>Vai trò</th>
							<th></th>
							<th>Trạng thái</th>
							<th class="text-end pe-4">Hành động</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach items="${list}" var="user">
							<tr>
								<td class="ps-4">
									<div class="d-flex align-items-center">
										<img src="${pageContext.request.contextPath}/images/${user.avatar}" class="avatar me-3">
										<div>
											<div class="fw-bold">${user.name}</div>
											<div class="text-muted small">${user.email}</div>
										</div>
									</div>
								</td>
								<td>
									<form action="${pageContext.request.contextPath}/admin/user" method="post">
										<div class="d-flex">
											<input type="hidden" name="id" value="${user.id}">
											<c:if test="${user.status == 2 }">
												<input type="hidden" name="status" value="1">
											</c:if>
											<select class="form-select form-select-sm w-auto me-2" name="role">
							                       <option value="2" ${user.role == 2 ? 'selected' : ''}>Editor</option>
							                       <option value="1" ${user.role == 1 ? 'selected' : ''}>User</option>
											</select>
											<button type="submit" class="btn btn-outline-primary btn-sm">Đổi</button>									
										</div>
									</form>
								</td>
								<td>
									<c:if test="${user.status == 2}">
									 	<span class="text-danger">Yêu cầu lên editor <i class="bi bi-exclamation-circle-fill"></i></span>									
									</c:if>
								</td>
								
								<td>
									<c:if test="${user.status == 1 || user.status == 0}">
										<span class="badge bg-success bg-opacity-10 ${user.status == 1 ? 'text-success' : 'text-danger' } rounded-pill">${user.status == 1 ? 'Hoạt động' : 'Tạm Khóa'}</span>
									</c:if>
									<c:if test="${user.status == 2}">
										<span class="badge bg-success bg-opacity-10 ${user.status == 1 ? 'text-success' : 'text-danger' } rounded-pill">${user.status == 1 ? 'Duyệt' : 'Chờ Duyệt'}</span>
									</c:if>
								</td>
								<td class="text-end pe-4"> 
									<c:if test="${user.status == 1 || user.status == 0}">
										<form action="${pageContext.request.contextPath}/admin/user" method="post">
											<input type="hidden" name="id" value="${user.id}">
											<input type="hidden" name="status" value="${user.status == 1 ? 0 : 1}">
											<button type="submit" class="btn btn-outline-${user.status == 1 ? 'danger' : 'success'} btn-sm" >
												<i class="bi bi-${user.status == 1 ? 'lock' : 'unlock'}"></i>${user.status == 1 ? 'Khóa' : 'Mở Khóa'}
											</button>										
										</form>
									</c:if>
									<c:if test="${user.status == 2}">							
										<form action="${pageContext.request.contextPath}/admin/user" method="post">
											<input type="hidden" name="id" value="${user.id}">
											<input type="hidden" name="status" value="${user.status == 2 ? 1 : 2}">
											<button type="submit" class="btn btn-outline-${user.status == 2 ? 'danger' : 'success'} btn-sm" >
												<i class="fa-solid fa-ban"></i>${user.status == 2 ? 'Từ Chối' : ''}
											</button>										
										</form>
									</c:if>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</body>
</html>