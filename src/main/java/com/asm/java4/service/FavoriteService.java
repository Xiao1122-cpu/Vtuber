package com.asm.java4.service;

import com.asm.java4.entity.Favorites;
import com.asm.java4.entity.User;
import com.asm.java4.entity.Video;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

public class FavoriteService {
	public static boolean isLiked(int userId, int videoId) {
        EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
        EntityManager manager = factory.createEntityManager();

        try {
            String sql = "SELECT * FROM favourites WHERE user_id = ?1 AND video_id = ?2";
            Query query = manager.createNativeQuery(sql, Favorites.class);
            query.setParameter(1, userId);
            query.setParameter(2, videoId);

            Favorites fav = (Favorites) query.getSingleResult();
            return fav != null;

        } catch (Exception e) {
            // Không tìm thấy favorite → chưa like
            return false;
        } finally {
            manager.close();
        }
    }

    public static void toggleLike(int userId, int videoId) {
        User user = UserService.getUserInfoById(userId);
        Video video = VideoService.getPublicVideoById(videoId);

        if (user == null || video == null) return;

        Favorites old = findFavorite(userId, videoId);

        EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
        EntityManager manager = factory.createEntityManager();

        try {
            manager.getTransaction().begin();
            if (old != null) { 
                manager.remove(manager.merge(old));
            } else { 
                Favorites fav = new Favorites();
                fav.setUser(user);
                fav.setVideo(video);
                manager.persist(fav);
            }
            manager.getTransaction().commit();
        } catch (Exception e) {
            manager.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            manager.close();
        }
    }

    private static Favorites findFavorite(int userId, int videoId) {
        EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");
        EntityManager manager = factory.createEntityManager();
        try {
            String sql = "SELECT * FROM favourites WHERE user_id = ?1 AND video_id = ?2";
            Query query = manager.createNativeQuery(sql, Favorites.class);
            query.setParameter(1, userId);
            query.setParameter(2, videoId);
            return (Favorites) query.getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            manager.close();
        }
    }

}
