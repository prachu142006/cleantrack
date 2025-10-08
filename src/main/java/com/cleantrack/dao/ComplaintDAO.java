package com.cleantrack.dao;

import com.cleantrack.model.Complaint;
import com.cleantrack.util.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDAO {

    public boolean addComplaint(int userId, String location, String description) throws Exception {
        String sql = "INSERT INTO complaints(user_id, location, description) VALUES (?, ?, ?)";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, location);
            ps.setString(3, description);
            return ps.executeUpdate() == 1;
        }
    }

    public List<Complaint> getComplaintsByUser(int userId) throws Exception {
        String sql = "SELECT * FROM complaints WHERE user_id = ? ORDER BY created_at DESC";
        List<Complaint> list = new ArrayList<>();
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Complaint c = map(rs);
                    list.add(c);
                }
            }
        }
        return list;
    }

    public List<Complaint> getAllComplaints() throws Exception {
        String sql = "SELECT * FROM complaints ORDER BY created_at DESC";
        List<Complaint> list = new ArrayList<>();
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(map(rs));
            }
        }
        return list;
    }

    public boolean updateStatus(int complaintId, String status) throws Exception {
        String sql = "UPDATE complaints SET status = ? WHERE id = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, complaintId);
            return ps.executeUpdate() == 1;
        }
    }

    private Complaint map(ResultSet rs) throws SQLException {
        Complaint c = new Complaint();
        c.setId(rs.getInt("id"));
        c.setUserId(rs.getInt("user_id"));
        c.setLocation(rs.getString("location"));
        c.setDescription(rs.getString("description"));
        c.setStatus(rs.getString("status"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        return c;
    }
}
