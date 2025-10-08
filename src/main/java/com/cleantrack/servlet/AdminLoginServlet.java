package com.cleantrack.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import com.cleantrack.util.DBConnect;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        try {
            String username = req.getParameter("username");
            String password = req.getParameter("password");

            Connection con = DBConnect.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM admins WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession s = req.getSession(true);
                s.setAttribute("adminName", username);

                // Redirect to admin dashboard
                resp.sendRedirect(req.getContextPath() + "/adminDashboard.jsp");
            } else {
                // Redirect back to login page with error param
                resp.sendRedirect(req.getContextPath() + "/AdminLogin.jsp?err=1");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Redirect to login page if servlet accessed directly
        resp.sendRedirect(req.getContextPath() + "/AdminLogin.jsp");
    }
}
