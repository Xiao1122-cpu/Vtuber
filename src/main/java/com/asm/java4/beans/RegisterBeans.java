package com.asm.java4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class RegisterBeans {
	private String username;
	private String email;
	private String password;
	private String fullname;
	private String phone;
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<String, String>();
		
		// Validate Username
		if (username == null || username.isBlank()) {
			map.put("errUsername", "Tên tài khoản không được bỏ trống");
		}
		// Validate Email
		if (email == null || email.isBlank()) {
			map.put("errEmail", "Email không được bỏ trống");
		} else if (!email.contains("@")) {
			map.put("errEmail", "Email không đúng định dạng");
		}
		if (phone.isBlank()){
			map.put("errPhone", "Số điện thoại không được bỏ trống");
		}
		// Validate Password
		if (password == null || password.isBlank()) {
			map.put("errPassword", "Mật khẩu không được bỏ trống");
		} else if (password.length() < 6) {
			map.put("errPassword", "Mật khẩu phải từ 6 ký tự trở lên");
		}
		if (fullname.isBlank()) {
			map.put("errName", "Tên không được bỏ trống");
		}
		
		return map;
	}
}