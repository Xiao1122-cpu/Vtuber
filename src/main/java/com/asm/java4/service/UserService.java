package com.asm.java4.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.asm.java4.entity.Category;
import com.asm.java4.entity.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

public class UserService {

	public static Map<String, String> register(User user) {
		Map<String, String> errorMap = new HashMap<String, String>();
		// đọc dữ liệu được config sẵn ở file persistence.xml
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		// khởi tạo kết nối db
		EntityManager manager = managerFactory.createEntityManager();
		try {
			// lệnh sql
			String sql = "Select * " + "From users " + "Where username=?1 or email=?2 or phone=?3";
			Query query = manager.createNativeQuery(sql, User.class);
			query.setParameter(1, user.getUsername());
			query.setParameter(2, user.getEmail());
			query.setParameter(3, user.getPhone());
			// lệnh jpql
//			String jpql = "select * from User u where u.username=?0 or u.email=?1 or u.phone=?2";	
			List<User> usersDB = query.getResultList();
			for (User item : usersDB) {
				if (item.getUsername().equals(user.getUsername())) {
					errorMap.put("errName", "Tên tài khoản đã tồn tại");
				}
				if (item.getEmail().equals(user.getEmail())) {
					errorMap.put("errEmail", "Email đã tồn tại");
				}
				if (item.getPhone().equals(user.getPhone())) {
					errorMap.put("errPhone", "Số điện thoại đã tồn tại");
				}
			}
			if (errorMap.isEmpty()) {
//				Thực hiện insert vào db
				if (!manager.getTransaction().isActive()) {
					manager.getTransaction().begin();
				}
				manager.persist(user);
				manager.getTransaction().commit();
			}
		} catch (Exception e) {
			e.printStackTrace();
			manager.getTransaction().rollback();
		}
		// Ngắt kết nối
		manager.close();
		return errorMap;
	}

	public static User login(String usernameOrEmail, String password) {

		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		try {
			String sql = "SELECT * FROM users WHERE username=?1 OR email=?2";

			Query query = manager.createNativeQuery(sql, User.class);
			query.setParameter(1, usernameOrEmail);
			query.setParameter(2, usernameOrEmail);
			
			List<User> errDB = query.getResultList();
			
			if (errDB.isEmpty()) {
				return null;
			}
			User user = errDB.get(0);

//			if (user.getPassword().equals(password)) { // #1

			if (password.equals(user.getPassword())) { // #2
				manager.close();
				return user;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return null;
	}
	
	public static User getUserInfoById(int id) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();

		try {
			User user = manager.find(User.class, id);
			manager.close();
			return user;
		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return null;
	}
	
	public static User update(User user) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		
		try {
			manager.getTransaction().begin();
			User userDB = manager.find(User.class, user.getId());
			
			if (userDB != null) {

				userDB.setName(user.getName());
				userDB.setEmail(user.getEmail());
				userDB.setPhone(user.getPhone());
				
				if (user.getAvatar() != null && !user.getAvatar().isEmpty()) {
					userDB.setAvatar(user.getAvatar());
				}
				
				manager.merge(userDB);
				manager.getTransaction().commit();

				manager.close();
				return userDB;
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
	
	public static Boolean changePassWord(int userId, String passString) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		
		try {
			manager.getTransaction().begin();
			User userDB = manager.find(User.class, userId);
			
			if (userDB != null) {
				
				userDB.setPassword(passString);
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
	
	public static Boolean updateRole(int userId, int roleId) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		
		try {
			manager.getTransaction().begin();
			User userDB = manager.find(User.class, userId);
			
			if (userDB != null) {
				
				userDB.setRole(roleId);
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
	
	public static Boolean updateStatus(int userId, int statusId) {
		EntityManagerFactory managerFactory = Persistence.createEntityManagerFactory("dbConnect");
		EntityManager manager = managerFactory.createEntityManager();
		
		try {
			manager.getTransaction().begin();
			User userDB = manager.find(User.class, userId);
			
			if (userDB != null) {
				
				userDB.setStatus(statusId);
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
	
	public static List<User> getUserAll() {
		List<User> users = new ArrayList<User>();

		EntityManagerFactory factory = Persistence.createEntityManagerFactory("dbConnect");

		EntityManager manager = factory.createEntityManager();

		try {
			String sql = "SELECT * FROM users where role <> 3";

			Query query = manager.createNativeQuery(sql, User.class);

			users = query.getResultList();

		} catch (Exception e) {
			e.printStackTrace();
		}

		manager.close();
		return users;
	}

}
