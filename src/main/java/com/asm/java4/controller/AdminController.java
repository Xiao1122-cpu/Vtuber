package com.asm.java4.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.CategorySevice;
import com.asm.java4.service.UserService;
import com.asm.java4.service.VideoService;
@MultipartConfig 
@WebServlet("/admin")
public class AdminController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 1 || user.getRole() == 2) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		
		int countUser = UserService.getUserAll().size();
		
		int countVideo = VideoService.getVideoALL().size();
		
		int countCategory = CategorySevice.getAll().size();
		
		req.setAttribute("countUser", countUser);
		req.setAttribute("countVideo", countVideo);
		req.setAttribute("countCategory", countCategory);
		req.getRequestDispatcher("/view/admin/admindarboard.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub

		req.getRequestDispatcher("/view/admin/admindarboard.jsp").forward(req, resp);
	}
}
