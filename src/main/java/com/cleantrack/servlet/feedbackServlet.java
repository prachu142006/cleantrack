package com.cleantrack.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

import com.cleantrack.util.DBConnect;

@WebServlet("/FeedbackServlet")
public class feedbackServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int complaintId = Integer.parseInt(req.getParameter("complaint_id"));
            String feedback = req.getParameter("feedback");

            Connection con = DBConnect.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE complaints SET feedback=? WHERE complaint_id=?");
            ps.setString(1, feedback);
            ps.setInt(2, complaintId);
            ps.executeUpdate();

            resp.sendRedirect("status.jsp?fb=1");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
