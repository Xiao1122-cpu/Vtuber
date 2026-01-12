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
import com.asm.java4.service.UserService;

@MultipartConfig 
@WebServlet("/admin/user")
public class AdminUserController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 1 || user.getRole() == 2) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		List<User> list = UserService.getUserAll();
		req.setAttribute("list", list);
		req.getRequestDispatcher("/view/admin/adminManager.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");
        
        String userString = req.getParameter("id");
        String roleString = req.getParameter("role");
        String statusString = req.getParameter("status");
        
        Boolean successRole = false;
        Boolean successStatus = false;
        int userid = Integer.parseInt(userString);
        if (roleString != null) {        	
        	int roleId = Integer.parseInt(roleString);
        	successRole = UserService.updateRole(userid, roleId);
		}

        if (statusString != null) {
            int statusId = Integer.parseInt(statusString);
            successStatus = UserService.updateStatus(userid, statusId);
		}
        if (successRole) {
			req.getSession().setAttribute("message", "Đổi vai trò thành công");
		}
        
        if (successStatus) {
			req.getSession().setAttribute("message", "Cập nhật trạng thái thành công");
		}
        
		resp.sendRedirect(req.getContextPath() + "/admin/user");
	}
}