package com.cleantrack.servlet;

import com.cleantrack.dao.ComplaintDAO;
import com.cleantrack.model.Complaint;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(jakarta.servlet.http.HttpServletRequest req, jakarta.servlet.http.HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("adminUser") == null) {
            resp.sendRedirect("admin-login.html");
            return;
        }
        try {
            List<Complaint> list = new ComplaintDAO().getAllComplaints();
            resp.setContentType("text/html;charset=UTF-8");
            var out = resp.getWriter();
            out.println("<html><head><link rel='stylesheet' href='css/style.css'></head><body>");
            out.println("<div class='container'><h2>Admin Dashboard - Complaints</h2>");
            out.println("<table class='table'><tr><th>ID</th><th>UserID</th><th>Location</th><th>Description</th><th>Status</th><th>Action</th></tr>");
            for (Complaint c : list) {
                out.println("<tr><td>" + c.getId() + "</td><td>" + c.getUserId() + "</td><td>" + c.getLocation()
                        + "</td><td>" + c.getDescription() + "</td><td>" + c.getStatus()
                        + "</td><td>"
                        + "<form method='post' action='admin' style='display:inline-block'>"
                        + "<input type='hidden' name='id' value='" + c.getId() + "'/>"
                        + "<select name='status'>"
                        + "<option " + (c.getStatus().equals("Pending") ? "selected" : "") + ">Pending</option>"
                        + "<option " + (c.getStatus().equals("In-progress") ? "selected" : "") + ">In-progress</option>"
                        + "<option " + (c.getStatus().equals("Resolved") ? "selected" : "") + ">Resolved</option>"
                        + "</select>"
                        + "<button type='submit'>Update</button>"
                        + "</form>"
                        + "</td></tr>");
            }
            out.println("</table><div><a href='logout'>Logout Admin</a></div>");
            out.println("</div></body></html>");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(jakarta.servlet.http.HttpServletRequest req, jakarta.servlet.http.HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("adminUser") == null) {
            resp.sendRedirect("admin-login.html");
            return;
        }
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String status = req.getParameter("status");
            new ComplaintDAO().updateStatus(id, status);
            resp.sendRedirect("admin");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
