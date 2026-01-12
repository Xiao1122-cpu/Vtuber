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

import com.asm.java4.beans.ProfileBeans;
import com.asm.java4.entity.User;
import com.asm.java4.service.UserService;
import com.asm.java4.until.Util;
@MultipartConfig 
@WebServlet("/profile")
public class ProfileController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		User user = (User) req.getSession().getAttribute("user");
		if (user == null || user.getRole() == 0) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		int id = user.getId();
		User info = UserService.getUserInfoById(id);
		req.setAttribute("info", info);
		req.setAttribute("page", "profile");
		req.getRequestDispatcher("/view/user/profile.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	    req.setCharacterEncoding("UTF-8");
	    resp.setContentType("text/html; charset=UTF-8");
	    User currentUser = (User) req.getSession().getAttribute("user");
	    
        Boolean sucsess = false;
        String statusString = req.getParameter("status");
        if (statusString != null) {
			int statusId = Integer.parseInt(statusString);
			sucsess = UserService.updateStatus(currentUser.getId(), statusId);
			User statusUpdate = UserService.getUserInfoById(currentUser.getId());
			req.getSession().setAttribute("user", statusUpdate);
			req.getRequestDispatcher("/view/user/profile.jsp").forward(req, resp);
			return;
		}
        
	    try {
	       
	        ProfileBeans bean = new ProfileBeans();
	        BeanUtils.populate(bean, req.getParameterMap());
	        bean.setAvatar(req.getPart("avatar"));
	        
	        req.setAttribute("bean", bean);
	 
	        if (bean.getError().isEmpty()) {
	            
	        	String imageName = Util.uploadImage(req, bean.getAvatar());
	        	
	            User userUpdate = new User();
	            
	            userUpdate.setId(currentUser.getId());
	            
	            userUpdate.setName(bean.getFullname());   
	            userUpdate.setEmail(bean.getEmail()); 
	            userUpdate.setPhone(bean.getPhone()); 
	            userUpdate.setAvatar(imageName);

	            User userNew = UserService.update(userUpdate);

	            if (userNew != null) {
	                req.setAttribute("message", "Cập nhật thông tin thành công!");
	                req.getSession().setAttribute("user", userNew);
	            } else {
	                req.setAttribute("error", "Cập nhật thất bại! Vui lòng thử lại.");
	            }
	            
	        } else {
	            req.setAttribute("error", "Vui lòng kiểm tra lại thông tin nhập vào!");
	        }
	        

	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    req.getRequestDispatcher("/view/user/profile.jsp").forward(req, resp);
	}
}
