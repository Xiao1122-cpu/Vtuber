package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.Comment;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.CommentService;
import com.asm.java4.service.FavoriteService;
import com.asm.java4.service.VideoService;
@MultipartConfig 
@WebServlet("/video")
public class VideoController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String uriId = req.getParameter("id");
		int id = Integer.parseInt(uriId);
		Video video = VideoService.getInfoVideoById(id);
		req.setAttribute("video", video);
		
		video.setViewCount(video.getViewCount() + 1);
		int userId = video.getUser().getId();
		int catId = video.getCategory().getId();
		VideoService.updateVideo(video, userId, catId);
		
		User user = (User) req.getSession().getAttribute("user");
        boolean liked = user != null && FavoriteService.isLiked(user.getId(), video.getId());
        req.setAttribute("liked", liked);
        
		List<Video> list = VideoService.getVidellAllByCat(id);
		req.setAttribute("list", list);
		req.setAttribute("user", user);
		
		List<Comment> comments = CommentService.buildCommentTree(id);
		req.setAttribute("comments", comments);

		req.getRequestDispatcher("/view/user/video.jsp").forward(req, resp);
			
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
        int videoId = Integer.parseInt(req.getParameter("videoId"));
        User user = (User) req.getSession().getAttribute("user");

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        FavoriteService.toggleLike(user.getId(), videoId);
        
        resp.sendRedirect(req.getContextPath() + "/video?id=" + videoId);
	}

}