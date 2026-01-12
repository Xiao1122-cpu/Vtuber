package com.asm.java4.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.asm.java4.entity.Category;
import com.asm.java4.entity.Video;
import com.asm.java4.service.CategorySevice;
import com.asm.java4.service.VideoService;

@WebServlet("/home")
public class HomeController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		List<Category> list = CategorySevice.getAll();
		req.setAttribute("list", list);
		String uriString = req.getParameter("id");
		List<Video> video;
		if (uriString != null && !uriString.isEmpty()) {
	        int id = Integer.parseInt(uriString);
	        video = VideoService.getVidellAllOfCat(id);
	        req.setAttribute("selectedCatId", id);
	    } else {
	    	video = VideoService.getVideoALL();
			
		}
		req.setAttribute("page", "home");
		req.setAttribute("video", video);
		req.getRequestDispatcher("/view/user/index.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.setCharacterEncoding("UTF-8");
        String keyword = req.getParameter("keyword"); 
        String catString = req.getParameter("id"); 
        int catId = 0;
        
        if (catString != null) {
        	catId = Integer.parseInt(catString);
		}
        List<Category> list = CategorySevice.getAll();
        req.setAttribute("list", list);

        List<Video> videos = VideoService.getFindVideos(keyword, catId); 
        req.setAttribute("video", videos);
        req.setAttribute("searchKeyword", keyword); 

        req.getRequestDispatcher("/view/user/index.jsp").forward(req, resp);
	}
}
