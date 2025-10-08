package com.cleantrack.servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

import com.cleantrack.util.DBConnect;

@WebServlet("/StatusServlet")
public class StatusServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            HttpSession s = req.getSession(false);
            if (s == null || s.getAttribute("userId") == null) {
                resp.sendRedirect("login.jsp");
                return;
            }
            int userId = (int) s.getAttribute("userId");
            Connection con = DBConnect.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM complaints WHERE user_id=? ORDER BY date_reported DESC");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            req.setAttribute("complaintsRS", rs); // note: resultsets are not serializable; we will instead fetch in JSP directly for simplicity
            RequestDispatcher rd = req.getRequestDispatcher("status.jsp");
            rd.forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
