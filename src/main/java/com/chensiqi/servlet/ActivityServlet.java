package com.chensiqi.servlet;

import com.chensiqi.dao.ActivityDao;
import com.chensiqi.dao.ClubDao;
import com.chensiqi.vo.Activity;
import com.chensiqi.vo.Club;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 活动业务控制器
 */
@WebServlet("/ActivityServlet")
public class ActivityServlet extends HttpServlet {

    private final ActivityDao activityDao = new ActivityDao();
    private final ClubDao clubDao = new ClubDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.isEmpty()) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    list(req, resp);
                    break;
                case "toAdd":
                    toAdd(req, resp);
                    break;
                case "add":
                    add(req, resp);
                    break;
                case "delete":
                    delete(req, resp);
                    break;
                case "toEdit":
                    toEdit(req, resp);
                    break;
                case "update":
                    update(req, resp);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }

    /**
     * 活动列表分页展示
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
        int start = (page - 1) * size;

        int totalCount = activityDao.getCount(searchName);
        int totalPage = (int) Math.ceil((double) totalCount / size);
        if (totalPage == 0) {
            totalPage = 1;
        }

        List<Activity> list = activityDao.findByPage(searchName, start, size);

        req.setAttribute("activityList", list);
        req.setAttribute("searchName", searchName);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPage", totalPage);

        req.getRequestDispatcher("/activity_list.jsp").forward(req, resp);
    }

    /**
     * 跳转至添加页面，加载社团列表
     */
    private void toAdd(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        List<Club> clubsForAdd = clubDao.findAll();
        req.setAttribute("allClubs", clubsForAdd);
        req.getRequestDispatcher("/activity_add.jsp").forward(req, resp);
    }

    /**
     * 执行新增活动
     */
    private void add(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String aname = req.getParameter("aname");
        double fee = 0.0;
        String feeStr = req.getParameter("fee");
        if (feeStr != null && !feeStr.isEmpty()) {
            fee = Double.parseDouble(feeStr);
        }
        String description = req.getParameter("description");
        int cid = Integer.parseInt(req.getParameter("cid"));

        Activity a = new Activity();
        a.setAname(aname);
        a.setFee(fee);
        a.setDescription(description);
        a.setCid(cid);

        activityDao.add(a);
        resp.sendRedirect(req.getContextPath() + "/ActivityServlet?action=list");
    }

    /**
     * 执行删除活动
     */
    private void delete(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int aid = Integer.parseInt(req.getParameter("aid"));
        activityDao.delete(aid);
        resp.sendRedirect(req.getContextPath() + "/ActivityServlet?action=list");
    }

    /**
     * 跳转至修改页面
     */
    private void toEdit(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int aid = Integer.parseInt(req.getParameter("aid"));
        Activity activity = activityDao.findById(aid);
        List<Club> clubs = clubDao.findAll();

        req.setAttribute("activity", activity);
        req.setAttribute("allClubs", clubs);
        req.getRequestDispatcher("/activity_edit.jsp").forward(req, resp);
    }

    /**
     * 执行更新活动
     */
    private void update(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int aid = Integer.parseInt(req.getParameter("aid"));
        String aname = req.getParameter("aname");
        double fee = 0.0;
        String feeStr = req.getParameter("fee");
        if (feeStr != null && !feeStr.isEmpty()) {
            fee = Double.parseDouble(feeStr);
        }
        String description = req.getParameter("description");
        int cid = Integer.parseInt(req.getParameter("cid"));

        Activity a = new Activity();
        a.setAid(aid);
        a.setAname(aname);
        a.setFee(fee);
        a.setDescription(description);
        a.setCid(cid);

        activityDao.update(a);
        resp.sendRedirect(req.getContextPath() + "/ActivityServlet?action=list");
    }
}