package com.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 配置图片资源映射
        registry.addResourceHandler("/upload/**")
                .addResourceLocations("classpath:/static/upload/");
                
        // 配置前端静态资源映射
        registry.addResourceHandler("/management-system/front/**")
                .addResourceLocations("classpath:/front/front/");
                
        registry.addResourceHandler("/management-system/admin/**")
                .addResourceLocations("classpath:/admin/admin/");
        
        // 配置js、css等资源映射
        registry.addResourceHandler("/front/**")
                .addResourceLocations("classpath:/front/front/");
                
        registry.addResourceHandler("/js/**")
                .addResourceLocations("classpath:/front/front/js/");
                
        registry.addResourceHandler("/css/**")
                .addResourceLocations("classpath:/front/front/css/");
                
        registry.addResourceHandler("/layui/**")
                .addResourceLocations("classpath:/front/front/layui/");
                
        registry.addResourceHandler("/modules/**")
                .addResourceLocations("classpath:/front/front/modules/");
                
        registry.addResourceHandler("/img/**")
                .addResourceLocations("classpath:/front/front/img/");
                
        // 配置通配符映射，处理其他静态资源
        registry.addResourceHandler("/**/*.jpg", "/**/*.jpeg", "/**/*.png", "/**/*.gif")
                .addResourceLocations(
                    "classpath:/static/upload/",
                    "classpath:/front/front/img/",
                    "classpath:/admin/admin/src/assets/img/"
                );
    }
} 