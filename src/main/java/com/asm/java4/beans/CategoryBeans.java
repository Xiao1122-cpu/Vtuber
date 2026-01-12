package com.asm.java4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class CategoryBeans {
	private String name;
	private String description;
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<>();
		
		if (name == null || name.isBlank()) {
			map.put("errName", "Tên danh mục không được bỏ trống");
		} else if (name.length() < 3) {
			map.put("errName", "Tên danh mục phải từ 3 ký tự trở lên");
		}
		
		if (description != null && description.length() > 200) {
			map.put("errDesc", "Mô tả tối đa 200 ký tự");
		}
		
		return map;
	}
}