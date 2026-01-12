<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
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

.avatar-circle {
	width: 40px;
	height: 40px;
	background-color: #ffe0b2;
	color: #e65100;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: 600;
	cursor: pointer;
}

/* Dashboard Content Styling */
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

/* Table Styling */
.table {
	vertical-align: middle;
}

.table th {
	font-weight: 600;
	color: var(--text-gray);
	border-bottom-width: 1px;
}

.thumb-blue {
	background-color: #4dabf7;
}

.thumb-purple {
	background-color: #9c36b5;
}

.thumb-gray {
	background-color: #adb5bd;
}

.video-info {
	display: flex;
	gap: 1rem;
}

.video-title {
	font-weight: 600;
	margin-bottom: 0.25rem;
	display: block;
	text-decoration: none;
	color: #333;
}

.video-desc {
	font-size: 0.85rem;
	color: var(--text-gray);
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.action-btn {
	color: var(--text-gray);
	padding: 0.4rem;
	border-radius: 50%;
	transition: background 0.2s;
}

.action-btn:hover {
	background-color: #f0f0f0;
	color: #333;
}

/* Form Styling */
.form-section-title {
	font-weight: 600;
	color: #495057;
	margin-bottom: 1rem;
	padding-bottom: 0.5rem;
	border-bottom: 1px solid #eee;
}

/* Template Separator (Only for demo purpose) */
.template-separator {
	margin: 4rem 0;
	border-top: 2px dashed #ccc;
	position: relative;
}

.template-separator span {
	position: absolute;
	top: -12px;
	left: 50%;
	transform: translateX(-50%);
	background: var(--bg-light);
	padding: 0 1rem;
	color: #666;
	font-weight: bold;
	font-size: 0.9rem;
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<div class="container py-4">
		<div id="dashboard-view">
			<div class="d-flex justify-content-between align-items-center mb-4">
				<h2 class="page-title m-0">Nội dung của kênh</h2>
				<a href="editor/video-form" class="btn btn-primary px-4 py-2"> <i
					class="bi bi-plus-lg me-1"></i> Thêm Video
				</a>
			</div>

			<div class="content-card">
				<div class="table-responsive">
					<table class="table table-hover">
						<thead>
							<tr>
								<th style="width: 45%;">Video</th>
								<th>Ngày tạo</th>
								<th class="text-center">Lượt Xem</th>
								<th class="text-center">Trạng thái</th>
								<th class="text-end">Hành động</th>
							</tr>
						</thead>
						<tbody>
							<!-- Item 1 -->
							<c:forEach items="${list}" var="video">
								<tr>
									<td>
										<div class="video-info">
											<img src="${pageContext.request.contextPath}/images/${video.poster}" style="width:120px; height:68px;">
											<div>
												<a href="#" class="video-title text-truncate" style="max-width: 200px">${video.title}</a>
												<div class="video-desc">${video.desc}</div>
											</div>
										</div>
									</td>
									<td>${video.createAt}</td>
									<td class="text-center">${video.viewCount}</td>
									<td class="text-center">
										<c:choose>
											<c:when test="${video.status == 1}">
												Đã gửi duyệt
											</c:when>
											<c:when test="${video.status == 2}">
												Công khai
											</c:when>
											<c:when test="${video.status == 3}">
												Đã bị ẩn
											</c:when>
											<c:when test="${video.status == 4}">
												Đã bị từ chối
											</c:when>
											<c:otherwise>
												Bản Nháp
											</c:otherwise>																						
										</c:choose>
									</td>
									<td class="text-end">
										<a href="${pageContext.request.contextPath}/editor/video-form?id=${video.id}" class="action-btn" title="Chỉnh sửa">
											<i class="fa-solid fa-pen-to-square"></i>
										</a> 
										<c:if test="${video.status == 0 || video.status == 1 ||  video.status == 4}">
											<a href="${pageContext.request.contextPath}/editor/delete?id=${video.id}" onclick="confirm('Bạn Có Muốn Xóa Video Này')" class="action-btn text-danger" title="Xóa">
												<i class="bi bi-trash-fill"></i>
											</a>
										</c:if>
										<c:if test="${video.status == 2 || video.status == 3}">
										    <form action="${pageContext.request.contextPath}/editor"
										          method="post" class="d-inline">
										        <input type="hidden" name="id" value="${video.id}">
										        <input type="hidden" name="status" value="${video.status == 2 ? 3 : 2}">
										
										        <button type="submit"
										            class="btn btn-outline-${video.status == 2 ? 'danger' : 'success'} btn-sm">
										            <i class="fa-solid fa-eye${video.status == 2 ? '-slash' : ''}"></i>
										            ${video.status == 2 ? 'Ẩn' : 'Công khai'}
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