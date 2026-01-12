<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>

<div class="comment-wrapper">
	<div class="comment-item">
		<img src="${pageContext.request.contextPath}/images/${comment.user.avatar}"
			class="comment-avatar" alt="${comment.user.name}">
		<div class="comment-content">
			<span class="comment-author">@${comment.user.name}</span>
			<div class="comment-text">${comment.content}</div>

			<div class="comment-actions">
				<!-- Nút phản hồi -->
				<c:if test="${not empty sessionScope.user}">
					<span class="comment-reply" onclick="toggleReplyForm(${comment.id})">Phản hồi</span>
				</c:if>

				<!-- Nút xóa (chỉ chủ comment) -->
				<c:if test="${not empty sessionScope.user && sessionScope.user.id == comment.user.id}">
					<form action="${pageContext.request.contextPath}/comment" method="post" style="display: inline;">
						<input type="hidden" name="action" value="delete">
						<input type="hidden" name="commentId" value="${comment.id}">
						<input type="hidden" name="videoId" value="${video.id}">
						<button type="submit" class="btn-link text-danger"
							onclick="return confirm('Bạn có chắc muốn xóa bình luận này?')">
							Xóa
						</button>
					</form>
				</c:if>
			</div>

			<!-- Form phản hồi (ẩn mặc định) -->
			<c:if test="${not empty sessionScope.user}">
				<div id="reply-form-${comment.id}" class="reply-form" style="display: none;">
					<form action="${pageContext.request.contextPath}/comment" method="post">
						<input type="hidden" name="action" value="add">
						<input type="hidden" name="videoId" value="${video.id}">
						<input type="hidden" name="parentId" value="${comment.id}">
						<div class="comment-input-row mt-2">
							<img src="${pageContext.request.contextPath}/images/${sessionScope.user.avatar}"
								class="channel-avatar" alt="Me">
							<input type="text" name="content" class="form-control comment-input"
								placeholder="Viết phản hồi..." required>
							<button type="submit" class="btn btn-primary btn-sm">Gửi</button>
							<button type="button" class="btn btn-secondary btn-sm"
								onclick="toggleReplyForm(${comment.id})">Hủy</button>
						</div>
					</form>
				</div>
			</c:if>
		</div>
	</div>
	
	<!-- Phần replies được bọc trong một container riêng -->
	<c:if test="${not empty comment.comments}">
		<div class="comment-replies">
			<c:forEach items="${comment.comments}" var="reply">
				<c:set var="comment" value="${reply}" scope="request"/>
				<c:set var="level" value="${level + 1}" scope="request"/>
				<jsp:include page="/component/user/commentItem.jsp"/>
			</c:forEach>
		</div>
	</c:if>
</div>