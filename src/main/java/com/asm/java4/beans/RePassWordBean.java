package com.asm.java4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class RePassWordBean {
	private String password;
	private String newPassWord;
	private String reNewPass;
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<String, String>();
		
		if (password == null || password.isBlank() ) {
			map.put("errorPassWord", "Mật khẩu cũ không được để trống");
		}
		
		if (newPassWord == null || newPassWord.isBlank() ) {
			map.put("errorNewPassWord", "Mật khẩu mới không được để trống");
		}else if (newPassWord.length() < 6) {
			map.put("errorNewPassWord", "Mật khẩu mới không được ít hơn 6 ký tự");
		}
		
		if ( reNewPass == null || reNewPass.isBlank()) {
			map.put("errorReNewPass", "Xác nhận mật khẩu mới không được để trống");
		}
		
		if (newPassWord != null && reNewPass != null && !newPassWord.equals(reNewPass)) {
			map.put("errorReNewPass", "Mật khẩu mới và xác nhận mật khẩu mới không trùng");
		}
		
		if (password != null && newPassWord != null && password.equals(newPassWord)) {
			map.put("errorNewPassWord", "Mật khẩu mới và mật khẩu cũ không được trùng");
		}
		return map;
	}
}
