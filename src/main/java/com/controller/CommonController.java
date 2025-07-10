package com.controller;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.ResourceUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.annotation.IgnoreAuth;
import com.baidu.aip.face.AipFace;
import com.baidu.aip.face.MatchRequest;
import com.baidu.aip.util.Base64Util;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.entity.ConfigEntity;
import com.service.CommonService;
import com.service.ConfigService;
import com.utils.BaiduUtil;
import com.utils.FileUtil;
import com.utils.R;

import javax.servlet.http.HttpServletRequest;

/**
 * 通用接口
 */
@RestController
public class CommonController{
	@Autowired
	private CommonService commonService;
	
	@Autowired
	private ConfigService configService;
	
	private static AipFace client = null;
	
	private static String BAIDU_DITU_AK = null;
	
	@RequestMapping("/location")
	public R location(String lng,String lat) {
		if(BAIDU_DITU_AK==null) {
			BAIDU_DITU_AK = configService.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "baidu_ditu_ak")).getValue();
			if(BAIDU_DITU_AK==null) {
				return R.error("请在配置管理中正确配置baidu_ditu_ak");
			}
		}
		Map<String, String> map = BaiduUtil.getCityByLonLat(BAIDU_DITU_AK, lng, lat);
		return R.ok().put("data", map);
	}
	
	/**
	 * 人脸比对
	 * 
	 * @param face1 人脸1
	 * @param face2 人脸2
	 * @return
	 */
	@RequestMapping("/matchFace")
	public R matchFace(String face1, String face2) {
		if(client==null) {
			/*String AppID = configService.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "AppID")).getValue();*/
			String APIKey = configService
					.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "APIKey"))
					.getValue();			String SecretKey = configService.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "SecretKey")).getValue();
			String token = BaiduUtil.getAuth(APIKey, SecretKey);
			if(token==null) {
				return R.error("请在配置管理中正确配置APIKey和SecretKey");
			}
			client = new AipFace(null, APIKey, SecretKey);
			client.setConnectionTimeoutInMillis(2000);
			client.setSocketTimeoutInMillis(60000);
		}
		JSONObject res = null;
		try {
			File file1 = new File(ResourceUtils.getFile("classpath:static/upload").getAbsolutePath()+"/"+face1);
			File file2 = new File(ResourceUtils.getFile("classpath:static/upload").getAbsolutePath()+"/"+face2);
			String img1 = Base64Util.encode(FileUtil.FileToByte(file1));
			String img2 = Base64Util.encode(FileUtil.FileToByte(file2));
			MatchRequest req1 = new MatchRequest(img1, "BASE64");
			MatchRequest req2 = new MatchRequest(img2, "BASE64");
			ArrayList<MatchRequest> requests = new ArrayList<MatchRequest>();
			requests.add(req1);
			requests.add(req2);
			res = client.match(requests);
			System.out.println(res.get("result"));
		} catch (FileNotFoundException e) {
			e.printStackTrace();
			return R.error("文件不存在");
		} catch (IOException e) {
			e.printStackTrace();
		} 
		return R.ok().put("data", com.alibaba.fastjson.JSONObject.parse(res.get("result").toString()));
	}
    
	/**
	 * 获取table表中的column列表(联动接口)
	 * @param table
	 * @param column
	 * @return
	 */
	@IgnoreAuth
	@RequestMapping("/option/{tableName}/{columnName}")
	public R getOption(@PathVariable("tableName") String tableName, @PathVariable("columnName") String columnName,String level,String parent) {
		Map<String, Object> params = new HashMap<String, Object>();
		params.put("table", tableName);
		params.put("column", columnName);
		if(StringUtils.isNotBlank(level)) {
			params.put("level", level);
		}
		if(StringUtils.isNotBlank(parent)) {
			params.put("parent", parent);
		}
		List<String> data = commonService.getOption(params);
		return R.ok().put("data", data);
	}
	
	/**
	 * 根据table中的column获取单条记录
	 * @param table
	 * @param column
	 * @return
	 */
	@IgnoreAuth
	@RequestMapping("/follow/{tableName}/{columnName}")
	public R getFollowByOption(@PathVariable("tableName") String tableName, @PathVariable("columnName") String columnName, @RequestParam String columnValue) {
		Map<String, Object> params = new HashMap<String, Object>();
		params.put("table", tableName);
		params.put("column", columnName);
		params.put("columnValue", columnValue);
		Map<String, Object> result = commonService.getFollowByOption(params);
		return R.ok().put("data", result);
	}
	
	/**
	 * 修改table表的sfsh状态
	 * @param table
	 * @param map
	 * @return
	 */
	@RequestMapping("/sh/{tableName}")
	public R sh(@PathVariable("tableName") String tableName, @RequestBody Map<String, Object> map) {
		map.put("table", tableName);
		commonService.sh(map);
		return R.ok();
	}
	
	/**
	 * 获取需要提醒的记录数
	 * @param tableName
	 * @param columnName
	 * @param type 1:数字 2:日期
	 * @param map
	 * @return
	 */
	@IgnoreAuth
	@RequestMapping("/remind/{tableName}/{columnName}/{type}")
	public R remindCount(@PathVariable("tableName") String tableName, @PathVariable("columnName") String columnName, 
						 @PathVariable("type") String type,@RequestParam Map<String, Object> map) {
		map.put("table", tableName);
		map.put("column", columnName);
		map.put("type", type);
		
		if(type.equals("2")) {
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			Calendar c = Calendar.getInstance();
			Date remindStartDate = null;
			Date remindEndDate = null;
			if(map.get("remindstart")!=null) {
				Integer remindStart = Integer.parseInt(map.get("remindstart").toString());
				c.setTime(new Date()); 
				c.add(Calendar.DAY_OF_MONTH,remindStart);
				remindStartDate = c.getTime();
				map.put("remindstart", sdf.format(remindStartDate));
			}
			if(map.get("remindend")!=null) {
				Integer remindEnd = Integer.parseInt(map.get("remindend").toString());
				c.setTime(new Date());
				c.add(Calendar.DAY_OF_MONTH,remindEnd);
				remindEndDate = c.getTime();
				map.put("remindend", sdf.format(remindEndDate));
			}
		}
		
		int count = commonService.remindCount(map);
		return R.ok().put("count", count);
	}
	
	/**
	 * 单列求和
	 */
	@IgnoreAuth
	@RequestMapping("/cal/{tableName}/{columnName}")
	public R cal(@PathVariable("tableName") String tableName, @PathVariable("columnName") String columnName) {
		Map<String, Object> params = new HashMap<String, Object>();
		params.put("table", tableName);
		params.put("column", columnName);
		Map<String, Object> result = commonService.selectCal(params);
		return R.ok().put("data", result);
	}
	
	/**
	 * 分组统计
	 */
	@IgnoreAuth
	@RequestMapping("/group/{tableName}/{columnName}")
	public R group(@PathVariable("tableName") String tableName, @PathVariable("columnName") String columnName) {
		Map<String, Object> params = new HashMap<String, Object>();
		params.put("table", tableName);
		params.put("column", columnName);
		List<Map<String, Object>> result = commonService.selectGroup(params);
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
		for(Map<String, Object> m : result) {
			for(String k : m.keySet()) {
				if(m.get(k) instanceof Date) {
					m.put(k, sdf.format((Date)m.get(k)));
				}
			}
		}
		return R.ok().put("data", result);
	}
	
	/**
	 * （按值统计）
	 */
	@IgnoreAuth
	@RequestMapping("/value/{tableName}/{xColumnName}/{yColumnName}")
	public R value(@PathVariable("tableName") String tableName, @PathVariable("yColumnName") String yColumnName, @PathVariable("xColumnName") String xColumnName) {
		Map<String, Object> params = new HashMap<String, Object>();
		params.put("table", tableName);
		params.put("xColumn", xColumnName);
		params.put("yColumn", yColumnName);
		List<Map<String, Object>> result = commonService.selectValue(params);
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
		for(Map<String, Object> m : result) {
			for(String k : m.keySet()) {
				if(m.get(k) instanceof Date) {
					m.put(k, sdf.format((Date)m.get(k)));
				}
			}
		}
		return R.ok().put("data", result);
	}
	
	@IgnoreAuth
	@RequestMapping("/menu/list")
	public R menuList(HttpServletRequest request) {
		List<Map<String, Object>> menuList = new ArrayList<>();
		
		// 获取当前用户信息
		String role = (String) request.getSession().getAttribute("role");
		String tableName = (String) request.getSession().getAttribute("tableName");
		
		// 如果没有角色信息，返回空菜单
		if (role == null && tableName == null) {
			return R.ok().put("data", menuList);
		}
		
		// 超级管理员和管理员显示所有菜单
		if ("管理员".equals(role) || "users".equals(tableName) || "SUPER_ADMIN".equals(role)) {
			// 课程管理
			Map<String, Object> kechengMenu = new HashMap<>();
			kechengMenu.put("menuId", "1");
			kechengMenu.put("name", "课程管理");
			kechengMenu.put("url", "kechengxinxi");
			kechengMenu.put("icon", "el-icon-notebook-2");
			menuList.add(kechengMenu);
			
			// 作业管理
			Map<String, Object> zuoyeMenu = new HashMap<>();
			zuoyeMenu.put("menuId", "2");
			zuoyeMenu.put("name", "作业管理");
			zuoyeMenu.put("url", "kechengzuoye");
			zuoyeMenu.put("icon", "el-icon-edit-outline");
			menuList.add(zuoyeMenu);
			
			// 课程评论管理
			Map<String, Object> commentMenu = new HashMap<>();
			commentMenu.put("menuId", "3");
			commentMenu.put("name", "课程评论管理");
			commentMenu.put("url", "discusskechengxinxi");
			commentMenu.put("icon", "el-icon-chat-line-square");
			menuList.add(commentMenu);
			
			// 作业评论管理
			Map<String, Object> homeworkCommentMenu = new HashMap<>();
			homeworkCommentMenu.put("menuId", "4");
			homeworkCommentMenu.put("name", "作业评论管理");
			homeworkCommentMenu.put("url", "discusskechengzuoye");
			homeworkCommentMenu.put("icon", "el-icon-chat-dot-square");
			menuList.add(homeworkCommentMenu);
			
			// 试卷管理
			Map<String, Object> examMenu = new HashMap<>();
			examMenu.put("menuId", "5");
			examMenu.put("name", "试卷管理");
			examMenu.put("url", "exampaper");
			examMenu.put("icon", "el-icon-s-order");
			menuList.add(examMenu);
			
			// 试题管理
			Map<String, Object> questionMenu = new HashMap<>();
			questionMenu.put("menuId", "6");
			questionMenu.put("name", "试题管理");
			questionMenu.put("url", "examquestion");
			questionMenu.put("icon", "el-icon-edit");
			menuList.add(questionMenu);
			
			// 教师管理
			Map<String, Object> teacherMenu = new HashMap<>();
			teacherMenu.put("menuId", "7");
			teacherMenu.put("name", "教师管理");
			teacherMenu.put("url", "jiaoshi");
			teacherMenu.put("icon", "el-icon-user");
			menuList.add(teacherMenu);
			
			// 学生管理
			Map<String, Object> studentMenu = new HashMap<>();
			studentMenu.put("menuId", "8");
			studentMenu.put("name", "学生管理");
			studentMenu.put("url", "xuesheng");
			studentMenu.put("icon", "el-icon-user-solid");
			menuList.add(studentMenu);
			
			// 学生选课管理
			Map<String, Object> xuankeMenu = new HashMap<>();
			xuankeMenu.put("menuId", "9");
			xuankeMenu.put("name", "学生选课管理");
			xuankeMenu.put("url", "xueshengxuanke");
			xuankeMenu.put("icon", "el-icon-tickets");
			menuList.add(xuankeMenu);
			
			// 学生作业管理
			Map<String, Object> xueshengzuoyeMenu = new HashMap<>();
			xueshengzuoyeMenu.put("menuId", "10");
			xueshengzuoyeMenu.put("name", "学生作业管理");
			xueshengzuoyeMenu.put("url", "xueshengzuoye");
			xueshengzuoyeMenu.put("icon", "el-icon-document");
			menuList.add(xueshengzuoyeMenu);
			
			// 学生成绩管理
			Map<String, Object> chengjiMenu = new HashMap<>();
			chengjiMenu.put("menuId", "11");
			chengjiMenu.put("name", "学生成绩管理");
			chengjiMenu.put("url", "xueshengchengji");
			chengjiMenu.put("icon", "el-icon-data-line");
			menuList.add(chengjiMenu);
			
			// 考试记录管理
			Map<String, Object> examRecordMenu = new HashMap<>();
			examRecordMenu.put("menuId", "12");
			examRecordMenu.put("name", "考试记录管理");
			examRecordMenu.put("url", "examrecord");
			examRecordMenu.put("icon", "el-icon-document-checked");
			menuList.add(examRecordMenu);
			
			// 错题本管理
			Map<String, Object> failRecordMenu = new HashMap<>();
			failRecordMenu.put("menuId", "13");
			failRecordMenu.put("name", "错题本管理");
			failRecordMenu.put("url", "examfailrecord");
			failRecordMenu.put("icon", "el-icon-warning");
			menuList.add(failRecordMenu);
			
			// 用户管理
			Map<String, Object> usersMenu = new HashMap<>();
			usersMenu.put("menuId", "14");
			usersMenu.put("name", "用户管理");
			usersMenu.put("url", "users");
			usersMenu.put("icon", "el-icon-user");
			menuList.add(usersMenu);
			
			// 角色管理
			Map<String, Object> roleMenu = new HashMap<>();
			roleMenu.put("menuId", "15");
			roleMenu.put("name", "角色管理");
			roleMenu.put("url", "role");
			roleMenu.put("icon", "el-icon-s-check");
			menuList.add(roleMenu);
			
			// 权限管理
			Map<String, Object> permissionMenu = new HashMap<>();
			permissionMenu.put("menuId", "16");
			permissionMenu.put("name", "权限管理");
			permissionMenu.put("url", "permission");
			permissionMenu.put("icon", "el-icon-s-tools");
			menuList.add(permissionMenu);
			
			// 数据监控分析
			Map<String, Object> analysisMenu = new HashMap<>();
			analysisMenu.put("menuId", "17");
			analysisMenu.put("name", "数据监控分析");
			analysisMenu.put("url", "fenxi");
			analysisMenu.put("icon", "el-icon-monitor");
			menuList.add(analysisMenu);
			
			// 系统配置
			Map<String, Object> configMenu = new HashMap<>();
			configMenu.put("menuId", "18");
			configMenu.put("name", "系统配置");
			configMenu.put("url", "config");
			configMenu.put("icon", "el-icon-setting");
			menuList.add(configMenu);
			
			// 公告管理
			Map<String, Object> newsMenu = new HashMap<>();
			newsMenu.put("menuId", "19");
			newsMenu.put("name", "公告管理");
			newsMenu.put("url", "news");
			newsMenu.put("icon", "el-icon-bell");
			menuList.add(newsMenu);
			
		} else if ("jiaoshi".equals(tableName) || "教师".equals(role) || "TEACHER".equals(role)) {
			// 教师权限菜单
			// 课程管理
			Map<String, Object> kechengMenu = new HashMap<>();
			kechengMenu.put("menuId", "1");
			kechengMenu.put("name", "课程管理");
			kechengMenu.put("url", "kechengxinxi");
			kechengMenu.put("icon", "el-icon-notebook-2");
			menuList.add(kechengMenu);
			
			// 作业管理
			Map<String, Object> zuoyeMenu = new HashMap<>();
			zuoyeMenu.put("menuId", "2");
			zuoyeMenu.put("name", "作业管理");
			zuoyeMenu.put("url", "kechengzuoye");
			zuoyeMenu.put("icon", "el-icon-edit-outline");
			menuList.add(zuoyeMenu);
			
			// 课程评论管理
			Map<String, Object> commentMenu = new HashMap<>();
			commentMenu.put("menuId", "3");
			commentMenu.put("name", "课程评论管理");
			commentMenu.put("url", "discusskechengxinxi");
			commentMenu.put("icon", "el-icon-chat-line-square");
			menuList.add(commentMenu);
			
			// 作业评论管理
			Map<String, Object> homeworkCommentMenu = new HashMap<>();
			homeworkCommentMenu.put("menuId", "4");
			homeworkCommentMenu.put("name", "作业评论管理");
			homeworkCommentMenu.put("url", "discusskechengzuoye");
			homeworkCommentMenu.put("icon", "el-icon-chat-dot-square");
			menuList.add(homeworkCommentMenu);
			
			// 试卷管理
			Map<String, Object> examMenu = new HashMap<>();
			examMenu.put("menuId", "5");
			examMenu.put("name", "试卷管理");
			examMenu.put("url", "exampaper");
			examMenu.put("icon", "el-icon-s-order");
			menuList.add(examMenu);
			
			// 试题管理
			Map<String, Object> questionMenu = new HashMap<>();
			questionMenu.put("menuId", "6");
			questionMenu.put("name", "试题管理");
			questionMenu.put("url", "examquestion");
			questionMenu.put("icon", "el-icon-edit");
			menuList.add(questionMenu);
			
			// 学生选课管理
			Map<String, Object> xuankeMenu = new HashMap<>();
			xuankeMenu.put("menuId", "7");
			xuankeMenu.put("name", "学生选课管理");
			xuankeMenu.put("url", "xueshengxuanke");
			xuankeMenu.put("icon", "el-icon-tickets");
			menuList.add(xuankeMenu);
			
			// 学生作业管理
			Map<String, Object> xueshengzuoyeMenu = new HashMap<>();
			xueshengzuoyeMenu.put("menuId", "8");
			xueshengzuoyeMenu.put("name", "学生作业管理");
			xueshengzuoyeMenu.put("url", "xueshengzuoye");
			xueshengzuoyeMenu.put("icon", "el-icon-document");
			menuList.add(xueshengzuoyeMenu);
			
			// 学生成绩管理
			Map<String, Object> chengjiMenu = new HashMap<>();
			chengjiMenu.put("menuId", "9");
			chengjiMenu.put("name", "学生成绩管理");
			chengjiMenu.put("url", "xueshengchengji");
			chengjiMenu.put("icon", "el-icon-data-line");
			menuList.add(chengjiMenu);
			
			// 考试记录管理
			Map<String, Object> examRecordMenu = new HashMap<>();
			examRecordMenu.put("menuId", "10");
			examRecordMenu.put("name", "考试记录管理");
			examRecordMenu.put("url", "examrecord");
			examRecordMenu.put("icon", "el-icon-document-checked");
			menuList.add(examRecordMenu);
			
			// 错题本管理
			Map<String, Object> failRecordMenu = new HashMap<>();
			failRecordMenu.put("menuId", "11");
			failRecordMenu.put("name", "错题本管理");
			failRecordMenu.put("url", "examfailrecord");
			failRecordMenu.put("icon", "el-icon-warning");
			menuList.add(failRecordMenu);
			
		} else if ("xuesheng".equals(tableName) || "学生".equals(role) || "STUDENT".equals(role)) {
			// 学生权限菜单
			// 课程信息（只读）
			Map<String, Object> kechengMenu = new HashMap<>();
			kechengMenu.put("menuId", "1");
			kechengMenu.put("name", "课程信息");
			kechengMenu.put("url", "kechengxinxi");
			kechengMenu.put("icon", "el-icon-notebook-2");
			menuList.add(kechengMenu);
			
			// 课程作业（只读）
			Map<String, Object> zuoyeMenu = new HashMap<>();
			zuoyeMenu.put("menuId", "2");
			zuoyeMenu.put("name", "课程作业");
			zuoyeMenu.put("url", "kechengzuoye");
			zuoyeMenu.put("icon", "el-icon-edit-outline");
			menuList.add(zuoyeMenu);
			
			// 学生选课
			Map<String, Object> xuankeMenu = new HashMap<>();
			xuankeMenu.put("menuId", "3");
			xuankeMenu.put("name", "我的选课");
			xuankeMenu.put("url", "xueshengxuanke");
			xuankeMenu.put("icon", "el-icon-tickets");
			menuList.add(xuankeMenu);
			
			// 学生作业
			Map<String, Object> xueshengzuoyeMenu = new HashMap<>();
			xueshengzuoyeMenu.put("menuId", "4");
			xueshengzuoyeMenu.put("name", "我的作业");
			xueshengzuoyeMenu.put("url", "xueshengzuoye");
			xueshengzuoyeMenu.put("icon", "el-icon-document");
			menuList.add(xueshengzuoyeMenu);
			
			// 学生成绩
			Map<String, Object> chengjiMenu = new HashMap<>();
			chengjiMenu.put("menuId", "5");
			chengjiMenu.put("name", "我的成绩");
			chengjiMenu.put("url", "xueshengchengji");
			chengjiMenu.put("icon", "el-icon-data-line");
			menuList.add(chengjiMenu);
			
			// 考试记录
			Map<String, Object> examRecordMenu = new HashMap<>();
			examRecordMenu.put("menuId", "6");
			examRecordMenu.put("name", "考试记录");
			examRecordMenu.put("url", "examrecord");
			examRecordMenu.put("icon", "el-icon-document-checked");
			menuList.add(examRecordMenu);
			
			// 错题本
			Map<String, Object> failRecordMenu = new HashMap<>();
			failRecordMenu.put("menuId", "7");
			failRecordMenu.put("name", "错题本");
			failRecordMenu.put("url", "examfailrecord");
			failRecordMenu.put("icon", "el-icon-warning");
			menuList.add(failRecordMenu);
			
			// 我的收藏
			Map<String, Object> storeupMenu = new HashMap<>();
			storeupMenu.put("menuId", "8");
			storeupMenu.put("name", "我的收藏");
			storeupMenu.put("url", "storeup");
			storeupMenu.put("icon", "el-icon-star-on");
			menuList.add(storeupMenu);
		}
		
		return R.ok().put("data", menuList);
	}
}
