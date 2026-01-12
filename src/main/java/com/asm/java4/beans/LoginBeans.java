package com.asm.java4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class LoginBeans {
	private String username;
	private String password;
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<String, String>();
		
		if (username == null || username.isBlank()) {
			map.put("errUsername", "Tên tài khoản không được bỏ trống");
		}
		
		if (password == null || password.isBlank()) {
			map.put("errPassword", "Mật khẩu không được bỏ trống");
		}
		
		return map;
	}
}
