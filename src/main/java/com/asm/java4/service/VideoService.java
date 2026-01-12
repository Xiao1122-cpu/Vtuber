package com.asm.java4.service;

import java.util.ArrayList;
import java.util.List;

import com.asm.java4.entity.Category;
import com.asm.java4.entity.Comment;
import com.asm.java4.entity.Favorites;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

public class VideoService {

	public static String addVideo(Video video, int userId, int catId) {
		Category category = CategorySevice.getInfoById(catId);
		if (category == null) {
			return "Lỗi";
		}
		User user = UserService.getUserInfoById(userId);
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			Video videoInsert = video;

			videoInsert.setCategory(category); // ??
			videoInsert.setUser(user); // ??

			manager.persist(videoInsert);
			manager.getTransaction().commit();
		} catch (Exception e) {
			e.printStackTrace();
			manager.getTransaction().rollback();
			manager.close();
			return "Lỗi";
		}
		manager.close();
		return null;
	}

//	- Sửa (Kiểm tra user id) **
//    - Category có tồn tại không?
//    - Video đang sửa có thuộc sở hữu của user đang login không?
	public static String updateVideo(Video video, int userId, int catId) {
		Category category = CategorySevice.getInfoById(catId);
		if (category == null) {
			return "Lỗi";
		}

		Video videoCheck = getInfoByIdAndUserId(video.getId(), userId);
		if (videoCheck == null) {
			return "Lỗi";
		}

		User user = UserService.getUserInfoById(userId);
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			Video videoInsert = video;

			videoInsert.setCategory(category);
			videoInsert.setUser(user);

			manager.merge(videoInsert);
			manager.getTransaction().commit();
		} catch (Exception e) {
			e.printStackTrace();
			manager.getTransaction().rollback();
			manager.close();
			return "Lỗi";
		}
		manager.close();
		return null;
	}

	public static Video getInfoByIdAndUserId(int id, int userId) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		try {
			String sql = "SELECT * FROM videos WHERE id=?1 AND user_id=?2";
			Query query = manager.createNativeQuery(sql, Video.class);
			query.setParameter(1, id);
			query.setParameter(2, userId);

			Video video = (Video) query.getSingleResult();
			manager.close();
			return video;

		} catch (Exception e) {
			e.printStackTrace();
		}
		manager.close();
		return null;
	}

	public static String deleteVideo(int videoId, int userId) {

//		Kiểm tra video có thuộc sở hữu không?

		Video videoCheck = getInfoByIdAndUserId(videoId, userId);
		if (videoCheck == null) {
			return "Lỗi";
		}

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		try {

			if (!manager.getTransaction().isActive()) {
				System.out.println("Transaction start");
				manager.getTransaction().begin();
			}

			for (Favorites favourite : videoCheck.getFavorites()) {
				manager.remove(favourite);
			}

//			for (Comment comment : videoCheck.getComments()) {
//				for (Comment subComment : comment.getComments()) {
//					manager.remove(subComment); // ?????
//				}
//				manager.remove(comment);
//			}

			deleteComment(videoCheck.getComments(), manager);
			Video managedVideo = manager.merge(videoCheck);
			manager.remove(managedVideo);

//			Xoá yêu thích
//			Xoá comment 
//			Xoá video

			manager.getTransaction().commit();
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			manager.getTransaction().rollback();
		}

		return null;
	}

	private static void deleteComment(List<Comment> comments, EntityManager manager) {
		if (comments.size() == 0) {
			return;
		}
		for (Comment comment : comments) {
			deleteComment(comment.getComments(), manager);
			manager.remove(comment);
		}
	}

	public static List<Video> getFindVideos(String title, int catId) {
		List<Video> videos = new ArrayList<Video>();

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

		try {
			String sql = "SELECT * FROM videos " +
		             "WHERE (?1 IS NULL OR title LIKE ?2) " +
		             "AND (?3 = 0 OR cat_id = ?3) " +
		             "AND status = 2";
			Query query = manager.createNativeQuery(sql, Video.class);
			query.setParameter(1, title);
			query.setParameter(2, title == null ? null : "%" + title + "%");
			query.setParameter(3, catId);
			videos = query.getResultList();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return videos;
	}

//	lấy danh sách video từ user id 
	public static List<Video> getVideosByUserId(int userId) {
		List<Video> videos = new ArrayList<Video>();

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

//		TODO 
		try {
			String sql = "SELECT * FROM videos WHERE user_id=?1 order by id desc";

			Query query = manager.createNativeQuery(sql, Video.class);
			query.setParameter(1, userId);

			videos = query.getResultList();

		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return videos;
	}
	
	public static List<Video> getVideoALL() {
		List<Video> videos = new ArrayList<Video>();

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

//		TODO 
		try {
			String sql = "SELECT * FROM videos where status = 2 order by id desc";

			Query query = manager.createNativeQuery(sql, Video.class);

			videos = query.getResultList();

		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return videos;
	}
	
	public static List<Video> admingetVideoAll() {
		List<Video> videos = new ArrayList<Video>();

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

//		TODO 
		try {
			String sql = "SELECT * FROM videos order by id desc";

			Query query = manager.createNativeQuery(sql, Video.class);

			videos = query.getResultList();

		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return videos;
	}
	
		public static Video getPublicVideoById(int id) {
			EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
			EntityManager manager = managerFactory.createEntityManager();
		    try {
		        String sql = "SELECT * FROM videos WHERE id = ?1 AND status = 2";
		        Query q = manager.createNativeQuery(sql, Video.class);
		        q.setParameter(1, id);
	
		        return (Video) q.getSingleResult();
	
		    } catch (Exception e) {
		        return null;
		    } finally {
		    	manager.close();
		    }
		}

	
	public static Video getInfoVideoById(int id) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");

		EntityManager manager = factory.createEntityManager();

		try {
			Video video = manager.find(Video.class, id);

			manager.close();
			return video;
		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return null;
	}
	
	public static List<Video> getVidellAllByCat(int videoId) {
		List<Video> videos = new ArrayList<Video>();
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();

		try {
			Video video = manager.find(Video.class, videoId);
			
			int catId = video.getCategory().getId();
			String sql = "Select * from videos where cat_id = ?1 and status =2 and id <> ?2 order by id desc";
			Query query = manager.createNativeQuery(sql, Video.class);
			query.setParameter(1, catId);
			query.setParameter(2, videoId);
			
			videos = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return videos;
	}
	
	public static List<Video> getVidellAllOfCat(int catId) {
		List<Video> videos = new ArrayList<Video>();
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();

		try {
			String sql = "Select * from videos where cat_id = ?1 and status = 2 order by id desc";
			Query query = manager.createNativeQuery(sql, Video.class);
			query.setParameter(1, catId);
			
			videos = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return videos;
	}
	
	public static List<Video> getLikedVideosByUser(int userId) {
	    List<Video> videos = new ArrayList<>();
	    EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
	    EntityManager manager = factory.createEntityManager();

	    try {
	        String sql = "SELECT v.* FROM videos v "
	                   + "JOIN favourites f ON v.id = f.video_id "
	                   + "WHERE f.user_id = ?1 "
	                   + "ORDER BY v.create_at DESC";

	        Query query = manager.createNativeQuery(sql, Video.class);
	        query.setParameter(1, userId);

	        videos = query.getResultList();
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        manager.close();
	    }

	    return videos;
	}
	
	public static Boolean updateStatusVideo(int videoId, int statusId) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		
		try {
			manager.getTransaction().begin();
			Video videoDB = manager.find(Video.class, videoId);
			
			if (videoDB != null) {
				
				videoDB.setStatus(statusId);
				manager.getTransaction().commit();

				manager.close();
				return true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
		}
	
		manager.close();
		return null;
	}
	
}
