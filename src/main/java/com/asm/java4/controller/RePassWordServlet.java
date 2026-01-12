package com.asm.java4.controller;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;

import com.asm.java4.beans.RePassWordBean;
import com.asm.java4.entity.User;
import com.asm.java4.service.UserService;

@WebServlet("/repassword")
public class RePassWordServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User user = (User) req.getSession().getAttribute("user");
		if (user == null) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		req.getRequestDispatcher("/view/user/repassword.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");
		User user = (User) req.getSession().getAttribute("user");
		try {
			RePassWordBean bean = new RePassWordBean();
			BeanUtils.populate(bean, req.getParameterMap());
			req.setAttribute("bean", bean);
			String pwString = req.getParameter("newPassWord");
			
			if (bean.getError().isEmpty()) {
				if (bean.getPassword() != null && !bean.getPassword().equals(user.getPassword())) {
				    req.setAttribute("falsePass", "Mật khẩu cũ không đúng");
				    req.getRequestDispatcher("/view/user/repassword.jsp").forward(req, resp);
				    return;
				}
				Boolean pass = UserService.changePassWord(user.getId(), pwString);
				req.setAttribute("message", "Đổi mật khẩu thành công");
				req.setAttribute("nextUrl", req.getContextPath() + "/home");
			}else {
				req.setAttribute("error", "Đổi mật khẩu không thành công");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		req.getRequestDispatcher("/view/user/repassword.jsp").forward(req, resp);
	}
}
