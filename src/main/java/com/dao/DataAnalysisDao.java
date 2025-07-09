package com.dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 数据分析DAO接口
 * 
 * @author 
 * @email 
 * @date 2025-01-15
 */
@Mapper
public interface DataAnalysisDao {
    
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
     * 获取昨日新增用户数
     */
    Integer getNewUsersYesterday();
    
    /**
     * 获取指定日期的新增用户数
     */
    Integer getNewUsersByDate(@Param("date") String date);
    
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
     * 获取最受欢迎的课程（按点击量排序）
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
     * 获取最近7天的作业提交数据
     */
    List<Map<String, Object>> getLast7DaysAssignments();
    
    /**
     * 获取最近7天的考试参与数据
     */
    List<Map<String, Object>> getLast7DaysExams();
    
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
     * 获取优秀率（85分以上）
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
     * 获取最近7天的系统响应时间数据
     */
    List<Map<String, Object>> getLast7DaysResponseTime();
    
    /**
     * 获取最近7天的错误率数据
     */
    List<Map<String, Object>> getLast7DaysErrorRate();
    
    /**
     * 获取最近7天的在线用户数数据
     */
    List<Map<String, Object>> getLast7DaysOnlineUsers();
    
    // ============== 趋势数据统计 ==============
    
    /**
     * 获取最近7天的用户活跃趋势
     */
    List<Map<String, Object>> getUserTrend();
    
    /**
     * 获取最近7天的总用户数趋势
     */
    List<Map<String, Object>> getTotalUsersTrend();
    
    /**
     * 获取最近7天的活跃用户数趋势
     */
    List<Map<String, Object>> getActiveUsersTrend();
    
    /**
     * 获取最近7天的新增用户数趋势
     */
    List<Map<String, Object>> getNewUsersTrend();
    
    // ============== 预警数据查询 ==============
    
    /**
     * 获取长期未活跃的用户
     */
    List<Map<String, Object>> getInactiveUsers();
    
    /**
     * 获取成绩不及格的学生
     */
    List<Map<String, Object>> getFailingStudents();
    
    /**
     * 获取系统异常日志
     */
    List<Map<String, Object>> getSystemErrors();
    
    /**
     * 获取性能异常记录
     */
    List<Map<String, Object>> getPerformanceIssues();
} 