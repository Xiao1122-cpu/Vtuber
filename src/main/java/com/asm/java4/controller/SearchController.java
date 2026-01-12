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

/**
 * Servlet implementation class SearchController
 */
@WebServlet("/search")
public class SearchController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SearchController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		request.getRequestDispatcher("/view/user/search.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setCharacterEncoding("UTF-8");
        String keyword = request.getParameter("keyword"); 
        String catString = request.getParameter("id"); 
        int catId = 0;
        if (catString != null) {
        	catId = Integer.parseInt(catString);
		}
        List<Video> videos = VideoService.getFindVideos(keyword, catId); 
        List<Category> list = CategorySevice.getAll();
        request.setAttribute("list", list);


        request.setAttribute("video", videos);
        request.setAttribute("searchKeyword", keyword); 
		request.getRequestDispatcher("/view/user/search.jsp").forward(request, response);
	}

}
