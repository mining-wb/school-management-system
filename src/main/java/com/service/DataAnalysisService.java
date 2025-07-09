package com.service;

import java.util.List;
import java.util.Map;

/**
 * 数据分析服务接口
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
public interface DataAnalysisService {
    
    // ============== 用户数据统计 ==============
    
    /**
     * 获取教师总数
     */
    Integer getTeacherTotal();
    
    /**
     * 获取学生总数
     */
    Integer getStudentTotal();
    
    /**
     * 获取管理员总数
     */
    Integer getAdminTotal();
    
    /**
     * 获取今日活跃用户数
     */
    Integer getActiveUsersToday();
    
    /**
     * 获取今日新增用户数
     */
    Integer getNewUsersToday();
    
    /**
     * 获取用户增长率
     */
    Double getUserGrowthRate();
    
    // ============== 内容数据统计 ==============
    
    /**
     * 获取课程总数
     */
    Integer getTotalCourses();
    
    /**
     * 获取作业总数
     */
    Integer getTotalAssignments();
    
    /**
     * 获取考试总数
     */
    Integer getTotalExams();
    
    /**
     * 获取最受欢迎的课程
     */
    List<Map<String, Object>> getPopularCourses();
    
    // ============== 活动数据统计 ==============
    
    /**
     * 获取今日作业提交数
     */
    Integer getTodayAssignmentSubmissions();
    
    /**
     * 获取今日考试参与数
     */
    Integer getTodayExamParticipations();
    
    /**
     * 获取最近7天活动数据
     */
    List<Map<String, Object>> getLast7DaysActivity();
    
    // ============== 成绩数据统计 ==============
    
    /**
     * 获取平均成绩
     */
    Double getAverageScore();
    
    /**
     * 获取及格率
     */
    Double getPassRate();
    
    /**
     * 获取优秀率
     */
    Double getExcellentRate();
    
    /**
     * 获取成绩分布
     */
    List<Map<String, Object>> getScoreDistribution();
    
    // ============== 系统数据统计 ==============
    
    /**
     * 获取平均响应时间
     */
    Double getAverageResponseTime();
    
    /**
     * 获取错误率
     */
    Double getErrorRate();
    
    /**
     * 获取在线用户数
     */
    Integer getOnlineUsers();
    
    /**
     * 获取系统健康状态
     */
    String getSystemHealth();
    
    // ============== 趋势数据统计 ==============
    
    /**
     * 获取用户活跃趋势（最近7天）
     */
    List<Map<String, Object>> getUserTrend();
    
    /**
     * 获取系统性能趋势（最近7天）
     */
    List<Map<String, Object>> getSystemTrend();
    
    // ============== 预警信息 ==============
    
    /**
     * 获取系统预警信息
     */
    List<Map<String, Object>> getSystemAlerts();
} 