<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thêm Video Mới</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<style>
:root {
	--primary-color: #0d6efd;
	--bg-light: #f9f9f9;
	--text-gray: #606060;
}

body {
	font-family: 'Inter', sans-serif;
	background-color: var(--bg-light);
	color: #333;
}
/* Giữ nguyên CSS cũ của bạn */
.page-title {
	font-weight: 700;
	font-size: 1.5rem;
	margin-bottom: 1.5rem;
}

.content-card {
	background: #fff;
	border-radius: 8px;
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
	padding: 1.5rem;
}

.form-section-title {
	font-weight: 600;
	color: #495057;
	margin-bottom: 1rem;
	padding-bottom: 0.5rem;
	border-bottom: 1px solid #eee;
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
		<div class="container py-4" style="width: auto;">
		<div id="add-video-view">
			<div class="d-flex align-items-center mb-4">
				<a href="${pageContext.request.contextPath}/editor" class="btn btn-outline-secondary me-3"> 
					<i class="bi bi-arrow-left"></i>
				</a>
				<h2 class="page-title m-0">${video != null ? 'Chỉnh sửa video' : 'Thêm video mới'}</h2>
			</div>

			<c:if test="${not empty message}">
				<div class="alert alert-info mb-4">${message}</div>
			</c:if>

			<form action="${pageContext.request.contextPath}/editor/video-form"
				method="POST" enctype="multipart/form-data">

				<c:if test="${video != null}">
					<input type="hidden" name="id" value="${video.id}">
				</c:if>

				<div class="row g-4">
					<div class="col-lg-8">
						<div class="content-card h-100">
							<h5 class="form-section-title">Chi tiết Video</h5>

							<div class="mb-3">
								<label for="videoTitle" class="form-label fw-medium">Tiêu đề (bắt buộc)</label> 
								<input type="text" class="form-control"
									id="videoTitle" name="title" 
									value="${video != null ? video.title : bean.title}"
									placeholder="Nhập tiêu đề video..."> 
								<small class="text-danger">
									${bean != null ? bean.error.errTitle : ''}
								</small>
							</div>

							<div class="mb-3">
								<label for="videoDesc" class="form-label fw-medium">Mô tả</label>
								<textarea class="form-control ${not empty bean.error.errDesc ? 'is-invalid' : ''}" 
									id="videoDesc" rows="6" name="desc"
									placeholder="Mô tả chi tiết sẽ xuất hiện ở đây...">
									${video != null ? video.desc : bean.desc}
								</textarea>
								<small class="text-danger">${bean != null ? bean.error.errDesc : ''}</small>
							</div>

							<div class="row">
								<div class="d-flex">
									<div class="col-md-6 mb-3 me-5">
										<label for="videoCategory" class="form-label fw-medium">Danh mục</label> 
										<select class="form-select" id="videoCategory" name="category">
											<option value="0">Chọn danh mục</option>
											<c:forEach items="${list}" var="cat">
												<option value="${cat.id}" 
													<c:if test="${video != null && video.category.id == cat.id}">selected</c:if>>
													${cat.name}
												</option>
											</c:forEach>
										</select>
										<small class="text-danger">${bean != null ? bean.error.errCategory : ''}</small>
									</div>

									<div class="mb-3">
										<label class="form-label">Trạng thái</label>
										<div class="d-flex">
											<div class="form-check me-3">
											  <input name="status" value="1" class="form-check-input" type="radio" 
											  	id="radioDefault1" 
											  	<c:if test="${video != null ? video.status == 1 : true}">checked</c:if>>
											  <label class="form-check-label" for="radioDefault1">Gửi Duyệt</label>
											</div>
											<div class="form-check">
											  <input name="status" value="0" class="form-check-input" type="radio" id="radioDefault2" 
											  	<c:if test="${video != null && video.status == 0}">checked</c:if>>
											  <label class="form-check-label" for="radioDefault2">Bản Nháp</label>
											</div>								  	
										</div>
									</div>									
								</div>
							</div>
						</div>
					</div>

					<div class="col-lg-4">
						<div class="content-card mb-4">
							<h5 class="form-section-title">Đường dẫn video</h5>
							<div class="mb-3">
								<label class="form-label">Url Video</label> 
								<input name="url" type="text" class="form-control" 
									placeholder="https://youtu.be/...."
									value="${video != null ? video.url : bean.url}">
								<small class="text-danger">${bean != null ? bean.error.errVideo : ''}</small>
							</div>
						</div>

						<div class="content-card">
							<h5 class="form-section-title">Thumbnail (Ảnh thu nhỏ)</h5>
							<div class="mb-3">
								<label for="thumbFile" class="form-label text-muted small">Tải lên ảnh chất lượng cao</label> 
								<input class="form-control" type="file" id="image" name="image" accept="image/*"> 
								<small class="text-danger">${bean != null ? bean.error.errPoster : ''}</small>
							</div>
						</div>
					</div>
				</div>

				<div class="d-flex justify-content-end mt-4 gap-2">
					<a href="${pageContext.request.contextPath}/editor" class="btn btn-secondary px-4">Hủy bỏ</a>
					<button type="submit" class="btn btn-primary px-5">
						${video != null ? 'Cập nhật' : 'Đăng Video'}
					</button>
				</div>
			</form>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>