package com.chensiqi.dao;

import com.chensiqi.utils.DBUtils;
import com.chensiqi.vo.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * 用户数据访问层
 */
public class UserDao {

    /**
     * 用户注册：将用户信息插入数据库
     */
    public boolean register(User user) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "INSERT INTO user(username, password, email) VALUES(?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, user.getUsername());
        ps.setString(2, user.getPassword());
        ps.setString(3, user.getEmail());

        int rows = ps.executeUpdate();
        ps.close();
        conn.close();
        return rows > 0;
    }

    /**
     * 用户登录：根据用户名与加密后的密码校验身份
     */
    public User login(String username, String password) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT * FROM user WHERE username=? AND password=?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();
        User user = null;
        if (rs.next()) {
            user = new User();
            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
        }

        rs.close();
        ps.close();
        conn.close();
        return user;
    }

    /**
     * 修改用户名
     */
    public boolean updateName(int id, String newName) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "UPDATE user SET username=? WHERE id=?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, newName);
        ps.setInt(2, id);

        int rows = ps.executeUpdate();
        ps.close();
        conn.close();
        return rows > 0;
    }

    /**
     * 修改用户密码
     */
    public boolean updatePassword(int id, String newPassword) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "UPDATE user SET password=? WHERE id=?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, newPassword);
        ps.setInt(2, id);

        int rows = ps.executeUpdate();
        ps.close();
        conn.close();
        return rows > 0;
    }

    /**
     * 根据用户ID查询密码（用于校验）
     */
    public String getPasswordById(int uid) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT password FROM user WHERE id = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, uid);

        ResultSet rs = ps.executeQuery();
        String password = null;
        if (rs.next()) {
            password = rs.getString("password");
        }

        rs.close();
        ps.close();
        conn.close();
        return password;
    }
}