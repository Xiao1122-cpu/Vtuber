<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Video</title>
</head>
<style>
.container-fluid-custom {
	padding: 20px 40px;
	max-width: 1600px;
	margin: 0 auto;
}

/* --- LEFT COLUMN: VIDEO PLAYER --- */
.video-player-wrapper {
	width: 100%;
	border-radius: 0px; /* Ảnh mẫu có vẻ không bo góc video */
	overflow: hidden;
	margin-bottom: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	background-color: #000;
}

.video-player-img {
	width: 100%;
	aspect-ratio: 16/9;
	object-fit: cover;
	display: block;
}

.main-video-title {
	font-size: 1.35rem;
	font-weight: 600;
	color: #222;
	margin-bottom: 15px;
	line-height: 1.4;
}

/* Channel Row */
.channel-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 20px;
}

.channel-info {
	display: flex;
	align-items: center;
	gap: 12px;
}

.channel-avatar {
	width: 45px;
	height: 45px;
	border-radius: 50%;
	object-fit: cover;
}

.channel-name {
	font-weight: 700;
	font-size: 1.1rem;
	color: #222;
}

/* Action Buttons (Like/Share) */
.action-group {
	display: flex;
	align-items: center;
	gap: 20px;
}

.btn-action {
	background: none;
	border: none;
	display: flex;
	align-items: center;
	gap: 8px;
	font-size: 1.1rem;
	font-weight: 600;
	color: #0f0f0f;
	padding: 8px 16px;
	border-radius: 20px;
	transition: background 0.2s;
}

.btn-action:hover {
	background-color: #e5e5e5;
}

.btn-action i {
	font-size: 1.4rem;
}

/* Description Box */
.desc-box {
	background-color: #dcdcdc; /* Màu xám nền mô tả */
	border-radius: 12px;
	padding: 15px;
	font-size: 0.95rem;
	color: #333;
	margin-bottom: 25px;
	line-height: 1.5;
}

.desc-title {
	font-weight: 600;
	margin-bottom: 5px;
}



/* Comment Section - Updated */
.comment-area {
	margin-top: 30px;
}

.comments-list {
	margin-top: 20px;
}

.comment-wrapper {
	margin-bottom: 15px;
}

.comment-input-row {
	display: flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 20px;
}

.channel-avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	object-fit: cover;
}

.comment-input {
	flex: 1;
	border-radius: 20px;
	padding: 8px 15px;
	border: 1px solid #ddd;
}

.comment-input:focus {
	outline: none;
	border-color: #007bff;
	box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
}

.comment-item {
	display: flex;
	gap: 12px;
	padding: 10px;
	border-radius: 8px;
	transition: background-color 0.2s;
}

.comment-item:hover {
	background-color: #f8f9fa;
}

.comment-avatar {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	object-fit: cover;
	flex-shrink: 0;
}

.comment-content {
	flex: 1;
}

.comment-author {
	font-weight: 600;
	color: #333;
	font-size: 14px;
	display: block;
	margin-bottom: 4px;
}

.comment-text {
	color: #555;
	font-size: 14px;
	line-height: 1.5;
	margin-bottom: 8px;
	word-wrap: break-word;
}

.comment-actions {
	display: flex;
	gap: 15px;
	align-items: center;
}

.comment-reply {
	color: #007bff;
	font-size: 13px;
	cursor: pointer;
	font-weight: 500;
}

.comment-reply:hover {
	text-decoration: underline;
}

.btn-link {
	background: none;
	border: none;
	padding: 0;
	font-size: 13px;
	cursor: pointer;
	font-weight: 500;
}

.btn-link:hover {
	text-decoration: underline;
}

.reply-form {
	margin-top: 10px;
	padding: 10px;
	background-color: #f8f9fa;
	border-radius: 8px;
}

.reply-form .comment-input-row {
	margin-bottom: 0;
}

/* Phần replies - QUAN TRỌNG: Tạo indent cho các cấp */
.comment-replies {
	margin-left: 48px; /* Avatar (36px) + gap (12px) = 48px */
	border-left: 2px solid #e0e0e0;
	padding-left: 12px;
}
/* --- RIGHT COLUMN: NEXT VIDEOS --- */
.next-video-card {
	display: flex;
	gap: 10px;
	margin-bottom: 15px;
	text-decoration: none;
	color: inherit;
}

.next-video-card:hover .next-video-title {
	color: #0d6efd;
}

.next-thumb-wrapper {
	flex-shrink: 0;
	width: 168px; /* Kích thước chuẩn youtube sidebar */
	height: 94px;
	border-radius: 8px;
	overflow: hidden;
	position: relative;
}

