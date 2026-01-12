package com.asm.java4.beans;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.Part;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ProfileBeans {
	private String username; // Tên hiển thị
	private String email;
	private String phone;
	private String fullname;
	private Part avatar;// Thường profile ít khi hiện pass, nhưng mình làm theo mẫu của bạn
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<String, String>();
		
		if (username == null || username.isBlank()) {
			map.put("errUsername", "Tên tài khoản không được bỏ trống");
		}
		
		if (email == null || email.isBlank()) {
			map.put("errEmail", "Email không được bỏ trống");
		} else if (!email.contains("@")) {
			map.put("errEmail", "Email không đúng định dạng");
		}
		
		if (phone == null || phone.isBlank()){
			map.put("errPhone", "Số điện thoại không được bỏ trống");
		} else if (!phone.matches("\\d{10,11}")) {
			map.put("errPhone", "Số điện thoại phải là 10-11 số");
		}
		
		if (fullname == null || fullname.isBlank()) {
			map.put("errFullName", "Họ Và Tên Không được để trống");
		}
		
		if (this.avatar != null && this.avatar.getSize() > 0) {
	     
	        String filename = this.avatar.getSubmittedFileName();
	        if (filename == null || filename.isEmpty()) {
	        	
	        } else if (this.avatar.getSize() == 0) {
	             map.put("errAvatar", "File ảnh không hợp lệ");
	        }
	    }
		return map;
	}
}