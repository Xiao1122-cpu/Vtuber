package com.asm.java4.controller;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;

import com.asm.java4.beans.RegisterBeans;
import com.asm.java4.entity.User;
import com.asm.java4.service.UserService;


@WebServlet("/register")
public class RegisterCotroller extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.getRequestDispatcher("/view/user/register.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");

		try {
			// 1. Khởi tạo Bean
			RegisterBeans bean = new RegisterBeans();
			
			// 2. Đổ dữ liệu từ form vào Bean
			BeanUtils.populate(bean, req.getParameterMap());
			
			// 3. Đẩy Bean ra lại JSP để giữ dữ liệu và hiện lỗi
			req.setAttribute("bean", bean);

			// 4. Kiểm tra lỗi
			if (bean.getError().isEmpty()) {
				User user = new User();
				user.setUsername(bean.getUsername());
				user.setPassword(bean.getPassword());
				user.setEmail(bean.getEmail());
				user.setPhone(bean.getPhone());
				user.setName(bean.getFullname());
				
				Map<String, String> errDB = UserService.register(user);
				if (errDB.isEmpty()) {
					System.out.println("Đăng ký thành công");
					req.getSession().setAttribute("message", "Đăng ký thành Công! Vui lòng đăng nhập");
					resp.sendRedirect(req.getContextPath() + "/login");
					return;
				} else {
					req.setAttribute("errDB", errDB);
					System.out.println("Đăng ký thất bại");
				}
			} else {
				req.setAttribute("message", "Vui lòng kiểm tra lại thông tin đăng ký!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		req.getRequestDispatcher("/view/user/register.jsp").forward(req, resp);
	}
}