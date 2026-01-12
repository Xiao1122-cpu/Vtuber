package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.VideoService;

@MultipartConfig 
@WebServlet({"/editor", "/editor/delete"})
public class EditorController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 0) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		if (user.getRole() == 1) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		int userId = user.getId();
		String uriString = req.getRequestURI();
		
		if (uriString.contains("delete")) {
			String idString = req.getParameter("id");
			int idVid = Integer.parseInt(idString);
			String video = VideoService.deleteVideo(idVid, userId);
			resp.sendRedirect(req.getContextPath() + "/editor");
			return;
		}
		List<Video> list = VideoService.getVideosByUserId(userId);
		req.setAttribute("list", list);
		req.getRequestDispatcher("/view/user/editorManager.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");
		
		String idString = req.getParameter("id");
		String statusString = req.getParameter("status");
		
		Boolean success = false;
		if (statusString != null) {
			int videoId = Integer.parseInt(idString);
			int statusId = Integer.parseInt(statusString);
			success = VideoService.updateStatusVideo(videoId, statusId);
			resp.sendRedirect(req.getContextPath() + "/editor");
			return;
		}
		req.getRequestDispatcher("/view/user/editorManager.jsp").forward(req, resp);
	}
}
