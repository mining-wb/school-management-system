package com.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;

/**
 * Redis连接测试类
 */
@Component
public class RedisConnectionTest implements CommandLineRunner {

    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    @Override
    public void run(String... args) {
        try {
            // 测试Redis连接
            redisTemplate.opsForValue().set("test_key", "test_value");
            System.out.println("Redis连接测试成功！");
            // 清除测试数据
            redisTemplate.delete("test_key");
        } catch (Exception e) {
            System.err.println("Redis连接测试失败：" + e.getMessage());
            e.printStackTrace();
        }
    }
} 