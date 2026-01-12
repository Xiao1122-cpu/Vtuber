package com.asm.java4.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;

import com.asm.java4.beans.LoginBeans;
import com.asm.java4.entity.User;
import com.asm.java4.service.UserService;
import com.asm.java4.until.Util;

@WebServlet({ "/login", "/logout" })
public class LoginController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String urlString = req.getRequestURI();

		if (urlString.contains("logout")) {
			req.getSession().removeAttribute("user");
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		req.getRequestDispatcher("/view/user/login.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");

		String userNameOrEmail = req.getParameter("username");
		String password = req.getParameter("password");

		try {

			LoginBeans bean = new LoginBeans();

			BeanUtils.populate(bean, req.getParameterMap());

			req.setAttribute("bean", bean);

			if (bean.getError().isEmpty()) {
				User user = UserService.login(bean.getUsername(), bean.getPassword());
				if (user == null) {
					req.setAttribute("errNammOrEmail", "Tên tài khoản sai hoặc email sai");
					req.setAttribute("errPassword", "Mật khẩu không đúng");

					req.getRequestDispatcher("/view/user/login.jsp").forward(req, resp);
					return;
				}

				if (user.getStatus() == 0) {
					req.setAttribute("message", "Tài Khoản của bạn đã bị khóa vô thời hạn");
					req.getRequestDispatcher("/view/user/login.jsp").forward(req, resp);
					return;
				}

				Util.setCookie(Util.COOKIE_KEY_USER_ID, String.valueOf(user.getId()), resp);
				Util.setCookie(Util.COOKIE_KEY_ROLE, String.valueOf(user.getRole()), resp);

				req.getSession().setAttribute("user", user);
				if (user.getRole() == 3) {
					resp.sendRedirect(req.getContextPath() + "/admin");
					return;
				}
				resp.sendRedirect(req.getContextPath() + "/home");
				return;
			} else {
				req.setAttribute("message", "Vui lòng kiểm tra lại thông tin đăng nhập!");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		req.getRequestDispatcher("/view/user/login.jsp").forward(req, resp);
	}
}
