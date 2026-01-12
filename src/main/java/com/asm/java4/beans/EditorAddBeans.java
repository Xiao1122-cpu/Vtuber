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
public class EditorAddBeans {
	private String title;
	private String desc;
	private String category; // Lưu value của thẻ select (1, 2, 3...)
	private String publishDate;
	private int status;
	// 2 trường này dùng để hứng tên file kiểm tra validation (xử lý trong controller)
	private String url;
	private Part posterFileName;
	
	public Map<String, String> getError(){
		Map<String, String> map = new HashMap<String, String>();
		
		if (title == null || title.isBlank()) {
			map.put("errTitle", "Tiêu đề video không được bỏ trống");
		}
		
		if (desc == null || desc.isBlank() || desc.length() < 100) {
			map.put("errDesc", "Tiêu đề video không được bỏ trống hoặc dưới 100 ký tự");
		}
		
		if (category == null || category.equals("0") || category.isBlank()) {
			map.put("errCategory", "Vui lòng chọn danh mục");
		}
		
		if (url == null || url.isBlank()) {
			map.put("errVideo", "Liên kết video không được bỏ trống");
		}
		
		if (posterFileName.getSize() == 0) {
			map.put("errPoster", "Vui lòng chọn ảnh thumbnail");
		}
		
		return map;
	}
}

