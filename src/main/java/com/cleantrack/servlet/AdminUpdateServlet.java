package com.cleantrack.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.cleantrack.util.DBConnect;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateComplaintServlet")
public class AdminUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int complaintId = Integer.parseInt(request.getParameter("complaint_id"));
        String status = request.getParameter("status");
        int points = Integer.parseInt(request.getParameter("points"));

        try (Connection con = DBConnect.getConnection()) {
            String sql = "UPDATE complaints SET status=?, points=? WHERE complaint_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, points);
            ps.setInt(3, complaintId);
            int updated = ps.executeUpdate();

            if (updated > 0)
                response.sendRedirect("adminDashboard.jsp");
            else
                response.getWriter().println("Failed to update complaint.");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
