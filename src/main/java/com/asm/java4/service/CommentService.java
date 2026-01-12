package com.asm.java4.service;

import java.util.ArrayList;
import java.util.List;

import com.asm.java4.entity.Comment;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

public class CommentService {

	// Lấy tất cả comment gốc của 1 video (không có parent)
	public static List<Comment> getRootCommentsByVideoId(int videoId) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();
		List<Comment> comments = new ArrayList<>();

		try {
			String sql = "SELECT * FROM comments WHERE video_id = ?1 AND parent_id IS NULL AND status = 1 ORDER BY id DESC";
			Query query = manager.createNativeQuery(sql, Comment.class);
			query.setParameter(1, videoId);
			comments = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}

		return comments;
	}

	// Lấy tất cả comment con của 1 comment cha
	public static List<Comment> getRepliesByParentId(int parentId) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();
		List<Comment> replies = new ArrayList<>();

		try {
			String sql = "SELECT * FROM comments WHERE parent_id = ?1 AND status = 1 ORDER BY id ASC";
			Query query = manager.createNativeQuery(sql, Comment.class);
			query.setParameter(1, parentId);
			replies = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}

		return replies;
	}

	// Đệ quy để build cây comment hoàn chỉnh
	public static List<Comment> buildCommentTree(int videoId) {
		List<Comment> rootComments = getRootCommentsByVideoId(videoId);

		for (Comment comment : rootComments) {
			loadRepliesRecursive(comment);
		}

		return rootComments;
	}

	// Hàm đệ quy load replies cho mỗi comment
	private static void loadRepliesRecursive(Comment comment) {
		List<Comment> replies = getRepliesByParentId(comment.getId());
		comment.setComments(replies);

		// Đệ quy cho từng reply
		for (Comment reply : replies) {
			loadRepliesRecursive(reply);
		}
	}

	// Thêm comment mới
	public static boolean addComment(int videoId, int userId, String content, Integer parentId) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();

		try {
			manager.getTransaction().begin();

			Comment comment = new Comment();
			comment.setContent(content);
			comment.setStatus(true);

			Video video = manager.find(Video.class, videoId);
			comment.setVideo(video);

			User user = manager.find(User.class, userId);
			comment.setUser(user);

			if (parentId != null) {
				Comment parent = manager.find(Comment.class, parentId);
	            if (parent == null || parent.getComment() != null) {
	                return false; 
	            }
				comment.setComment(parent);
			}

			manager.persist(comment);
			manager.getTransaction().commit();

			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
			return false;
		} finally {
			manager.close();
		}
	}

	// Xóa comment (soft delete - chỉ đổi status)
	public static boolean deleteComment(int commentId, int userId) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();

		try {
			manager.getTransaction().begin();

			Comment comment = manager.find(Comment.class, commentId);

			if (comment != null && comment.getUser().getId() == userId) {
				comment.setStatus(false);
				manager.merge(comment);
				manager.getTransaction().commit();
				return true;
			}

			return false;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
			return false;
		} finally {
			manager.close();
		}
	}

	// Đếm tổng số comment của video (bao gồm cả replies)
	public static int countCommentsByVideoId(int videoId) {
		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = factory.createEntityManager();

		try {
			String sql = "SELECT COUNT(*) FROM comments WHERE video_id = ?1 AND status = 1";
			Query query = manager.createNativeQuery(sql);
			query.setParameter(1, videoId);

			Long count = ((Number) query.getSingleResult()).longValue();
			return count.intValue();
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		} finally {
			manager.close();
		}
	}
}
