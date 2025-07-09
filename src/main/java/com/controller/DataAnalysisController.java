package com.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Date;
import java.text.SimpleDateFormat;
import java.util.Calendar;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.service.DataAnalysisService;
import com.utils.R;

/**
 * 数据分析
 * 后端接口
 * @author 
 * @email 
 * @date 2025-01-15
 */
@RestController
@RequestMapping("/data-analysis")
public class DataAnalysisController {
    
    @Autowired
    private DataAnalysisService dataAnalysisService;
    
    /**
     * 获取用户数据统计
     */
    @RequestMapping("/user-stats")
    public R getUserStats(HttpServletRequest request) {
        Map<String, Object> userStats = new HashMap<>();
        
        // 获取用户总数统计
        userStats.put("teacherTotal", dataAnalysisService.getTeacherTotal());
        userStats.put("studentTotal", dataAnalysisService.getStudentTotal());
        userStats.put("adminTotal", dataAnalysisService.getAdminTotal());
        
        // 获取活跃用户数（今日有token活动的用户）
        userStats.put("activeUsers", dataAnalysisService.getActiveUsersToday());
        
        // 获取新增用户数（今日注册的用户）
        userStats.put("newUsers", dataAnalysisService.getNewUsersToday());
        
        // 计算用户增长率（与昨天相比）
        userStats.put("userGrowthRate", dataAnalysisService.getUserGrowthRate());
        
        return R.ok().put("data", userStats);
    }
    
    /**
     * 获取内容数据统计
     */
    @RequestMapping("/content-stats")
    public R getContentStats(HttpServletRequest request) {
        Map<String, Object> contentStats = new HashMap<>();
        
        // 获取课程总数
        contentStats.put("totalCourses", dataAnalysisService.getTotalCourses());
        
        // 获取作业总数
        contentStats.put("totalAssignments", dataAnalysisService.getTotalAssignments());
        
        // 获取考试总数
        contentStats.put("totalExams", dataAnalysisService.getTotalExams());
        
        // 获取最受欢迎的课程
        contentStats.put("popularCourses", dataAnalysisService.getPopularCourses());
        
        return R.ok().put("data", contentStats);
    }
    
    /**
     * 获取活动数据统计
     */
    @RequestMapping("/activity-stats")
    public R getActivityStats(HttpServletRequest request) {
        Map<String, Object> activityStats = new HashMap<>();
        
        // 获取今日作业提交数
        activityStats.put("todayAssignmentSubmissions", dataAnalysisService.getTodayAssignmentSubmissions());
        
        // 获取今日考试参与数
        activityStats.put("todayExamParticipations", dataAnalysisService.getTodayExamParticipations());
        
        // 获取最近7天活动趋势
        activityStats.put("last7DaysActivity", dataAnalysisService.getLast7DaysActivity());
        
        return R.ok().put("data", activityStats);
    }
    
    /**
     * 获取成绩数据统计
     */
    @RequestMapping("/score-stats")
    public R getScoreStats(HttpServletRequest request) {
        Map<String, Object> scoreStats = new HashMap<>();
        
        // 获取平均成绩
        scoreStats.put("averageScore", dataAnalysisService.getAverageScore());
        
        // 获取及格率
        scoreStats.put("passRate", dataAnalysisService.getPassRate());
        
        // 获取优秀率
        scoreStats.put("excellentRate", dataAnalysisService.getExcellentRate());
        
        // 获取成绩分布
        scoreStats.put("scoreDistribution", dataAnalysisService.getScoreDistribution());
        
        return R.ok().put("data", scoreStats);
    }
    
    /**
     * 获取系统数据统计
     */
    @RequestMapping("/system-stats")
    public R getSystemStats(HttpServletRequest request) {
        Map<String, Object> systemStats = new HashMap<>();
        
        // 获取平均响应时间
        systemStats.put("averageResponseTime", dataAnalysisService.getAverageResponseTime());
        
        // 获取错误率
        systemStats.put("errorRate", dataAnalysisService.getErrorRate());
        
        // 获取在线用户数
        systemStats.put("onlineUsers", dataAnalysisService.getOnlineUsers());
        
        // 获取系统健康状态
        systemStats.put("systemHealth", dataAnalysisService.getSystemHealth());
        
        return R.ok().put("data", systemStats);
    }
    
    /**
     * 获取用户活跃趋势（最近7天）
     */
    @RequestMapping("/user-trend")
    public R getUserTrend(HttpServletRequest request) {
        List<Map<String, Object>> trendData = dataAnalysisService.getUserTrend();
        return R.ok().put("data", trendData);
    }
    
    /**
     * 获取系统性能趋势（最近7天）
     */
    @RequestMapping("/system-trend")
    public R getSystemTrend(HttpServletRequest request) {
        List<Map<String, Object>> trendData = dataAnalysisService.getSystemTrend();
        return R.ok().put("data", trendData);
    }
    
    /**
     * 获取预警信息
     */
    @RequestMapping("/alerts")
    public R getAlerts(HttpServletRequest request) {
        List<Map<String, Object>> alerts = dataAnalysisService.getSystemAlerts();
        return R.ok().put("data", alerts);
    }
    
    /**
     * 获取综合仪表板数据
     */
    @RequestMapping("/dashboard")
    public R getDashboard(HttpServletRequest request) {
        Map<String, Object> dashboard = new HashMap<>();
        
        // 用户数据
        Map<String, Object> userStats = new HashMap<>();
        userStats.put("teacherTotal", dataAnalysisService.getTeacherTotal());
        userStats.put("studentTotal", dataAnalysisService.getStudentTotal());
        userStats.put("adminTotal", dataAnalysisService.getAdminTotal());
        userStats.put("activeUsers", dataAnalysisService.getActiveUsersToday());
        userStats.put("newUsers", dataAnalysisService.getNewUsersToday());
        userStats.put("userGrowthRate", dataAnalysisService.getUserGrowthRate());
        
        // 内容数据
        Map<String, Object> contentStats = new HashMap<>();
        contentStats.put("totalCourses", dataAnalysisService.getTotalCourses());
        contentStats.put("totalAssignments", dataAnalysisService.getTotalAssignments());
        contentStats.put("totalExams", dataAnalysisService.getTotalExams());
        
        // 活动数据
        Map<String, Object> activityStats = new HashMap<>();
        activityStats.put("todayAssignmentSubmissions", dataAnalysisService.getTodayAssignmentSubmissions());
        activityStats.put("todayExamParticipations", dataAnalysisService.getTodayExamParticipations());
        
        // 成绩数据
        Map<String, Object> scoreStats = new HashMap<>();
        scoreStats.put("averageScore", dataAnalysisService.getAverageScore());
        scoreStats.put("passRate", dataAnalysisService.getPassRate());
        scoreStats.put("excellentRate", dataAnalysisService.getExcellentRate());
        
        // 系统数据
        Map<String, Object> systemStats = new HashMap<>();
        systemStats.put("averageResponseTime", dataAnalysisService.getAverageResponseTime());
        systemStats.put("errorRate", dataAnalysisService.getErrorRate());
        systemStats.put("onlineUsers", dataAnalysisService.getOnlineUsers());
        
        dashboard.put("userStats", userStats);
        dashboard.put("contentStats", contentStats);
        dashboard.put("activityStats", activityStats);
        dashboard.put("scoreStats", scoreStats);
        dashboard.put("systemStats", systemStats);
        
        // 获取预警信息
        dashboard.put("alerts", dataAnalysisService.getSystemAlerts());
        
        return R.ok().put("data", dashboard);
    }
} 