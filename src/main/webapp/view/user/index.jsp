<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Trang Chủ</title>
</head>
<style>
.main-content {
	margin-left: 90px; /* Đẩy nội dung sang phải để tránh Sidebar */
	padding: 20px;
}

/* Categories (Tags) */
.tags-wrapper {
	overflow-x: auto;
	white-space: nowrap;
	padding-bottom: 15px;
	margin-bottom: 10px;
	/* Ẩn thanh cuộn nhưng vẫn cuộn được */
	-ms-overflow-style: none;
	scrollbar-width: none;
}

.tags-wrapper::-webkit-scrollbar {
	display: none;
}

.badge-custom {
	background-color: #e5e5e5;
	color: #0f0f0f;
	font-weight: 500;
	padding: 8px 15px;
	border-radius: 8px;
	font-size: 0.9rem;
	margin-right: 10px;
	cursor: pointer;
	border: none;
	transition: all 0.2s;
}

.badge-custom.active {
	background-color: #0d6efd;
	color: #fff;
}

.badge-custom:hover:not(.active) {
	background-color: #d3d3d3;
}

/* --- Video Card --- */
.video-card {
	background: transparent;
	border: none;
	cursor: pointer;
	margin-bottom: 30px;
	transition: transform 0.2s;
}

.video-card:hover {
	transform: translateY(-3px);
}

.thumbnail-container {
	position: relative;
	width: 100%;
	padding-top: 56.25%; /* Tỷ lệ 16:9 */
	background-color: #ccc; /* Màu placeholder xám giống ảnh */
	border-radius: 12px;
	overflow: hidden;
	margin-bottom: 12px;
}

.thumbnail-img {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	object-fit: cover;
	background: linear-gradient(to bottom right, #ced4da, #adb5bd);
	/* Giả lập placeholder xám */
}

.video-info {
	display: flex;
	gap: 12px;
}

.channel-avatar {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	background-color: #dee2e6;
	flex-shrink: 0;
}

.video-title {
	font-weight: 600;
	font-size: 1rem;
	line-height: 1.3;
	margin-bottom: 4px;
	color: #0f0f0f;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.channel-name, .video-meta {
	font-size: 0.85rem;
	color: #606060;
}

.channel-name:hover {
	color: #0f0f0f;
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<jsp:include page="/component/user/headers.jsp"></jsp:include>
	<div class="main-content">
		<div class="d-flex">
			<div class="tags-wrapper">
				<a href="${pageContext.request.contextPath}/home">
					<button class="badge-custom bg-primary active">Tất cả</button>
				</a>
			</div>
			<c:forEach items="${list}" var="cat">
			    <a href="${pageContext.request.contextPath}/home?id=${cat.id}">
			        <button class="badge-custom ${cat.id == selectedCatId ? 'active' : ''}">
			            ${cat.name}
			        </button>
			    </a>
			</c:forEach>

		</div>
		<c:if test="${empty video}">
			<div class="text-center">Danh mục không có video tồn tại</div>
		</c:if>
		<div class="row g-3">
			<c:forEach items="${video}" var="video">
				<c:if test="${video.status == 2}">
					<div class="col-12 col-md-6 col-lg-4">
						<a href="${pageContext.request.contextPath}/video?id=${video.id}" class="text-decoration-none">
							<div class="video-card">
								<div class="thumbnail-container">
									<img src="${pageContext.request.contextPath}/images/${video.poster}"
										class="thumbnail-img" alt="Thumb">
								</div>
								<div class="video-info">
									<img src="${pageContext.request.contextPath}/images/${video.user.avatar}"
										class="channel-avatar" alt="Avatar">
									<div class="w-100">
										<div class="video-title">${video.title}</div>
										<div class="channel-name ">${video.user.name}</div>
										<div class="d-flex justify-content-between">
											<div class="video-meta">${video.viewCount} Lượt Xem</div> 
											<div class="video-meta">Ngày Đăng: ${video.createAt}</div>
										</div>
									</div>
								</div>
							</div>
						</a>
					</div>				
				</c:if>
			</c:forEach>
		</div>
	</div>
</body>
</html>