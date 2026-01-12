<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tìm kiếm</title>
</head>
<style>
.main-content {
	margin-left: 90px;
	padding: 30px;
	max-width: 1200px; /* Giới hạn chiều rộng cho dễ nhìn */
}

/* Filter Button */
.btn-filter {
	background-color: #1f1f1f; /* Màu đen như trong ảnh */
	color: white;
	border-radius: 20px;
	padding: 8px 20px;
	font-weight: 600;
	display: inline-flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 30px;
	transition: 0.2s;
}

.btn-filter:hover {
	background-color: #444;
	color: white;
}

/* Horizontal Video Card Layout */
.search-video-card {
	display: flex;
	gap: 20px;
	margin-bottom: 25px;
	align-items: flex-start;
	text-decoration: none;
	color: inherit;
}

/* Phần ảnh thumbnail bên trái */
.search-thumb-wrapper {
	flex: 0 0 360px; /* Chiều rộng cố định cho thumbnail */
	position: relative;
}

.search-thumb {
	width: 100%;
	aspect-ratio: 16/9;
	object-fit: cover;
	border-radius: 12px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

/* Phần nội dung bên phải (Khung xám) */
.search-info-wrapper {
	flex: 1;
	background-color: #e8e8e8; /* Màu nền xám cho khối nội dung */
	padding: 20px;
	border-radius: 12px;
	height: 100%;
	min-height: 200px; /* Đảm bảo chiều cao tương xứng với ảnh */
}

.video-title {
	font-size: 1.1rem;
	font-weight: 600;
	color: #333;
	margin-bottom: 8px;
	line-height: 1.4;
}

.video-meta {
	font-size: 0.85rem;
	color: #666;
	margin-bottom: 12px;
}

.channel-info {
	display: flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 15px;
	font-size: 0.9rem;
	font-weight: 500;
	color: #555;
}

.channel-avatar {
	width: 30px;
	height: 30px;
	border-radius: 50%;
}

.video-desc {
	font-size: 0.9rem;
	color: #444;
	display: -webkit-box;
	-webkit-line-clamp: 2; /* Cắt dòng nếu quá dài */
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.video-link {
	color: #333;
	text-decoration: underline;
}

/* Responsive cho Mobile */
@media ( max-width : 768px) {
	.search-video-card {
		flex-direction: column;
	}
	.search-thumb-wrapper {
		flex: none;
		width: 100%;
	}
	.search-info-wrapper {
		width: 100%;
	}
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<jsp:include page="/component/user/headers.jsp"></jsp:include>
	<div class="main-content">

		<button class="btn btn-filter">
			Bộ Lọc <i class="fa-solid fa-bars-staggered ms-2"></i>
		</button>

		<div class="video-list">
			<c:forEach items="${video}" var="vid">
				<a href="${pageContext.request.contextPath}/video?id=${vid.id}"
					class="search-video-card">
					<div class="search-thumb-wrapper">
						<img src="${pageContext.request.contextPath}/images/${vid.poster}"
							class="search-thumb" alt="Thumbnail">
					</div>
					<div class="search-info-wrapper bg-light">
						<div class="video-title">${vid.title}</div>
						<div class="video-meta">${vid.viewCount}Lượt thích</div>

						<div class="channel-info">
							<img
								src="${pageContext.request.contextPath}/images/${vid.user.avatar}"
								class="channel-avatar" alt="icon"> <span>${vid.user.name}</span>
						</div>

						<div class="video-desc">Nội dung: ${vid.desc}</div>
					</div>
				</a>
			</c:forEach>

			<c:if test="${empty video}">
				<div class="text-center p-4">Không tìm thấy video nào phù hợp
					với từ khóa "${searchKeyword}"</div>
			</c:if>
		</div>

	</div>
</body>
</html>