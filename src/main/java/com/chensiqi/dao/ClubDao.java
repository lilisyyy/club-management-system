package com.chensiqi.dao;

import com.chensiqi.utils.DBUtils;
import com.chensiqi.vo.Club;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 社团数据访问层
 */
public class ClubDao {

    /**
     * 分页模糊查询社团信息
     */
    public List<Club> findByPage(String searchName, int start, int size) throws Exception {
        List<Club> list = new ArrayList<>();
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT * FROM club WHERE cname LIKE ? LIMIT ?, ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "%" + searchName + "%");
        ps.setInt(2, start);
        ps.setInt(3, size);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new Club(rs.getInt("cid"), rs.getString("cname")));
        }

        rs.close();
        ps.close();
        conn.close();
        return list;
    }

    /**
     * 获取满足搜索条件的社团总记录数
     */
    public int getCount(String searchName) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT COUNT(*) FROM club WHERE cname LIKE ?";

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
     * 新增社团记录
     */
    public void add(Club club) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "INSERT INTO club(cname) VALUES(?)";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, club.getCname());
        ps.executeUpdate();

        ps.close();
        conn.close();
    }

    /**
     * 根据社团ID获取单个社团详情
     */
    public Club findById(int cid) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT * FROM club WHERE cid = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, cid);

        ResultSet rs = ps.executeQuery();
        Club club = null;
        if (rs.next()) {
            club = new Club(rs.getInt("cid"), rs.getString("cname"));
        }

        rs.close();
        ps.close();
        conn.close();
        return club;
    }

    /**
     * 更新指定社团名称
     */
    public void update(Club club) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "UPDATE club SET cname = ? WHERE cid = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, club.getCname());
        ps.setInt(2, club.getCid());
        ps.executeUpdate();

        ps.close();
        conn.close();
    }

    /**
     * 删除指定社团
     */
    public void delete(int cid) throws Exception {
        Connection conn = DBUtils.getConnection();
        String sql = "DELETE FROM club WHERE cid = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, cid);
        ps.executeUpdate();

        ps.close();
        conn.close();
    }

    /**
     * 查询所有社团（供下拉框渲染）
     */
    public List<Club> findAll() throws Exception {
        List<Club> list = new ArrayList<>();
        Connection conn = DBUtils.getConnection();
        String sql = "SELECT * FROM club";

        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql);
        while (rs.next()) {
            list.add(new Club(rs.getInt("cid"), rs.getString("cname")));
        }

        rs.close();
        stmt.close();
        conn.close();
        return list;
    }
}