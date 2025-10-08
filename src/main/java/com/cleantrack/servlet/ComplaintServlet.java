package com.cleantrack.servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.cleantrack.util.DBConnect;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/ComplaintServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
                 maxFileSize = 1024 * 1024 * 10,         // 10MB
                 maxRequestSize = 1024 * 1024 * 50)      // 50MB
public class ComplaintServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String priority = request.getParameter("priority");

        double latitude = 0.0;
        double longitude = 0.0;

        try {
            latitude = Double.parseDouble(request.getParameter("latitude"));
            longitude = Double.parseDouble(request.getParameter("longitude"));
        } catch (NumberFormatException e) {
            response.getWriter().println("❌ Invalid location data.");
            return;
        }

        // Handle image upload
        Part filePart = request.getPart("photo");
        String imagePath = null;

        if (filePart != null && filePart.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            String fileLocation = uploadPath + File.separator + fileName;
            filePart.write(fileLocation);

            // Save relative path for DB
            imagePath = "uploads/" + fileName;
        }

        try (Connection con = DBConnect.getConnection()) {
            String sql = "INSERT INTO complaints (user_id, location_name, description, priority, latitude, longitude, image_path, status, points, date_reported) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, 'Pending', 0, NOW())";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, location);
            ps.setString(3, description);
            ps.setString(4, priority);
            ps.setDouble(5, latitude);
            ps.setDouble(6, longitude);
            ps.setString(7, imagePath);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("status.jsp");
            } else {
                response.getWriter().println("❌ Complaint submission failed.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
