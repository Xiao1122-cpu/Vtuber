package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.Category;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.CategorySevice;
import com.asm.java4.service.VideoService;

@MultipartConfig 
@WebServlet("/admin/video")
public class AdminVideoController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 1 || user.getRole() == 2) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		List<Video> videos = VideoService.admingetVideoAll();
		req.setAttribute("videos", videos);
		req.getRequestDispatcher("/view/admin/videoManager.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");
		
		String idString = req.getParameter("id");
		String statusString = req.getParameter("status");
		
		Boolean success = false;
		if (statusString != null) {
			int videoId = Integer.parseInt(idString);
			int statusId = Integer.parseInt(statusString);
			success = VideoService.updateStatusVideo(videoId, statusId);
			resp.sendRedirect(req.getContextPath() + "/admin/video");
			return;
		}
		req.getRequestDispatcher("/view/admin/videoManager.jsp").forward(req, resp);
	}
}
