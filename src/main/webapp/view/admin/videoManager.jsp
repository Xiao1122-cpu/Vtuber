<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản Lý Danh Sách Video</title>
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
				<h5 class="fw-bold m-0">Danh sách Video</h5>
			</div>

			<div class="card border-0 shadow-sm">
				<div class="table-responsive">
					<table class="table table-hover align-middle mb-0">
						<thead class="bg-light">
							<tr>
								<th class="ps-4 w-25">Video</th>
								<th>Danh mục</th>
								<th>Hiển thị</th>
								<th class="text-end pe-4">Hành động</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach items="${videos}" var="vid">
								<c:if test="${vid.status != 0 && vid.status != 4}">
									<tr>
										<td class="ps-4 d-flex">
											<img src="${pageContext.request.contextPath}/images/${vid.poster}" style="width:120px; height:68px;" class="me-3">
											<div class="">
												<div class="fw-bold text-truncate" style="max-width: 200px;">${vid.title}</div>
												<div class="text-muted small">Người đăng: ${vid.user.name}</div>
											</div>
	
										</td>
										<td>
											${vid.category.name}
										</td>
										<td>
											<c:choose>
												<c:when test="${vid.status == 1}">
													<span class="badge bg-dark ${vid.status == 1 ? 'text-warning' : '' } rounded-pill"
													>${vid.status == 1 ? 'Chờ Duyệt' : ''}</span>
												</c:when>
												<c:when test="${vid.status == 2}">
													<span class="badge bg-primary rounded-pill"
													>${vid.status == 2 ? 'Công khai' : ''}</span>
												</c:when>
												<c:when test="${vid.status == 3}">
													<span class="badge bg-dark bg-opacity-10 ${vid.status == 3 ? 'text-danger' : '' } rounded-pill"
													>${vid.status == 3 ? 'Ẩn' : ''}</span>
												</c:when>
												<c:otherwise>
													<span class="badge bg-dark bg-opacity-10 ${vid.status == 4 ? 'text-danger' : '' } rounded-pill"
													>${vid.status == 4 ? 'Đã từ chối' : 'Chờ Duyệt'}</span>											
												</c:otherwise>					
											</c:choose>										
										</td>
										<td class="text-end">
												<c:choose>
													<c:when test="${vid.status == 2 || vid.status == 3}">
														<form action="${pageContext.request.contextPath}/admin/video" method="post">
															<input type="hidden" name="id" value="${vid.id}">
															<input type="hidden" name="status" value="${vid.status == 2 ? 3 : 2}">
															<button type="submit" class="btn btn-outline-${vid.status == 2 ? 'danger' : 'success'} btn-sm" >
																<i class="fa-solid fa-eye${vid.status == 2 ? '-slash' : ''}"></i> ${vid.status == 2 ? 'Ẩn' : 'Công Khai'}
															</button>	
														</form>
													</c:when>
													<c:otherwise>
														<div class="d-flex justify-content-end">
															<form action="${pageContext.request.contextPath}/admin/video" method="post" class="me-2">
																<input type="hidden" name="id" value="${vid.id}">
																<input type="hidden" id="1" name="status" value="2">
																<button type="submit" id="1" class="btn btn-outline-success btn-sm" >
																	Duyệt
																</button>
															</form>														
	
															<form action="${pageContext.request.contextPath}/admin/video" method="post">
																<input type="hidden" name="id" value="${vid.id}">
																<input type="hidden" id="2" name="status" value="4">
																<button type="submit" id="2" class="btn btn-outline-danger btn-sm" >
																		Từ Chối
																</button>		
															</form>
														</div>																												
													</c:otherwise>
												</c:choose>
										</td>
									</tr>
								</c:if>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>

		<div class="modal fade" id="commentModal" tabindex="-1"
			aria-hidden="true">
			<div
				class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
				<div class="modal-content">
					<div class="modal-header border-bottom-0">
						<h5 class="modal-title fw-bold">Bình luận Video</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
					</div>
					<div class="modal-body bg-light">
						<div class="card border-0 mb-2 shadow-sm">
							<div class="card-body p-2 d-flex gap-2">
								<div
									class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center fw-bold flex-shrink-0"
									style="width: 30px; height: 30px; font-size: 12px;">U1</div>
								<div>
									<p class="mb-0 small">Video hay quá bạn ơi!</p>
									<small class="text-muted" style="font-size: 10px;">Vừa
										xong</small>
								</div>
							</div>
						</div>
					</div>
					<div class="modal-footer border-top-0 pt-0">
						<button type="button" class="btn btn-secondary btn-sm"
							data-bs-dismiss="modal">Đóng</button>
					</div>
				</div>
			</div>
		</div>
</body>
</html>