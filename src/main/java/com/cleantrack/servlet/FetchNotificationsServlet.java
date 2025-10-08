package com.cleantrack.servlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import com.cleantrack.util.DBConnect;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/fetchNotifications")
public class FetchNotificationsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        if (session == null || session.getAttribute("userId") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.write("[]");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        StringBuilder json = new StringBuilder();
        json.append("[");

        try (Connection conn = DBConnect.getConnection()) {
            String sql = "SELECT id, message, status FROM notifications WHERE user_id=? ORDER BY created_at DESC";
            try (PreparedStatement pst = conn.prepareStatement(sql)) {
                pst.setInt(1, userId);
                try (ResultSet rs = pst.executeQuery()) {
                    boolean first = true;
                    while (rs.next()) {
                        if (!first) json.append(",");
                        json.append("{");
                        json.append("\"id\":").append(rs.getInt("id")).append(",");
                        json.append("\"message\":\"").append(rs.getString("message").replace("\"", "\\\"")).append("\",");
                        json.append("\"status\":\"").append(rs.getString("status")).append("\"");
                        json.append("}");
                        first = false;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }

        json.append("]");
        out.write(json.toString());
    }
}
