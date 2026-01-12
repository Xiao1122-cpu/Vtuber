package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.VideoService;

@WebServlet("/favorite")
public class FavoriteController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 0) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		int id = user.getId();
		List<Video> video = VideoService.getLikedVideosByUser(id);
		req.setAttribute("video", video);
		req.setAttribute("page", "favorite");
		req.getRequestDispatcher("/view/user/favorite.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		req.getRequestDispatcher("/view/user/favorite.jsp").forward(req, resp);
	}

}
