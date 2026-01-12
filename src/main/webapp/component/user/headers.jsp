<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sidebar</title>

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

<style>
.sidebar {
	position: fixed;
	top: 65px;
	bottom: 12px;
	width: 100px;
	background: #ffffff;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
	display: flex;
	flex-direction: column;
	align-items: center;
	padding: 16px 8px;
	z-index: 1000;
}

.nav-item {
	width: 100%;
	padding: 14px 0;
	margin-bottom: 6px;
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 6px;
	text-decoration: none;
	color: #555;
	font-size: 0.75rem;
	border-radius: 12px;
	transition: all 0.25s ease;
}

.nav-item i {
	font-size: 1.5rem;
	transition: transform 0.25s ease;
}

.nav-item:hover {
	background: #f5f7fa;
	color: #000;
}

.nav-item:hover i {
	transform: scale(1.15);
}

/* Active */
.nav-item.active {
	background: #0d6efd;
	color: #fff;
	box-shadow: 0 6px 18px rgba(99, 102, 241, 0.35);
}

.nav-item.active i {
	transform: scale(1.15);
}

/* Text */
.nav-text {
	font-weight: 500;
	letter-spacing: 0.2px;
}

/* Responsive */
@media (max-width: 768px) {
	.sidebar {
		display: none;
	}
}
</style>
</head>

<body>
	<div class="sidebar">
		<a href="home" class="nav-item ${page == 'home' ? 'active' : ''}">
			<i class="fa-solid fa-house"></i>
			<span class="nav-text">Khám Phá</span>
		</a>

		<a href="favorite" class="nav-item ${page == 'favorite' ? 'active' : ''}">
			<i class="fa-solid fa-heart"></i>
			<span class="nav-text">Yêu Thích</span>
		</a>

		<a href="profile" class="nav-item ${page == 'profile' ? 'active' : ''}">
			<i class="fa-solid fa-user"></i>
			<span class="nav-text">Cá Nhân</span>
		</a>
	</div>
</body>
</html>
