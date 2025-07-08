package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 首页控制器
 */
@Controller
public class IndexController {

    /**
     * 根路径重定向到入口页面
     */
    @GetMapping("/")
    public void root(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("/management-system/entry.html");
    }

    /**
     * 入口页面
     */
    @GetMapping("/entry")
    public String entry() {
        return "entry";
    }
} 