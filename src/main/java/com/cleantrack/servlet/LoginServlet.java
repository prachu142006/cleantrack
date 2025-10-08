package com.cleantrack.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

import com.cleantrack.util.DBConnect;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            Connection con = DBConnect.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT user_id,name FROM users WHERE email=? AND password=?");
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                HttpSession s = req.getSession(true);
                s.setAttribute("userId", rs.getInt("user_id"));
                s.setAttribute("userName", rs.getString("name"));
                resp.sendRedirect("complaint.jsp");
            } else {
                resp.sendRedirect("login.jsp?err=1");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
