package com.chensiqi.servlet;

import com.chensiqi.dao.ClubDao;
import com.chensiqi.vo.Club;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 社团业务控制器
 */
@WebServlet("/ClubServlet")
public class ClubServlet extends HttpServlet {

    private final ClubDao clubDao = new ClubDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    list(req, resp);
                    break;
                case "delete":
                    delete(req, resp);
                    break;
                case "edit":
                    edit(req, resp);
                    break;
                case "listJson":
                    listJson(req, resp);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("add".equals(action)) {
                add(req, resp);
            } else if ("update".equals(action)) {
                update(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    /**
     * 社团列表分页查询
     */
    private void list(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String searchName = req.getParameter("searchName");
        if (searchName == null) {
            searchName = "";
        }

        int page = 1;
        String pageStr = req.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            page = Integer.parseInt(pageStr);
        }

        int size = 5;
        int totalCount = clubDao.getCount(searchName);
        int totalPage = (int) Math.ceil((double) totalCount / size);
        if (totalPage == 0) {
            totalPage = 1;
        }

        int start = (page - 1) * size;
        List<Club> clubList = clubDao.findByPage(searchName, start, size);

        req.setAttribute("clubList", clubList);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPage", totalPage);
        req.setAttribute("searchName", searchName);
        req.getRequestDispatcher("club_list.jsp").forward(req, resp);
    }

    /**
     * 执行新增社团
     */
    private void add(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String cname = req.getParameter("cname");
        Club club = new Club();
        club.setCname(cname);
        clubDao.add(club);
        resp.sendRedirect("ClubServlet?action=list");
    }

    /**
     * 执行删除社团
     */
    private void delete(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int cid = Integer.parseInt(req.getParameter("cid"));
        clubDao.delete(cid);
        resp.sendRedirect("ClubServlet?action=list");
    }

    /**
     * 跳转至修改页面
     */
    private void edit(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int editCid = Integer.parseInt(req.getParameter("cid"));
        Club club = clubDao.findById(editCid);
        req.setAttribute("club", club);
        req.getRequestDispatcher("club_edit.jsp").forward(req, resp);
    }

    /**
     * 执行更新社团
     */
    private void update(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int cid = Integer.parseInt(req.getParameter("cid"));
        String cname = req.getParameter("cname");
        Club club = new Club(cid, cname);
        clubDao.update(club);
        resp.sendRedirect("ClubServlet?action=list");
    }

    /**
     * 获取所有社团的JSON格式数据
     */
    private void listJson(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        List<Club> allClubs = clubDao.findAll();
        resp.setContentType("application/json;charset=UTF-8");

        StringBuilder json = new StringBuilder("[");
        for (int i = 0; i < allClubs.size(); i++) {
            Club c = allClubs.get(i);
            json.append("{\"id\":").append(c.getCid())
                    .append(",\"name\":\"").append(c.getCname()).append("\"}");
            if (i < allClubs.size() - 1) {
                json.append(",");
            }
        }
        json.append("]");
        resp.getWriter().write(json.toString());
    }
}