.next-thumb-img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.next-video-info {
	background-color: #e0e0e0;
	/* Nền xám cho phần text bên phải giống ảnh */
	flex-grow: 1;
	padding: 8px;
	border-radius: 8px;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

.next-video-title {
	font-size: 0.85rem;
	font-weight: 600;
	line-height: 1.3;
	margin-bottom: 4px;
	color: #111;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.next-channel-name, .next-meta {
	font-size: 0.75rem;
	color: #555;
}

@media ( max-width : 992px) {
	.container-fluid-custom {
		padding: 20px 15px;
	}
}
</style>
<body>
	<jsp:include page="/component/user/sidebar.jsp"></jsp:include>
	<div class="container-fluid-custom">
		<div class="row">
			
			<div class="col-lg-8 col-xl-9">
				<div class="video-player-wrapper">
					<iframe width="100%"
						src="https://www.youtube.com/embed/${video.url}"
						title="YouTube video player" frameborder="0"
						allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
						referrerpolicy="strict-origin-when-cross-origin" allowfullscreen class="video-player-img"></iframe>
				</div>
				<h1 class="main-video-title">${video.title}</h1>

				<div class="channel-row">
					<div class="channel-info">
						<img src="${pageContext.request.contextPath}/images/${video.user.avatar}"
							class="channel-avatar" alt="Channel">
						<div class="channel-name">${video.user.name}</div>
					</div>

					<div class="action-group">
						<form action="${pageContext.request.contextPath}/video?id=${video.id}" method="post">
						    <input type="hidden" name="videoId" value="${video.id}">
						    <button type="submit" class="btn-action">
						        <i class="${liked ? 'fa-solid' : 'fa-regular'} fa-heart"></i>
						    </button>
						</form>
						<button class="btn-action">
							<i class="fa-solid fa-eye"></i> ${video.viewCount}
						</button>
						<button class="btn-action">
							<i class="fa-solid fa-share"></i>
						</button>
					</div>
				</div>

				<div class="desc-box">
					<div class="desc-title">Mô tả:</div>
					<div>${video.desc}</div>
				</div>

				<div class="comment-area">
					<div class="comment-input-row">
						<c:if test="${not empty sessionScope.user}">
							<form action="${pageContext.request.contextPath}/comment" method="post">
								<input type="hidden" name="action" value="add">
								<input type="hidden" name="videoId" value="${video.id}">
								<div class="comment-input-row">
									<img src="${pageContext.request.contextPath}/images/${user.avatar}"
										class="channel-avatar" alt="Me">
									<input type="text" name="content" class="form-control comment-input"
										placeholder="Viết bình luận..." required>
									<button type="submit" class="btn btn-primary">Gửi</button>
								</div>
							</form>
						</c:if>
						<c:if test="${empty sessionScope.user}">
							<div class="comment-input-row">
								<img src="${pageContext.request.contextPath}/images/default-avatar.png"
									class="channel-avatar" alt="Guest">
								<input type="text" class="form-control comment-input"
									placeholder="Đăng nhập để bình luận..." disabled>
								<a href="${pageContext.request.contextPath}/login" class="btn btn-primary">Đăng nhập</a>
							</div>
						</c:if>
					</div>
-->
					<div class="comments-list">
						<c:forEach items="${comments}" var="comment">
							<c:set var="comment" value="${comment}" scope="request"/>
							<c:set var="level" value="0" scope="request"/>
							<jsp:include page="/component/user/commentItem.jsp"/>
						</c:forEach>
					</div>
					
					<c:if test="${empty comments}">
						<div class="text-center text-muted py-4">
							<i class="bi bi-chat-text"></i>
							<p>Chưa có bình luận nào. Hãy là người đầu tiên!</p>
						</div>
					</c:if>
				</div>

			</div>
			<div class="col-lg-4 col-xl-3">
				<h3 class="text-center rounded text-light bg-dark">Các Video Liên Quan</h3>
				<c:forEach items="${list}" var="list">
					<a href="${pageContext.request.contextPath}/video?id=${list.id}" class="next-video-card">
						<div class="next-thumb-wrapper">
							<img src="${pageContext.request.contextPath}/images/${list.poster}"
								class="next-thumb-img" alt="Next">
						</div>
						<div class="next-video-info bg-light">
							<div class="next-video-title">${list.title}</div>
							<div class="next-channel-name">${list.user.name}]</div>
							<div class="next-meta">${list.viewCount} Lượt Xem</div>
						</div>
					</a> 
				</c:forEach>	
			</div>
		</div>
	</div>
	<script>
		function toggleReplyForm(commentId) {
			const form = document.getElementById('reply-form-' + commentId);
			if (form.style.display === 'none' || form.style.display === '') {
				form.style.display = 'block';
			} else {
				form.style.display = 'none';
			}
		}
	</script>
</body>
</html>