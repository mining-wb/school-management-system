package com.controller;

import java.util.Arrays;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.ExamrecordEntity;
import com.service.ExamrecordService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;

/**
 * 错题本
 */
@RestController
@RequestMapping("/examfailrecord")
public class ExamfailrecordController {
    @Autowired
    private ExamrecordService examrecordService;

    /**
     * 列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ExamrecordEntity examrecord, HttpServletRequest request) {
        // 设置myscore为0，表示错题
        params.put("myscore", "0");
        
        // 如果不是管理员，只能查看自己的错题
        if (!request.getSession().getAttribute("role").toString().equals("管理员")) {
            examrecord.setUserid((Long)request.getSession().getAttribute("userId"));
        }
        
        EntityWrapper<ExamrecordEntity> ew = new EntityWrapper<ExamrecordEntity>();
        PageUtils page = examrecordService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, examrecord), params), params));
        return R.ok().put("data", page);
    }
} 