package com.chensiqi.dao;

import com.chensiqi.utils.DBUtils;
import com.chensiqi.vo.Activity;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * 活动数据访问层
 */
public class ActivityDao {

    /**
     * 分页模糊查询活动信息（含社团名称）
     */
    public List<Activity> findByPage(String searchName, int start, int size) throws Exception {
        List<Activity> list = new ArrayList<>();
        Connection conn = DBUtils.getConnection();

        // 使用左连接查询活动及对应社团名称
        String sql = "SELECT a.*, c.cname FROM activity a LEFT JOIN club c ON a.cid = c.cid WHERE a.aname LIKE ? LIMIT ?, ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "%" + searchName + "%");
        ps.setInt(2, start);
        ps.setInt(3, size);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Activity a = new Activity();
            a.setAid(rs.getInt("aid"));
            a.setAname(rs.getString("aname"));
            a.setFee(rs.getDouble("fee"));
            a.setDescription(rs.getString("description"));
            a.setCid(rs.getInt("cid"));
            a.setCname(rs.getString("cname"));
            list.add(a);
        }
        rs.close();
        ps.close();
        conn.close();
        return list;
    }

    /**
     * 获取满足搜索条件的活动总记录数
     */
    public int getCount(String searchName) throws Exception {
        Connection conn = DBUtils.getConnection();

        // 基础连接防御性检查
        if (conn == null) {
            System.err.println("警告：无法获取数据库连接");
            return 0;
        }

        String sql = "SELECT COUNT(*) FROM activity WHERE aname LIKE ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "%" + searchName + "%");

        ResultSet rs = ps.executeQuery();
        int count = 0;
        if (rs.next()) {
            count = rs.getInt(1);
        }
        rs.close();
        ps.close();
        conn.close();
        return count;
    }

    /**
     * 新增活动记录
     */
    public void add(Activity a) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "INSERT INTO activity(aname, fee, description, cid) VALUES(?,?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, a.getAname());
        ps.setDouble(2, a.getFee());
        ps.setString(3, a.getDescription());
        ps.setInt(4, a.getCid());

        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    /**
     * 根据活动ID获取单个活动详情
     */
    public Activity findById(int aid) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT * FROM activity WHERE aid=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, aid);

        ResultSet rs = ps.executeQuery();
        Activity a = null;
        if (rs.next()) {
            a = new Activity();
            a.setAid(rs.getInt("aid"));
            a.setAname(rs.getString("aname"));
            a.setFee(rs.getDouble("fee"));
            a.setDescription(rs.getString("description"));
            a.setCid(rs.getInt("cid"));
        }
        rs.close();
        ps.close();
        conn.close();
        return a;
    }

    /**
     * 更新指定活动信息
     */
    public void update(Activity a) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "UPDATE activity SET aname=?, fee=?, description=?, cid=? WHERE aid=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, a.getAname());
        ps.setDouble(2, a.getFee());
        ps.setString(3, a.getDescription());
        ps.setInt(4, a.getCid());
        ps.setInt(5, a.getAid());

        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    /**
     * 删除指定活动
     */
    public void delete(int aid) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "DELETE FROM activity WHERE aid=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, aid);
        ps.executeUpdate();
        ps.close();
        conn.close();
    }
}