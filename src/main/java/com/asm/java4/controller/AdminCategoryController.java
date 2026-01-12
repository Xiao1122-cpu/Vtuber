package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;
import com.asm.java4.beans.CategoryBeans;
import com.asm.java4.entity.Category;
import com.asm.java4.entity.User;
import com.asm.java4.service.CategorySevice;

@MultipartConfig
@WebServlet({"/admin/category", "/admin/category/edit", "/admin/category/delete"})
public class AdminCategoryController extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String uriString = req.getRequestURI();
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 1 || user.getRole() == 2) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}
		if (uriString.contains("edit")) {
			String idString = req.getParameter("id");
			int id = Integer.parseInt(idString);
			
			Category category = CategorySevice.getInfoById(id);
			req.setAttribute("cat", category);
		}else if (uriString.contains("delete")) {
			String idString = req.getParameter("id");
			int id = Integer.parseInt(idString);
			String rs = CategorySevice.deleteCategory(id);
			if (rs == null) {
				req.setAttribute("message", "Xóa thành công");
			} else {
				req.setAttribute("error", "Xóa thất bại");
			}
			resp.sendRedirect(req.getContextPath() + "/admin/category");
			return;
		}
		List<Category> list = CategorySevice.getAll();
		req.setAttribute("list", list);
		req.getRequestDispatcher("/view/admin/categoryManager.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setContentType("text/html; charset=UTF-8");
		
		try {
			CategoryBeans bean = new CategoryBeans();
			BeanUtils.populate(bean, req.getParameterMap());
			req.setAttribute("bean", bean);
			req.setAttribute("activeTab", "category");
			String uriString = req.getRequestURI();
			
			if (uriString.contains("/admin/category/edit")) {
				System.out.println("Cập nhật");
				String name = req.getParameter("name");
				String idString = req.getParameter("id");

				int id = 0;
				if (idString != null && !idString.trim().isEmpty()) {
				    id = Integer.parseInt(idString);
				}

				
				Category category = new Category();
				category.setId(id);
				category.setName(name);
				
				String rs = CategorySevice.updateCategory(category);
				
				if (rs == null) {
					req.setAttribute("message", "Cập nhật thành công");
				} else {
					req.setAttribute("error", "Cập nhật thất bại");
				}
			} else if (uriString.contains("/admin/category")) {
				System.out.println("Thêm mới");
				String name = req.getParameter("name");
				Category category = new Category();
				category.setName(name);				
				String rs = CategorySevice.addCategory(category);
				if (rs != null) {
					req.setAttribute("message", "Thêm mới thành công");
				} else {
					req.setAttribute("error", "Thêm mới thất bại");
				}
				resp.sendRedirect(req.getContextPath() + "/admin/category");
				return;				
			}
			
			List<Category> list = CategorySevice.getAll();
	        req.setAttribute("list", list);
			
		} catch (Exception e) {
			e.printStackTrace();
			req.setAttribute("message", "Lỗi hệ thống: " + e.getMessage());
		}
		
		req.getRequestDispatcher("/view/admin/categoryManager.jsp").forward(req, resp);
	}
}