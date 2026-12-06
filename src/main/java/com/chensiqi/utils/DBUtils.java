package com.chensiqi.utils;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * 数据库连接工具类
 */
public class DBUtils {
    // 数据库连接地址、账号、密码
    private static final String URL = "jdbc:mysql://localhost:3306/Csq_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASSWORD = "<your-password>"; // 你的MySQL密码
    // 静态代码块：加载驱动
    static {
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * 获取数据库连接
     * @return Connection 连接对象
     * @throws Exception 异常
     */
    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}