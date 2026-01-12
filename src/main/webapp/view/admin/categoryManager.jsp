<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản lý Danh mục</title>
</head>
<body>
	<jsp:include page="/component/admin/sidebar.jsp"></jsp:include>
	<div class="main-content">
		<jsp:include page="/component/admin/headers.jsp"></jsp:include>

		<div class="container-fluid p-0">
			<div class="justify-content-between align-items-center mb-4">
				<h5 class="fw-bold m-0">Danh sách Danh mục</h5>
				<div class="card-body">
					<label class="text-success">${message}</label> <label
						class="text-danger">${error}</label>
					<div class="d-flex">
						<form
							action="${cat != null ? pageContext.request.contextPath.concat('/admin/category/edit')
												: pageContext.request.contextPath.concat('/admin/category')}"
							method="post" class="d-flex align-items-center">
							<label>ID:</label>
							<div class="me-3">
								<input type="text" class="form-control" id="id" name="id"
									readonly value="${cat.id == null ? 0 : cat.id}">
							</div>
							<label>Tên Danh Mục:</label>
							<div class="me-3">
								<input type="text" class="form-control" id="name" name="name"
									placeholder="Tên loại" value="${cat.name}"> <small
									class="text-danger">${bean.error.errName}</small>
							</div>
							<button
								class="btn btn-primary d-flex align-items-center gap-2 me-3">
								<i class="bi bi-plus-lg"></i>${cat.id > 0 ? 'Cập nhật' : 'Thêm mới'}
							</button>
						</form>

						<a href="${pageContext.request.contextPath}/admin/category"
							class="btn btn-outline-dark d-flex align-items-center gap-2">
							<i class="bi bi-plus-lg"></i>Làm mới
						</a>
					</div>
				</div>
			</div>

			<div class="card border-0 shadow-sm">
				<div class="table-responsive">
					<table class="table table-hover align-middle mb-0">
						<thead class="bg-light">
							<tr>
								<th class="ps-4" style="width: 50px;">ID</th>
								<th style="width: 200px;">Tên danh mục</th>
								<th class="text-end pe-4" style="width: 150px;">Hành động</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach items="${list}" var="cat">
								<tr>
									<td class="ps-4 text-muted">${cat.id}</td>
									<td class="fw-bold">${cat.name}</td>
									<td class="text-end pe-4">
										<div class="btn-group">
											<a class="btn btn-light btn-sm text-primary"
												href="${pageContext.request.contextPath}/admin/category/edit?id=${cat.id}">
												<i class="bi bi-pencil-square"></i>											
											</a>
												<a class="btn btn-light btn-sm text-danger" data-bs-toggle="modal" data-bs-target="#confirmDelete${cat.id}"
													href="${pageContext.request.contextPath}/admin/category">
													<i class="bi bi-trash"></i>
												</a>
										</div>
									</td>
								</tr>
								<div class="modal fade" id="confirmDelete${cat.id}"
									tabindex="-1">
									<div class="modal-dialog">
										<div class="modal-content">
											<div class="modal-header bg-danger text-white">
												<h5 class="modal-title">Xác nhận xoá</h5>
											</div>
											<div class="modal-body">
												Bạn có chắc chắn muốn xoá danh mục <b>${cat.name}</b>?
											</div>
											<div class="modal-footer">
												<button class="btn btn-secondary" data-bs-dismiss="modal">Huỷ</button>
												<a
													href="${pageContext.request.contextPath}/admin/category/delete?id=${cat.id}"
													class="btn btn-danger">Xoá</a>
											</div>
										</div>
									</div>
								</div>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>

		</div>
	</div>
</body>
</html>