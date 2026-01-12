package com.asm.java4.controller;

import java.io.IOException;
import java.util.Calendar;
import java.sql.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import org.apache.commons.beanutils.BeanUtils;

import com.asm.java4.beans.EditorAddBeans;
import com.asm.java4.entity.Category;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;
import com.asm.java4.service.CategorySevice;
import com.asm.java4.service.VideoService;
import com.asm.java4.until.Util;
@MultipartConfig 
@WebServlet("/editor/video-form")
public class EditorAddController extends HttpServlet{

	@Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Category> list = CategorySevice.getAll();
        req.setAttribute("list", list);

        String videoIdStr = req.getParameter("id");
        if (videoIdStr != null) {
            int videoId = Integer.parseInt(videoIdStr);
            Video video = VideoService.getInfoVideoById(videoId);
            req.setAttribute("video", video); 
        }
        req.getRequestDispatcher("/view/user/editorAdd.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            EditorAddBeans bean = new EditorAddBeans();
            BeanUtils.populate(bean, req.getParameterMap());
            bean.setPosterFileName(req.getPart("image"));

            Video video;
            String videoIdStr = req.getParameter("id");
            
            String url = req.getParameter("url");
           
           
            
            if (videoIdStr != null && !videoIdStr.isEmpty()) {
           
                int videoId = Integer.parseInt(videoIdStr);
                video = VideoService.getInfoVideoById(videoId);
                if (video == null) {
                    req.setAttribute("message", "Video không tồn tại!");
                    req.getRequestDispatcher("/view/user/editorVideoForm.jsp").forward(req, resp);
                    return;
                }
            } else {
              
                video = new Video();
                Calendar calendar = Calendar.getInstance();
                String date = String.format("%s-%s-%s", calendar.get(Calendar.YEAR),
                        calendar.get(Calendar.MONTH) + 1, calendar.get(Calendar.DAY_OF_MONTH));
                video.setCreateAt(Date.valueOf(date));
                video.setViewCount(0);
            }
            
            video.setTitle(bean.getTitle());
            video.setDesc(bean.getDesc());
            video.setStatus(bean.getStatus());
            String uri = bean.getUrl();
            if (url != null) {
            	String videoUrl = url.substring(url.lastIndexOf("/") + 1);
            	if (videoUrl.contains("?")){
            		videoUrl = videoUrl.substring(0, videoUrl.indexOf("?"));
            		video.setUrl(videoUrl);
            	}
            	 uri = videoUrl;
            }
            video.setUrl(uri);
            int categoryId = Integer.parseInt(bean.getCategory());

        
            Part posterPart = bean.getPosterFileName();
            if (posterPart != null && posterPart.getSize() > 0) {
                String imageName = Util.uploadImage(req, posterPart);
                if (imageName != null) {
                    video.setPoster(imageName);
                }
            }

            String result;
            if (videoIdStr != null && !videoIdStr.isEmpty()) {
         
                result = VideoService.updateVideo(video, user.getId(), categoryId);
            } else {
         
                result = VideoService.addVideo(video, user.getId(), categoryId);
            }

            if (result != null) {
                req.setAttribute("message", "Lỗi: " + result);
            } else {
                req.setAttribute("message", (videoIdStr != null ? "Cập nhật" : "Thêm") + " video thành công: " + video.getTitle());
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Đã xảy ra lỗi!");
        }

        // Load lại category cho form
        List<Category> list = CategorySevice.getAll();
        req.setAttribute("list", list);
        req.getRequestDispatcher("/view/user/editorAdd.jsp").forward(req, resp);
    }
}
