package com.asm.java4.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.asm.java4.entity.User;
import com.asm.java4.service.CommentService;

@WebServlet("/comment")
public class CommentController extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");
		
		User user = (User) req.getSession().getAttribute("user");
		
		if (user == null) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		
		String action = req.getParameter("action");
		
		if ("add".equals(action)) {
			String videoIdStr = req.getParameter("videoId");
			String content = req.getParameter("content");
			String parentIdStr = req.getParameter("parentId");
			
			if (videoIdStr != null && content != null && !content.trim().isEmpty()) {
				int videoId = Integer.parseInt(videoIdStr);
				Integer parentId = (parentIdStr != null && !parentIdStr.isEmpty()) 
					? Integer.parseInt(parentIdStr) : null;
				
				boolean success = CommentService.addComment(videoId, user.getId(), content.trim(), parentId);
				
				if (success) {
					req.getSession().setAttribute("commentMessage", "Bình luận thành công!");
				} else {
					req.getSession().setAttribute("commentError", "Bình luận thất bại!");
				}
				
				resp.sendRedirect(req.getContextPath() + "/video?id=" + videoId);
				return;
			}
		}
		
		else if ("delete".equals(action)) {
			String commentIdStr = req.getParameter("commentId");
			String videoIdStr = req.getParameter("videoId");
			
			if (commentIdStr != null && videoIdStr != null) {
				int commentId = Integer.parseInt(commentIdStr);
				int videoId = Integer.parseInt(videoIdStr);
				
				boolean success = CommentService.deleteComment(commentId, user.getId());
				
				if (success) {
					req.getSession().setAttribute("commentMessage", "Xóa bình luận thành công!");
				} else {
					req.getSession().setAttribute("commentError", "Không thể xóa bình luận!");
				}
				
				resp.sendRedirect(req.getContextPath() + "/video?id=" + videoId);
				return;
			}
		}

		resp.sendRedirect(req.getContextPath() + "/home");
	}
}
